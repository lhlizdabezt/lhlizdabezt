# Luong Hai Long

[Resume (PDF)](resume/Luong_Hai_Long_CV.pdf) | [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) | [Email](mailto:luonghailong.work@gmail.com)

![Profile views](https://komarev.com/ghpvc/?username=lhlizdabezt&label=Profile%20Views&color=0f766e&style=flat-square)

## About

I study Electronics and Telecommunications Engineering at the University of Science, Vietnam National University Ho Chi Minh City. I am looking for an entry-level role in digital IC design and verification, semiconductor engineering, embedded electronics, machine learning, or computer vision.

My work includes writing self-checking Verilog testbenches, connecting STM32 and ESP32 boards in [BioHub](https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD/tree/v1.3.2/biohub), and testing how well image classifiers perform on field data.

## Featured Repositories

### [8-Bit SPI Master ASIC Design](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory)

I designed an 8-bit Verilog SPI master with one teammate. At a 12.5 MHz serial clock, all eight full-duplex Mode 0 transfers passed in RTL and post-route simulation. Synopsys Formality matched all 46 compare points after synthesis and again after routing.

<a href="https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.2/assets/spi-master-layout.png"><img src="assets/spi-master-layout-crop.png" width="360" alt="Synopsys IC Compiler II routed layout for the SPI master course design" /></a>

### [Synchronous Dual-Port RAM ASIC Design](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design)

Our four-person team built a 16-word, 8-bit RAM in Verilog. The testbench checked independent reads and read-first behavior across ports. All 12 functional checks passed. Formality matched 160 of 160 points after synthesis and again after routing. The [device analysis report](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/tree/v1.0.5/coursework/semiconductor-device-analysis) covers CMOS timing and semiconductor devices.

<a href="https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.4/assets/dual-port-ram-layout.png"><img src="assets/dual-port-ram-layout-crop.png" width="360" alt="Synopsys IC Compiler II layout for the 16-word dual-port RAM course design" /></a>

### [Cyclone V SoC Ethernet Controller](https://github.com/lhlizdabezt/DoAnHeThongNhung)

Our five-person team connected PC and Android clients to a DE10-Standard board. A Linux service validates up to six characters per TCP message and writes to memory-mapped registers through the HPS-to-FPGA bridge. The FPGA drives six seven-segment displays.

<a href="https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.10/assets/20260420_155346.jpg"><img src="assets/cyclone-v-board-preview.jpg" width="480" alt="DE10-Standard board showing the FPGA-driven seven-segment output" /></a>

### [AgriEye ESP32-CAM Prototype](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation)

I developed the camera subsystem for a three-person project, including a local video stream, TensorFlow Lite Micro inference, and microSD logging. The team kept the previous model in the firmware after a 38-class INT8 candidate scored 16.41% accuracy on held-out field images.

<a href="https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.3/project/agrieye/report/assets/camera_bench_20260820_102423.jpg"><img src="assets/agrieye-camera-bench-preview.jpg" width="480" alt="ESP32-CAM bench test with the camera aimed at a tomato image" /></a>

### [Vietnamese License Plate Recognition](https://github.com/lhlizdabezt/NhapMonAI)

I co-developed the Python and OpenCV desktop app and a local gate demo for a seven-person team. The YOLO detector reached 99.45% mean average precision at 0.50 IoU on the validation set. This result measures plate localization. A separate OCR step reads the characters.

<a href="https://github.com/lhlizdabezt/NhapMonAI/blob/v1.1.4/assets/alpr-pipeline-motion.gif"><img src="https://raw.githubusercontent.com/lhlizdabezt/NhapMonAI/v1.1.4/assets/alpr-pipeline-motion.gif" width="640" alt="License plate recognition workflow through YOLO detection, optical character recognition, and a LAN gate demonstration with a synthetic plate" /></a>

### [Automatic Modulation Classification](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification)

I combined a random forest trained on 18 signal features with a PyTorch 1D convolutional neural network. After selecting the weights on validation data, I tested the models on 1,320 held-out synthetic I/Q frames. The ensemble improved six-class accuracy from 71.82% for the CNN alone to 73.48%.

<a href="https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.1/assets/readme/hybrid_confusion_matrix.png"><img src="https://raw.githubusercontent.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/v1.0.1/assets/readme/hybrid_confusion_matrix.png" width="540" alt="Row-normalized confusion matrix for the hybrid classifier across six modulation classes" /></a>

## Contact

- [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com) | [+84 988 114 708](tel:+84988114708) | [WhatsApp](https://wa.me/84988114708) | [Zalo](https://zalo.me/84988114708)
- [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) | [YouTube](https://www.youtube.com/@lhlizdabezt) | [Instagram](https://www.instagram.com/lhlizdabezt) | [Facebook](https://www.facebook.com/wageseadrake) | [TikTok](https://www.tiktok.com/@wageseadrake)

[Resume source (Typst)](resume/Luong_Hai_Long_CV.typ) | [Portfolio guide](docs/PORTFOLIO_GUIDE.md)
