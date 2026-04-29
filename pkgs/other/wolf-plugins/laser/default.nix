{
  stdenv,
  fetchFromGitHub,
  fetchFromGitLab,
  gsl,
  boost,
  eigen_3_4_0,
  wolf-core,
  cmake,
}:
let
  falko-lib = stdenv.mkDerivation {
    pname = "falko-lib";
    version = "0.1.0";
    src = fetchFromGitHub {
      owner = "dlr1516";
      repo = "falkolib";
      rev = "836b412c7d585bb2f182d061c2c8f2b39984e25a";
      hash = "sha256-E216j2AiDiwGm8mn6NlbyXO3ExKO5AjIpNsJ7lYgxgY=";
    };

    hardeningDisable = [ "all" ];

    preConfigure = ''
      cmakeFlagsArray+=( -DCMAKE_CXX_FLAGS="-O2 -fPIC -march=x86-64-v3 -mtune=icelake-client" -DBUILD_TESTS=OFF)
    '';
    nativeBuildInputs = [
      cmake
      eigen_3_4_0
      boost
    ];
  };
  csm = stdenv.mkDerivation {
    # WARN: This may be the wrong package, as it uses eigen instead of gsl, so if laser doesn't work, try changing that lol
    pname = "csm";
    version = "0.1.0";
    hardeningDisable = [ "all" ];

    src = fetchFromGitHub {
      owner = "AndreaCensi";
      repo = "csm";
      rev = "csm_eigen";
      hash = "sha256-Dv3+6Kts3duHlywqjrNvLrPwnPV7+i+c4PCJi/p1XWc=";
    };
    preConfigure = ''
      cmakeFlagsArray+=( -DCMAKE_CXX_FLAGS="-O2 -march=x86-64-v3 -mtune=icelake-client" -DBUILD_TESTS=OFF)
    '';
    nativeBuildInputs = [
      cmake
      eigen_3_4_0
    ];
  };
  laser-scan-utils = stdenv.mkDerivation {
    pname = "laser-scan-utils";
    version = "0.1.0";

    src = fetchFromGitLab {
      domain = "gitlab.iri.upc.edu";
      owner = "labrobotica/algorithms";
      repo = "laser_scan_utils";
      rev = "2409c0c86b731763663e7d9a3c9b6a7bfb21cb81";
      hash = "sha256-/gJBlMiBZgHvLzjKvStS1Ay2LuNoUbKWcO+vK2ozwL8=";
    };

    hardeningDisable = [ "all" ];

    preConfigure = ''
      cmakeFlagsArray+=( -DCMAKE_CXX_FLAGS="-O2 -march=x86-64-v3 -mtune=icelake-client" -DBUILD_TESTS=OFF)
    '';
    nativeBuildInputs = [
      cmake
      falko-lib
      csm
      eigen_3_4_0
    ];
  };
in
stdenv.mkDerivation {
  pname = "laser";
  version = "0.1.0";
  src = fetchFromGitLab {
    domain = "gitlab.iri.upc.edu";
    owner = "mobile_robotics/wolf_projects/wolf_lib/plugins";
    repo = "laser";
    rev = "234417655d22530d05d8c0b47d6967e41848c3b4";
    hash = "sha256-oTsuexm0xbhd1Vgw/Im3K/rc1wcaiuAL42O+rLsxrl8=";
  };

  hardeningDisable = [ "all" ];

  preConfigure = ''
    cmakeFlagsArray+=( -DCMAKE_CXX_FLAGS="-O2 -mtune=icelake-client" -DBUILD_TESTS=OFF)
  '';
  nativeBuildInputs = [
    cmake
  ];
  buildInputs = [
    wolf-core
    eigen_3_4_0
  ];
  propagatedBuildInputs = [
    laser-scan-utils
  ];
}
