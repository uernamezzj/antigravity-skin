const fs = require('fs');
const path = require('path');

function migrateSkinCss(configPath) {
    const css = fs.readFileSync(configPath, 'utf8');
    const migrated = css
        .replace(/(--glass-opacity:\s*)(\d+(?:\.\d+)?)(?=\s*;)/, (declaration, prefix, value) => {
            const amount = Number(value);
            return amount > 1 && amount <= 100 ? prefix + amount / 100 : declaration;
        })
        .replace(/^(  background-image: )(url\('data:image\/[^']+'\))( !important;)/m,
            '$1var(--custom-bg, $2)$3');
    if (migrated !== css) {
        fs.writeFileSync(configPath, migrated, 'utf8');
    }
}

const [, , extractedDir, configPath] = process.argv;
if (!extractedDir || !configPath) {
    console.error('Usage: node patch.js <extracted app directory> <custom.css path>');
    process.exit(1);
}
const preloadPath = path.join(extractedDir, 'dist', 'preload.js');
const ipcPath = path.join(extractedDir, 'dist', 'ipcHandlers.js');
const updaterPath = path.join(extractedDir, 'dist', 'updater.js');

if (!fs.existsSync(preloadPath) || !fs.existsSync(ipcPath)) {
    console.error('[ERROR] Extracted source files not found!');
    process.exit(1);
}

// ==========================================
// 1. preload.js - Self-Purge + CSP Bypass + Script Tag Injection
// ==========================================
console.log('Applying patches to preload.js...');
let preloadContent = fs.readFileSync(preloadPath, 'utf-8');

preloadContent = preloadContent
    .replace(/\s*\/\/ --- Custom Skin contextBridge Exposure ---[\s\S]*$/, '')
    .replace(/\s*\/\/ --- Custom JavaScript Dynamic Loader ---[\s\S]*$/, '');

const oldDuplicatedBridge = `selectBgImage: () => electron_1.ipcRenderer.invoke('custom-skin:select-image'),\n        saveProperties: (opacity, blur, lang) => electron_1.ipcRenderer.invoke('custom-skin:save-properties', opacity, blur, lang)`;
if (preloadContent.includes(oldDuplicatedBridge)) {
    preloadContent = preloadContent.replace(oldDuplicatedBridge, `selectBgImage: () => electron_1.ipcRenderer.invoke('custom-skin:select-image')`);
}

const customLoaderCode = `
// --- Custom Skin contextBridge Exposure ---
try {
    electron_1.contextBridge.exposeInMainWorld('antigravitySkin', {
        selectBgImage: () => electron_1.ipcRenderer.invoke('custom-skin:select-image'),
        saveProperties: (opacity, blur, lang) => electron_1.ipcRenderer.invoke('custom-skin:save-properties', opacity, blur, lang)
    });
    console.log('[AntGrav] antigravitySkin bridge exposed.');
} catch (e) {
    console.error('[AntGrav] Failed to expose antigravitySkin bridge:', e);
}

// --- Custom JavaScript Dynamic Loader (CSP Bypass via webFrame.executeJavaScript) ---
try {
    electron_1.ipcRenderer.invoke('custom-skin:read-js')
        .then((jsContent) => {
            if (jsContent) {
                const injectScript = () => {
                    let executed = false;
                    try {
                        if (electron_1.webFrame && electron_1.webFrame.executeJavaScript) {
                            electron_1.webFrame.executeJavaScript(jsContent).then(() => {
                                console.log('[AntGrav] Injected custom.js via webFrame.executeJavaScript.');
                            }).catch(() => {});
                            executed = true;
                        }
                    } catch (err) {}
                    if (!executed) {
                        try {
                            const scriptEl = document.createElement('script');
                            scriptEl.textContent = jsContent;
                            (document.head || document.documentElement).appendChild(scriptEl);
                            console.log('[AntGrav] Injected custom.js into DOM via <script> tag.');
                        } catch (e) {}
                    }
                };
                if (document.head || document.documentElement) {
                    injectScript();
                } else {
                    document.addEventListener('DOMContentLoaded', injectScript, { once: true });
                }
            }
        })
        .catch(err => {
            console.error('[AntGrav] Failed to load custom.js:', err);
        });
} catch (e) {
    console.error('[AntGrav] Error in custom.js loader:', e);
}

// --- Ctrl + Wheel Zoom Handler ---
try {
    window.addEventListener('wheel', (e) => {
        if (e.ctrlKey) {
            e.preventDefault();
            const z = electron_1.webFrame.getZoomFactor();
            electron_1.webFrame.setZoomFactor(e.deltaY < 0 ? Math.min(z + 0.1, 3.0) : Math.max(z - 0.1, 0.5));
        }
    }, { passive: false });
} catch (e) {}

// --- Custom Skin CSS Injection ---
try {
    const tryInjectSkin = (css) => {
        if (!css) return false;
        const target = document.head || document.documentElement;
        if (!target) return false;
        let el = document.getElementById('antigravity-custom-skin');
        if (el) el.remove();
        el = document.createElement('style');
        el.id = 'antigravity-custom-skin';
        el.textContent = css;
        target.appendChild(el);
        return true;
    };
    electron_1.ipcRenderer.invoke('custom-skin:read').then((css) => {
        if (!css) return;
        if (!tryInjectSkin(css)) {
            const id = setInterval(() => { if (tryInjectSkin(css)) clearInterval(id); }, 10);
            setTimeout(() => clearInterval(id), 10000);
        }
    });
    electron_1.ipcRenderer.on('custom-skin:updated', (_e, css) => { tryInjectSkin(css); });
} catch (e) {}
`;

preloadContent += '\n' + customLoaderCode;
fs.writeFileSync(preloadPath, preloadContent, 'utf-8');
console.log('[SUCCESS] preload.js patched.');

// ==========================================
// 2. ipcHandlers.js - Self-Purge + Custom IPC Handlers + webContents.getAllWebContents Broadcast
// ==========================================
console.log('Applying patches to ipcHandlers.js...');
let ipcContent = fs.readFileSync(ipcPath, 'utf-8');

// Remove the current marked block or the legacy patch appended at the end.
ipcContent = ipcContent
    .replace(/\n    \/\/ --- Custom Skin IPC ---\r?\n[\s\S]*?\n    \/\/ --- End Custom Skin IPC ---\r?\n/, '')
    .replace(/\s*\/\/ Custom JavaScript Loader IPC & Watcher[\s\S]*$/, '\n}\n');

const registerIpcHandlers = /^function registerIpcHandlers\([^\r\n]*\)\s*\{/gm;
const registrationPoints = [...ipcContent.matchAll(registerIpcHandlers)];
if (registrationPoints.length !== 1) {
    console.error('[ERROR] Could not locate registerIpcHandlers in ipcHandlers.js');
    process.exit(1);
}

const customIpcCode = `
    // --- Custom Skin IPC ---
    electron_1.ipcMain.handle('custom-skin:read-js', async () => {
        const path = require('path');
        const fsN = require('fs');
        const p = path.join(process.env.USERPROFILE || process.env.HOME || '', '.gemini', 'config', 'custom.js');
        try { if (fsN.existsSync(p)) return fsN.readFileSync(p, 'utf-8'); } catch (e) {}
        return '';
    });

    electron_1.ipcMain.handle('custom-skin:read', async () => {
        const path = require('path');
        const fsN = require('fs');
        const p = path.join(process.env.USERPROFILE || process.env.HOME || '', '.gemini', 'config', 'custom.css');
        try { if (fsN.existsSync(p)) return fsN.readFileSync(p, 'utf-8'); } catch (e) {}
        return '';
    });

    electron_1.ipcMain.handle('custom-skin:select-image', async () => {
        const { dialog } = require('electron');
        const fsN = require('fs');
        const path = require('path');
        const win = electron_1.BrowserWindow.getFocusedWindow() || electron_1.BrowserWindow.getAllWindows()[0];
        const res = await dialog.showOpenDialog(win, {
            title: '选择背景壁纸',
            filters: [{ name: '图片文件', extensions: ['jpg', 'jpeg', 'png', 'webp', 'bmp', 'gif'] }],
            properties: ['openFile']
        });
        if (!res.canceled && res.filePaths.length > 0) {
            const filePath = res.filePaths[0];
            const ext = path.extname(filePath).slice(1).toLowerCase();
            const mime = ext === 'jpg' ? 'jpeg' : ext;
            const b64 = fsN.readFileSync(filePath).toString('base64');
            const dataUrl = \`data:image/\${mime};base64,\${b64}\`;

            const configPath = path.join(process.env.USERPROFILE || process.env.HOME || '', '.gemini', 'config', 'custom.css');
            try {
                let css = fsN.existsSync(configPath) ? fsN.readFileSync(configPath, 'utf-8') : '';
                if (css.includes('--custom-bg:')) {
                    css = css.replace(/--custom-bg:\\s*url\\([^)]+\\);/, \`--custom-bg: url('\${dataUrl}');\`);
                } else {
                    css = \`:root {\\n  --custom-bg: url('\${dataUrl}');\\n}\\n\` + css;
                }
                fsN.writeFileSync(configPath, css, 'utf-8');

                // Broadcast to all webContents
                electron_1.webContents.getAllWebContents().forEach(wc => {
                    try { wc.send('custom-skin:updated', css); } catch (e) {}
                });
                return { success: true };
            } catch (err) {
                return { success: false, error: err.message };
            }
        }
        return { canceled: true };
    });

    electron_1.ipcMain.handle('custom-skin:save-properties', async (_event, opacity, blur, lang) => {
        const path = require('path');
        const fsN = require('fs');
        const configPath = path.join(process.env.USERPROFILE || process.env.HOME || '', '.gemini', 'config', 'custom.css');
        try {
            let css = fsN.existsSync(configPath) ? fsN.readFileSync(configPath, 'utf-8') : '';
            if (opacity !== undefined) {
                const percent = Number(opacity);
                if (!Number.isFinite(percent) || percent < 0 || percent > 100) {
                    return { success: false, error: 'Invalid transparency percentage' };
                }
                const opacityRatio = percent / 100;
                if (css.includes('--glass-opacity:')) {
                    css = css.replace(/--glass-opacity:\\s*[^;]+;/, '--glass-opacity: ' + opacityRatio + ';');
                } else {
                    css = ':root { --glass-opacity: ' + opacityRatio + '; }\\n' + css;
                }
            }
            if (blur !== undefined) {
                if (css.includes('--glass-blur:')) {
                    css = css.replace(/--glass-blur:\\s*[^;]+;/, \`--glass-blur: \${blur}px;\`);
                } else {
                    css = \`:root { --glass-blur: \${blur}px; }\\n\` + css;
                }
            }
            if (lang !== undefined) {
                if (css.includes('--glass-lang:')) {
                    css = css.replace(/--glass-lang:\\s*[^;]+;/, \`--glass-lang: "\${lang}";\`);
                } else {
                    css = \`:root { --glass-lang: "\${lang}"; }\\n\` + css;
                }
            }
            fsN.writeFileSync(configPath, css, 'utf-8');

            electron_1.webContents.getAllWebContents().forEach(wc => {
                try { wc.send('custom-skin:updated', css); } catch (e) {}
            });
            return { success: true };
        } catch (err) {
            return { success: false, error: err.message };
        }
    });

    // Auto-watch custom.css and custom.js changes
    try {
        const path = require('path');
        const fsN = require('fs');
        const configDir = path.join(process.env.USERPROFILE || process.env.HOME || '', '.gemini', 'config');
        if (fsN.existsSync(configDir)) {
            let debounceTimer = null;
            fsN.watch(configDir, (eventType, filename) => {
                if (filename === 'custom.css' || filename === 'custom.js') {
                    if (debounceTimer) clearTimeout(debounceTimer);
                    debounceTimer = setTimeout(() => {
                        const cssP = path.join(configDir, 'custom.css');
                        try {
                            if (fsN.existsSync(cssP)) {
                                const newCss = fsN.readFileSync(cssP, 'utf-8');
                                electron_1.webContents.getAllWebContents().forEach(wc => {
                                    try { wc.send('custom-skin:updated', newCss); } catch (e) {}
                                });
                            }
                        } catch (e) {}
                    }, 200);
                }
            });
        }
    } catch (e) {}
    // --- End Custom Skin IPC ---
`;

const [registrationPoint] = registrationPoints;
const insertAt = registrationPoint.index + registrationPoint[0].length;
ipcContent = ipcContent.slice(0, insertAt) + customIpcCode + ipcContent.slice(insertAt);
fs.writeFileSync(ipcPath, ipcContent, 'utf-8');
console.log('[SUCCESS] ipcHandlers.js patched.');

// ==========================================
// 3. updater.js - Block Auto Updates
// ==========================================
if (fs.existsSync(updaterPath)) {
    console.log('Applying patches to updater.js (disabling auto-updates)...');
    let updaterContent = fs.readFileSync(updaterPath, 'utf-8');
    updaterContent = updaterContent.replace(
        /function checkForUpdates\([^)]*\)\s*\{/g,
        'function checkForUpdates() { return; /* [AntGrav] Updates Disabled */'
    );
    updaterContent = updaterContent.replace(
        /function startAutoUpdateChecks\(\)\s*\{/g,
        'function startAutoUpdateChecks() { return; /* [AntGrav] Updates Disabled */'
    );
    updaterContent = updaterContent.replace(
        /electron_updater_1\.autoUpdater\.autoDownload\s*=\s*true/g,
        'electron_updater_1.autoUpdater.autoDownload = false'
    );
    fs.writeFileSync(updaterPath, updaterContent, 'utf-8');
    console.log('[SUCCESS] updater.js patched.');
}

migrateSkinCss(configPath);

console.log('\nAll patches applied successfully!');
