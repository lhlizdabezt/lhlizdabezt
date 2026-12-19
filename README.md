# ![Luong Hai Long, engineering portfolio. SPI test vector with transmit byte A5 and receive byte 3C.](assets/profile-hero.svg)

[Resume (PDF)](resume/Luong_Hai_Long_CV.pdf) · [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) · [Email](mailto:luonghailong.work@gmail.com) · [Project guide](docs/PORTFOLIO_GUIDE.md)

## About

I study Electronics and Telecommunications Engineering at the University of Science, Vietnam National University Ho Chi Minh City. My undergraduate research focuses on digital IC design and verification. I’m seeking entry-level roles in semiconductor engineering, embedded systems, machine learning, or computer vision.

At [BTP Holdings](https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings), I documented appliance faults and PCB inspections during a 400-hour quality control and warranty internship. In my [BioHub bench test](https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD/blob/v1.3.3/biohub/docs/bench-verification.md), stopping the Python bridge cleared stale STM32 readings while the ESP32 continued reporting temperature, humidity, and light.

## Featured Repositories

### [8-Bit SPI Master ASIC Design](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory)

My teammate and I designed a full-duplex SPI Mode 0 master in Verilog. Eight transfers passed at 12.5 MHz in Synopsys VCS at RTL and after routing. A [separate RTL simulation](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/projects/spi-master-asic/Sim/RTL/spi_byte_sweep.sv) tested all 65,536 byte pairs at divider 4. The [reset tests](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/docs/spi-control.pdf) confirmed recovery at all 64 clock positions.

<a href="https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/assets/spi-master-layout.png"><img src="assets/spi-master-layout-crop.png" width="360" alt="Synopsys IC Compiler II routed layout for the SPI master course design" /></a>

### [Dual-Port RAM Design and RTL Verification](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design)

I wrote the self-checking Verilog testbench for our four-person team’s 16 × 8-bit RAM. When one port writes and the other reads the same address, the reader sees the previous value. The RTL passed 12 directed checks and [4,032 address and control cases](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.7/projects/dual-port-ram/tb/ram_sweep.sv). The routed layout had 84 unresolved design rule violations.

<a href="https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.7/assets/dual-port-ram-layout.png"><img src="assets/dual-port-ram-layout-crop.png" width="360" alt="Synopsys IC Compiler II layout for the 16-word dual-port RAM course design" /></a>

### [Cyclone V SoC FPGA Display Controller](https://github.com/lhlizdabezt/DoAnHeThongNhung)

On a five-person team, I integrated a Python TCP server on embedded Linux with VHDL display logic. Send `abc123` from a PC or Android client and the DE10-Standard displays `ABC123`. The [worked example and 18 offline tests](https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/PROTOCOL.md) show how the server assembles split messages and maps each character to a register.

<a href="https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/assets/20260420_155346.jpg"><img src="assets/cyclone-v-board-preview.jpg" width="480" alt="DE10-Standard board showing the FPGA-driven seven-segment output" /></a>

### [AgriEye ESP32-CAM Prototype](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation)

I integrated TensorFlow Lite Micro, local video streaming, and microSD logging on the ESP32-CAM for a team of three. A [38-class INT8 model](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.4/project/agrieye/model-audit/MODEL_CARD.md) classified only 317 of 1,932 held-out field images correctly (16.41%). We kept the original model in the firmware.

<a href="https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.4/project/agrieye/report/assets/camera_bench_20260820_102423.jpg"><img src="assets/agrieye-camera-bench-preview.jpg" width="480" alt="ESP32-CAM bench test with the camera aimed at a tomato image" /></a>

### [Vietnamese License Plate Recognition](https://github.com/lhlizdabezt/NhapMonAI)

A teammate and I built the Python and OpenCV desktop app and a local gate demo for our team of seven. Our [YOLOv9s detector](https://github.com/lhlizdabezt/NhapMonAI/blob/v1.1.5/scripts/check_detector_results.py) achieved 99.45% mean average precision at 0.50 IoU on 9,463 validation images. That score measures detection only. FastALPR read the characters.

<a href="https://github.com/lhlizdabezt/NhapMonAI/blob/v1.1.5/assets/alpr-pipeline-motion.gif"><img src="https://raw.githubusercontent.com/lhlizdabezt/NhapMonAI/v1.1.5/assets/alpr-pipeline-motion.gif" width="640" alt="License plate recognition workflow through YOLO detection, optical character recognition, and a LAN gate demonstration with a synthetic plate" /></a>

### [Automatic Modulation Classification](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification)

I combined a PyTorch convolutional neural network with a random forest trained on 18 signal features. On 1,320 held-out synthetic I/Q frames, the ensemble classified 970 correctly, compared with 948 for the neural network alone. The [frame-by-frame comparison](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.2/qa/compare_predictions.py) shows 60 corrections and 38 new errors, a net gain of 1.67 percentage points.

<a href="https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.2/assets/readme/hybrid_confusion_matrix.png"><img src="https://raw.githubusercontent.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/v1.0.2/assets/readme/hybrid_confusion_matrix.png" width="540" alt="Row-normalized confusion matrix for the hybrid classifier across six modulation classes" /></a>

## Contact

- [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com) | [+84 988 114 708](tel:+84988114708) | [WhatsApp](https://wa.me/84988114708) | [Zalo](https://zalo.me/84988114708)
- [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) | [YouTube](https://www.youtube.com/@lhlizdabezt) | [Instagram](https://www.instagram.com/lhlizdabezt) | [Facebook](https://www.facebook.com/wageseadrake) | [TikTok](https://www.tiktok.com/@wageseadrake)

[Resume source (Typst)](resume/Luong_Hai_Long_CV.typ)

![Profile views](https://komarev.com/ghpvc/?username=lhlizdabezt&label=Profile%20Views&color=0f766e&style=flat-square)
