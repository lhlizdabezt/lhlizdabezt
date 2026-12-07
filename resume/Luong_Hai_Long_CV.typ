// Adapted from Alex Chi's ChiCV (MIT), https://github.com/skyzh/chicv/tree/ab26f3d340ce0aeb27a5cc21a296fce28f9446c7
#set document(
  title: "Luong Hai Long | Engineering Resume",
  author: "Luong Hai Long",
)
#set page(paper: "a4", margin: (x: 14mm, y: 13mm))
#set text(font: "Times New Roman", size: 11pt, lang: "en", region: "US", hyphenate: false)
#set par(leading: 0.54em, spacing: 0.48em)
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
  column-gutter: 12pt,
  align: top,
  title, text(size: 10.4pt, date),
)

#let entry(title, date, role: none, body) = {
  block(width: 100%, breakable: false)[
    #dated(title, date)
    #if role != none {
      v(2pt)
      block(role)
    }
    #v(2.5pt)
    #body
  ]
  v(3pt)
}

= Luong Hai Long

#text(size: 10.4pt)[
  Ho Chi Minh City, Vietnam |
  #link("mailto:luonghailong.work@gmail.com")[luonghailong.work\@gmail.com] |
  #link("tel:+84988114708")[+84 988 114 708] \
  #link("https://github.com/lhlizdabezt")[github.com/lhlizdabezt] |
  #link("https://www.linkedin.com/in/lhlizdabezt")[linkedin.com/in/lhlizdabezt]
]

== Professional Summary
#chiline()

Electronics and telecommunications engineering student with project experience in digital integrated circuit (IC) design, embedded firmware, and Python model evaluation. Seeking entry-level roles in semiconductor engineering, embedded electronics, machine learning, or computer vision.

== Education
#chiline()

#dated(
  [*University of Science, Vietnam National University Ho Chi Minh City*],
  [Sep 2022 – Present],
)
#v(2pt)
Bachelor of Science in Electronics and Telecommunications Engineering (High-Quality Program)

== Projects
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design")[*Dual-Port RAM ASIC Design*],
  [Jul 2026],
)[
  - Developed Verilog RTL and a self-checking testbench for a 16-word, 8-bit dual-port RAM on a four-person team. Passed 12/12 VCS checks and matched 160/160 Formality compare points after synthesis and routing.
]

#entry(
  link("https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory")[*8-Bit SPI Master ASIC Design*],
  [Jul 2026 – Aug 2026],
)[
  - Co-developed a full-duplex Verilog SPI Mode 0 master with a 12.5 MHz serial clock. Verified 8/8 directed VCS transactions at RTL and after routing with SDF timing annotation.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnHeThongNhung")[*Cyclone V SoC FPGA Ethernet Controller*],
  [Jan 2026 – Apr 2026],
)[
  - Integrated a TCP service on embedded Linux with VHDL peripherals on a five-person team. Routed text from PC and Android clients through the HPS-to-FPGA bridge to six seven-segment displays.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD")[*BioHub Embedded Sensor Telemetry*],
  [Nov 2026 – Dec 2026],
)[
  - Built a two-port Python serial bridge for STM32 and ESP32. Logged five signals to CSV, streamed data to an ESP32 Wi-Fi dashboard, and verified STM32 telemetry recovery after a bridge restart.
]

#entry(
  link("https://github.com/lhlizdabezt/NhapMonAI")[*Vietnamese License Plate Recognition*],
  [Jan 2026 – Apr 2026],
)[
  - Co-developed a Python/OpenCV desktop app with FastALPR OCR and a LAN gate demo on a seven-person team. The YOLO detector achieved 99.45% mean average precision at 0.50 IoU on validation data.
]

#entry(
  link("https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification")[*Automatic Modulation Classification*],
  [Aug 2026],
)[
  - Fused predictions from a scikit-learn random forest and a PyTorch 1D CNN for six modulation classes. Achieved 73.48% accuracy and 73.40% macro F1 on 1,320 held-out synthetic I/Q frames.
]

== Experience
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings")[*BTP Holdings*],
  [Jan 2026 – Apr 2026],
  role: [Engineering Intern, Quality Control and Warranty Service],
)[
  - Documented printed circuit board (PCB) faults during a 400-hour appliance service internship. Supported supervised post-repair functional tests and device-to-app connectivity checks.
]

#entry(
  [*Anh Trung Smartphone Store*],
  [2023 – 2025],
  role: [Repair Technician (Part-Time)],
)[
  - Diagnosed power, display, storage, and thermal faults in phones and PCs. Replaced failed components and verified device operation before customer handoff.
]

#entry(
  [*Robotics & IoT Club, VNUHCM - University of Science*],
  [Nov 2023 – Jul 2024],
  role: [Technical Team Member],
)[
  - Assembled circuit boards for robotics and IoT prototypes. Used C and Lua test routines to check device behavior and traced wiring, power, and firmware faults during board bring-up.
]

== Technical Skills
#chiline()

*Digital IC Design* — Verilog RTL, synthesis, formal equivalence, place and route, static timing analysis \
*EDA Tools* — Synopsys VCS, Design Compiler, Formality, IC Compiler II, Quartus Prime, LTspice \
*Embedded and FPGA* — VHDL, Cyclone V, STM32, ESP32, embedded Linux, UART, I2C, SPI, BLE, TCP/IP \
*Machine Learning and Computer Vision* — PyTorch, scikit-learn, YOLO, OpenCV, OCR \
*Programming and Tools* — C, C++, Python, MATLAB, Git, Jupyter, Kaggle
