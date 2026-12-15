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

Electronics engineering student with experience in Verilog RTL, STM32 firmware, and computer vision. Seeking entry-level roles in semiconductor design, ASIC verification, embedded systems, or machine learning.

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

*Digital IC Design* | Verilog RTL, VHDL, logic synthesis, static timing analysis, formal equivalence checking \
*EDA Tools* | Synopsys VCS, Design Compiler, Formality, IC Compiler II, Icarus Verilog, Quartus Prime, LTspice \
*Embedded Systems* | STM32, ESP32, Cyclone V SoC FPGA, embedded Linux, UART, I2C, SPI, BLE, TCP/IP \
*Machine Learning and Computer Vision* | PyTorch, scikit-learn, OpenCV, YOLO, FastALPR, OCR \
*Programming and Tools* | C, C++, Python, MATLAB, Git, Jupyter Notebook, Kaggle

== Projects
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory")[*8-Bit SPI Master ASIC*],
  [Jul 2026 – Aug 2026],
)[
  - Co-designed a Verilog Mode 0 master with one teammate. All eight 12.5 MHz transfers passed in VCS at RTL and after routing. A separate RTL simulation covered all 65,536 transmit and receive byte pairs at divider 4.
]

#entry(
  link("https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design")[*Dual-Port RAM ASIC*],
  [Jul 2026],
)[
  - Wrote a self-checking Verilog testbench for a four-person team's 16-word, 8-bit RAM. Verified read-before-write behavior across ports. RTL tests passed 12 directed checks and 4,032 valid address and control combinations.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD")[*BioHub Sensor Monitor*],
  [Nov 2026 – Dec 2026],
)[
  - Built a Python serial bridge between an STM32 and an ESP32 Wi-Fi dashboard. Logged five channels to CSV and verified that a disconnect cleared both stale readings while all three local sensors continued reporting.
]

#entry(
  link("https://github.com/lhlizdabezt/DoAnHeThongNhung")[*Cyclone V FPGA and Embedded Linux Controller*],
  [Jan 2026 – Apr 2026],
)[
  - Integrated a Python TCP server on embedded Linux with VHDL logic in a five-person team. Mapped PC and Android commands to six display registers through the DE10-Standard's HPS-to-FPGA bridge.
]

#entry(
  link("https://github.com/lhlizdabezt/NhapMonAI")[*Vietnamese License Plate Recognition*],
  [Jan 2026 – Apr 2026],
)[
  - Co-developed an OpenCV desktop app and a gate demo on a seven-person team. YOLOv9s achieved 99.45% mAP at 0.50 IoU for plate detection on 9,463 validation images. FastALPR handled character recognition.
]

#entry(
  link("https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification")[*Automatic Modulation Classification*],
  [Aug 2026],
)[
  - Combined a PyTorch CNN with a random forest trained on 18 signal features. The ensemble correctly classified 970 of 1,320 held-out synthetic I/Q frames across six classes (73.48%), up from 948 (71.82%) for the CNN.
]

== Experience
#chiline()

#entry(
  link("https://github.com/lhlizdabezt/BCTT-ThucTap-BTPHoldings")[*BTP Holdings*],
  [Jan 2026 – Apr 2026],
  role: [Engineering Intern, Quality Control and Warranty Service],
)[
  - Recorded appliance faults and printed circuit board (PCB) inspection findings during a 400-hour internship. Assisted technicians with functional checks and tested app connectivity after repairs.
]

#entry(
  [*Anh Trung Smartphone Store*],
  [Dec 2023 – Dec 2025],
  role: [Repair Technician, Part-Time],
)[
  - Diagnosed power, display, storage, and thermal faults in phones and computers. Replaced defective components, installed operating systems, and verified repairs before returning devices to customers.
]

#entry(
  [*Robotics and IoT Club, VNUHCM - University of Science*],
  [Nov 2023 – Jul 2024],
  role: [Technical Team Member],
)[
  - Assembled robot prototypes and used C and Lua test programs to isolate wiring, power, and firmware faults.
]
