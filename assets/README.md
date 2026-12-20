# Visual sources

Each project figure in the [profile README](../README.md) links to its original project artifact. The two IC layouts and two hardware photos use cropped previews so the relevant details are readable on the profile.

| Figure | Source | Reading notes |
| --- | --- | --- |
| Header | [SPI testbench](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/projects/spi-master-asic/Sim/RTL/spi_master_tb.v) | The first transfer sends A5 and receives 3C in hexadecimal. Read the illuminated bits from left to right, most significant bit first. |
| SPI master layout | [ETC10123 v1.0.5](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/assets/spi-master-layout.png) | Routed layout captured in Synopsys IC Compiler II. The project notes describe the remaining verification checks. |
| Dual-port RAM layout | [ETC10122 v1.0.8](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.8/assets/dual-port-ram-layout.png) | Synopsys IC Compiler II layout of the 16-word by 8-bit course configuration. |
| Cyclone V hardware demonstration | [DE10-Standard v1.0.13](https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/assets/20260420_155346.jpg) | Board photograph showing the FPGA-controlled displays. |
| AgriEye bench test | [ETC00021 v1.0.4](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.4/project/agrieye/report/assets/camera_bench_20260820_102423.jpg) | ESP32-CAM capture setup for a tomato image. |
| License plate recognition animation | [NhapMonAI v1.1.5](https://github.com/lhlizdabezt/NhapMonAI/blob/v1.1.5/assets/alpr-pipeline-motion.gif) | Detection, optical character recognition, and the LAN gate demonstration with a synthetic plate. |
| Modulation classifier results | [DEEPDSP-AMC v1.0.3](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.3/assets/readme/paired.png) | Each row covers 220 synthetic test frames. Gains and losses compare individual ensemble predictions with the CNN on the same examples. |

Earlier portfolio figures remain in their original files and tagged releases. To regenerate the archived notch-filter illustration, see [the plotting script](../scripts/plot_dsp_notch.py).
