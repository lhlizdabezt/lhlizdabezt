// Adapted from skyzh/chicv (MIT), commit ab26f3d340ce0aeb27a5cc21a296fce28f9446c7.
// https://github.com/skyzh/chicv
#set document(title: "Luong Hai Long | Engineering Resume", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 14mm, y: 13mm))
#set text(font: "Times New Roman", size: 11pt, lang: "en", region: "US", hyphenate: false, ligatures: false)
#set par(leading: 0.55em, spacing: 0.5em)
#set list(body-indent: 0.55em, spacing: 0.25em)
#show link: underline
#show heading: set text(font: "Linux Biolinum")
#show heading.where(level: 1): set text(size: 22pt)
#show heading.where(level: 1): set block(below: 6pt)
#show heading.where(level: 2): set text(size: 13pt)
#show heading.where(level: 2): set block(above: 7pt, below: 2pt)

#let chiline() = {
  v(2.25pt)
  line(length: 100%, stroke: 0.6pt)
  v(2.5pt)
}

// Keep the date in the same paragraph as the title for text extraction.
#let dated(title, date) = block(width: 100%)[#title #h(1fr) #text(size: 10.5pt, date)]
#let entry(title, date, role: none, body) = {
  block(width: 100%, breakable: false)[
    #dated(title, date)
    #if role != none {
      v(2.5pt)
      block(role)
    }
    #v(2.75pt)
    #body
  ]
  v(4pt)
}

= Luong Hai Long

#text(size: 10.5pt)[
  Ho Chi Minh City, Vietnam |
  #link("mailto:luonghailong.work@gmail.com")[luonghailong.work\@gmail.com] |
  #link("tel:+84988114708")[+84 988 114 708] \
  #link("https://github.com/lhlizdabezt")[github.com/lhlizdabezt] |
  #link("https://www.linkedin.com/in/lhlizdabezt")[linkedin.com/in/lhlizdabezt]
]

== Professional Summary
#chiline()

Electronics student with experience in Verilog RTL verification and STM32 firmware. Seeking entry-level roles in digital IC design, semiconductor verification, embedded systems, machine learning, or computer vision.

== Education
#chiline()

#dated(
  [*University of Science, Vietnam National University Ho Chi Minh City*],
  [Sep 2022 – Present],
)
#v(2.5pt)
Bachelor of Science in Electronics and Telecommunications Engineering, High-Quality Program (in progress) \
*Coursework* | Integrated Circuit Design Laboratory (9.6/10), Embedded Systems, Digital Signal Processing \
*Undergraduate Researcher* | Digital IC design and verification, Department of Electronics #h(1fr) #text(size: 10.5pt)[Apr 2026 – Present]

== Technical Skills
#chiline()

*Digital IC Design* | Verilog RTL, VHDL, logic synthesis, formal equivalence checking, static timing analysis \
*EDA Tools* | Synopsys VCS, Design Compiler, Formality, IC Compiler II, Intel Quartus Prime, LTspice \
*Embedded Systems* | STM32, ESP32, Cyclone V SoC FPGA, embedded Linux, UART, I2C, SPI, BLE, TCP/IP \
*Machine Learning and Computer Vision* | PyTorch, scikit-learn, OpenCV, YOLO, FastALPR, OCR \
*Programming and Tools* | C, C++, Python, MATLAB, Git, Jupyter Notebook, Kaggle

== Projects
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory")[*8-Bit SPI Master ASIC*],
  [Jul 2026 – Aug 2026],
)[
  - Designed a Verilog SPI Mode 0 master with one teammate. Verified eight full-duplex transfers at 12.5 MHz in Synopsys VCS, first at RTL and then after routing with SDF timing annotation.
]

#entry(
  link("https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design")[*Dual-Port RAM ASIC*],
  [Jul 2026],
)[
  - Wrote a self-checking Verilog testbench for a 16-word, 8-bit RAM on a four-person team. All 12 RTL checks passed, including cross-port reads during writes. Formality matched all 160 points after synthesis and routing.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD")[*BioHub Sensor Monitor*],
  [Nov 2026 – Dec 2026],
)[
  - Built a Python bridge from an STM32 monitor to an ESP32 Wi-Fi dashboard and logged five channels to CSV. Verified that a disconnect cleared two stale readings while three local sensors continued to report.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnHeThongNhung")[*Cyclone V FPGA and Embedded Linux Controller*],
  [Jan 2026 – Apr 2026],
)[
  - Integrated a Linux TCP service with VHDL logic on a five-person team. Mapped PC and Android commands to six seven-segment displays through the DE10-Standard board's HPS-to-FPGA bridge.
]

#entry(
  link("https://github.com/lhlizdabezt/NhapMonAI")[*Vietnamese License Plate Recognition*],
  [Jan 2026 – Apr 2026],
)[
  - Co-developed a Python and OpenCV app on a seven-person team. The YOLO plate detector achieved 99.45% mAP at 0.50 IoU on the validation set. FastALPR handled optical character recognition.
]

#entry(
  link("https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification")[*Automatic Modulation Classification*],
  [Aug 2026],
)[
  - Combined a PyTorch convolutional neural network (CNN) with a random forest using 18 signal features. On 1,320 held-out synthetic I/Q frames, six-class accuracy rose from 71.82% for the CNN alone to 73.48%.
]

== Experience
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings")[*BTP Holdings*],
  [Jan 2026 – Apr 2026],
  role: [Engineering Intern, Quality Control and Warranty Service],
)[
  - Logged power and control board faults during a 400-hour internship. Assisted technicians with post-repair functional tests and verified app connectivity on serviced appliances under supervision.
]

#entry(
  [*Anh Trung Smartphone Store*],
  [Dec 2023 – Dec 2025],
  role: [Repair Technician, Part-Time],
)[
  - Diagnosed power, display, storage, and thermal faults in phones and computers. Replaced components, installed operating systems, and ran functional tests before returning devices to customers.
]

#entry(
  [*Robotics and IoT Club, VNUHCM - University of Science*],
  [Nov 2023 – Jul 2024],
  role: [Technical Team Member],
)[
  - Assembled prototype boards and wrote C and Lua tests to isolate wiring, power, and firmware faults.
]
