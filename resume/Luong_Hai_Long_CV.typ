// ChiCV by Alex Chi, adapted from https://github.com/skyzh/chicv/tree/ab26f3d340ce0aeb27a5cc21a296fce28f9446c7
#set document(
  title: "Luong Hai Long | Engineering Resume",
  author: "Luong Hai Long",
)
#set page(paper: "a4", margin: (x: 14mm, y: 13mm))
#set text(
  font: "Times New Roman",
  size: 11pt,
  lang: "en",
  region: "US",
  hyphenate: false,
)
#set par(leading: 0.55em, spacing: 0.48em)
#set list(body-indent: 0.55em, spacing: 0.25em)

#show link: underline
#show heading: set text(font: "Linux Biolinum")
#show heading.where(level: 1): set text(size: 23pt)
#show heading.where(level: 1): set block(below: 7pt)
#show heading.where(level: 2): set text(size: 13pt)
#show heading.where(level: 2): set block(above: 7pt, below: 2pt)

#let chiline() = {
  v(2.25pt)
  line(length: 100%, stroke: 0.6pt)
  v(2.5pt)
}

#let dated(title, date) = grid(
  columns: (1fr, auto),
  column-gutter: 10pt,
  align: top,
  title, text(size: 10.4pt, date),
)

#let entry(title, date, role: none, body) = {
  block(width: 100%, breakable: false)[
    #dated(title, date)
    #if role != none {
      v(3pt)
      block(role)
    }
    #v(2.5pt)
    #body
  ]
  v(3pt)
}

#let skill(label, items) = [#strong(label)#h(0.5em)#items]

= Luong Hai Long

#text(size: 10.4pt)[Ho Chi Minh City, Vietnam |
  #link("mailto:luonghailong.work@gmail.com")[luonghailong.work\@gmail.com] |
  #link("tel:+84988114708")[+84 988 114 708] |
  #link("https://github.com/lhlizdabezt")[github.com/lhlizdabezt] |
  #link("https://www.linkedin.com/in/lhlizdabezt")[LinkedIn]]

== Professional Summary
#chiline()

Electronics and telecommunications engineering student seeking internships in semiconductors, embedded electronics, or applied machine learning. Project work spans digital IC design, firmware, and computer vision.

== Education
#chiline()

#dated(
  [*University of Science, Vietnam National University Ho Chi Minh City*],
  [Sep 2022 – Present],
)
#v(2pt)
Bachelor of Engineering, Electronics and Telecommunications Engineering (English-taught program)

== Technical Skills
#chiline()

#skill(
  [Digital IC Design],
  [Verilog, ASIC design flow, RTL verification, formal equivalence, static timing analysis],
) \
#skill(
  [EDA Tools],
  [Synopsys VCS, Design Compiler, Formality, IC Compiler II, Quartus Prime, LTspice],
) \
#skill(
  [FPGA and Firmware],
  [VHDL, Cyclone V, STM32, ESP32, embedded Linux, UART, I2C, SPI, BLE, TCP/IP],
) \
#skill(
  [Machine Learning and Computer Vision],
  [PyTorch, scikit-learn, YOLO, OpenCV, OCR, TensorFlow Lite Micro],
) \
#skill([Programming and Tools], [C, C++, Python, MATLAB, Jupyter, Kaggle, Git])

== Experience
#chiline()

#entry(
  link(
    "https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings",
  )[*BTP Holdings*],
  [Jan 2026 – Apr 2026],
  role: [Engineering Intern, Quality Control and Warranty Service],
)[
  - Logged appliance PCB inspection findings during a 400-hour internship. Supported post-repair functional tests and checked app-to-device connectivity under supervision.
]

#entry(
  [*Anh Trung Smartphone Store*],
  [2023 – 2025],
  role: [Repair Technician (Part-Time)],
)[
  - Diagnosed power, display, storage, and thermal faults in phones, laptops, and desktop PCs. Replaced faulty components and ran functional checks before returning devices.
]

#entry(
  [*Robotics & IoT Club, VNUHCM - University of Science*],
  [Nov 2023 – Jul 2024],
  role: [Technical Team Member],
)[
  - Assembled and tested circuit boards for robotics and IoT prototypes. Used C and Lua test routines to isolate wiring, power, and firmware faults during board bring-up.
]

== Projects
#chiline()

#entry(
  link(
    "https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design",
  )[*Dual-Port RAM ASIC Design*],
  [Jul 2026],
)[
  - Implemented a 16-word, 8-bit Verilog RAM and self-checking testbench on a four-person team. Passed all 12 VCS checks and matched 160 of 160 Formality compare points after synthesis and routing.
]

#entry(
  link(
    "https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory",
  )[*8-Bit SPI Master ASIC Design*],
  [Aug 2026],
)[
  - Co-developed a full-duplex SPI Mode 0 master in Verilog with one teammate. Passed all eight directed VCS transactions at RTL and in post-route simulation with SDF timing annotation.
]

#entry(
  link(
    "https://github.com/lhlizdabezt/DoAnHeThongNhung",
  )[*Cyclone V FPGA Ethernet Controller*],
  [Jan 2026 – Apr 2026],
)[
  - Co-developed a DE10-Standard prototype on a five-person team. Routed PC and Android TCP commands through embedded Linux and the HPS-to-FPGA bridge to six seven-segment displays.
]

#entry(
  link(
    "https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD",
  )[*BioHub Sensor Telemetry*],
  [Nov 2026],
)[
  - Integrated STM32 and ESP32 with a Python serial bridge. Bench-tested CSV logging and a Wi-Fi dashboard for five sensor readings, including telemetry recovery after serial disconnects.
]

#entry(
  link(
    "https://github.com/lhlizdabezt/NhapMonAI",
  )[*Vietnamese License Plate Recognition*],
  [Jan 2026 – Apr 2026],
)[
  - Co-developed a Python desktop app and LAN demo with OpenCV and FastALPR for optical character recognition. The seven-person team’s YOLO detector reached 99.45% mAP at 0.50 IoU on the validation set.
]

#entry(
  link(
    "https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation",
  )[*AgriEye ESP32-CAM Plant-Leaf Classification*],
  [Aug 2026],
)[
  - On a three-person team, integrated TensorFlow Lite Micro inference for 38 leaf classes on ESP32-CAM. Held back the INT8 candidate after it reached 16.41% accuracy on held-out field images.
]

#entry(
  link(
    "https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification",
  )[*Automatic Modulation Classification*],
  [Aug 2026],
)[
  - Fused predictions from a scikit-learn random forest and PyTorch 1D CNN for six modulation classes. Measured 73.48% accuracy and 73.40% macro F1 on 1,320 held-out synthetic I/Q frames.
]
