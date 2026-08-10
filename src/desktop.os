# desktop.os — LeopardOS Desktop Environment v2.0
# Written in OsGUI (OS-Lang built-in GUI system)

guiapp LeopardDesktop:
    title: "LeopardOS Desktop"
    width: 1280
    height: 800
    background: "#0A0A0A"
    apply_theme: LeopardDark

    state active_window: str = "desktop"
    state explorer_open: int = 0
    state terminal_open: int = 0

    menubar TopBar:
        bg: "#1A1208"
        height: 28
        border_bottom: "#3A2A0A"

        menu LeopardMenu:
            icon: "🐆"
            label: "LeopardOS"
            color: "#C8850A"
            items: ["About", "---", "System Preferences", "---", "Shut Down"]

        statusbar SystemTray:
            align: "right"
            bg: "#1A1208"
            label wifi:
                text: "📶"
                color: "#E8E0D0"
                font_size: 12
            label battery:
                text: "🔋 87%"
                color: "#E8E0D0"
                font_size: 11
            label clock:
                text: "12:00 PM"
                color: "#E8E0D0"
                font_size: 11
                live_clock: true

    window Desktop:
        bg: "#0A0A0A"
        x: 0
        y: 28
        width: 1280
        height: 720
        wallpaper: "leopard_spots"

        label center_logo:
            text: "🐆"
            font_size: 80
            x: 560
            y: 270
            anchor: "center"
        label center_name:
            text: "L E O P A R D   O S"
            color: "#C8850A"
            font_size: 24
            x: 640
            y: 380
            anchor: "center"
        label center_sub:
            text: "v2.0 — Powered by OS-Lang"
            color: "#666666"
            font_size: 12
            x: 640
            y: 414
            anchor: "center"

    panel Dock:
        bg: "#1A1208CC"
        x: 400
        y: 742
        width: 480
        height: 52
        radius: 26
        border: "#3A2A0A"

        button dock_files:
            text: "📁"
            font_size: 26
            bg: "transparent"
            x: 20
            y: 6
            width: 48
            height: 40
            tooltip: "File Explorer"
            on_click: open_explorer

        button dock_term:
            text: "🖥️"
            font_size: 26
            bg: "transparent"
            x: 80
            y: 6
            width: 48
            height: 40
            tooltip: "Terminal"
            on_click: open_terminal

        separator dock_sep:
            x: 140
            y: 10
            height: 32
            color: "#3A2A0A"

        button dock_power:
            text: "⏻"
            font_size: 22
            bg: "transparent"
            color: "#FF5F56"
            x: 410
            y: 6
            width: 48
            height: 40
            tooltip: "Power"

    window FileExplorer:
        title: "LeopardFS — File Explorer"
        bg: "#111111"
        x: 150
        y: 100
        width: 600
        height: 400
        visible: false
        draggable: true

        panel exp_titlebar:
            bg: "#1E1408"
            x: 0
            y: 0
            width: 600
            height: 32
            button exp_close:
                text: ""
                bg: "#FF5F56"
                x: 10
                y: 9
                width: 14
                height: 14
                radius: 7
                on_click: close_explorer

        sidebar ExplorerSidebar:
            bg: "#0D0D0D"
            x: 0
            y: 32
            width: 150
            height: 368
            button sb_desktop:
                text: "🖥️ Desktop"
                bg: "#1E1E1E"
                color: "#E8E0D0"
                x: 8
                y: 10
                width: 134
                height: 28

        panel exp_main:
            bg: "#141414"
            x: 150
            y: 32
            width: 450
            height: 368
            card crd_kernel:
                bg: "#1E1E1E"
                x: 12
                y: 12
                width: 90
                height: 90
                radius: 8
                label icon:
                    text: "⚙️"
                    font_size: 30
                    x: 28
                    y: 10
                label name:
                    text: "kernel.bin"
                    color: "#C8850A"
                    font_size: 10
                    x: 10
                    y: 62

    window Terminal:
        title: "LeopardShell"
        bg: "#0A0A0A"
        x: 300
        y: 200
        width: 600
        height: 350
        visible: false
        draggable: true
        
        panel term_titlebar:
            bg: "#111111"
            x: 0
            y: 0
            width: 600
            height: 32
            button term_close:
                text: ""
                bg: "#FF5F56"
                x: 10
                y: 9
                width: 14
                height: 14
                radius: 7
                on_click: close_terminal

        textarea term_output:
            value: "LeopardOS Terminal v1.0\nleopard@leopardos:~$"
            bg: "#0A0A0A"
            color: "#C8850A"
            font_size: 13
            font_family: "Courier New"
            x: 0
            y: 32
            width: 600
            height: 318
            readonly: true
            padding: 10

    fn open_explorer() -> void:
        set_state("explorer_open", 1)
        set_visible("FileExplorer", true)
        raise_window("FileExplorer")

    fn close_explorer() -> void:
        set_state("explorer_open", 0)
        set_visible("FileExplorer", false)

    fn open_terminal() -> void:
        set_state("terminal_open", 1)
        set_visible("Terminal", true)
        raise_window("Terminal")

    fn close_terminal() -> void:
        set_state("terminal_open", 0)
        set_visible("Terminal", false)
