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
#show heading.where(level: 1): set block(below: 8pt)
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
  v(4.25pt)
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

Electronics student who writes Verilog testbenches and builds STM32 and FPGA prototypes. Seeking entry-level roles in semiconductor design, ASIC verification, embedded systems, machine learning, or computer vision.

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

*Digital IC Design* | Verilog RTL, SystemVerilog, VHDL, synthesis, static timing analysis, formal equivalence \
*EDA Tools* | Synopsys VCS, Design Compiler, Formality, IC Compiler II, Icarus Verilog, Quartus Prime, LTspice \
*Embedded Systems* | STM32, ESP32, Cyclone V SoC FPGA, embedded Linux, UART, I2C, SPI, BLE, TCP/IP \
*Machine Learning and Computer Vision* | PyTorch, scikit-learn, OpenCV, YOLOv9, FastALPR, OCR \
*Programming and Tools* | C, C++, Python, MATLAB, Git, Jupyter Notebook, Kaggle

== Projects
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory")[*8-Bit Full-Duplex SPI Master ASIC*],
  [Jul 2026 – Aug 2026],
)[
  - Co-designed a Verilog SPI master with one teammate. Verified eight Mode 0 transfers at 12.5 MHz in Synopsys VCS at RTL and after routing. Tested all 65,536 byte pairs at divider 4 in a separate RTL simulation.
]

#entry(
  link("https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design")[*Dual-Port RAM RTL Verification*],
  [Jul 2026],
)[
  - Wrote a self-checking Verilog testbench for our four-person team’s 16 × 8-bit RAM. The RTL passed 12 directed tests, 4,032 legal address and control cases, and 16 reset trials that checked data retention.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD")[*BioHub Sensor Monitor with STM32 and ESP32*],
  [Nov 2026 – Dec 2026],
)[
  - Built a Python serial bridge for five-channel CSV logging and a Wi-Fi dashboard. Stopping the bridge cleared stale heart rate and SpO2 readings while two ESP32 sensors kept reporting temperature, humidity, and light.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnHeThongNhung")[*Cyclone V SoC FPGA Display Controller*],
  [Jan 2026 – Apr 2026],
)[
  - Integrated a Python TCP server on embedded Linux with VHDL logic for a team of five. Routed PC and Android commands through the DE10-Standard HPS-to-FPGA bridge to control six seven-segment displays.
]

#entry(
  link("https://github.com/lhlizdabezt/NhapMonAI")[*Vietnamese License Plate Recognition*],
  [Jan 2026 – Apr 2026],
)[
  - Co-developed a Python and OpenCV app and gate demo for a seven-person team. The YOLOv9s detector achieved 99.45% mAP at 0.50 IoU on 9,463 validation images. FastALPR handled OCR separately.
]

#entry(
  link("https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification")[*Automatic Modulation Classification*],
  [Aug 2026],
)[
  - Combined a PyTorch CNN with an 18-feature random forest. On 1,320 held-out synthetic I/Q frames, the ensemble classified 970 correctly versus 948 for the CNN alone, a gain of 1.67 percentage points.
]

== Experience
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings")[*BTP Holdings*],
  [Jan 2026 – Apr 2026],
  role: [Engineering Intern, Quality Control and Warranty Service],
)[
  - Recorded faults, test conditions, and printed circuit board (PCB) inspection findings for induction appliances and dishwashers. Observed post-repair and app connectivity tests during a 400-hour internship.
]

#entry(
  [*Anh Trung Smartphone Store*],
  [Dec 2023 – Dec 2025],
  role: [Repair Technician, Part-Time],
)[
  - Diagnosed power, display, storage, and thermal faults in phones and computers. Replaced components, reinstalled operating systems, and ran functional tests after each repair.
]

#entry(
  [*Robotics and IoT Club, VNUHCM - University of Science*],
  [Nov 2023 – Jul 2024],
  role: [Technical Team Member],
)[
  - Assembled robot circuit boards and wrote C and Lua tests to isolate wiring, power supply, and firmware faults.
]
