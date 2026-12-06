{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  libGL,
  libGLU,
  libX11,
  libXext,
  libXi,
  libXrender,
  libXxf86vm,
  libXfixes,
  libXcursor,
  libXrandr,
  libXt,
  libxcb,
  libxkbcommon,
  ncurses,
  libSM,
  libICE,
  libdecor,
  wayland,
  alsa-lib,
  libpulseaudio,
  dbus,
  fontconfig,
  freetype,
  zlib,
  libdeflate,
  expat,
  vulkan-loader,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "blender-bin";
  version = "5.2.3";

  src = fetchurl {
    url = "https://download.blender.org/release/Blender${lib.versions.majorMinor finalAttrs.version}/blender-${finalAttrs.version}-linux-x64.tar.xz";
    hash = "sha256-eEhsAYtEQ+/l51q1TCkO2MFauv0km4YsLJziUwqRjuw=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = [
    stdenv.cc.cc.lib
    libGL
    libGLU
    libX11
    libXext
    libXi
    libXrender
    libXxf86vm
    libXfixes
    libXcursor
    libXrandr
    libXt
    libxcb
    libxkbcommon
    ncurses
    libSM
    libICE
    libdecor
    wayland
    alsa-lib
    libpulseaudio
    dbus
    fontconfig
    freetype
    zlib
    libdeflate
    expat
    vulkan-loader
  ];

  dontConfigure = true;
  dontBuild = true;
  dontStrip = true;

  # Provided by the GPU driver at runtime, or only needed by unused bundled
  # SDL3 / OpenImageDenoise backends (CUDA, HIP, SYCL, Steam).
  autoPatchelfIgnoreMissingDeps = [
    "libcuda.so.1"
    "libamdhip64.so.7"
    "libze_loader.so.1"
    "libsteam_api.so"
    "libGLES_CM.so.1"
    "libjack.so.0"
    "libdrm.so.2"
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/opt
    cp -r . $out/opt/blender

    mkdir -p $out/bin
    ln -s $out/opt/blender/blender $out/bin/blender
    if [ -e $out/opt/blender/blender-launcher ]; then
      ln -s $out/opt/blender/blender-launcher $out/bin/blender-launcher
    fi

    mkdir -p $out/share/applications
    cp $out/opt/blender/blender.desktop $out/share/applications/blender.desktop
    substituteInPlace $out/share/applications/blender.desktop \
      --replace-fail "Exec=blender" "Exec=$out/bin/blender"

    mkdir -p $out/share/icons/hicolor/scalable/apps
    cp $out/opt/blender/blender.svg $out/share/icons/hicolor/scalable/apps/blender.svg
    if [ -e $out/opt/blender/blender-symbolic.svg ]; then
      mkdir -p $out/share/icons/hicolor/symbolic/apps
      cp $out/opt/blender/blender-symbolic.svg $out/share/icons/hicolor/symbolic/apps/blender-symbolic.svg
    fi

    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/blender \
      --prefix LD_LIBRARY_PATH : "$out/opt/blender/lib:/run/opengl-driver/lib"
    if [ -e $out/bin/blender-launcher ]; then
      wrapProgram $out/bin/blender-launcher \
        --prefix LD_LIBRARY_PATH : "$out/opt/blender/lib:/run/opengl-driver/lib"
    fi
  '';

  meta = {
    description = "Blender 5.x, official Linux binary release";
    homepage = "https://www.blender.org";
    license = lib.licenses.gpl2Plus;
    mainProgram = "blender";
    platforms = ["x86_64-linux"];
    sourceProvenance = [lib.sourceTypes.binaryNativeCode];
  };
})
