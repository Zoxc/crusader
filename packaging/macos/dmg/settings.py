# dmgbuild settings for Crusader-macOS-Universal.dmg (see ../make-universal.sh).
#
# dmgbuild runs this file with `defines` set from its -D options:
#   staging     directory holding Crusader.app and crusader-cli/
#   background  path to background.png (background@2x.png beside it is used too)
#
# The arrow is part of the background image, so its position there has to
# match icon_locations: it runs from Crusader.app to Applications at y = 150.

import os.path

staging = defines["staging"]  # noqa: F821
background = defines["background"]  # noqa: F821

format = "UDZO"
files = [
    os.path.join(staging, "Crusader.app"),
    os.path.join(staging, "crusader-cli"),
]
symlinks = {"Applications": "/Applications"}

default_view = "icon-view"
window_rect = ((200, 200), (600, 460))
show_status_bar = False
show_tab_view = False
show_toolbar = False
show_pathbar = False
show_sidebar = False

icon_size = 84
text_size = 13
icon_locations = {
    "Crusader.app": (160, 150),
    "Applications": (440, 150),
    "crusader-cli": (160, 330),
}
