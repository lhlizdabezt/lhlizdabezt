# ![Luong Hai Long, engineering portfolio. SPI test vector with transmit byte A5 and receive byte 3C.](assets/profile-hero.svg)

[Resume (PDF)](resume/Luong_Hai_Long_CV.pdf) · [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) · [Email](mailto:luonghailong.work@gmail.com) · [Project guide](docs/PORTFOLIO_GUIDE.md)

## About

I’m Luong Hai Long, an Electronics and Telecommunications Engineering student at the University of Science, Vietnam National University Ho Chi Minh City. My undergraduate research focuses on digital IC design and verification. I’m seeking an entry-level role in semiconductor engineering, embedded systems, machine learning, or computer vision.

During a 400-hour internship at [BTP Holdings](https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings), I documented appliance faults and circuit board inspections. For [BioHub](https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD), I wrote a Python bridge that connects an STM32 and an ESP32 and records five sensor channels.

## Featured Repositories

### [8-Bit SPI Master ASIC Design](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory)

A teammate and I designed a full-duplex SPI Mode 0 master in Verilog. Eight transfers passed at 12.5 MHz in Synopsys VCS at RTL and after routing. A [separate RTL simulation](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/projects/spi-master-asic/Sim/RTL/spi_byte_sweep.sv) tested all 65,536 byte pairs at divider 4. The [reset tests](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/docs/spi-control.pdf) confirmed recovery at all 64 clock positions.

<a href="https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/assets/spi-master-layout.png"><img src="assets/spi-master-layout-crop.png" width="360" alt="Synopsys IC Compiler II routed layout for the SPI master course design" /></a>

### [Dual-Port RAM Design and RTL Verification](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design)

I wrote the Verilog testbench for our four-person team’s 16 × 8-bit RAM. The RTL passed 12 directed checks and [4,032 legal address and control cases](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.8/projects/dual-port-ram/tb/ram_sweep.sv). In [16 reset trials](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.8/docs/ram-reset.pdf), the outputs cleared and the stored words survived. The routed layout still has 84 design rule violations.

<a href="https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.8/assets/dual-port-ram-layout.png"><img src="assets/dual-port-ram-layout-crop.png" width="360" alt="Synopsys IC Compiler II layout for the 16-word dual-port RAM course design" /></a>

### [Cyclone V SoC FPGA Display Controller](https://github.com/lhlizdabezt/DoAnHeThongNhung)

I connected our five-person team’s Python TCP server on embedded Linux to the FPGA’s VHDL display logic. Sending `abc123` from a PC or Android client puts `ABC123` on the DE10-Standard’s six displays. The [worked example and 18 offline tests](https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/PROTOCOL.md) show how the server assembles split messages and maps each character to a register.

<a href="https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/assets/20260420_155346.jpg"><img src="assets/cyclone-v-board-preview.jpg" width="480" alt="DE10-Standard board showing the FPGA-driven seven-segment output" /></a>

### [AgriEye ESP32-CAM Prototype](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation)

I integrated TensorFlow Lite Micro, local video streaming, and microSD logging on the ESP32-CAM for a team of three. A [38-class INT8 candidate](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.4/project/agrieye/model-audit/MODEL_CARD.md) correctly classified 317 of 1,932 held-out field images (16.41%). We kept the original model in the firmware.

<a href="https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.4/project/agrieye/report/assets/camera_bench_20260820_102423.jpg"><img src="assets/agrieye-camera-bench-preview.jpg" width="480" alt="ESP32-CAM bench test with the camera aimed at a tomato image" /></a>

### [Vietnamese License Plate Recognition](https://github.com/lhlizdabezt/NhapMonAI)

As part of a seven-person team, a teammate and I built a Python and OpenCV desktop app and a local gate demo. Our [YOLOv9s detector](https://github.com/lhlizdabezt/NhapMonAI/blob/v1.1.5/scripts/check_detector_results.py) achieved 99.45% mean average precision at 0.50 IoU on 9,463 validation images. That score measures detection only. FastALPR read the characters.

<a href="https://github.com/lhlizdabezt/NhapMonAI/blob/v1.1.5/assets/alpr-pipeline-motion.gif"><img src="https://raw.githubusercontent.com/lhlizdabezt/NhapMonAI/v1.1.5/assets/alpr-pipeline-motion.gif" width="640" alt="License plate recognition workflow through YOLO detection, optical character recognition, and a LAN gate demonstration with a synthetic plate" /></a>

### [Automatic Modulation Classification](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification)

I combined a PyTorch convolutional neural network with a random forest trained on 18 signal features. On the same 1,320 held-out synthetic I/Q frames, the ensemble classified 970 correctly, up from 948 for the neural network alone. The [CPU replay](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.3/REPLAY.md) reproduces the gain of 1.67 percentage points.

<a href="https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.3/results/paired.pdf"><img src="https://raw.githubusercontent.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/v1.0.3/assets/readme/paired.png" width="680" alt="The ensemble corrected 60 errors and introduced 38 on 1,320 synthetic test frames. Eleven of the 22 additional correct predictions were for 8PSK." /></a>

## Contact

- [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com) | [+84 988 114 708](tel:+84988114708) | [WhatsApp](https://wa.me/84988114708) | [Zalo](https://zalo.me/84988114708)
- [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) | [YouTube](https://www.youtube.com/@lhlizdabezt) | [Instagram](https://www.instagram.com/lhlizdabezt) | [Facebook](https://www.facebook.com/wageseadrake) | [TikTok](https://www.tiktok.com/@wageseadrake)

[Resume source (Typst)](resume/Luong_Hai_Long_CV.typ)

![Profile views](https://komarev.com/ghpvc/?username=lhlizdabezt&label=Profile%20Views&color=0f766e&style=flat-square)
