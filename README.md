# mcview for Flathub

Minecraft: top-down 2D map viewer for Minecraft Java and Bedrock

![overworld](https://raw.githubusercontent.com/chrisalexdev/mcview/refs/heads/base/image/store/flathub/b0whvxd.png)
![nether](https://raw.githubusercontent.com/chrisalexdev/mcview/refs/heads/base/image/store/flathub/2j66d0s.png)
![end](https://raw.githubusercontent.com/chrisalexdev/mcview/refs/heads/base/image/store/flathub/bz7qdbp.png)

# Install

- Flathub : https://flathub.org/en/apps/io.github.kbinani.mcview

# Known issues / FAQ

- About this flatpak

  This flatpak is based on the linux port of mcview with linux default minecraft directories and has additional french localisation

- Where is the config directory located?
  
  Check `~/.var/app/io.github.kbinani.mcview/config/mcview`

- I can't drag and drop java and bedrock world directories

  this feature was disabled for security reasons, requireing full read an write access to your computer, use `Flatseal` from `flatpak`, or `sudo flatpak override io.github.kbinani.mcview --filesystem=host`


  because mcview uses the JUCE c++ library, its not compatible with flatpaks portals and needs to fully read all the filesystem, 
  additionnaly mcview writes a LOCK file to prevent loading a bedrock world that is currently open in minecraft, hance write permissions too

# Build
### by repo
```
git clone -b base --recurse-submodules https://github.com/chrisalexdev/mcview
cd mcview
ln -s CMake cmake
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j$(nproc)
```
```
cd mcview/build/mcview_artefacts/Release/
./mcview
```
### by flatpak
```
flatpak remote-add --user --if-not-exists flathub https://flathub.org
```
```
# 1. Clone the Flathub PR branch into a dedicated folder
git clone --depth 1 -b io.github.kbinani.mcview https://github.com/chrisalexdev/flathub.git mcview-flatpak
cd mcview-flatpak

# 2. Build and install for the current user (automatically installs required SDKs)
flatpak-builder --user --install --install-deps-from=flathub --force-clean build-dir io.github.kbinani.mcview.yml
```
```
# 1. Clone the Flathub
git clone https://github.com/flathub/io.github.kbinani.mcview.git
cd io.github.kbinani.mcview

# 2. Build and install for the current user (automatically installs required SDKs)
flatpak-builder --user --install --install-deps-from=flathub --force-clean build-dir io.github.kbinani.mcview.yml

# 3. Run the application
flatpak run io.github.kbinani.mcview

# 4. (Optional) Remove temporary build files to free disk space
rm -rf .flatpak-builder build-dir
```

# Maintenance

`linux-build.patch`
```
curl -fL "https://github.com/"kbinani/mcview/compare/4.3.0-mac...chrisalexdev:base.diff -o linux-build.patch

# Verify it downloaded the actual diff (and not "Not Found")
head -n 15 linux-build.patch
```

`Releases`

from `CHANGELOG` file

# License

- GPLv3

# Acknowlegement

- JUCE: https://github.com/juce-framework/JUCE
- Google Material Design Icon: https://material.io/tools/icons
- colormap-shaders: https://github.com/kbinani/colormap-shaders
- je2be-core: https://github.com/kbinani/je2be-core
- libminecraft-file: https://github.com/kbinani/libminecraft-file
- Android SDK Sources: https://github.com/AndroidSDKSources/android-sdk-sources-for-api-level-28
  
