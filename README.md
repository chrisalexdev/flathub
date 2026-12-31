# mcview for Flathub

Minecraft: top-down 2D map viewer for Minecraft Java and Bedrock

![overworld](https://raw.githubusercontent.com/chrisalexdev/mcview/refs/heads/base/image/store/flathub/b0whvxd.png)
![nether](https://raw.githubusercontent.com/chrisalexdev/mcview/refs/heads/base/image/store/flathub/2j66d0s.png)
![the_end](https://raw.githubusercontent.com/kbinani/mcview/master/image/ss3.png)

# Install

- Microsoft Store: https://www.microsoft.com/store/productId/9N91B7RLJV9F
- App Store: https://apps.apple.com/us/app/mcview/id1471176644
- Flathub : 

# Build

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
```
GIT_LFS_SKIP_SMUDGE=1 flatpak-builder --force-clean --user --install-deps-from=flathub --install ../mcview/flatpak io.github.kbinani.mcview.yml
```

# License

- GPLv3

# Acknowlegement

- JUCE: https://github.com/juce-framework/JUCE
- Google Material Design Icon: https://material.io/tools/icons
- colormap-shaders: https://github.com/kbinani/colormap-shaders
- je2be-core: https://github.com/kbinani/je2be-core
- libminecraft-file: https://github.com/kbinani/libminecraft-file
- Android SDK Sources: https://github.com/AndroidSDKSources/android-sdk-sources-for-api-level-28
  
