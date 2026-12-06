// Adapted from skyzh/chicv at ab26f3d. https://github.com/skyzh/chicv
#set document(title: "Luong Hai Long | Resume", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 15mm, y: 13mm))
#set text(
  font: "Times New Roman",
  size: 11pt,
  lang: "en",
  region: "US",
  hyphenate: false,
)
#set par(leading: 0.52em, spacing: 0.5em)
#set list(body-indent: 0.5em, spacing: 0.24em)

#show link: underline
#show heading: set text(font: "Linux Biolinum")
#show heading.where(level: 1): set text(size: 24pt)
#show heading.where(level: 1): set block(below: 7pt)
#show heading.where(level: 2): set text(size: 13pt)
#show heading.where(level: 2): set block(above: 8pt, below: 2pt)

#let chiline() = {
  line(length: 100%, stroke: 0.6pt)
  v(4pt)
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

= Luong Hai Long

#text(size: 10pt)[Ho Chi Minh City, Vietnam |
  #link("mailto:luonghailong.work@gmail.com")[luonghailong.work\@gmail.com] |
  #link("tel:+84988114708")[+84 988 114 708] |
  #link("https://github.com/lhlizdabezt")[github.com/lhlizdabezt] |
  #link("https://www.linkedin.com/in/lhlizdabezt")[LinkedIn]]

== Summary
#chiline()

Electronics and telecommunications engineering student with projects in digital IC verification, FPGA and microcontroller integration, and computer vision. Seeking semiconductor, embedded electronics, or machine learning internships.

== Education
#chiline()

#dated([*VNUHCM - University of Science*], [Sep 2022 – Present])
#v(3pt)
Bachelor of Engineering, Electronics and Telecommunications Engineering (English-taught program) \
Coursework in electronic IC design, analog electronics, computer memory, and digital signal processing.

== Experience
#chiline()

#entry([*BTP Holdings*], [Jan – Apr 2026], role: [Engineering Intern])[
  - Documented appliance PCB inspections and post-repair functional checks. Supported supervised app-to-device connectivity tests during a 400-hour quality control and warranty-service internship.
]

#entry(
  [*Anh Trung Smartphone Store*],
  [2023 – 2025],
  role: [Part-Time Repair Technician],
)[
  - Isolated power, display, storage, and thermal faults in phones, laptops, and desktops. Replaced faulty components and verified device operation before handover.
]

#entry(
  [*Robotics & IoT Club, VNUHCM - University of Science*],
  [Nov 2023 – Jul 2024],
  role: [Technical Team Member],
)[
  - Assembled and tested circuit boards for student robots and IoT prototypes. Used C and Lua test routines to troubleshoot sensor wiring, power, and firmware during bring-up.
]

== Projects
#chiline()

#entry(
  [#link(
    "https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design",
  )[*Dual-Port RAM ASIC Design*]],
  [Jul 2026],
)[
  - Developed Verilog RTL and a self-checking testbench for a 16-word, 8-bit RAM on a four-person team. Passed all 12 VCS checks and matched all 160 Formality compare points after synthesis and routing.
]

#entry(
  [#link(
    "https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory",
  )[*SPI Master ASIC Design*]],
  [Aug 2026],
)[
  - Co-developed an 8-bit, full-duplex SPI Mode 0 master. Verified all eight directed transactions in RTL and post-route simulations and matched all 46 Formality compare points in a two-person lab project.
]

#entry(
  [#link(
    "https://github.com/lhlizdabezt/DoAnHeThongNhung",
  )[*Cyclone V SoC Ethernet Controller*]],
  [Jan – Apr 2026],
)[
  - Co-developed a DE10-Standard controller on a five-person team. Routed PC and Android TCP commands through embedded Linux and an HPS-to-FPGA bridge to six seven-segment displays.
]

#entry(
  [#link(
    "https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD",
  )[*BioHub Sensor Telemetry Prototype*]],
  [Nov 2026],
)[
  - Integrated STM32 pulse oximetry and AHT20/BH1750 sensor data into an ESP32 Wi-Fi dashboard. Used a Python USB serial bridge to log five readings to CSV.
]

#entry(
  [#link(
    "https://github.com/lhlizdabezt/NhapMonAI",
  )[*Vietnamese License Plate Recognition*]],
  [Jan – Apr 2026],
)[
  - Co-developed a Python image and video inference app and LAN demo on a seven-person team using OpenCV, FastALPR OCR, and FFmpeg. The YOLO plate detector scored 99.45% mAP at 0.50 IoU on validation data.
]

#entry(
  [#link(
    "https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification",
  )[*Automatic Modulation Classification*]],
  [Aug 2026],
)[
  - Combined a scikit-learn random forest with a PyTorch 1D CNN to classify six modulation types, reaching 73.48% accuracy and 73.40% macro F1 on 1,320 held-out synthetic I/Q frames.
]

== Technical Skills
#chiline()

*Digital IC design and EDA* — Verilog, VHDL, RTL simulation, synthesis, equivalence checking, place and route, Synopsys VCS, Design Compiler, Formality, IC Compiler II, Quartus Prime, LTspice \
*Embedded systems* — STM32, ESP32, Cyclone V FPGA/SoC, embedded Linux, UART, SPI, I2C, TCP/IP \
*Machine learning and computer vision* — PyTorch, scikit-learn, YOLO, OpenCV, OCR, Kaggle, Jupyter \
*Programming and tools* — C, C++, Python, MATLAB, Git
