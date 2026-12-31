# mcview for Flathub

Minecraft: top-down 2D map viewer for Minecraft Java and Bedrock

![overworld](https://raw.githubusercontent.com/chrisalexdev/mcview/refs/heads/base/image/store/flathub/b0whvxd.png)
![nether](https://raw.githubusercontent.com/chrisalexdev/mcview/refs/heads/base/image/store/flathub/2j66d0s.png)

# Install

- Flathub : https://flathub.org/en/apps/io.github.kbinani.mcview

# Build
### from repo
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
### flathub

```
# 1. Clone the repository (use -b <branch> if building from a PR branch)
git clone --depth 1 -b io.github.kbinani.mcview "https://github.com"chrisalexdev/flathub.git
cd flathub

# 2. Build and install for your current user
GIT_LFS_SKIP_SMUDGE=1 flatpak-builder --user --install --install-deps-from=flathub --force-clean build-dir io.github.kbinani.mcview.yml

# 3. Launch the installed app
flatpak run io.github.kbinani.mcview

# 4. (Optional) Clean up temporary build files afterward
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
  
