#!/bin/zsh

DIR="$HOME/Immagini/Wallpapers"

# Genera la lista con i metadati per le icone: nome-file\0icon\x1fpercorso-completo
# Questo dice a Rofi: "Mostra questo nome, ma usa QUESTA immagine come icona"
LISTA=$(find "$DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) -printf "%f\0icon\x1f%p\n")

CHOICE=$(echo -e "$LISTA" | rofi -dmenu -i -p "Seleziona Sfondo:" \
    -theme-str 'window { width: 50%; }
                configuration { show-icons: true; }
                element { orientation: vertical; padding: 15px; }
                element-icon { size: 250px; }
                element-text { horizontal-align: 0.5; vertical-align: 0.5; }
                listview { columns: 3; lines: 2; spacing: 20px; }')

if [ -n "$CHOICE" ]; then
    IMAGE="$DIR/$CHOICE"
    
    # 1. Sfondo
    swww img "$IMAGE" --transition-type wipe --transition-fps 60

    # 2. Colori
    wallust run "$IMAGE"

    # 3. Aggiornamento Terminale istantaneo
    cat ~/.cache/wallust/sequences

    # 4. Refresh Interfaccia
    killall -SIGUSR2 waybar
    hyprctl reload  # Fondamentale per aggiornare i bordi delle finestre!

    notify-send "Wallset" "Tema applicato: $CHOICE"
else
    exit 0
fi
