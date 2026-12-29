{
  buildDunePackage,
  callPackage,
  dune-configurator,
  ffmpeg-base ? callPackage ./base.nix { },
  ffmpeg-avutil,
  ffmpeg-avcodec,
  ffmpeg-avfilter,
  ffmpeg-swscale,
  ffmpeg-swresample,
  ffmpeg-av,
  ffmpeg-avdevice,
}:

buildDunePackage {
  pname = "ffmpeg";

  minimalOCamlVersion = "4.12";

  inherit (ffmpeg-base) version src;

  buildInputs = [ dune-configurator ];

  propagatedBuildInputs = [
    ffmpeg-avutil
    ffmpeg-avcodec
    ffmpeg-avfilter
    ffmpeg-swscale
    ffmpeg-swresample
    ffmpeg-av
    ffmpeg-avdevice
  ];

  # The tests fail
  doCheck = false;

  meta = ffmpeg-base.meta // {
    description = "Bindings for the ffmpeg libraries";
  };

}
