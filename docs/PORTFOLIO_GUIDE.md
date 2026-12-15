# Engineering portfolio guide

The [six featured projects](../README.md#featured-repositories) cover digital IC design, FPGA integration, embedded electronics, computer vision, and machine learning. Each image opens a project artifact. The [figure notes](../assets/README.md) identify the original files.

## Reproduce the digital design checks

Install Git and Icarus Verilog. Run these commands in a new directory with Bash, Git Bash, or WSL. The commands below reproduce the directed tests from the course and the additional SystemVerilog simulations from the linked releases.

```bash
git clone --depth 1 --branch v1.0.3 https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory.git spi
git clone --depth 1 --branch v1.0.6 https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design.git ram
(
  cd spi/projects/spi-master-asic || exit 1
  set -e
  iverilog -g2012 -Wall -o spi_test RTL/spi_master.v Sim/RTL/spi_master_tb.v
  vvp spi_test
  iverilog -g2012 -Wall -s spi_byte_sweep -o spi_pairs RTL/spi_master.v Sim/RTL/spi_byte_sweep.sv
  vvp spi_pairs
)
(
  cd ram/projects/dual-port-ram || exit 1
  set -e
  iverilog -g2012 -Wall -o ram_test rtl/ram_2port.v tb/ram_2port_tb.v
  vvp ram_test
  iverilog -g2012 -Wall -s ram_sweep -o ram_cases rtl/ram_2port.v tb/ram_sweep.sv
  vvp ram_cases
)
```

- **SPI master.** Expect eight passed transactions and zero failed checks. In the first transfer, the master sends `0xA5` and receives `0x3C`. The banner shows these bytes most significant bit first. The second test pairs each of the 256 transmit bytes with each of the 256 receive bytes at divider 4. Expect 65,536 passes, plus 256 complementary pairs each at dividers 1 and 3.
- **Dual-port RAM.** Expect 12 passed checks. When one port reads an address as the other writes it, the reader sees the old value on that clock edge. The second test combines 256 address pairs with 16 enable settings each. It skips 64 simultaneous writes to the same address, leaving 4,032 valid cases. The data sequence is fixed, so this tests address and control combinations without exhausting every memory state.

The open-source simulations check RTL behavior. The [SPI implementation notes](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.3/docs/REPRODUCIBILITY.md) and [RAM flow guide](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.6/docs/REPRODUCIBILITY.md) describe the separate Synopsys runs and campus library requirements. The RAM layout has unresolved design rule violations.

## Review the hardware and model results

| Project | What to inspect | How to interpret it |
| --- | --- | --- |
| [Cyclone V](https://github.com/lhlizdabezt/DoAnHeThongNhung) | Follow the [worked example](https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.12/PROTOCOL.md) from `abc123` to six register writes. | The board demonstrates six displays on a local network. |
| [AgriEye](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation) | Compare the firmware model with the field evaluation of the 38-class INT8 candidate. | The candidate scored 16.41% on held-out field images. The team kept the previous model. |
| [License plate recognition](https://github.com/lhlizdabezt/NhapMonAI) | Compare the detector validation results with the desktop demonstration. | The 99.45% mAP at 0.50 IoU measures plate localization. Character recognition needs its own evaluation. |
| [Modulation classification](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification) | Inspect the executed notebook and the six-class confusion matrix. | The ensemble gained 1.66 percentage points over the CNN on the same 1,320 held-out synthetic frames. |

## Rebuild the resume

Install Typst, Times New Roman, and Linux Biolinum. The [source](../resume/Luong_Hai_Long_CV.typ) adapts [ChiCV](https://github.com/skyzh/chicv) under the [MIT license](../resume/LICENSE-ChiCV-MIT).

```powershell
git clone https://github.com/lhlizdabezt/lhlizdabezt.git
Set-Location lhlizdabezt
typst compile --pdf-standard a-2u resume/Luong_Hai_Long_CV.typ resume/Luong_Hai_Long_CV.pdf
```

## FAQ

**Do I need the hardware?** The RTL simulations run on a computer. Repeating the board demonstrations requires the hardware listed in the project guides.

**How can I check the embedded sensor demo?** The [BioHub bench record](https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD/blob/v1.3.2/biohub/docs/bench-verification.md) describes the USB connections and the bridge restart test. It documents data transport. Sensor accuracy requires separate calibration.

**Where is the current resume?** Download [Luong_Hai_Long_CV.pdf](../resume/Luong_Hai_Long_CV.pdf). The [contact section](../README.md#contact) lists email, phone, and social profiles.
