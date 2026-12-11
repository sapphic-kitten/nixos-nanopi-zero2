{pkgs, ...}:
pkgs.buildUBoot {
  defconfig = "nanopi-zero2-rk3528_defconfig";
  extraMeta.platforms = ["aarch64-linux"];
  env = {
    ROCKCHIP_TPL = "${pkgs.rkbin}/bin/rk35/rk3528_ddr_1056MHz_v1.14.bin";
    BL31 = "${pkgs.rkbin}/bin/rk35/rk3528_bl31_v1.21.elf";
  };
  filesToInstall = ["u-boot-rockchip.bin" "idbloader.img" "u-boot.itb"];
}
