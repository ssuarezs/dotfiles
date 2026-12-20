return {
    profiles = {
        default = {
            workspaceBar = {
                position = "overlappingMenuBar",
                windowLevel = "popup",
                transparentBackground = false,
                solidBlackBackground = false,
                showAccentHighlights = false,
                hideEmptyWorkspaces = false,
                reserveLayoutSpace = true,
            },
            center = {},
            leading = {
                "app-menu",
                "workspaces",
            },
            trailing = {
                "omniwm",
                "battery-details",
                "wifi",
                "clock",
            },
        },
    },
}
