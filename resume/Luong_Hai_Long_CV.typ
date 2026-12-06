// Adapted from skyzh/chicv (ab26f3d). https://github.com/skyzh/chicv
#set document(title: "Luong Hai Long | Resume", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 14mm, y: 14mm))
#set text(font: "Times New Roman", size: 11.3pt, lang: "en", region: "US", hyphenate: false)
#set par(leading: 0.41em, spacing: 0.67em)
#set list(body-indent: 0.48em, spacing: 0.22em)

#show link: underline
#show heading: set text(font: "Linux Biolinum")
#show heading.where(level: 1): set text(size: 23pt)
#show heading.where(level: 1): set block(below: 0.32em)
#show heading.where(level: 2): set text(size: 13pt)
#show heading.where(level: 2): set block(above: 0.9em, below: 0.55em)

#let chiline() = {
  v(-2pt)
  line(length: 100%, stroke: 0.6pt)
  v(0.5pt)
}

#let dated(label, date) = [#label #h(1fr) #text(size: 10.4pt, date)]

= Luong Hai Long

#text(size: 9.8pt)[Ho Chi Minh City, Vietnam |
#link("mailto:luonghailong.work@gmail.com")[luonghailong.work\@gmail.com] |
#link("tel:+84988114708")[+84 988 114 708] |
#link("https://github.com/lhlizdabezt")[github.com/lhlizdabezt] |
#link("https://www.linkedin.com/in/lhlizdabezt")[LinkedIn]]

== Summary
#chiline()

Electronics and telecommunications engineering student seeking internships in computer vision, machine learning, computer networking, or telecommunications. Projects span YOLO/OCR, PyTorch, and Cisco IOS.

== Education
#chiline()

#dated([*VNUHCM - University of Science*], [Started Sep 2022]) \
Bachelor of Engineering program in Electronics and Telecommunications Engineering (English-taught) \
Coursework in artificial intelligence, digital signal processing, and wireless communications.

== Skills
#chiline()

*Programming and tools* #h(5pt) Python, C, C++, MATLAB, Linux, Git, Jupyter, Kaggle \
*Computer vision and machine learning* #h(5pt) PyTorch, YOLO, OpenCV, optical character recognition (OCR), scikit-learn, TensorFlow Lite Micro \
*Networking and telecommunications* #h(5pt) TCP/IP, Ethernet, Cisco IOS, Packet Tracer, IPv4/IPv6, VLANs, OSPF, DHCP, NAT, BER simulation, OFDM, MIMO \
*Embedded systems* #h(5pt) ESP32, Cyclone V FPGA/SoC, embedded Linux, BLE, UART, I2C, SPI

== Projects
#chiline()

#dated([#link("https://github.com/lhlizdabezt/NhapMonAI")[*Vietnamese License Plate Recognition with YOLO and OCR*]], [Jan - Apr 2026])
- Co-developed a Python desktop app and a LAN-based plate allowlist demo with one teammate. The app runs image and video inference with OpenCV, FastALPR, and FFmpeg.
- Maintained Kaggle training records and releases for a seven-person course project. The YOLO detector reached 99.45% mAP at 0.50 IoU on the validation set.

#dated([#link("https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification")[*Automatic Modulation Classification*]], [Aug 2026])
- Built a six-class I/Q signal classifier using 18 digital signal processing features, a scikit-learn random forest, and a 1D convolutional neural network in PyTorch.
- Tuned model probability weights on the validation split, reaching 73.48% accuracy and 73.40% macro F1 on 1,320 held-out synthetic frames.

#dated([#link("https://github.com/lhlizdabezt/Network-Technology-Laboratory-2026")[*Cisco Packet Tracer Networking Labs*]], [Jun - Jul 2026])
- Configured six simulated Cisco networks and verified VLAN trunks, OSPF adjacencies, DHCP leases, NAT translations, and reachability using Cisco IOS.

#dated([#link("https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation")[*AgriEye ESP32-CAM Plant-Leaf Classification*]], [Aug 2026])
- Implemented ESP32-CAM streaming and microSD logging on a three-person team. Flagged a 38-class INT8 model for review after held-out field tests showed domain shift.

#dated([#link("https://github.com/lhlizdabezt/DoAnHeThongNhung")[*SoC Ethernet Controller on Intel DE10-Standard*]], [Jan - Apr 2026])
- Co-developed a Cyclone V controller on a five-person team. Routed TCP commands from PC and Android clients through embedded Linux to six seven-segment displays via the HPS-to-FPGA bridge.

== Experience
#chiline()

#dated([*BTP Holdings*], [Jan - Apr 2026]) \
Engineering Intern
- Documented appliance board inspection, post-repair checks, and supervised app-to-device connectivity testing during a 400-hour quality control and warranty-service internship.

#dated([*Anh Trung Smartphone Store*], [2023 - 2025]) \
Part-Time Repair Technician
- Diagnosed power, display, and storage faults in phones and PCs, and ran functional checks before handover.

#dated([*Xuan Anh Computer*], [Jul - Dec 2024]) \
Freelance Repair Technician
- Assembled desktop PCs and isolated graphics, storage, and peripheral faults through component testing.

#dated([*Robotics & IoT Club, VNUHCM - University of Science*], [Nov 2023 - Jul 2024]) \
Technical Team Member
- Assembled robotics prototypes and used C and Lua tests to isolate wiring, power, and firmware faults.
