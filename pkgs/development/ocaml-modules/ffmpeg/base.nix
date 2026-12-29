{ lib, fetchFromGitHub }:

rec {
  version = "1.4.0";

  src = fetchFromGitHub {
    owner = "savonet";
    repo = "ocaml-ffmpeg";
    tag = "v${version}";
    hash = "sha256-dvsWAcr3kGgCq4UJUsy3jRtiVVb4ua2ztSm422KXuvw=";
  };

  meta = {
    homepage = "https://github.com/savonet/ocaml-ffmpeg";
    description = "Bindings for the ffmpeg libraries";
    changelog = "https://raw.githubusercontent.com/savonet/ocaml-ffmpeg/refs/tags/${src.tag}/CHANGES";
    license = lib.licenses.lgpl21Only;
    maintainers = with lib.maintainers; [
      dandellion
      juaningan
    ];
  };
}
