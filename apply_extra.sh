#!/bin/bash
set -e
set -x #debug

APP_IMAGE="paladium-games-launcher.appimage"

# Extract the AppImage into squashfs-root/
unappimage "$APP_IMAGE"

# Move extracted files into /app/extra/bin/
mkdir -p bin
# cp -r squashfs-root/* bin/
cp -r squashfs-root/paladium-games squashfs-root/usr bin/

# Clean up
# Remove AppImage desktop self-integration so Flatpak handles desktop/icon/MIME
sed -i '/^APPLICATIONS=/,/^update-desktop-database/d' bin/paladium-games
# Strip unused JRE docs/sources to save ~15-30 MB
rm -rf bin/usr/lib/jre/man bin/usr/lib/jre/src.zip
# Clean up
rm -rf squashfs-root/
rm $APP_IMAGE



# #!/bin/bash

# APP_IMAGE="/app/extra/paladium-games-launcher.appimage"

# # Allow image to execute

# chmod +x $APP_IMAGE

# # Extract image

# unappimage $APP_IMAGE

# # Install data

# DEST="/app/extra/bin/"
# mkdir $DEST
# cp -r squashfs-root/* $DEST

# # Install icons

# ICON_DIR="/app/extra/export/share/icons/hicolor/"

# mkdir -p $ICON_DIR
# cp -r squashfs-root/usr/share/icons/hicolor/* $ICON_DIR

# iconSizes=("16" "32" "48" "64" "128" "256")

# for I in "${iconSizes[@]}"
# do
# 	dir="$ICON_DIR/${I}x${I}/apps/"
# 	mv "$dir/launcher.png" "$dir/com.lunarclient.LunarClient.png"
# done

# # Clean up
# rm -rf squashfs-root/
# rm $APP_IMAGE
