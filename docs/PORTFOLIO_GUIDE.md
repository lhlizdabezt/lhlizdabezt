# Portfolio guide

The [GitHub profile](../README.md) features six academic projects in digital integrated circuits, embedded electronics, machine learning, and computer vision. Each project illustration links to a released artifact.

## Review a project

1. Open a featured repository from the [profile README](../README.md).
2. Read the project scope and prerequisites before running the code.
3. Use the reports, notebooks, or laboratory records to check the methods and results.
4. Open the project's Releases page for packaged artifacts and version-specific setup notes.

## Rebuild the resume

The [resume PDF](../resume/Luong_Hai_Long_CV.pdf) was built with Typst 0.15.1, Times New Roman, and Linux Biolinum. Install these fonts to reproduce the layout. The [standalone source](../resume/Luong_Hai_Long_CV.typ) adapts [ChiCV](https://github.com/skyzh/chicv) under its [MIT license](../resume/LICENSE-ChiCV-MIT).

```powershell
git clone https://github.com/lhlizdabezt/lhlizdabezt.git
cd lhlizdabezt
typst compile --pdf-standard a-2a,ua-1 resume/Luong_Hai_Long_CV.typ resume/Luong_Hai_Long_CV.pdf
git diff --check
```

After editing the source, verify that the PDF fits on one page, the text is selectable in section order, and all contact and project links resolve. The [visual sources](../assets/README.md) identify the version and origin of each embedded figure.

## FAQ

**What do the IC results cover?** The projects report RTL, Formality, timing, and physical design evidence from an academic tool flow. The project reports document the scope of timing, design-rule, and layout-versus-schematic checks.

**How should I compare the model results?** The license plate result measures detection on a validation split. The modulation classifier result uses a held-out synthetic test split. AgriEye reports a separate field assessment of its candidate embedded model.

**Where can I reach Luong Hai Long?** Use the links in the [contact section](../README.md#contact).
