/* ==========================================================================
   Antigravity Custom JavaScript Extensions (Translation & UI Settings Injector)
   ========================================================================== */

(function() {


    


    // 简体中文语言包 (终极超全汉化字典：全方位消灭软件内所有页面的英文)
    const translationDict = {
        // 侧边栏和常驻导航
        'New Conversation': '新建对话',
        'Conversation History': '历史对话',
        'Scheduled Tasks': '定时任务',
        'Projects': '项目列表',
        'Preferences': '首选项',
        'Appearance': '界面外观',
        'Custom Background Wallpaper:': '自定义背景壁纸：',
        'Select Local Image': '选择本地图片',
        'Shortcuts': '快捷键说明',
        'Zoom Interface:': '界面缩放：',
        'Preference Menu:': '首选项菜单：',
        'File': '文件',
        'View': '视图',
        'Window': '窗口',
        'Toggle Sidebar': '收起/展开侧边栏',
        'Go Back': '后退',
        'Go Forward': '前进',
        'General': '常规设置',
        'Account': '账户信息',
        'Permissions': '权限授予',
        'Models': '模型列表',
        'Customizations': '个性化定制',
        'Browser': '网页浏览器',
        'App': '应用程序',
        'Show all': '展示全部',
        'Provide Feedback': '意见反馈',
        'Settings': '软件设置',
        'Conversations': '对话列表',
        'Not in Project': '未加入项目',

        // 设置面板：常规设置 (General) 词条
        'General Settings': '常规系统设置',
        'Configure the agent\'s general settings.': '在这里配置您的客户端全局常规属性。',
        'Font Size': '界面显示字体大小',
        'Font Family': '界面显示字体族',
        'Theme': '界面主题',
        'Zoom Level': '界面默认缩放比例',
        'Editor settings': '编辑器属性配置',
        'Telemetry': '遥测与匿名数据共享',
        'Enable Telemetry': '启用数据遥测',
        'Share anonymous usage statistics to help improve the application.': '分享匿名使用统计数据以帮助改进本应用程序。',
        'When toggled on, Antigravity collects usage data to help Google enhance performance and features.': '开启后，Antigravity 将收集匿名使用数据以帮助 Google 提升客户端的运行性能与功能体验。',

        // 设置面板：个性化定制 (Customizations) 子项
        'Token Usage': 'Token 使用量统计',
        'Rules': '规则库',
        'Installed MCP Servers': '已安装 of MCP 服务器',
        'No MCP Servers': '暂无已安装 of MCP 服务器',
        'Add MCP': '添加 MCP 服务器',
        'Refresh': '刷新列表',
        'Show breakdown': '展示使用明细',
        'Configure default behaviors, skills, and MCP servers.': '配置 AI 的默认行为、外部能力 Skills 以及集成的 MCP 接口服务器。',
        'Rules (': '规则 (',
        'Installed MCP Servers': '已安装 the MCP 接口',
        
        // 设置面板：界面外观 (Appearance) 子项
        'Preset': '调色盘预设',
        'Background': '背景底色',
        'Foreground': '文字前景色',
        'Accent': '强调色/按钮色',
        'Default Light': '默认亮色',
        'Default Dark': '默认暗色',
        'Display and preserve intermediate thinking steps': '在对话中显示并记录 AI 的中间推理思考步骤',
        'Dark': '深色模式',
        'Light': '浅色模式',
        'System': '跟随系统',
        'Select light, dark, or inherit system settings.': '选择亮色、暗色，或者继承系统的显示外观设定。',
        'Customizing UI Themes': '自定义界面主题',
        'Chat Settings': '对话与推理设置',
        'Verbose agent chat': '详尽展示 Agent 思考过程',

        // 设置面板：权限授予 (Permissions) 页面子项
        'Configure global allowed and denied resource permissions.': '在此配置全局允许和拒绝访问 of 系统资源与操作权限。',
        'Project-Specific Settings': '项目特定权限设置',
        'Modify scoped permissions, folders, and agent settings like Sandbox and Terminal Command Execution.': '修改特定项目 of 授权范围、目录访问权限，以及沙箱和终端命令执行等 Agent 安全设置。',
        'Go To Projects': '前往项目列表配置',
        'File Permissions': '本地文件操作权限',
        'File Access Rules': '文件访问授权规则',
        'Configure allowed and denied paths for file reads and writes.': '在此配置文件读取和写入时允许/拒绝访问 of 本地目录路径。',
        'Open': '管理',
        'Network Permissions': '网络通信访问权限',
        'Network Access Rules': '网络访问授权规则',
        'Configure allowed and denied URLs for reading.': '在此配置允许或拒绝助手读取和请求 of 外部网址 (URL) 白名单。',
        'Terminal & Tooling Permissions': '终端系统命令行权限',
        'Terminal Commands': '终端指令白名单',
        'Configure allowed terminal commands.': '在此配置允许在终端中自动运行 of 系统命令行指令规则。',
        'Commands Outside Sandbox': '非沙箱环境原生指令',
        'Configure allowed commands outside the sandbox.': '在此配置允许脱离沙箱安全限制、在您的系统上原生执行 of 命令行规则。',
        'Manage the permissions granted to the agent.': '管理您授予该 AI 助手 of 系统、文件 and 网络权限。',
        
        // 设置面板：账户信息 (Account) 子项
        'Sign In': '登录账户',
        'Sign Out': '退出登录',
        'Logged in as': '当前登录身份：',
        'Email': '电子邮箱',
        'Subscription': '订阅计划',
        'Plan': '当前套餐',
        'Free Plan': '免费版',
        'Pro Plan': '专业版/高级版',
        'Manage Subscription': '管理您的订阅',
        'Usage Limits': '使用配额额度',
        'Remaining Balance': '账户剩余余额',
        'Manage your account details and subscription preferences.': '管理您的个人账户详情、API Key、使用账单以及订阅首选项。',
        'Sign in to access premium features and cloud services.': '注册并登录以访问高级专属功能与云端大模型服务。',
        'Logged out': '未登录 / 已退出登录',
        'Click below to sign in or sign up.': '点击下方按钮登录或注册新账号。',

        // 设置面板：网页浏览器 (Browser) 子项
        'Browser Settings': '网页浏览器设置',
        'Configure the agent\'s web browser settings.': '在这里调整内置网页浏览器 of 缓存策略及行为参数。',
        'Clear Browser Cache': '清除浏览器缓存数据',
        'User Agent': '浏览器 User Agent 标头',
        'Custom User Agent': '自定义 User Agent 标头',
        'Use default system browser': '使用系统默认浏览器',
        
        // 设置面板：应用程序 (App) 子项
        'App Settings': '应用程序配置',
        'Configure settings for this application.': '在这里查看当前客户端 of 版本号并配置自动检查更新选项。',
        'Version: ': '版本号: ',
        'Check for Updates': '检查最新版本',
        'Auto Install Updates': '自动下载并安装更新',
        'Developer Tools': '开发者调试工具',
        'Open Developer Tools': '打开 Chrome 开发者工具 (F12)',
        'Restart Application': '重新启动应用程序',
        'Prevent Sleep': '防止计算机休眠',
        'Prevent the computer from sleeping while the app is running.': '在此应用程序运行期间，防止计算机进入休眠状态。',
        'Keep In Menu Bar': '在系统托盘/菜单栏中常驻',
        'Keep in Menu Bar': '在系统托盘/菜单栏中常驻',
        'The app will be accessible from the menu bar and will keep running in the background when all windows are closed.': '应用程序将在系统菜单栏/托盘中常驻显示；当关闭所有窗口时，程序将在后台继续运行。',

        // 设置面板：通知设置 (Notifications) 精确汉化
        'Notifications': '通知设置',
        'Configure notifications for the application.': '在这里配置应用程序的系统弹窗与通知行为。',
        'Enable notifications': '启用系统通知',
        'Send a test notification': '发送测试通知',
        'Test Notification': '测试通知',

        // 设置面板：AI模型设置 (Models) 子项
        'Model Settings': 'AI 模型设置',
        'Manage model settings.': '在这里配置并选择要运行 of 默认大语言模型及参数。',
        'Configure the models available to the agent.': '在这里查看并配置该 AI 助手允许调用 of 模型资源列表。',
        'Select active model': '选择当前处于活动状态 of 模型',
        'Add Custom Model': '添加自定义模型',
        'No custom models added': '暂无已添加 of 自定义模型。',
        'Search all models': '搜索全部可用模型',
        'Search models...': '搜索模型...',
        'Available Models': '可用大语言模型列表',

        // 意见反馈 (Provide Feedback) 页面子项
        'Feedback Type': '反馈类型',
        'Bug Report': 'Bug 报告',
        'Feature Request': '新功能建议',
        'Auth and Billing': '授权与计费问题',
        'General Feedback': '一般性反馈',
        'Description': '详细问题描述',
        'Please describe the issue in detail. The more actionable your feedback, the quicker our team can address your request. Some helpful information includes:': '请详细描述您遇到的问题。您的反馈越具体、越具可操作性，我们的团队就能越快为您解决。一些有用的信息包括：',
        'Steps to reproduce the issue': '重现该问题 of 步骤',
        'Expected behavior': '预期行为',
        'Actual behavior': '实际行为',
        'Any error messages': '任何错误提示信息',
        'Any relevant information': '任何其它相关信息',
        'Describe the bug you encountered...': '请具体描述您遇到 of Bug 细节...',

        // 快捷键说明面板子项 (Shortcuts Panel)
        'Open Conversation Picker': '开启会话选择器',
        'Select Previous Conversation': '切换到上一个会话',
        'Select Next Conversation': '切换到下一个会话',
        'Open Settings': '打开设置菜单',
        'CONVERSATION': '会话相关操作',
        'Focus Input': '聚焦输入框',
        'Toggle Model Selector': '开启/关闭模型选择器',
        'Toggle Voice Recording': '开启/关闭语音录音',
        'Find in Pane': '在视窗内查找',
        'LAYOUT CONTROLS': '界面布局控制',
        'Toggle Sidebar': '开启/关闭侧边栏',
        'Toggle Auxiliary Pane': '开启/关闭辅助视窗',
        'Reset Zoom': '重置缩放比例',

        // 设置面板：对话列表页面 (Conversations - 项目外独立会话设置) 精确匹配汉化
        'Agent settings and permissions for conversations outside of projects.': '管理未加入项目的独立会话中，AI 助手 of 行为设定与安全执行权限。',
        'Agent Settings': '助手安全设置',
        'Security Preset': '安全预设等级',
        'Choose a predefined security preset for the agent. This controls terminal auto-execution policy, and file access policy.': '选择此 AI 助手 of 安全等级预设。这将直接控制终端命令自动执行策略以及文件系统 of 访问授权规则。',
        'Learn more about Turbo mode': '了解关于极速模式 (Turbo mode) of 更多信息',
        'Turbo Mode': '极速模式',
        'Default': '默认模式',
        'Requires manual review for all terminal commands and file accesses outside of the working folders.': '对于所有终端命令以及工作目录外 of 本地文件访问，均需人工手动审查和授权。',
        'Full machine': '全机访问模式',
        'All terminal commands require review. The agent can read or write to any file in the machine.': '所有终端命令行指令均需人工审查。此助手有权读取或写入您电脑上 of 任何本地文件。',
        'Turbo mode': '极速模式',
        'Disables all safety barriers for maximal iteration velocity.': '禁用一切安全拦截障碍，以获取最大化 of 代码修改与执行迭代速度。',
        'Custom': '自定义模式',
        'Agent Behavior': '助手执行行为',
        'Artifact Review Policy': '制品审查策略 (Artifact)',
        'Specifies Agent\'s behavior when asking for review on artifacts, which are documents it creates to enable a richer conversation experience.': '指定 AI 助手在创建或修改制品 (Artifact，即助手为了提供更好对话体验而创建 of 图表、计划等文档) 时，是否需要向您请求审查和授权。',
        'Always Proceed': '总是直接执行',
        'Local Permissions': '本地专属权限',
        'Inherits from global settings. Local permissions have higher priority. Learn more.': '当前会话默认继承全局权限。本地专属权限拥有更高 of 优先执行级别。了解更多。',
        'global settings': '全局设置',

        // 按钮与基础名词通用汉化
        'Save': '保存',
        'Cancel': '取消',
        'Reset': '重置',
        'Close': '关闭',
        'Done': '完成',
        'Refresh': '刷新',
        'Enabled': '已开启',
        'Disabled': '已关闭',
        'Status': '状态',
        'Always': '总是允许',
        'Never': '从不允许',
        'Host': '主机',
        'Port': '端口',

        // 新增：个性化定制 / 对话列表
        'Configure external tools via Model Context Protocol.': '通过模型上下文协议 (Model Context Protocol) 配置外部工具。',
        'MCP Tools': 'MCP 工具库',

        // 新增：意见反馈页面 (Provide Feedback)
        'Describe the bug you encountered...': '请具体描述您遇到的 Bug 细节...',
        'Steps to Reproduce': '重现步骤',
        'Please list the steps to reproduce the issue': '请在此列出重现该问题的具体步骤',
        'Attach a screenshot (optional)': '添加屏幕截图（可选）',
        'Attach Antigravity server logs': '附加 Antigravity 服务端日志',
        'Submit': '提交反馈',

        // 新增：网页浏览器 (Browser) 页面
        'Configure the browser subagent. It requires Google Chrome to be installed. The browser subagent can be invoked by typing /browser in the conversation input box.': '配置内置浏览器子 Agent 的工作参数。这需要本地安装有 Google Chrome。您可以在对话框中输入 /browser 直接调用该子 Agent。',
        'Browser Javascript Execution Policy': '浏览器 JavaScript 脚本执行策略',
        'Controls whether the agent can run custom JavaScript to automate complex browser actions.': '控制此浏览器 Agent 是否有权运行自定义 JS 脚本以执行复杂的网页自动化操作。',
        'Request Review': '请求审查',
        'Actuation Permissions': '动作触发与交互权限',
        'Browser Actuation Rules': '浏览器动作执行规则',
        'Configure allowed and denied URLs for browser actuation.': '配置此浏览器 Agent 在执行自动化交互动作时允许或拒绝访问的网页 URL 列表。',
        'Edit': '编辑配置',

        // 新增：顶部下拉菜单栏词条 (File, View, Window)
        'Create Project': '创建项目',
        'Command Palette': '命令面板',
        'Zoom In': '放大',
        'Zoom Out': '缩小',
        'Actual Size': '实际大小',
        'Toggle Full Screen': '切换全屏',
        'Minimize': '最小化',
        'Reload': '重新加载',
        'Force Reload': '强制重新加载',
        'Toggle Developer Tools': '切换开发者工具'
    };

    let currentLang = 'zh-CN';
    try {
        const docEl = document.documentElement || document.querySelector('html');
        if (docEl) {
            currentLang = (getComputedStyle(docEl).getPropertyValue('--glass-lang') || 'zh-CN').replace(/"/g, '').trim();
        }
    } catch (e) {
        // 极早期运行防崩溃兜底
    }

    function translateTextNode(node) {
        try {
            const docEl = document.documentElement || document.querySelector('html');
            if (docEl) {
                currentLang = (getComputedStyle(docEl).getPropertyValue('--glass-lang') || 'zh-CN').replace(/"/g, '').trim();
            }
        } catch (e) {}
        if (currentLang !== 'zh-CN') return;
        if (!node.nodeValue) return;
        const text = node.nodeValue.trim();
        
        // 动态规则匹配 (处理包含变动数值或邮箱的动态文本)
        if (text.startsWith('Rules (')) {
            node.nodeValue = text.replace('Rules (', '规则库 (');
            return;
        }
        if (text.includes('of the customization budget is available.')) {
            node.nodeValue = text.replace('of the customization budget is available.', '的个性化定制预算可用。');
            return;
        }
        if (text.startsWith('Show ') && text.endsWith(' breakdowns')) {
            const num = text.match(/\d+/);
            node.nodeValue = `显示 ${num ? num[0] : ''} 个明细`;
            return;
        }
        if (text.startsWith('Send feedback as ')) {
            node.nodeValue = text.replace('Send feedback as ', '以以下邮箱发送反馈：');
            return;
        }
        
        // 静态词典精确匹配
        if (translationDict[text]) {
            node.nodeValue = translationDict[text];
        }
    }

    function translateElement(element) {
        try {
            const docEl = document.documentElement || document.querySelector('html');
            if (docEl) {
                currentLang = (getComputedStyle(docEl).getPropertyValue('--glass-lang') || 'zh-CN').replace(/"/g, '').trim();
            }
        } catch (e) {}
        if (currentLang !== 'zh-CN') return;
        if (!element) return;
        
        if (element.placeholder && translationDict[element.placeholder]) {
            element.placeholder = translationDict[element.placeholder];
        }
        if (element.title && translationDict[element.title]) {
            element.title = translationDict[element.title];
        }
        const ariaLabel = element.getAttribute('aria-label');
        if (ariaLabel && translationDict[ariaLabel]) {
            element.setAttribute('aria-label', translationDict[ariaLabel]);
        }
        
        const walker = document.createTreeWalker(element, NodeFilter.SHOW_TEXT, null, false);
        let node;
        while (node = walker.nextNode()) {
            translateTextNode(node);
        }
    }

    // 动态注入设置项大卡片（结构与“对话设置”完全一致，使用 space-y-2 并列排版）
    // 动态注入设置项大卡片（结构与"对话设置"完全一致，使用 space-y-2 并列排版）
    function injectCustomSettings() {
        if (document.getElementById('antigravity-custom-settings-container')) return; // 防止重复注入
        
        const elements = Array.from(document.querySelectorAll('div, h1, h2, h3, h4, span, p'));
        const lightThemeEl = elements.find(el => {
            const text = el.textContent || '';
            return text === 'Light Theme' || text === '亮色主题' || text === 'Default Light' || text === '调色盘预设';
        });
        
        if (!lightThemeEl) return;
        
        let groupContainer = lightThemeEl;
        while (groupContainer && groupContainer.parentElement) {
            const className = groupContainer.className || '';
            if (typeof className === 'string' && className.includes('space-y-2')) {
                break;
            }
            groupContainer = groupContainer.parentElement;
        }
        
        if (!groupContainer || !groupContainer.parentElement) return;
        
        const settingsSection = document.createElement('div');
        settingsSection.id = 'antigravity-custom-settings-container';
        settingsSection.className = 'space-y-2';
        
        // 从当前网页已经加载并解析完毕的 CSS 样式表中，同步读取透明度、模糊度和语言配置
        const htmlStyle = getComputedStyle(document.documentElement);
        const rawOpacity = htmlStyle.getPropertyValue('--glass-opacity') || '0.5';
        const savedOpacity = Math.round(parseFloat(rawOpacity) * 100).toString();
        const savedBlur = (htmlStyle.getPropertyValue('--glass-blur') || '16px').replace('px', '').trim();
        const savedLang = (htmlStyle.getPropertyValue('--glass-lang') || 'zh-CN').replace(/"/g, '').trim();
        
        settingsSection.innerHTML = `
            <div class="flex flex-col gap-1">
                <div class="flex items-center justify-between">
                    <div class="text-sm font-medium">
                        ${savedLang === 'zh-CN' ? '主题个性化扩展' : 'Theme Personalization Extensions'}
                    </div>
                </div>
            </div>
            
            <div>
                <div class="bg-transparent rounded-xl border border-border overflow-hidden divide-y divide-border">
                    
                    <!-- 1. 语言切换 -->
                    <div class="py-2.5 px-3 w-full bg-transparent flex justify-between gap-4 items-center">
                        <div class="flex-1 flex flex-col gap-0.5">
                            <div class="flex items-center gap-1.5">
                                <span class="text-sm">${savedLang === 'zh-CN' ? '界面语言 / Language' : 'Interface Language'}</span>
                            </div>
                            <span class="text-xs text-muted-foreground whitespace-pre-wrap">${savedLang === 'zh-CN' ? '切换客户端的界面显示语言' : 'Toggle display language of the client'}</span>
                        </div>
                        <div class="shrink-0">
                            <select id="antigravity-prefs-lang-select" style="
                                background: rgba(25, 25, 35, 0.85); border: 1px solid rgba(255, 255, 255, 0.15);
                                border-radius: 6px; color: #fff; font-size: 12.5px; padding: 5px 10px; cursor: pointer;
                                outline: none;
                            ">
                                <option value="zh-CN" ${savedLang === 'zh-CN' ? 'selected' : ''}>简体中文</option>
                                <option value="en-US" ${savedLang === 'en-US' ? 'selected' : ''}>English</option>
                            </select>
                        </div>
                    </div>

                    <!-- 2. 背景图片选择 -->
                    <div class="py-2.5 px-3 w-full bg-transparent flex justify-between gap-4 items-center">
                        <div class="flex-1 flex flex-col gap-0.5">
                            <div class="flex items-center gap-1.5">
                                <span class="text-sm">${savedLang === 'zh-CN' ? '自定义背景壁纸' : 'Custom Wallpaper'}</span>
                            </div>
                            <span class="text-xs text-muted-foreground whitespace-pre-wrap">${savedLang === 'zh-CN' ? '选择本地图片文件作为您的客户端背景壁纸' : 'Select a local image file as background wallpaper'}</span>
                        </div>
                        <div class="shrink-0">
                            <button id="antigravity-prefs-select-img" style="
                                background: linear-gradient(135deg, #6d28d9 0%, #a855f7 100%);
                                border: none; border-radius: 6px; color: #fff; font-weight: 600; font-size: 12px;
                                padding: 6px 12px; cursor: pointer; transition: opacity 0.15s;
                            ">
                                ${savedLang === 'zh-CN' ? '选择本地图片' : 'Select Image'}
                            </button>
                        </div>
                    </div>
                    
                    <!-- 3. 毛玻璃透明度 -->
                    <div class="py-2.5 px-3 w-full bg-transparent flex justify-between gap-4 items-center">
                        <div class="flex-1 flex flex-col gap-0.5">
                            <div class="flex items-center gap-1.5">
                                <span class="text-sm">${savedLang === 'zh-CN' ? '毛玻璃半透明度' : 'Glass Transparency'}</span>
                            </div>
                            <span class="text-xs text-muted-foreground whitespace-pre-wrap">${savedLang === 'zh-CN' ? '拖动调节界面各个面板与侧边栏的透明比例' : 'Adjust transparency level of sidebars and panels'}</span>
                        </div>
                        <div class="shrink-0 flex items-center gap-3 w-[160px]">
                            <input type="range" id="antigravity-prefs-opacity-slider" min="0" max="100" value="${savedOpacity}" style="
                                flex: 1; accent-color: #a855f7; cursor: pointer;
                            ">
                            <span id="antigravity-prefs-opacity-value" style="font-size: 12.5px; font-weight: 600; color: #c084fc; min-width: 32px; text-align: right;">${savedOpacity}%</span>
                        </div>
                    </div>

                    <!-- 4. 毛玻璃模糊度 -->
                    <div class="py-2.5 px-3 w-full bg-transparent flex justify-between gap-4 items-center">
                        <div class="flex-1 flex flex-col gap-0.5">
                            <div class="flex items-center gap-1.5">
                                <span class="text-sm">${savedLang === 'zh-CN' ? '毛玻璃模糊度' : 'Glass Blur'}</span>
                            </div>
                            <span class="text-xs text-muted-foreground whitespace-pre-wrap">${savedLang === 'zh-CN' ? '拖动调节背景各个面板与侧边栏的模糊半径' : 'Adjust blur radius of sidebars and panels'}</span>
                        </div>
                        <div class="shrink-0 flex items-center gap-3 w-[160px]">
                            <input type="range" id="antigravity-prefs-blur-slider" min="0" max="40" value="${savedBlur}" style="
                                flex: 1; accent-color: #a855f7; cursor: pointer;
                            ">
                            <span id="antigravity-prefs-blur-value" style="font-size: 12.5px; font-weight: 600; color: #c084fc; min-width: 32px; text-align: right;">${savedBlur}px</span>
                        </div>
                    </div>
                    
                </div>
            </div>
        `;
        
        groupContainer.insertAdjacentElement('beforebegin', settingsSection);
        
        // 绑定事件：语言切换选择框
        const langSelect = document.getElementById('antigravity-prefs-lang-select');
        langSelect.addEventListener('change', (e) => {
            const selectedVal = e.target.value;
            const bridge = window.antigravitySkin || window.antigravityCustom;
            if (bridge && bridge.saveProperties) {
                bridge.saveProperties(savedOpacity, savedBlur, selectedVal).then(() => {
                    window.location.reload();
                }).catch(err => {});
            } else {
                localStorage.setItem('antigravity-language', selectedVal);
                window.location.reload();
            }
        });

        // 绑定事件：选择本地图片
        const selectBtn = document.getElementById('antigravity-prefs-select-img');
        if (selectBtn) {
            selectBtn.addEventListener('click', (e) => {
                e.preventDefault();
                e.stopPropagation();
                selectBtn.style.opacity = '0.7';
                const bridge = window.antigravitySkin || window.antigravityCustom;
                if (bridge && bridge.selectBgImage) {
                    bridge.selectBgImage().then(() => {
                        selectBtn.style.opacity = '1';
                    }).catch(err => {
                        selectBtn.style.opacity = '1';
                    });
                }
            });
        }

        // 绑定事件：透明度滑动条
        const slider = document.getElementById('antigravity-prefs-opacity-slider');
        const valSpan = document.getElementById('antigravity-prefs-opacity-value');
        slider.addEventListener('input', (e) => {
            const val = e.target.value;
            valSpan.textContent = `${val}%`;
            document.documentElement.style.setProperty('--glass-opacity', (parseFloat(val) / 100).toString());
        });
        slider.addEventListener('change', (e) => {
            const opacityVal = e.target.value;
            const blurVal = document.getElementById('antigravity-prefs-blur-slider') ? document.getElementById('antigravity-prefs-blur-slider').value : savedBlur;
            const bridge = window.antigravitySkin || window.antigravityCustom;
            if (bridge && bridge.saveProperties) {
                bridge.saveProperties(opacityVal, blurVal, savedLang).catch(err => {});
            }
        });

        // 绑定事件：模糊度滑动条
        const blurSlider = document.getElementById('antigravity-prefs-blur-slider');
        const blurValSpan = document.getElementById('antigravity-prefs-blur-value');
        blurSlider.addEventListener('input', (e) => {
            const val = e.target.value;
            blurValSpan.textContent = `${val}px`;
            document.documentElement.style.setProperty('--glass-blur', `${val}px`);
        });
        blurSlider.addEventListener('change', (e) => {
            const blurVal = e.target.value;
            const opacityVal = document.getElementById('antigravity-prefs-opacity-slider') ? document.getElementById('antigravity-prefs-opacity-slider').value : savedOpacity;
            const bridge = window.antigravitySkin || window.antigravityCustom;
            if (bridge && bridge.saveProperties) {
                bridge.saveProperties(opacityVal, blurVal, savedLang).catch(err => {});
            }
        });
    }

    // 轮询就绪器
    function init() {
        const target = document.body || document.documentElement;
        if (!target) {
            setTimeout(init, 10);
            return;
        }

        // 初始化汉化
        translateElement(target);

        // 监听 DOM 树变化
        const observer = new MutationObserver((mutations) => {
            for (const mutation of mutations) {
                if (mutation.type === 'childList') {
                    for (const node of mutation.addedNodes) {
                        if (node.nodeType === Node.ELEMENT_NODE) {
                            translateElement(node);
                        } else if (node.nodeType === Node.TEXT_NODE) {
                            translateTextNode(node);
                        }
                    }
                } else if (mutation.type === 'attributes') {
                    translateElement(mutation.target);
                } else if (mutation.type === 'characterData') {
                    // 当 React 重新渲染把文本改写回英文时，立刻进行汉化！
                    translateTextNode(mutation.target);
                }
            }



            // 实时卡片注入
            injectCustomSettings();
        });

        observer.observe(target, {
            childList: true,
            subtree: true,
            attributes: true,
            attributeFilter: ['style', 'class'],
            characterData: true
        });
        console.log('Antigravity Chinese Translation & Settings Injector V14 Activated!');
    }

    // 启动初始引擎
    init();
})();
