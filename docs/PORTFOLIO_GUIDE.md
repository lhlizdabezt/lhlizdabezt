# Portfolio guide

This repository hosts Luong Hai Long's GitHub portfolio and resume. The six featured projects cover computer vision, machine learning, computer networks, telecommunications, and signal processing.

## Find the work

1. Open a featured project from the [profile README](../README.md).
2. Read its scope and setup instructions before running code.
3. Use the project's reports, notebooks, or laboratory records to inspect the methods and results.
4. Download the relevant package from that project's Releases page.

The [resume PDF](../resume/Luong_Hai_Long_CV.pdf) summarizes selected work. The [Typst source](../resume/Luong_Hai_Long_CV.typ) and [visual sources](../assets/README.md) support updates and figure verification.

## Update the profile locally

Use Git, GitHub CLI, and Typst. To rebuild the DSP figure, install Python with NumPy, SciPy, and Matplotlib. The archived portfolio GIF renderer also uses Pillow.

```powershell
git clone https://github.com/lhlizdabezt/lhlizdabezt.git
cd lhlizdabezt
gh auth status
git pull --ff-only origin main
```

Edit the README or resume source. Rebuild affected artifacts with the commands below.

```powershell
python scripts/plot_dsp_notch.py
typst compile resume/Luong_Hai_Long_CV.typ resume/Luong_Hai_Long_CV.pdf
git diff --check
git status --short
```

Inspect image labels and the PDF, and verify featured links before staging changes. Build the release source archive from the committed revision. Push that commit before creating the release so the tag, PDF, and source archive refer to the same update.

## FAQ

**Where are the project files?** Open the relevant project repository for code, reports, examples, and available course material. Check that repository's Releases page for packaged files.

**What do the metrics mean?** The license plate metric measures YOLO detection on the project's validation split. The modulation-classification result measures the hybrid model on a separate synthetic test split.

**How can I contact Long?** Use the contact links in the [profile README](../README.md#contact).
