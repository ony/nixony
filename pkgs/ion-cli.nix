{ rustPlatform, fetchCrate, lib, pkg-config, oniguruma, zstd }:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "ion-cli";
  version = "0.12.1";

  src = fetchCrate {
    inherit (finalAttrs) pname version;
    hash = "sha256-Rj2HyyQkRmLGlUYY4hfbny/MLRjwBOMGChFTFGXsbKA=";
  };

  cargoHash = "sha256-7PM06Guc9PnUblOZfCspIVbKor9y8Imxewjacvdx7Yc=";

  nativeBuildInputs = [
    pkg-config  # for system dependencies
  ];

  # system dependencies to satisfy Rust dependencies
  buildInputs = [
    oniguruma  # onig_sys
    zstd  # zstd-sys
  ];

  checkFlags = [
    # failed to execute 'cargo clean': Os { code: 2, kind: NotFound, message: "No such file or directory" }
    "--skip=roundtrip_tests_for_generated_code_cargo"

    # Attempt to inject Gradle from nixpkgs it still fails on missing foojay-resolver-convention
    "--skip=roundtrip_tests_for_generated_code_gradle"
  ];

  meta = {
    description = "Command line tool for working with the Ion data format.";
    homepage = "https://amazon-ion.github.io/ion-docs/libs.html";
    license = lib.licenses.asl20;
  };
})
