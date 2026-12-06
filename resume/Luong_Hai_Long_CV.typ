// Adapted from skyzh/chicv at ab26f3d. https://github.com/skyzh/chicv
#set document(title: "Luong Hai Long - Engineering Resume", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 14mm, y: 13mm))
#set text(font: "Times New Roman", size: 11pt, lang: "en", region: "US", hyphenate: false)
#set par(leading: 0.55em, spacing: 0.48em)
#set list(body-indent: 0.5em, spacing: 0.25em)

#show link: underline
#show heading: set text(font: "Linux Biolinum")
#show heading.where(level: 1): set text(size: 23pt)
#show heading.where(level: 1): set block(below: 7pt)
#show heading.where(level: 2): set text(size: 13pt)
#show heading.where(level: 2): set block(above: 7pt, below: 2pt)

#let chiline() = {
  line(length: 100%, stroke: 0.6pt)
  v(3pt)
}

#let dated(title, date) = grid(
  columns: (1fr, auto),
  column-gutter: 10pt,
  align: top,
  title,
  text(size: 10.4pt, date),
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
  #link("https://github.com/lhlizdabezt")[GitHub] |
  #link("https://www.linkedin.com/in/lhlizdabezt")[LinkedIn]]

== Summary
#chiline()

Electronics and telecommunications engineering student with digital IC design, embedded systems, and computer vision projects. Seeking internships in semiconductor design, embedded electronics, or machine learning.

== Education
#chiline()

#dated([*VNUHCM - University of Science*], [Sep 2022 – Present])
#v(2pt)
Bachelor of Engineering in Electronics and Telecommunications Engineering (English-taught program)

== Technical Skills
#chiline()

*Digital IC design* — Verilog, RTL verification, synthesis, formal equivalence, place and route, SDF simulation \
*EDA and FPGA tools* — Synopsys VCS, Design Compiler, Formality, IC Compiler II, Quartus Prime, LTspice \
*Embedded systems* — VHDL, Cyclone V SoC, STM32, ESP32, embedded Linux, UART, SPI, I2C, TCP/IP \
*Machine learning and vision* — PyTorch, scikit-learn, TensorFlow Lite Micro, YOLO, OpenCV, OCR, Kaggle \
*Programming and tools* — C, C++, Python, MATLAB, Jupyter, Git

== Experience
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings")[*BTP Holdings*],
  [Jan – Apr 2026],
  role: [Engineering Intern, Quality Control and Warranty Service],
)[
  - Documented appliance PCB inspections and post-repair functional checks. Assisted with supervised app-to-device connectivity tests during a 400-hour internship.
]

#entry([*Anh Trung Smartphone Store*], [2023 – 2025], role: [Part-Time Repair Technician])[
  - Diagnosed power, display, storage, and thermal faults in phones and PCs. Replaced faulty components and verified operation before handover.
]

#entry(
  [*Robotics & IoT Club, VNUHCM - University of Science*],
  [Nov 2023 – Jul 2024],
  role: [Technical Team Member],
)[
  - Assembled prototype circuit boards and used C and Lua test routines to troubleshoot sensor wiring, power delivery, and firmware during bring-up.
]

== Projects
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design")[*Dual-Port RAM ASIC*],
  [Jul 2026],
)[
  - Developed Verilog RTL and a self-checking testbench for a 16-word, 8-bit RAM on a four-person team. Passed 12/12 VCS checks and matched 160/160 Formality points after synthesis and routing.
]

#entry(
  link("https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory")[*SPI Master ASIC*],
  [Aug 2026],
)[
  - Co-developed an 8-bit full-duplex SPI Mode 0 master in Verilog. The two-person team's design passed 8/8 directed transactions in both RTL and post-route SDF simulation.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnHeThongNhung")[*Cyclone V FPGA Ethernet Controller*],
  [Jan – Apr 2026],
)[
  - Co-developed a DE10-Standard prototype in a five-person team. Routed TCP commands from PC and Android clients through embedded Linux to six FPGA-driven seven-segment displays.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD")[*BioHub Sensor Telemetry*],
  [Nov 2026],
)[
  - Integrated STM32/MAX30100 and ESP32/AHT20/BH1750 sensor nodes through a Python serial bridge. Logged five pulse oximetry and environmental readings to CSV and served a local Wi-Fi dashboard.
]

#entry(
  link("https://github.com/lhlizdabezt/NhapMonAI")[*Vietnamese License Plate Recognition*],
  [Jan – Apr 2026],
)[
  - Co-developed Python image/video inference and a LAN demo with OpenCV, FastALPR OCR, and FFmpeg. The seven-person team's YOLO detector reached 99.45% mAP at 0.50 IoU on validation data.
]

#entry(
  link("https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation")[*AgriEye ESP32-CAM Plant-Leaf Classification*],
  [Aug 2026],
)[
  - Implemented camera capture and TensorFlow Lite Micro inference for a 38-class prototype on a three-person team. Flagged the INT8 model for review after measuring 16.41% accuracy on held-out field images.
]

#entry(
  link("https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification")[*Automatic Modulation Classification*],
  [Aug 2026],
)[
  - Combined a scikit-learn random forest and PyTorch 1D CNN to classify six modulation schemes. Reached 73.48% accuracy and 73.40% macro F1 on 1,320 held-out synthetic I/Q frames.
]
