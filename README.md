# Luong Hai Long

[Engineering Resume (PDF)](resume/Luong_Hai_Long_CV.pdf)

![Profile Views Counter](https://komarev.com/ghpvc/?username=lhlizdabezt&label=Profile%20Views&color=0f766e&style=flat-square)

## About

I study Electronics and Telecommunications Engineering at the University of Science, Vietnam National University Ho Chi Minh City. In my digital IC coursework, I wrote Verilog RTL and testbenches and used Synopsys Formality to check equivalence after synthesis and routing. My other projects include [BioHub sensor telemetry](https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD) and model evaluations for computer vision and radio signals.

I am seeking entry-level roles in digital IC design and verification, semiconductors, embedded firmware, machine learning, or computer vision.

## Featured Repositories

### [8-Bit SPI Master ASIC Design](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory)

Co-developed an 8-bit, full-duplex SPI Mode 0 master in Verilog on a two-person team. The 12.5 MHz default clock configuration passed eight directed transactions in RTL and post-route simulation. Synopsys Formality matched all 46 compare points after synthesis and routing.

<a href="https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.2/assets/spi-master-layout.png"><img src="assets/spi-master-layout-crop.png" width="360" alt="Synopsys IC Compiler II routed layout for the SPI master course design" /></a>

### [Synchronous Dual-Port RAM ASIC Design](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design)

Co-developed the Verilog RTL and self-checking testbench for a 16-word by 8-bit synchronous, read-first dual-port RAM on a four-person team. The design passed 12 RTL checks, and Synopsys Formality matched all 160 compare points after synthesis and routing. The [semiconductor coursework report](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/tree/v1.0.5/coursework/semiconductor-device-analysis) covers 11 analyses of devices and CMOS timing.

<a href="https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.4/assets/dual-port-ram-layout.png"><img src="assets/dual-port-ram-layout-crop.png" width="360" alt="Synopsys IC Compiler II layout for the 16-word dual-port RAM course design" /></a>

### [Cyclone V SoC Ethernet Controller](https://github.com/lhlizdabezt/DoAnHeThongNhung)

Our five-person team used a Linux TCP service to receive text over Ethernet from PC and Android clients. The service wrote the display commands through the HPS-to-FPGA bridge to drive six seven-segment displays on the DE10-Standard.

<a href="https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.10/assets/20260420_155346.jpg"><img src="assets/cyclone-v-board-preview.jpg" width="480" alt="DE10-Standard board showing the FPGA-driven seven-segment output" /></a>

### [AgriEye ESP32-CAM Prototype](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation)

Developed the ESP32-CAM subsystem for a three-person course project, with TensorFlow Lite Micro inference, a local camera interface, and microSD logging. The 38-class INT8 candidate scored 16.41% accuracy on held-out field images and was excluded from the firmware release.

<a href="https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.3/project/agrieye/report/assets/camera_bench_20260820_102423.jpg"><img src="assets/agrieye-camera-bench-preview.jpg" width="480" alt="ESP32-CAM bench test with the camera aimed at a tomato image" /></a>

### [Vietnamese License Plate Recognition](https://github.com/lhlizdabezt/NhapMonAI)

Co-developed a Python desktop application and LAN gate demo that combined YOLO detection with optical character recognition in a seven-person course project. The plate detector achieved 99.45% mean average precision at an intersection-over-union threshold of 0.50 on the validation split.

<a href="https://github.com/lhlizdabezt/NhapMonAI/blob/v1.1.4/assets/alpr-pipeline-motion.gif"><img src="https://raw.githubusercontent.com/lhlizdabezt/NhapMonAI/v1.1.4/assets/alpr-pipeline-motion.gif" width="640" alt="License plate recognition workflow through YOLO detection, optical character recognition, and a LAN gate demonstration with a synthetic plate" /></a>

### [Automatic Modulation Classification](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification)

Compared a random forest using 18 signal-processing features with a PyTorch 1D convolutional neural network. Combining their predictions produced 73.48% accuracy and 73.40% macro F1 across six modulation classes on 1,320 held-out synthetic I/Q frames.

<a href="https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.1/assets/readme/hybrid_confusion_matrix.png"><img src="https://raw.githubusercontent.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/v1.0.1/assets/readme/hybrid_confusion_matrix.png" width="540" alt="Row-normalized confusion matrix for the hybrid classifier across six modulation classes" /></a>

## Contact

- [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com), [LinkedIn](https://www.linkedin.com/in/lhlizdabezt), and [+84 988 114 708](tel:+84988114708)
- [WhatsApp](https://wa.me/84988114708), [Zalo](https://zalo.me/84988114708), [YouTube](https://www.youtube.com/@lhlizdabezt), [Instagram](https://www.instagram.com/lhlizdabezt), [Facebook](https://www.facebook.com/wageseadrake), and [TikTok](https://www.tiktok.com/@wageseadrake)

[Resume source (Typst)](resume/Luong_Hai_Long_CV.typ) and [portfolio guide](docs/PORTFOLIO_GUIDE.md)
