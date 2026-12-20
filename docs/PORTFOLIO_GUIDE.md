# Engineering portfolio guide

The [six featured projects](../README.md#featured-repositories) cover digital IC design, FPGA integration, embedded electronics, computer vision, and machine learning. Each image opens a project artifact. The [figure notes](../assets/README.md) identify the original files.

## Choose a starting point

- **Semiconductor design and verification.** Run the SPI and memory testbenches below. The reports distinguish functional simulation from the checks needed before physical sign-off.
- **Embedded electronics.** Trace a [six-character command](https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/PROTOCOL.md) through the FPGA registers or follow the [BioHub disconnect test](https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD/blob/main/biohub/docs/bench-verification.md) on the sensor boards.
- **Machine learning and computer vision.** [Check the stored predictions](#check-the-machine-learning-results-without-retraining) or review how the [AgriEye team evaluated an INT8 model](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.4/project/agrieye/model-audit/MODEL_CARD.md) on field images.

## Reproduce the digital design checks

Install Git and Icarus Verilog. Run these commands in a new directory with Bash, Git Bash, or WSL. The commands below reproduce the directed tests from the course and the additional SystemVerilog simulations from the linked releases.

```bash
git clone --depth 1 --branch v1.0.5 https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory.git spi
git clone --depth 1 --branch v1.0.8 https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design.git ram
(
  cd spi/projects/spi-master-asic || exit 1
  set -e
  iverilog -g2012 -Wall -o spi_test RTL/spi_master.v Sim/RTL/spi_master_tb.v
  vvp spi_test
  iverilog -g2012 -Wall -s spi_byte_sweep -o spi_pairs RTL/spi_master.v Sim/RTL/spi_byte_sweep.sv
  vvp spi_pairs
  mkdir -p build
  iverilog -g2012 -Wall -s spi_control_sweep -o build/spi_control_sweep RTL/spi_master.v Sim/RTL/spi_control_sweep.sv
  vvp build/spi_control_sweep
)
(
  cd ram/projects/dual-port-ram || exit 1
  set -e
  iverilog -g2012 -Wall -o ram_test rtl/ram_2port.v tb/ram_2port_tb.v
  vvp ram_test
  iverilog -g2012 -Wall -s ram_sweep -o ram_cases rtl/ram_2port.v tb/ram_sweep.sv
  vvp ram_cases
  mkdir -p build
  iverilog -g2012 -Wall -s ram_reset -o build/ram_reset rtl/ram_2port.v tb/ram_reset.sv
  vvp build/ram_reset
)
```

- **SPI master.** Expect eight passed transactions and zero failed checks. In the first transfer, the master sends `0xA5` and receives `0x3C`. The banner shows these bytes most significant bit first. The second test pairs each of the 256 transmit bytes with each of the 256 receive bytes at divider 4. Expect 65,536 passes, plus 256 complementary pairs each at dividers 1 and 3.
- **SPI control.** At divider 4, issue a second request at each of 64 clock positions. Expect no extra transfer. In 64 separate trials, assert reset between clock edges, then start a fresh transfer. Each recovery transfer should succeed. The [timing note](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/docs/spi-control.pdf) explains the traces.
- **Dual-port RAM.** Expect 12 passed checks. When one port reads an address as the other writes it, the reader sees the old value on that clock edge. The second test combines 256 address pairs with 16 enable settings each. It skips 64 simultaneous writes to the same address, leaving 4,032 valid cases. The data sequence is fixed, so this tests address and control combinations without exhausting every memory state.
- **Reset and retention.** The [reset test](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.8/docs/ram-reset.pdf) runs 16 trials with six pairs of output checks per trial. Open `build/ram-reset.csv`. In the first trial, both outputs clear before the next rising edge. The attempted writes during reset leave the stored words `A0` and `50` unchanged.

The open-source simulations check RTL behavior. The [SPI implementation notes](https://github.com/lhlizdabezt/ETC10123-Electronic-IC-Design-Laboratory/blob/v1.0.5/docs/REPRODUCIBILITY.md) and [RAM flow guide](https://github.com/lhlizdabezt/ETC10122-Electronic-IC-Design/blob/v1.0.8/docs/REPRODUCIBILITY.md) describe the separate Synopsys runs and campus library requirements. The RAM layout has unresolved design rule violations.

## Test the FPGA display protocol without a board

Clone the [display controller](https://github.com/lhlizdabezt/DoAnHeThongNhung) and run the following commands with Python 3.9 or later and Tkinter installed.

```bash
git clone --depth 1 --branch v1.0.13 https://github.com/lhlizdabezt/DoAnHeThongNhung.git display
cd display
python scripts/test_display.py
```

Expect 18 passing tests. One check splits a TCP message across reads so the server must wait for the line feed. The suite uses local sockets and replaces the register writer with a mock. To check the physical output, follow the [board instructions](https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/DoAn/de10_hex_text_ssh_project/README.md) and compare the display order with the [register map](https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/PROTOCOL.md).

## Review the hardware and model results

| Project | What to inspect | How to interpret it |
| --- | --- | --- |
| [Cyclone V](https://github.com/lhlizdabezt/DoAnHeThongNhung) | Follow the [worked example](https://github.com/lhlizdabezt/DoAnHeThongNhung/blob/v1.0.13/PROTOCOL.md) from `abc123` to six register writes. | The board demonstrates six displays on a local network. |
| [AgriEye](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation) | Compare the firmware model with the field evaluation of the 38-class INT8 candidate. | The [candidate](https://github.com/lhlizdabezt/ETC00021-Sensors-Measurement-Instrumentation/blob/v1.0.4/project/agrieye/model-audit/MODEL_CARD.md) correctly classified 317 of 1,932 held-out images from PlantSeg, PlantWild, and PlantDoc (16.41%). The team kept the previous model. |
| [License plate recognition](https://github.com/lhlizdabezt/NhapMonAI) | Check the detector on 9,463 validation images with 13,712 annotated plates. | The 99.45% mAP at 0.50 IoU measures plate localization. Character recognition needs its own evaluation. |
| [Modulation classification](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification) | Inspect the executed notebook and the six-class confusion matrix. | The ensemble gained 1.67 percentage points over the CNN on the same 1,320 held-out synthetic frames. Calculate the gain from 22 additional correct predictions before rounding. |

### Check the machine learning results without retraining

1. Download [the modulation comparison](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/releases/download/v1.0.3/DEEPDSP-replay-v1.0.3.zip) and [the plate detector results](https://github.com/lhlizdabezt/NhapMonAI/releases/download/v1.1.5/YOLOv9s-validation-v1.1.5.zip). Extract each ZIP to a separate directory.
2. With Python 3.10 or later, run `python qa/compare_predictions.py` from the modulation directory. Both classifiers were correct on 910 frames and both missed 312. Of the remaining 98, the ensemble alone got 60 right and the CNN alone got 38 right. The gain is 100 × (60 − 38) / 1,320 = 1.67 percentage points, rounded to two decimal places.
3. Run `python scripts/check_detector_results.py` from the plate detector directory. Compare the final training epoch with the separate validation of the saved checkpoint. The values differ slightly, but both round to 99.45% mAP at 0.50 IoU.

These scripts check saved results. Neither runs inference on new samples. The modulation comparison requires the same frame identifiers and labels for both runs. The plate detector check reads the saved validation summary and cannot establish character recognition accuracy.

For a second check, follow the [CPU replay guide](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.3/REPLAY.md). The replay rebuilds the six signal classes, fits a 400-tree forest, and loads the saved CNN weights. It selects the mixture on 792 validation frames before evaluating the 1,320 test frames. The [class comparison](https://github.com/lhlizdabezt/DEEPDSP-Automatic-Modulation-Classification/blob/v1.0.3/results/paired.pdf) shows why the 8PSK class accounts for 11 of the 22 additional correct predictions.

## Rebuild the resume

Install Typst, Times New Roman, and Linux Biolinum. The [source](../resume/Luong_Hai_Long_CV.typ) adapts [ChiCV](https://github.com/skyzh/chicv) under the [MIT license](../resume/LICENSE-ChiCV-MIT).

```powershell
git clone https://github.com/lhlizdabezt/lhlizdabezt.git
Set-Location lhlizdabezt
typst compile --pdf-standard a-2u resume/Luong_Hai_Long_CV.typ resume/Luong_Hai_Long_CV.pdf
```

## FAQ

**Do I need the hardware?** The RTL simulations run on a computer. Repeating the board demonstrations requires the hardware listed in the project guides.

**How can I check the embedded sensor demo?** The [BioHub bench record](https://github.com/lhlizdabezt/DoAnDienTuYSinh_STM32_MAX30100_LCD/blob/main/biohub/docs/bench-verification.md) describes the USB connections and the bridge restart test. It documents data transport. Sensor accuracy requires separate calibration.

**Where is the current resume?** Download [Luong_Hai_Long_CV.pdf](../resume/Luong_Hai_Long_CV.pdf). The [contact section](../README.md#contact) lists email, phone, and social profiles.
