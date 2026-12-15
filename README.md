# ![Luong Hai Long, engineering portfolio. SPI test vector with transmit byte A5 and receive byte 3C.](assets/profile-hero.svg)

[Resume (PDF)](resume/Luong_Hai_Long_CV.pdf) · [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) · [Email](mailto:luonghailong.work@gmail.com) · [Project guide](docs/PORTFOLIO_GUIDE.md)

## About

I study Electronics and Telecommunications Engineering at the University of Science, Vietnam National University Ho Chi Minh City. I’m seeking an entry-level role in digital IC design, ASIC verification, embedded systems, machine learning, or computer vision.

My undergraduate research focuses on digital circuits. In the lab, I write Verilog testbenches and check designs after synthesis and routing. I also built the Python bridge for [BioHub](https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD/tree/v1.3.2/biohub), which logs five STM32 and ESP32 sensor readings and clears stale data when a connection drops.

## Featured Repositories

### [8-Bit SPI Master ASIC Design](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory)

My teammate and I designed a Verilog SPI Mode 0 master. All eight full-duplex transfers passed at 12.5 MHz in RTL and post-route simulations. The first test sent 0xA5 and received 0x3C, the two bytes shown in the banner.

<a href="https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.2/assets/spi-master-layout.png"><img src="assets/spi-master-layout-crop.png" width="360" alt="Synopsys IC Compiler II routed layout for the SPI master course design" /></a>

### [Synchronous Dual-Port RAM ASIC Design](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design)

I wrote a self-checking Verilog testbench for our four-person team’s 16-word, 8-bit memory. All 12 checks passed, including reads during writes. Formality matched all 160 compare points after synthesis and again after routing. The layout still had 84 design rule violations.

<a href="https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.4/assets/dual-port-ram-layout.png"><img src="assets/dual-port-ram-layout-crop.png" width="360" alt="Synopsys IC Compiler II layout for the 16-word dual-port RAM course design" /></a>

### [Cyclone V SoC Ethernet Controller](https://github.com/lhlizdabezt/DoAnHeThongNhung)

Our five-person team built a display controller on the DE10-Standard. A Linux service receives TCP messages from PC and Android clients and writes six character codes to FPGA registers. The VHDL design drives the displays shown below.

<a href="https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.10/assets/20260420_155346.jpg"><img src="assets/cyclone-v-board-preview.jpg" width="480" alt="DE10-Standard board showing the FPGA-driven seven-segment output" /></a>

### [AgriEye ESP32-CAM Prototype](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation)

I built the camera subsystem for a three-person team using TensorFlow Lite Micro, local video streaming, and microSD logging. A 38-class INT8 candidate reached only 16.41% accuracy on held-out field images, so we kept the existing model in the firmware.

<a href="https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.3/project/agrieye/report/assets/camera_bench_20260820_102423.jpg"><img src="assets/agrieye-camera-bench-preview.jpg" width="480" alt="ESP32-CAM bench test with the camera aimed at a tomato image" /></a>

### [Vietnamese License Plate Recognition](https://github.com/lhlizdabezt/NhapMonAI)

I co-developed a Python and OpenCV app and a local gate demo on a seven-person team. The YOLO detector achieved 99.45% mean average precision at 0.50 IoU on the validation set. FastALPR reads the characters in a separate step.

<a href="https://github.com/lhlizdabezt/NhapMonAI/blob/v1.1.4/assets/alpr-pipeline-motion.gif"><img src="https://raw.githubusercontent.com/lhlizdabezt/NhapMonAI/v1.1.4/assets/alpr-pipeline-motion.gif" width="640" alt="License plate recognition workflow through YOLO detection, optical character recognition, and a LAN gate demonstration with a synthetic plate" /></a>

### [Automatic Modulation Classification](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification)

I combined a PyTorch convolutional neural network with a random forest trained on 18 signal features. After tuning the weights on validation data, I measured 73.48% accuracy on 1,320 held-out synthetic frames, up from 71.82% for the neural network alone.

<a href="https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.1/assets/readme/hybrid_confusion_matrix.png"><img src="https://raw.githubusercontent.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/v1.0.1/assets/readme/hybrid_confusion_matrix.png" width="540" alt="Row-normalized confusion matrix for the hybrid classifier across six modulation classes" /></a>

## Contact

- [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com) | [+84 988 114 708](tel:+84988114708) | [WhatsApp](https://wa.me/84988114708) | [Zalo](https://zalo.me/84988114708)
- [LinkedIn](https://www.linkedin.com/in/lhlizdabezt) | [YouTube](https://www.youtube.com/@lhlizdabezt) | [Instagram](https://www.instagram.com/lhlizdabezt) | [Facebook](https://www.facebook.com/wageseadrake) | [TikTok](https://www.tiktok.com/@wageseadrake)

[Resume source (Typst)](resume/Luong_Hai_Long_CV.typ)

![Profile views](https://komarev.com/ghpvc/?username=lhlizdabezt&label=Profile%20Views&color=0f766e&style=flat-square)
