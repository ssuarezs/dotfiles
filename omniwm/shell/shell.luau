return {
    profiles = {
        default = {
            workspaceBar = {
                position = "overlappingMenuBar",
                windowLevel = "popup",
                transparentBackground = true,
                solidBlackBackground = false,
                showAccentHighlights = false,
                hideEmptyWorkspaces = false,
                reserveLayoutSpace = true,
                height = 32,
            },
            center = {
                "media",
            },
            leading = {
                "omniwm",
                "workspaces",
            },
            trailing = {
                "bluetooth",
                "wifi",
                "battery-details",
                "clock",
            },
            widgets = {
                workspaces = {
                    indicator = "underline",
                    compact = true,
                    occupiedBackground = false,
                    showColumnGroups = false,
                },
                omniwm = {
                    iconColor = "#efffecff",
                },
            },
        },
    },
}
