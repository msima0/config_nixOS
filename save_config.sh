#!/usr/bin/env bash

# Définition du dossier de destination principal
DEST_DIR="/home/msimao/config_nixOS"

# Définition des dossiers sources et de leurs noms d'association
declare -A CONFIG_MAP=(
    ["/etc/nixos"]="nixos"
    ["/home/msimao/.config/kitty"]="kitty"
    ["/home/msimao/.config/niri"]="niri"
)

echo "Début de la synchronisation des configurations..."

# Parcourir chaque entrée de la map
for src in "${!CONFIG_MAP[@]}"; do
    dest_name="${CONFIG_MAP[$src]}"
    dest_path="$DEST_DIR/$dest_name"

    # Vérifier si le dossier source existe
    if [ ! -d "$src" ]; then
        echo "⚠️  Attention : Le dossier source '$src' n'existe pas. Ignoré."
        continue
    fi

    # Créer le dossier de destination s'il n'existe pas
    mkdir -p "$dest_path"

    # Vérifier si rsync est installé
    if command -v rsync &> /dev/null; then
        echo "📁 Synchronisation de '$src' vers '$dest_path' (avec rsync)..."
        
        # --exclude='.git' : ignore le dossier .git
        # --exclude='.gitignore' : ignore le fichier .gitignore
        if [ "$src" = "/etc/nixos" ]; then
            # Cas spécial pour /etc/nixos qui nécessite les droits root
            sudo rsync -av --delete --exclude='.git' --exclude='.gitignore' "$src/" "$dest_path/"
        else
            rsync -av --delete --exclude='.git' --exclude='.gitignore' "$src/" "$dest_path/"
        fi

    else
        # Sinon, fallback avec cp et l'option d'exclusion de rsync n'existe pas,
        # on utilise donc un find + grep pour exclure .git
        echo "📁 Copie de '$src' vers '$dest_path' (avec cp)..."
        
        if [ "$src" = "/etc/nixos" ]; then
            sudo bash -c "cd '$src' && find . -not -path './.git*' -exec cp -ru --parents {} '$dest_path/' \;"
        else
            cd "$src" && find . -not -path './.git*' -exec cp -ru --parents {} "$dest_path/" \;
        fi
    fi

done

echo "✅ Terminé ! Tous les fichiers (sauf .git) ont été copiés dans $DEST_DIR"
