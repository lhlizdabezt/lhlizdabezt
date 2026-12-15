# Engineering portfolio guide

The [six featured projects](../README.md#featured-repositories) cover digital IC design, FPGA integration, embedded electronics, computer vision, and machine learning. Each image opens a project artifact. The [figure notes](../assets/README.md) identify the original files.

## Reproduce the digital design checks

Install Git and Icarus Verilog. Run these commands in a new directory with Bash, Git Bash, or WSL. Each checkout uses the version of the course project shown in the portfolio.

```bash
git clone --depth 1 --branch v1.0.2 https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory.git spi
git clone --depth 1 --branch v1.0.5 https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design.git ram
(
  cd spi/projects/spi-master-asic || exit 1
  iverilog -g2012 -Wall -o spi_test RTL/spi_master.v Sim/RTL/spi_master_tb.v && vvp spi_test
)
(
  cd ram/projects/dual-port-ram || exit 1
  iverilog -g2012 -Wall -o ram_test rtl/ram_2port.v tb/ram_2port_tb.v && vvp ram_test
)
```

- **SPI master.** Expect eight passed transactions and zero failed checks. In the first transfer, the master sends `0xA5` and receives `0x3C`. These are the two bytes in the profile banner.
- **Dual-port RAM.** Expect 12 passed checks. When one port reads an address as the other writes it, the reader sees the old value on that clock edge.

The open-source simulations check RTL behavior. The [SPI implementation notes](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.2/docs/REPRODUCIBILITY.md) and [RAM flow guide](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.5/docs/REPRODUCIBILITY.md) describe the separate Synopsys runs and campus library requirements. The RAM layout has unresolved design rule violations.

## Review the hardware and model results

| Project | What to inspect | How to interpret it |
| --- | --- | --- |
| [Cyclone V](https://github.com/lhlizdabezt/DoAnHeThongNhung) | Trace one message from a TCP client through the Linux service to the FPGA registers. | The board demonstrates six displays on a local network. |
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

**Where is the current resume?** Download [Luong_Hai_Long_CV.pdf](../resume/Luong_Hai_Long_CV.pdf). The [contact section](../README.md#contact) lists email, phone, and social profiles.
