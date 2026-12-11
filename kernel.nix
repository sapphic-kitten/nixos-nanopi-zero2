{pkgs, ...}: let
  rev = "6e6e3d098cb62377e7be4327857e898eb35e4690";
  armbian = name: hash: {
    inherit name;
    patch = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/armbian/build/${rev}/patch/kernel/archive/rockchip64-6.18/${name}.patch";
      inherit hash;
    };
  };

  # Order matters. The rk3308 patch is only there so the thermal patch applies.
  patches = [
    (armbian "board-nanopi-zero2-enable-pcie"
      "sha256-2E/CBT5ZoXOmZF6KODI4mjnG1jQjIWk36DoSyqUTsOU=")
    (armbian "rk3308-add-tsadc-driver"
      "sha256-QEMieOs7vmAp6dy2Vjy4DyxXMKM2DJ25MgK/Xvrxrqk=")
    (armbian "rk3528-01-arm64-dts-rockchip-Add-PCIe-Gen2x1-controller-for-RK"
      "sha256-YZMT1FtRUTHrEt/5+J41DhCMHiBEfGLU4bVQlN3NbSQ=")
    (armbian "rk3528-02-arm64-dts-rockchip-Add-SFC-node-for-RK3528"
      "sha256-PMr7lXeeNigz6wK/vu7QKrSZBTpKwehkYya9kVjDDYk=")
    (armbian "rk3528-10-phy-rockchip-inno-usb2-Add-support-for-RK3528"
      "sha256-mSii009DhZAufn2WKNt8CSqGKA13jQUQ55HMmgHPD7k=")
    (armbian "rk3528-11-arm64-dts-rockchip-rk3528-Add-USB-controller-and-PHY-nodes"
      "sha256-LtG8YSsS0UB+vj/N53fRY6kRPUw0ct80BqOKi0uSHy4=")
    (armbian "rk3528-12-arm64-dts-rockchip-nanopi-zero2-Enable-USB"
      "sha256-eoYE1P1RF6CvZtPMltnteUKHpj4ECGiShPslRiWToBQ=")
    (armbian "rk3528-13-phy-rockchip-inno-usb2-fix-otg-timer-cleanup"
      "sha256-1g7suLteuFG6TBncOXk4G3xTGtVCrTPW9bVyBd8f9Rs=")
    (armbian "rk3528-14-arm64-dts-rockchip-nanopi-zero2-fix-ethernet-phy-reset"
      "sha256-/y/RPIi1DnUoqDPeKUaZKQg6K9NevovQwP4i/qt5lws=")
    (armbian "rk3528-18-arm64-rockchip-rk3528-add-thermal-support-backport"
      "sha256-vLg7DrvZGKO2GplCo4BKswrzXAlimdlO1KxSlIBgi4I=")
  ];
in
  pkgs.linux_6_18.override (old: {
    kernelPatches = (old.kernelPatches or []) ++ patches;
  })
