#!/usr/bin/env bash

# Définition du dossier de destination principal
DEST_DIR="$HOME/config_repo"

# Définition des dossiers sources et de leurs noms d'association
# Format : "chemin/vers/source:nom_du_dossier_dans_le_repo"
declare -A CONFIG_MAP=(
    ["/etc/nixos"]="nixos"
    ["$HOME/.config/kitty"]="kitty"
    ["$HOME/.config/niri"]="niri"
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

    # Vérifier si rsync est installé (recommandé pour les backups de config)
    if command -v rsync &> /dev/null; then
        # -a : archive (garde les permissions, dates, etc.)
        # -v : verbeux (affiche les fichiers copiés)
        # --delete : supprime les fichiers dans la dest qui n'existent plus dans la source
        echo "📁 Synchronisation de '$src' vers '$dest_path' (avec rsync)..."
        rsync -av --delete "$src/" "$dest_path/"
    else
        # Sinon, fallback avec cp
        # -r : récursif
        # -u : ne copie que si la source est plus récente
        echo "📁 Copie de '$src' vers '$dest_path' (avec cp)..."
        cp -ru "$src/." "$dest_path/"
    fi

done

echo "✅ Terminé ! Tous les fichiers ont été copiés dans $DEST_DIR"
