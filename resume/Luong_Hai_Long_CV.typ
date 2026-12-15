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

Electronics student with two Verilog ASIC projects and STM32 integration experience. Seeking entry-level roles in semiconductor design and verification, embedded electronics, machine learning, or computer vision.

== Education
#chiline()

#dated(
  [*University of Science, Vietnam National University Ho Chi Minh City*],
  [Sep 2022 – Present],
)
#v(2.5pt)
Bachelor of Science in Electronics and Telecommunications Engineering, High-Quality Program \
*Coursework* | Integrated Circuit Design, Computer Memory, Embedded Systems, Digital Signal Processing

== Technical Skills
#chiline()

*IC Design and Verification* | Verilog RTL, VHDL, simulation, synthesis, formal equivalence, static timing analysis \
*Design Tools* | Synopsys VCS, Design Compiler, Formality, IC Compiler II, Intel Quartus Prime, LTspice \
*Embedded Systems* | STM32, ESP32, Cyclone V FPGA, embedded Linux, UART, I2C, SPI, BLE, TCP/IP \
*Machine Learning and Vision* | PyTorch, scikit-learn, OpenCV, YOLO, optical character recognition (OCR) \
*Programming and Tools* | C, C++, Python, MATLAB, Git, Jupyter, Kaggle

== Projects
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory")[*8-Bit SPI Master ASIC*],
  [Jul 2026 – Aug 2026],
)[
  - Co-designed a 12.5 MHz SPI Mode 0 master in Verilog with one teammate. Verified eight full-duplex transfers in Synopsys VCS, first at RTL and then with post-route SDF timing.
]

#entry(
  link("https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design")[*Dual-Port RAM ASIC*],
  [Jul 2026],
)[
  - Co-developed a 16-word, 8-bit RAM and a self-checking Verilog testbench on a four-person team. All 12 RTL checks passed, and Formality matched all 160 compare points after synthesis and again after routing.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD")[*BioHub Sensor Monitor*],
  [Nov 2026],
)[
  - Linked an STM32 monitor (USB CDC) and an ESP32 Wi-Fi dashboard (USB-to-UART) with a Python bridge. Logged five channels to CSV and verified that stale readings cleared on disconnect and returned after restart.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnHeThongNhung")[*Cyclone V FPGA and Embedded Linux Controller*],
  [Jan 2026 – Apr 2026],
)[
  - Integrated a Linux TCP service with FPGA logic on a five-person team. Routed PC and Android commands through the HPS-to-FPGA bridge to six seven-segment displays on a DE10-Standard board.
]

#entry(
  link("https://github.com/lhlizdabezt/NhapMonAI")[*Vietnamese License Plate Recognition*],
  [Jan 2026 – Apr 2026],
)[
  - Co-developed a Python/OpenCV desktop app and a LAN gate demo on a seven-person team. The YOLO plate detector reached 99.45% mAP at 0.50 IoU on the validation set. FastALPR handled OCR.
]

#entry(
  link("https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification")[*Automatic Modulation Classification*],
  [Aug 2026],
)[
  - Combined a PyTorch 1D CNN with a random forest trained on 18 signal features. Six-class accuracy rose from 71.82% with the CNN alone to 73.48% on 1,320 held-out synthetic I/Q frames.
]

== Experience
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings")[*BTP Holdings*],
  [Jan 2026 – Apr 2026],
  role: [Engineering Intern, Quality Control and Warranty Service],
)[
  - Documented power and control board faults during a 400-hour appliance service internship. Assisted technicians with functional tests and app connectivity checks after repairs.
]

#entry(
  [*Anh Trung Smartphone Store*],
  [Dec 2023 – Dec 2025],
  role: [Repair Technician, Part-Time],
)[
  - Diagnosed power, display, storage, and thermal faults in phones and computers. Replaced failed components and retested each device before returning it to the customer.
]

#entry(
  [*Robotics and IoT Club, VNUHCM - University of Science*],
  [Nov 2023 – Jul 2024],
  role: [Technical Team Member],
)[
  - Assembled prototype circuit boards and ran C and Lua tests to trace sensor faults to wiring, power, or firmware.
]
