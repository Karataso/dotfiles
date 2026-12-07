#!/bin/sh

_write "$HOME/.config/bspwm/config/rofi-themes/shared.rasi" <<-EOF
* {
    font: "${rofi_font}";
    background: ${rofi_background};
    bg-alt: ${rofi_bg_alt};
    background-alt: ${rofi_background_alt};
    foreground: ${rofi_fg};
    selected: ${rofi_selected};
    active: ${rofi_active};
    urgent: ${rofi_urgent};
}

/* The built-in theme paints textboxes white. Keep the text transparent so
   the parent widget's background and text colour show through. */
textbox {
    background-color: transparent;
    text-color: inherit;
}

/* The default scrollbar is drawn in the theme's light base colour. Match the
   rice instead of a white track. */
scrollbar {
    background-color: transparent;
    handle-color: @active;
    handle-width: 4px;
    border: 0;
}
EOF
