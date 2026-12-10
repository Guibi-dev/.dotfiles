{ ... }: {
  config.desktop.home =
    { pkgs, lib, ... }:
    let
      openvfs = pkgs.stdenv.mkDerivation (_: {
        pname = "openvfs";
        version = "0.1.0-unstable-2026-11-09";

        src = pkgs.fetchFromGitHub {
          owner = "opencloud-eu";
          repo = "openvfs";
          rev = "e3ea395145da8cfa4d16609310300982a4aeba6b";
          hash = "sha256-pGBpWcDqKeGT8W8g84RLdKXjYyFV9AAwH/645CrPCw0=";
        };

        nativeBuildInputs = with pkgs; [
          cmake
          kdePackages.extra-cmake-modules
          qt6.qtbase
          fuse3
        ];

        buildInputs = with pkgs; [
          fuse3
          nlohmann_json
        ];

        __structuredAttrs = true;
        strictDeps = true;
        dontWrapQtApps = true;

        cmakeFlags = with pkgs; [
          (lib.cmakeFeature "ECM_DIR" "${kdePackages.extra-cmake-modules}/share/ECM/cmake")
          (lib.cmakeBool "KDE_INSTALL_USE_QT_SYS_PATHS" false)
          (lib.cmakeFeature "CMAKE_PREFIX_PATH" "${qt6.qtbase}")
        ];

        meta = {
          description = "Virtual Filesystem Layer for cloud storages for the free desktop (FUSE based files-on-demand)";
          homepage = "https://github.com/opencloud-eu/openvfs";
          license = lib.licenses.gpl3Only;
          platforms = lib.platforms.linux;
        };
      });
    in
    {
      home.packages = with pkgs; [
        (opencloud-desktop.overrideAttrs (attrs: {
          buildInputs = attrs.buildInputs ++ [ openvfs ];
          cmakeFlags = (attrs.cmakeFlags or [ ]) ++ [
            (lib.cmakeFeature "VIRTUAL_FILE_SYSTEM_PLUGINS" "off;openvfs")
            (lib.cmakeBool "CMAKE_REQUIRE_FIND_PACKAGE_OpenVFS" true)
            (lib.cmakeFeature "OpenVFS_DIR" "${lib.getLib openvfs}/lib/cmake/openvfs")
          ];
        }))
        opencloud-desktop-shell-integration-resources
      ];

      wayland.windowManager.hyprland.settings = {
        on = [
          {
            _args = [
              "hyprland.start"
              (lib.generators.mkLuaInline "function() hl.exec_cmd('runapp opencloud') end")
            ];
          }
        ];
      };
    };
}
