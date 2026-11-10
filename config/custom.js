/* ==========================================================================
   Antigravity Custom JavaScript Extensions (Translation & UI Settings Injector)
   ========================================================================== */

(function() {


    


    // 简体中文语言包 (完整汉化字典：覆盖全界面所有面板与子项)
                const translationDict = {
        "Settings": "设置",
        "General": "常规",
        "App": "应用",
        "Application": "应用程序",
        "Appearance": "外观",
        "Shortcuts": "快捷键说明",
        "Notifications": "通知",
        "Models": "模型",
        "Customizations": "定制",
        "Browser": "浏览器",
        "Developer": "开发者",
        "Running": "运行中",
        "Account": "账户",
        "Provide Feedback": "提供产品反馈",
        "Jetski Chat": "Jetski 聊天",
        "Regroup Google3 Chats": "Google3 会话重组",
        "Back": "返回",
        "Close": "关闭",
        "Done": "完成",
        "Cancel": "取消",
        "Save": "保存",
        "Reset": "重置",
        "Refresh": "刷新",
        "Manage": "管理",
        "Delete": "删除",
        "Edit": "编辑",
        "Add": "添加",
        "Clear": "清除",
        "Clear search": "清空搜索",
        "Clear Search": "清空搜索",
        "Search": "搜索",
        "Filter": "筛选",
        "Learn more": "了解更多",
        "Open": "打开",
        "Copy": "复制",
        "Copied": "已复制",
        "Disabled": "已禁用",
        "Enabled": "已启用",
        "Error": "错误",
        "Warning": "警告",
        "Ready": "就绪",
        "Success": "成功",
        "Pending": "处理中",
        "Submitting...": "正在提交...",
        "Submit": "提交反馈",
        "Deleting...": "正在删除...",
        "Downloading...": "正在下载...",
        "Download": "下载",
        "Refreshing...": "正在刷新...",
        "Signing Out...": "正在退出登录...",
        "Sign In": "登录",
        "Sign Out": "退出登录",
        "Upgrade": "升级套餐",
        "Version": "版本",
        "Email": "邮箱",
        "Terms of Service": "服务条款",
        "Privacy Policy": "隐私权政策",
        "Allow": "允许",
        "Ask": "询问",
        "Deny": "拒绝",
        "Remove": "移除",
        "Change…": "更改…",
        "Dismiss error": "忽略错误",
        "Paste auth code": "粘贴授权码",
        "Light Theme": "亮色主题",
        "Dark Theme": "暗色主题",
        "Theme": "主题模式",
        "Dark": "深色",
        "Light": "浅色",
        "System": "跟随系统",
        "Select light, dark, or inherit system settings.": "选择浅色、深色，或继承系统设置。",
        "Contrast": "对比度",
        "Strong": "强对比度",
        "Font": "界面字体",
        "Preset": "预设颜色",
        "Background": "背景",
        "Foreground": "前景文字",
        "Accent": "强调色",
        "Default Light": "默认亮色",
        "Default Dark": "默认暗色",
        "Reset to preset": "重置回预设",
        "Low contrast ratio": "对比度偏低警告",
        "Text may be hard to read.": "文字可能难以看清，建议调整对比度。",
        "Customizing UI Themes": "自定义界面主题",
        "Configure the agent's visual theme and display preferences.": "配置助手的界面视觉主题与显示偏好。",
        "Chat Settings": "对话设置",
        "Verbose agent chat": "详尽 Agent 对话",
        "Display and preserve intermediate thinking steps": "在对话流中展示并保留中间思考过程",
        "Verbose": "详尽展示",
        "Default": "默认展示",
        "Conversation Steps": "会话思考步骤",
        "Choose how much detail is shown during a conversation.": "选择在对话过程中展示的推理步骤丰富度。",
        "Conversation Width": "会话内容宽度",
        "Configure the maximum width of the conversation panel.": "配置会话消息面板的最大显示宽度。",
        "Narrow": "窄屏",
        "Wide": "宽屏",
        "Fill": "填满窗口",
        "Terminal Placement": "终端停靠位置",
        "Choose where terminal sessions appear.": "选择终端会话窗口的停靠位置。",
        "Bottom Panel": "底部面板",
        "Side Panel": "侧边面板",
        "Markdown Artifact Width": "Markdown 产物宽度",
        "Configure the default width of markdown artifacts.": "配置 Markdown 产物卡片的默认显示宽度。",
        "Context and Quota Indicator": "上下文与额度指示器",
        "Show how full the context window is next to the send button. Click it for a breakdown and to see your model quota.": "在发送按钮旁显示上下文窗口的占用程度。点击可查看明细及模型配额。",
        "Custom Context Menus": "自定义右键菜单",
        "Replace the default browser right-click menu with quick actions.": "使用快捷动作菜单替换系统默认的浏览器右键菜单。",
        "Screen Reader Mode": "屏幕朗读器模式",
        "Optimize the interface and terminal output for screen readers.": "为屏幕朗读无障碍辅助软件优化界面与终端文本输出。",
        "Chat": "对话",
        "Chat Layout": "对话布局",
        "Terminal": "终端",
        "Accessibility": "无障碍",
        "General Settings": "常规设置",
        "Configure agent execution, queued message delivery, and permissions.": "配置 Agent 执行规则、排队消息发送时机与安全权限。",
        "Configure the agent's general settings.": "配置助手的全局常规设置。",
        "Execution": "执行规则",
        "Chat Input": "对话输入",
        "Interface Layout": "界面布局",
        "Queued Messages": "排队消息发送时机",
        "Configure when follow-up messages are sent.": "配置后续跟进消息的发送时机。",
        "Send Immediately": "立即发送（打断当前轮次）",
        "Queue": "排队等待",
        "Interrupt the agent and send immediately.": "打断 Agent 当前执行并立即发送新消息。",
        "Queue until after the current turn.": "在当前对话轮次全部完成后再自动发送。",
        "Enter to Send": "按 Enter 键直接发送",
        "Send messages with the keyboard's Enter key instead of starting a new line.": "使用键盘的 Enter 键发送消息，换行请使用 Shift+Enter。",
        "Review Policy": "产物审查策略 (Review Policy)",
        "Specifies the agent's behavior when asking for review on artifacts, which are documents it creates to enable a richer conversation experience.": "指定 Agent 在产物（用于提供丰富会话体验的文件）需要审查时的交互行为。",
        "Always Proceed": "始终自动放行",
        "Always Ask": "始终询问确认",
        "Request Review": "请求审查",
        "The agent never asks for review. This maximizes the autonomy of the agent, but also has the highest risk of the agent operating over unsafe or injected artifact content.": "Agent 永不请求审查。这能最大化自主能力，但在操作潜在不安全或被注入的内容时风险最高。",
        "The agent always asks for review.": "Agent 在操作产物前始终暂停并请求人工审查。",
        "Terminal Command Auto Execution": "终端命令自动执行策略",
        "Controls whether terminal commands require your approval before running.\\n\\nNote: A change to this setting will only apply to new messages sent to the agent. In-progress responses will use the previous setting value.": "控制终端命令在运行前是否需要您的批准。\\n\\n注意：此项更改仅对后续发送给 Agent 的新消息生效，当前正在生成的回复将沿用旧设置。",
        "Controls whether terminal commands require your approval before running. Note: A change to this setting will only apply to new messages sent to the agent. In-progress responses will use the previous setting value.": "控制终端命令在运行前是否需要您的批准。注意：此项更改仅对后续发送给 Agent 的新消息生效，当前正在生成的回复将沿用旧设置。",
        "Proceed in Sandbox": "沙箱内自动执行",
        "Auto": "智能自动判断",
        "The agent never asks for confirmation before executing terminal commands (except those in the Deny list). This provides the agent with the maximum ability to operate over long periods without intervention, but also has the highest risk of the agent executing an unsafe terminal command.": "Agent 在执行命令前从不询问确认（拒绝黑名单除外）。这使助手拥有最强的连续自主运行能力，但也存在执行不安全命令的风险。",
        "Terminal commands automatically proceed inside the sandbox. A command that needs to leave the sandbox proceeds only if an agent judges it reversible, and otherwise requests review.": "终端命令在沙箱内自动放行；需要离开沙箱的命令仅在判定为可逆时自动放行，否则请求审查。",
        "The agent always asks for confirmation before executing terminal commands (except those in the Allow list).": "Agent 在执行终端命令前始终请求确认（允许白名单除外）。",
        "Terminal command automatically proceeds if the command runs inside the sandbox. Otherwise, it requests review.": "命令若在沙箱内运行则自动放行，否则请求人工审查。",
        "Enable Terminal Sandbox": "启用终端安全沙箱",
        "Run terminal commands with sandbox restrictions.": "在沙箱安全限制环境中运行终端命令。",
        "Sandbox Allow Network": "允许沙箱访问网络",
        "Allow sandboxed commands to make network requests.": "允许沙箱内的命令行工具发起网络请求。",
        "Agent Non-Workspace File Access": "Agent 访问工作区外部文件",
        "Allow the agent to automatically view and edit files outside the current workspace. Use with caution: this gives the agent access to additional potentially-relevant information, but also allows the agent to access credential files, secrets, and other files outside of the workspace that could be targeted in prompt injection attacks or other exploits by malicious actors.": "允许 Agent 自动查看和编辑当前工作区外的文件。请谨慎开启：这赋予了助手查看更多相关文件的能力，但同时也允许其接触到工作区外的敏感密钥或私密文件。",
        "Command Setup Script": "命令预置初始化脚本",
        "A shell setup script run before every command the agent executes.": "在 Agent 执行每条命令之前自动运行的 Shell 初始化脚本。",
        "example:\\nsource ~/.jetski_shell_setup": "示例：\\nsource ~/.jetski_shell_setup",
        "Which workspace the New Conversation button and keyboard shortcut start you in.": "新建会话按钮及快捷键默认打开的目标工作区。",
        "New Conversation Button": "新建会话按钮目标",
        "Workspaces": "工作区",
        "Labs": "实验性功能 (Labs)",
        "Try out early-stage features before they ship. These may be changed or removed at any time. These features are experimental, and we make no guarantees about performance or functionality.": "在正式发布前试用早期实验性特性。这些功能可能会随时调整或移除，属测试性质，不作性能或稳定性保证。",
        "Configure application-level settings.": "配置桌面应用程序级设置。",
        "Updater": "软件更新",
        "Prevent Sleep": "阻止系统休眠",
        "Prevent the computer from sleeping while the app is running.": "在此应用程序运行期间阻止计算机自动进入睡眠模式。",
        "Keep In Menu Bar": "在托盘/菜单栏常驻运行",
        "Run in background": "后台静默运行",
        "Keep the app accessible from the menu bar and running in the background when all windows are closed.": "当所有主窗口关闭后，依然保持客户端在菜单栏/系统托盘中后台常驻运行。",
        "Automatic Check for Updates": "自动检查更新",
        "Automatically prompt you to restart the app when a new update is available. When disabled, you can check for updates manually from the app menu.": "当发现新版本时自动提示重启应用进行更新。关闭后可在应用菜单中手动检查更新。",
        "Update Available": "发现可用更新",
        "Check for Updates...": "检查客户端更新...",
        "Advanced Settings": "高级设置",
        "Manage your notification preferences.": "管理您的消息通知与操作提示音偏好。",
        "Enable Notifications for Agent": "启用 Agent 桌面系统通知",
        "Show system notifications when your action is needed or the agent finishes.": "当需要您介入确认或 Agent 执行完成时弹出系统通知。",
        "Enable Sounds for Agent": "启用 Agent 操作提示音",
        "Play a sound when your action is needed or the agent finishes.": "当需要您介入确认或 Agent 执行完成时播放提示音效。",
        "Chime volume": "提示声音量",
        "Set the volume of agent sounds.": "调节 Agent 状态与操作提示音频的播放音量。",
        "Sound": "提示声音",
        "To modify notification settings, open your operating system's system preferences.": "若要调整桌面通知权限，请打开您操作系统的系统偏好设置。",
        "Open System Preferences": "打开系统偏好设置",
        "Configure built-in browser, link opening, and browser subagent preferences.": "配置内置浏览器、外链打开方式与浏览器子代理偏好。",
        "Open Links In": "外部链接打开方式",
        "Choose where links open by default when clicked.": "配置点击会话中的网页链接时的默认打开位置。",
        "Built-in Browser": "内置浏览器",
        "New Tab": "新建标签页",
        "External Browser": "系统默认外部浏览器",
        "Enable Browser Tools": "启用浏览器代理工具",
        "Let the agent use browser tools to open URLs, read web pages, and interact with browser content. This gives the agent access to important (and often critical) knowledge and methods of validation, but any browser integration does increase exposure to external malicious parties for security exploits.": "允许 Agent 使用浏览器工具打开 URL、阅读网页并与页面交互。这赋予了助手获取外部信息与自动化验证的能力，但开启外部网络访问也会带来潜在的安全暴露风险。",
        "Browser Javascript Execution Policy": "浏览器脚本执行安全策略",
        "Controls whether the agent can run custom JavaScript to automate complex browser actions.": "控制 Agent 是否可在网页上下文中执行自定义 JavaScript 以自动化复杂交互。",
        "Prompt for approval before running browser scripts.": "在执行浏览器自定义脚本前先弹窗请求人工审批。",
        "Allow full browser script execution without prompting.": "允许无阻碍执行所有网页自动化脚本，无需询问。",
        "Block all browser JavaScript execution.": "彻底阻止并禁用所有浏览器 JavaScript 脚本执行。",
        "Browsing History": "浏览历史记录",
        "Clear visited URLs and autocomplete suggestions from the built-in browser.": "清除内置浏览器中已访问过的网址记录与地址栏自动补全建议。",
        "Clear visited URLs and autocomplete suggestions from side panel preview.": "清除侧边栏预览面板中记录的访问历史与自动补全建议。",
        "Browser Actuation Permissions": "浏览器交互操作授权",
        "Browser Actuation Rules": "网页交互白名单规则",
        "Allow/deny agent browser actuation access to specific URLs.": "允许或拒绝 Agent 在指定域名与网址上进行网页自动化交互。",
        "Allow/deny agent browser file downloads from specific sites.": "允许或拒绝 Agent 从特定网站自动下载文件。",
        "Allowed Domains": "允许访问的域名白名单",
        "Organization Allowed Domains (Read-Only)": "组织允许访问的域名（只读）",
        "These allowed domain rules are set by your organization's administrator and cannot be removed.": "这些域名规则由您的组织管理员配置，无法在此删除。",
        "Browser Subagent": "浏览器子代理 (/browser)",
        "Configure allowed and denied URLs for the browser subagent (invoked with /browser). Requires": "配置浏览器子代理（使用 /browser 唤起）允许和禁止访问的 URL 规则。需要",
        "Configure allowed and denied URLs for the browser subagent. It runs in the built-in browser, so no separate browser install is needed.": "配置浏览器子代理允许和禁止访问的 URL。该子代理在内置浏览器中运行，无需额外安装外部浏览器。",
        "The browser subagent has been disabled by your administrator. Contact your administrator to enable browser use.": "您的系统管理员已禁用浏览器子代理。请联系管理员开启权限。",
        "Download Location": "下载保存目录",
        "Folder where files downloaded in the built-in browser are saved.": "内置浏览器下载文件的默认本地保存目录。",
        "Download files": "下载文件",
        "Execute URLs": "执行/打开网址",
        "Enter target...": "输入目标网址或域名...",
        "e.g., example.com": "例如：example.com",
        "e.g., https://example.com": "例如：https://example.com",
        "Side Panel Preview": "侧边栏预览",
        "Google Chrome": "Google Chrome 浏览器",
        "Manage your model quota and credits.": "管理您的 AI 模型调用配额、剩余点数与套餐。",
        "Model Quota": "模型配额",
        "Model Credits": "AI 点数额度",
        "Your Plan": "当前方案套餐",
        "Your Plan:": "当前方案套餐：",
        "Refresh quota and credits data": "刷新额度与点数数据",
        "Enable AI Credit Overages": "允许超额使用 AI 点数",
        "Get More AI Credits": "获取更多 AI 点数",
        "See Activity": "查看使用明细与活动日志",
        "No quota information available.": "暂无可用额度信息。",
        "Insufficient AI Credits": "AI 点数余额不足",
        "Model quota reached": "已达到模型调用配额上限",
        "New models have been enabled for you!": "已为您解锁启用全新 AI 模型！",
        "Select Model to Send Message": "选择发送消息所使用的模型",
        "For Antigravity Business consumption options, see": "有关 Antigravity 商业版消耗与计费选项，请参阅",
        "Available AI Credits:": "可用 AI 点数：",
        "Configure default behaviors, skills, and MCP servers.": "配置助手的默认行为、技能 Skills 以及集成的 MCP 服务。",
        "Default Customizations": "默认定制项",
        "Customize Global Skills": "全局技能扩展 (Skills)",
        "Custom Agents": "自定义子代理 (Custom Agents)",
        "MCP Servers": "模型上下文协议服务 (MCP)",
        "Include Jetski Default Customizations": "加载系统预设定制包",
        "Include default customizations, such as default skills.": "包含系统内置的默认技能库与预设功能组件。",
        "Build With Google Plugins": "官方插件 (Build With Google)",
        "Browse and enable plugins from the Build With Google catalog.": "浏览并安装来自 Build With Google 官方目录的认证插件。",
        "Configure hooks that run on agent lifecycle events.": "配置在 Agent 任务生命周期各关键阶段自动执行的钩子脚本 (Hooks)。",
        "Manage Hooks": "管理生命周期钩子",
        "Skills & Rules": "技能与规则库",
        "Installed MCP Servers": "已安装的 MCP 服务",
        "Add MCP": "添加 MCP 服务",
        "Add MCP Server": "添加 MCP 服务",
        "Add MCP Servers": "添加 MCP 服务",
        "Delete MCP Server": "删除 MCP 服务",
        "No MCP Servers": "暂无已安装的 MCP 服务",
        "Connecting to language server...": "正在连接语言服务核心...",
        "Explore the plugin marketplace": "探索插件市场目录",
        "Loading plugins...": "正在加载插件列表...",
        "No Plugins Available": "暂无可用的插件",
        "No description available.": "暂无描述信息。",
        "Click to enable tool": "点击启用此工具",
        "Click to disable tool": "点击禁用此工具",
        "Delete server": "删除此服务",
        "Token Usage": "Token 使用统计",
        "Rules": "规则库",
        "Show breakdown": "展示使用明细",
        "Hide breakdown": "隐藏使用明细",
        "Show tools": "展示工具列表",
        "Hide tools": "隐藏工具列表",
        "demoted": "已降级为指针",
        "excluded": "已排除",
        "tools": "个工具",
        "exceeded the customization budget and was excluded from context.": "超出了定制项 Token 预算，已从上下文中排除。",
        "exceeded the rules budget and was demoted from full inline content to a file-path pointer.": "超出了规则 Token 预算，已从完整内联内容降级为文件路径指针。",
        "Could not determine MCP config file path": "无法确定 MCP 配置文件路径",
        "Plugins are packaged collections of skills and MCPs to help the Agent in": "插件是技能和 MCP 的打包合集，用于增强 Agent 在特定领域的能力：",
        "work with Google developer products. You can always change your choices in Settings.": "与 Google 开发者产品协同工作。您可以随时在“设置”中修改此项偏好。",
        "CitC Workspace Type": "CitC 工作区类型",
        "Keyboard shortcuts for quick navigation and control.": "查看和搜索用于快速导航与控制客户端的快捷按键映射表。",
        "Search shortcuts...": "搜索快捷键...",
        "Search shortcuts": "搜索快捷键",
        "Reset All to Defaults": "全部重置为系统默认",
        "Reset all shortcuts to defaults": "将全部快捷键绑定还原为系统预设",
        "Reset to Default": "重置为默认",
        "Edit Shortcut": "修改快捷键",
        "Add Shortcut": "添加快捷键",
        "Remove Shortcut": "删除快捷键",
        "Press keys...": "请按下您想要绑定的按键组合...",
        "Stop Editing": "退出按键编辑",
        "Cancel recording": "取消按键录制",
        "No keyboard shortcuts found matching your filter.": "未检索到符合条件的快捷键。",
        "Zoom Interface:": "界面缩放：",
        "Preference Menu:": "首选项菜单：",
        "Layout Controls": "界面与布局",
        "Add to Chat/Quote": "添加到对话/引用",
        "Open Conversation in New Tab": "在新标签页中打开会话",
        "Open File Search": "打开文件搜索",
        "Middle Click": "鼠标中键点击",
        "This shortcut is reserved by browser tabs and may not trigger in Web mode. It works in the Desktop Hub or installed PWA.": "此快捷键已被浏览器标签页占用，在网页模式下可能无法触发；在桌面客户端中可正常使用。",
        "Manage your plan, credentials, and general preferences.": "管理您的订阅套餐、登录凭证与常规安全选项。",
        "Manage License": "管理软件授权凭证",
        "License Required": "需要激活许可证",
        "Project Required": "需要选择项目",
        "Select Project": "选择项目",
        "Project ID:": "项目 ID：",
        "A license or project selection is required to use Antigravity.": "使用 Antigravity 前必须绑定有效许可证或选择已授权项目。",
        "A Google Cloud project is required to use Antigravity.": "使用 Antigravity 需要关联 Google Cloud 项目。",
        "Authenticated via Enterprise Gateway": "已通过企业网关完成鉴权认证",
        "Managed by Enterprise Gateway": "受企业网关集中管控",
        "Enterprise Gateway": "企业服务网关",
        "Google One Referral": "Google One 推荐计划",
        "Invite a Friend": "邀请好友体验",
        "Share your referral link with friends": "将您的推荐链接分享给好友",
        "Marketing Emails": "接收产品动态与营销邮件推荐",
        "Not Signed In": "未登录账户",
        "App version": "客户端版本号",
        "By using this app, you agree to its": "使用本应用程序即表示您知晓并同意其",
        "Notification Settings": "通知首选项",
        "Telemetry": "遥测与匿名数据共享",
        "Enable Telemetry": "启用数据遥测",
        "Share anonymous usage statistics to help improve the application.": "分享匿名使用统计数据以帮助改进本应用程序。",
        "When toggled on, Antigravity collects usage data to help Google enhance performance and features.": "开启后，Antigravity 将收集匿名使用数据以帮助 Google 提升运行性能与功能体验。",
        "Enable Remote Control": "启用远程控制",
        "Manage your conversations from the companion website.": "从远程配套网页管理并同步您的会话与任务。",
        "Nickname": "客户端别名",
        "A nickname for identifying this application in the companion website. Changing this will restart the connection.": "用于在远程配套网站中标识此客户端的名称。修改此名称将重启远程连接。",
        "You are logged in using Application Default Credentials (ADC). To log out, undo any changes to ~/.gemini/config/config.json (or unset AGY_ADC_AUTH if launched from terminal) and restart the application.": "您当前使用应用程序默认凭据 (ADC) 登录。若要退出登录，请撤销对 ~/.gemini/config/config.json 的更改（或取消终端环境变量 AGY_ADC_AUTH）并重启应用程序。",
        "You are logged in using environment credentials and cannot sign out from the application.": "您当前通过系统环境变量凭据登录，无法直接在应用内退出登录。",
        "You cannot sign out from Remote Control. Please sign out on your local application.": "无法在远程控制端退出登录，请在本地客户端执行退出。",
        "Scheduled Tasks": "计划任务",
        "Search tasks...": "搜索正在运行的任务...",
        "Search automations...": "搜索自动化工作流...",
        "No active tasks": "当前没有正在执行的任务",
        "Automations": "自动化工作流",
        "Developer-only tools. These settings do not affect other users.": "面向开发者与内部调试人员的高级工具。这些选项不会影响正常对话流程。",
        "Console Telemetry": "控制台内部遥测数据",
        "Logs each telemetry event to the browser's DevTools console.": "将每一条遥测事件记录在内置 DevTools 开发者控制台中。",
        "Custom flag to turn on": "手动开启实验性功能特性 Flag",
        "Best of N": "多候选生成与竞速 (Best of N)",
        "Use full Git clones for Best of N": "在 Best of N 方案中采用完整 Git 克隆",
        "Use full VCS clones for Best of N": "在 Best of N 方案中采用完整 VCS 克隆",
        "Give each Best of N fork a full clone of your workspace, including its local commit history. Choosing a winner then gives your workspace that fork's state, so the commits it made are kept. Forks take longer to create than the default CitC clone.": "为每个 Best of N 分支克隆完整的工作区（包含本地提交历史）。选定胜出分支后工作区将保留其提交。相比默认快照克隆，分支创建耗时会更长。",
        "Give each Best of N fork its own clone of your Git repository instead of a copy-on-write overlay. Each fork is then a real repository, so commits it makes are kept when you choose it as the winner. Forks take longer to create, and the wait grows with the size of your repository.": "为每个 Best of N 分支创建独立的 Git 仓库克隆而非写时复制层。每个分支都是真实仓库，选定胜出者后将保留其所有提交。克隆耗时随仓库大小递增。",
        "Default Workspace VCS": "新建工作区默认版本控制系统",
        "VCS used when creating a new workspace, including workspaces generated based off your initial prompt.": "从您的初始提示词创建新工作区时默认采用的版本管理工具。",
        "Default Cog Repository": "默认 Cog 代码仓库路径",
        "Git-on-Borg repository used when creating a new Cog workspace from your initial prompt (e.g., chromium/src or android/platform/superproject).": "根据初始提示词创建新 Cog 工作区时使用的 Git-on-Borg 仓库（例如 chromium/src 或 android/platform/superproject）。",
        "Default Cog Branch / Ref": "默认 Cog 分支或引用分支",
        "Optional branch or ref used when creating a new Cog workspace (defaults to main if unset).": "创建新 Cog 工作区时使用的可选分支或引用（未设置时默认为 main）。",
        "Sync JJ Worktrees to Head": "启动会话时同步 JJ 工作树至最新 HEAD",
        "Sync newly created JJ worktrees to head when starting a conversation.": "在开始对话时，将新创建的 JJ 工作树自动同步至最新 HEAD。",
        "e.g., chromium/src": "例如：chromium/src",
        "e.g., main or refs/heads/main": "例如：main 或 refs/heads/main",
        "Feedback Type": "反馈问题类型",
        "Bug Report": "程序缺陷报告 (Bug)",
        "Feature Request": "新功能与体验建议",
        "Auth and Billing": "登录认证与计费问题",
        "Legal Help": "法务与合规咨询",
        "Remote Control Issue": "远程控制故障",
        "Description": "详细描述",
        "Describe the bug you encountered...": "请在此详细描述您遇到的问题现象...",
        "Describe the feature you would like to see...": "请在此详细描述您希望实现的新特性或功能建议...",
        "Describe your auth or billing issue...": "请在此详细描述您的登录或账单计费疑问...",
        "Steps to Reproduce": "复现该问题的操作步骤",
        "Steps to reproduce the issue": "复现该问题的详细步骤",
        "Please list the steps to reproduce the issue": "请尽量详细列出重现该问题所需的具体步骤",
        "Please provide a more detailed description (at least 10 characters).": "请提供更详细的描述（至少 10 个字符）。",
        "Please provide more detailed steps to reproduce (at least 5 characters).": "请提供更详细的复现步骤（至少 5 个字符）。",
        "Expected behavior": "预期正常行为表现",
        "Actual behavior": "实际发生错误表现",
        "Attach Antigravity server logs": "附带 Antigravity 诊断日志",
        "Attach a screenshot (optional)": "上传屏幕截图（可选）",
        "Screenshot must be under 10 MB": "截图附件大小须在 10MB 以内",
        "Attaching logs requires an email address": "上传服务端日志必须填写有效邮箱",
        "Send feedback as": "以此邮箱发送反馈：",
        "Did restarting the desktop app help?": "重启桌面客户端是否能缓解该问题？",
        "Thank you! Your feedback has been submitted successfully.": "感谢您！您的反馈已经成功提交给产品团队。",
        "Join the Google Chat space": "加入官方 Google Chat 沟通群组",
        "Ask questions, report issues, and discuss features": "在线提问、报告缺陷并参与产品功能讨论",
        "We recommend attaching logs. Attaching logs will help the Antigravity team act on and prioritize your feedback.": "建议附带诊断日志。日志将帮助 Antigravity 团队更快速地定位并优先处理您的反馈。",
        "to ask for content changes for legal reasons.": "因法务原因申请内容调整或移除。",
        "An error occurred while submitting your feedback. Please try again.": "提交反馈时发生错误，请重试。",
        "Use this form if you cannot connect to Remote Control. If your instance is already connected and you are experiencing issues in the browser, report directly from the Remote Control web page so that relevant logs are included. Some helpful information includes:": "若您无法连接至远程控制，请使用此表单。如果您的实例已连接但在浏览器中遇到问题，建议直接在远程控制网页中反馈，以便自动附带相关日志。有帮助的信息包括：",
        "Whether it never connects or is intermittent/flaky": "是一直无法连接，还是偶发断连/不稳定",
        "What is missing in your workflow": "在您的日常工作流中缺失了什么",
        "What you would like to see to address this gap in your workflow": "您希望通过什么方案来弥补工作流中的这一缺口",
        "What functionality you expect your account tier to have available that is missing": "您当前账户套餐预期包含但实际缺失了哪些功能",
        "What quota or feature is being incorrectly limited": "有哪些配额或特性被错误限制",
        "New Conversation": "新建会话",
        "Conversation History": "历史对话",
        "Projects": "项目列表",
        "File": "文件",
        "View": "视图",
        "Window": "窗口",
        "Toggle Sidebar": "收起/展开侧边栏",
        "Go Back": "返回上一页",
        "Go Forward": "前进下一页",
        "Show all": "展开全部",
        "Conversations": "会话列表",
        "Not in Project": "未加入项目",
        "Create Project": "创建新项目",
        "Open Workspace": "打开工作区",
        "Open Workspace...": "打开工作区...",
        "Command Palette": "命令面板",
        "Command Palette...": "命令面板...",
        "Zoom In": "放大界面",
        "Zoom Out": "缩小界面",
        "Actual Size": "实际缩放比例 (100%)",
        "Reset zoom (0)": "重置缩放比例 (100%)",
        "Toggle Full Screen": "切换全屏模式",
        "Minimize": "最小化窗口",
        "Reload": "重新加载页面",
        "Force Reload": "强制刷新页面",
        "Toggle Developer Tools": "切换开发者调试工具",
        "Font Size": "界面字体大小",
        "Font Family": "界面字体族",
        "Zoom Level": "默认缩放比例",
        "Editor settings": "编辑器配置",
        "Custom Background Wallpaper:": "自定义背景壁纸：",
        "Select Local Image": "选择本地图片",
        "Configure global allowed and denied resource permissions.": "在此配置全局允许和拒绝访问的系统资源与操作权限。",
        "Project-Specific Settings": "项目特定权限设置",
        "Modify scoped permissions, folders, and agent settings like Sandbox and Terminal Command Execution.": "修改特定项目的授权范围、目录访问权限，以及沙箱和终端命令执行等安全设置。",
        "Go To Projects": "前往项目列表配置",
        "File Permissions": "文件操作权限",
        "File Access Rules": "文件访问授权规则",
        "Configure allowed and denied paths for file reads and writes.": "在此配置文件读取和写入时允许或拒绝访问的本地目录路径。",
        "Network Permissions": "网络通信访问权限",
        "Network Access Rules": "网络访问授权规则",
        "Configure allowed and denied URLs for reading.": "在此配置允许或拒绝助手读取和请求的外部网址 (URL) 白名单。",
        "Terminal & Tooling Permissions": "终端命令行与工具权限",
        "Terminal Commands": "终端指令白名单",
        "Configure allowed terminal commands.": "在此配置允许在终端中自动运行的系统命令行规则。",
        "Commands Outside Sandbox": "非沙箱环境指令",
        "Configure allowed commands outside the sandbox.": "在此配置允许脱离沙箱安全限制、在系统上原生执行的命令行规则。",
        "Select the workspace type that will be used for new conversations started with the New Workspace option.": "选择使用“新建工作区”选项启动新会话时所采用的默认工作区类型。",
        "Global Permissions": "全局权限",
        "Permission Preset": "权限预设",
        "Controls the actions the agent can take.": "控制助手可以执行的操作权限。",
        "This Computer": "此计算机",
        "Security Preset": "安全预设",
        "Permission Settings": "权限设置",
        "Permissions": "权限与安全",
        "Inherit Global": "继承全局权限",
        "Inherits your Global Permissions when working in these conversations.": "在此类会话中继承您的全局权限设置。",
        "Inherits your Global Permissions when working in this project.": "在此项目中继承您的全局权限设置。",
        "Manually customize individual settings.": "手动自定义各项权限设置。",
        "Custom": "自定义",
        "Tool Permissions": "工具与终端权限",
        "Modify permissions for file, terminal, and MCP tools.": "修改本地文件、终端命令行与 MCP 工具权限。",
        "Modify permissions for file and terminal tools.": "修改本地文件与终端命令行权限。",
        "Every command requires approval.": "每条命令均需人工批准确认。",
        "Ask before sensitive operations.": "在执行敏感操作前请求确认。",
        "Automatically decide if commands run.": "由 AI 智能自动决定命令是否执行。",
        "Run all commands without restrictions.": "无限制自动执行所有命令。",
        "Turbo": "极速模式 (Turbo)",
        "Require Review": "请求人工审查",
        "Also includes": "同时包含",
        "Modified in": "修改于",
        "Agent Behavior": "Agent 行为策略",
        "Plan Review Policy": "规划审查策略 (Plan Review Policy)",
        "Artifact Review Policy": "产物审查策略 (Artifact Review Policy)",
        "Whether the agent asks you to review its documents.": "配置助手在生成文档或规划方案时是否请求人工审查。",
        "Type / and select plan to have the agent generate a plan.": "在对话框输入 / 并选择 plan 即可让助手生成执行方案。",
        "to have the agent generate a plan.": "让助手生成执行规划方案。",
        "and select": "并选择",
        "Type": "输入",
        "Execute plan": "执行规划方案",
        "Allow/deny agent command execution outside the sandbox.": "允许或拒绝助手在沙箱环境外执行系统命令。",
        "Allow/deny agent read access to specific URLs or domains.": "允许或拒绝助手读取指定的外部网址 (URL) 或域名。",
        "Allow/deny agent read access to specific files or directories.": "允许或拒绝助手读取指定的本地文件或目录。",
        "Allow/deny agent write access to specific files or directories.": "允许或拒绝助手修改或写入指定的本地文件或目录。",
        "Allow/deny specific terminal commands.": "允许或拒绝执行特定的终端命令行指令。",
        "Configure GitHub access policies.": "配置 GitHub 仓库访问安全策略。",
        "Configure what the agent can do in local and remote conversations.": "配置助手在本地会话与远程会话中的操作能力与行为。",
        "Configures how the agent tries to access files outside of its working folders.": "配置文件访问策略，控制助手如何访问其工作区目录之外的文件。",
        "Controls permissions for remote conversations.": "控制远程协同会话中的操作与访问权限。",
        "Restricts agent tools to a secure, isolated local sandbox.": "将助手调用的工具限制在安全隔离的本地沙箱中。",
        "External tools the agent can call via Model Context Protocol.": "助手可通过模型上下文协议 (MCP) 调用的外部工具。",
        "Configure external tools via Model Context Protocol.": "配置通过模型上下文协议 (MCP) 接入的外部工具。",
        "Your agent’s ability to execute commands is also controlled by enterprise security policies.": "您的助手执行命令的能力同时受到企业级安全策略的管控。",
        "Outside of folders file access policy": "工作区目录外文件访问策略",
        "File Reads": "文件读取权限",
        "File Writes": "文件写入权限",
        "Read URLs": "读取网址 URL",
        "MCP Tools": "MCP 扩展工具",
        "GitHub": "GitHub 授权",
        "Advanced": "高级设置",
        "Enter tool name or server...": "输入工具名称或服务名...",
        "Learn more about": "详细了解",
        "Enable Sandbox Mode": "启用沙箱隔离模式",
        "Disabled by organization policy": "已被组织策略禁用",
        "Terminal sandbox is not supported in this environment": "当前运行环境不支持终端沙箱",
        "Voice mode": "语音对话模式",
        "Voice": "语音音色",
        "The voice used in Voice mode. Powered by Gemini Live.": "语音模式下使用的音色，由 Gemini Live 驱动。",
        "The voice Jetski speaks with.": "助手语音对话所使用的发音音色。",
        "Change": "更改",
        "Microphone": "麦克风设备",
        "Input device for voice mode and dictation.": "用于语音对话模式与语音听写的音频输入设备。",
        "Save audio recordings": "保存录音音频",
        "Only stored on your machine.": "仅保存在您的本地计算机上。",
        "Not set": "未设置",
        "System default": "系统默认设备",
        "Choose Antigravity's voice": "选择 Antigravity 语音音色",
        "Choose Jetski's voice": "选择助手语音音色",
        "Use this voice": "使用此音色",
        "Preview voice": "试听音色",
        "Keyboard shortcuts": "快捷键说明",
        "Give Feedback": "提交产品反馈",
        "Show All": "展开全部",
        "Pinned Conversations": "置顶对话",
        "Untitled project": "未命名项目",
        "This project was created for": "此项目创建用于",
        "Navigation": "导航操作",
        "Conversation": "对话与交互",
        "Accept Step": "采纳执行步骤",
        "Reject Step": "拒绝执行步骤",
        "Open Conversation Picker": "打开会话选择器",
        "Toggle Model Selector": "切换模型选择器",
        "Start Voice Recording": "开始语音录制",
        "Stop Voice Recording": "停止语音录制",
        "Toggle Voice Recording": "开启/停止录音",
        "Mute Voice Mic": "麦克风静音",
        "Mute Voice Speaker": "扬声器静音",
        "Toggle Terminal": "打开/收起终端",
        "Toggle File Viewer": "打开/收起文件查看器",
        "Toggle Project Selector": "切换项目选择器",
        "Toggle Environment Selector": "切换环境选择器",
        "Toggle Side Panel": "打开/收起侧边面板",
        "Toggle Maximize Side Panel": "最大化/还原侧边面板",
        "Toggle Overview Panel": "打开/收起概览面板",
        "New Window": "新建窗口",
        "Close Tab": "关闭当前标签页",
        "Open Settings": "打开设置",
        "Continue Response": "继续生成回复",
        "Split Terminal": "拆分终端窗口",
        "Split Conversation Vertically": "垂直拆分会话",
        "Split Conversation Horizontally": "水平拆分会话",
        "Equalize Split Panes": "等分拆分面板",
        "Close Terminal Tab": "关闭终端标签页",
        "New Terminal Tab": "新建终端标签页",
        "Reopen Closed Tab": "重新打开已关闭标签页",
        "File Picker": "文件选择器",
        "Open Command Palette": "打开命令面板",
        "Search Conversations": "搜索会话",
        "Open Workspace Selector": "打开工作区选择器",
        "Open in Cider": "在 Cider 中打开",
        "Add to Chat": "添加到对话",
        "Quote Selection": "引用选中内容",
        "Open in Code Search": "在代码搜索中打开",
        "Comment on Selection": "在选中内容上添加评论",
        "Focus Input": "聚焦消息输入框",
        "Reset Zoom": "重置缩放比例",
        "Find in Pane": "在面板中查找",
        "Go Back in Pane": "在面板中后退",
        "Go Forward in Pane": "在面板中前进",
        "Complete Onboarding Step": "完成新手引导步骤",
        "Code Search": "代码搜索",
        "Open Commit Graph": "打开提交历史图谱",
        "Open Conversation History": "打开历史会话记录",
        "Select Next Conversation": "选择下一个会话",
        "Select Previous Conversation": "选择上一个会话",
        "Move Conversation Up": "上移会话排序",
        "Move Conversation Down": "下移会话排序",
        "Open Keyboard Shortcuts": "快捷键说明",
        "Open Conversation": "打开会话",
        "Mark as Read": "标记为已读",
        "Mark as Unread": "标记为未读",
        "Delete Conversation": "删除会话",
        "Archive / Restore": "归档 / 恢复",
        "Terminal: Add to Chat": "终端：添加到对话",
        "Refresh gcert Credentials": "刷新 gcert 凭据",
        "Copy Conversation Markdown": "复制会话 Markdown 内容",
        "Restart Main Language Server": "重启语言服务核心",
        "Archive This Conversation": "归档此会话",
        "Pin This Conversation": "置顶此会话",
        "Unpin This Conversation": "取消置顶此会话",
        "Find in Conversation": "在会话中查找",
        "Download Diagnostics": "下载诊断日志包",
        "Toggle Between Light/Dark Themes": "切换亮色/暗色主题",
        "Previous Side Panel Tab": "上一个侧边面板标签页",
        "Next Side Panel Tab": "下一个侧边面板标签页",
        "Collapse All Folders": "折叠全部文件夹",
        "Expand All Folders": "展开全部文件夹",
        "Select All": "全选",
        "Cancel Generation": "取消生成回复",
        "Click": "点击",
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
        
        const raw = node.nodeValue;
        const match = raw.match(/^(\s*)([\s\S]*?)(\s*)$/);
        if (!match) return;
        const leading = match[1];
        const text = match[2];
        const trailing = match[3];
        if (!text) return;
        
        // 1. 动态规则与模板句式匹配
        if (text.startsWith('Rules (')) {
            node.nodeValue = leading + text.replace('Rules (', '规则库 (') + trailing;
            return;
        }
        if (text.includes('of the customization budget is available.')) {
            node.nodeValue = leading + text.replace('of the customization budget is available.', '的个性化定制预算可用。') + trailing;
            return;
        }
        if (text.startsWith('Show ') && text.endsWith(' breakdowns')) {
            const num = text.match(/\d+/);
            node.nodeValue = leading + `显示 ${num ? num[0] : ''} 个明细` + trailing;
            return;
        }
        if (text.startsWith('Send feedback as ')) {
            node.nodeValue = leading + text.replace('Send feedback as ', '以此邮箱发送反馈：') + trailing;
            return;
        }
        if (text.startsWith('Conflict: also assigned to ')) {
            node.nodeValue = leading + text.replace('Conflict: also assigned to ', '快捷键冲突：已分配给 ') + trailing;
            return;
        }
        if (text.startsWith('Conflicts with "')) {
            node.nodeValue = leading + text.replace('Conflicts with "', '与此快捷键冲突："').replace('(press Enter to replace)', '（按回车键替换）') + trailing;
            return;
        }
        if (text.startsWith('Add shortcut for ')) {
            node.nodeValue = leading + text.replace('Add shortcut for ', '添加快捷键：') + trailing;
            return;
        }
        if (text.startsWith('Available AI Credits:')) {
            node.nodeValue = leading + text.replace('Available AI Credits:', '可用 AI 点数：') + trailing;
            return;
        }
        if (text.startsWith('Auth code for ')) {
            node.nodeValue = leading + text.replace('Auth code for ', '授权码：') + trailing;
            return;
        }
        if (/^\d+\s+tools?\s+enabled$/i.test(text)) {
            node.nodeValue = leading + text.replace(/(\d+)\s+tools?\s+enabled/i, '$1 个工具已启用') + trailing;
            return;
        }
        if (/^\d+\s+tools?\s+disabled$/i.test(text)) {
            node.nodeValue = leading + text.replace(/(\d+)\s+tools?\s+disabled/i, '$1 个工具已禁用') + trailing;
            return;
        }
        if (text.startsWith('Inherits your Global Permissions when working ')) {
            node.nodeValue = leading + text.replace('Inherits your Global Permissions when working in these conversations.', '在此类会话中继承您的全局权限设置。').replace('Inherits your Global Permissions when working in this project.', '在此项目中继承您的全局权限设置。') + trailing;
            return;
        }
        
        // 2. 静态词典精确匹配
        if (translationDict[text]) {
            node.nodeValue = leading + translationDict[text] + trailing;
            return;
        }
        
        // 3. 规范化换行与多余空白匹配
        const normalized = text.replace(/\r\n/g, '\n').replace(/[ \t]+/g, ' ').trim();
        if (translationDict[normalized]) {
            node.nodeValue = leading + translationDict[normalized] + trailing;
            return;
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
        
        if (element.placeholder) {
            const p = element.placeholder.trim();
            if (translationDict[p]) element.placeholder = translationDict[p];
        }
        if (element.title) {
            const t = element.title.trim();
            if (translationDict[t]) element.title = translationDict[t];
        }
        const ariaLabel = element.getAttribute && element.getAttribute('aria-label');
        if (ariaLabel) {
            const a = ariaLabel.trim();
            if (translationDict[a]) element.setAttribute('aria-label', translationDict[a]);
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
        // 优先查找主题相关锚点（全面兼容深色模式、浅色模式、中英文及最新前端）
        const anchorEl = elements.find(el => {
            const text = (el.textContent || '').trim();
            return text === 'Dark Theme' || text === '暗色主题' || text === 'Default Dark' ||
                   text === 'Light Theme' || text === '亮色主题' || text === 'Default Light' ||
                   text === 'Preset' || text === '调色盘预设' ||
                   text === 'Theme' || text === '界面主题' || text === '主题';
        });
        
        if (!anchorEl) return;
        
        let groupContainer = anchorEl;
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
