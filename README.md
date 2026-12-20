[English](README.md) · [日本語](README.ja.md) · [简体中文](README.zh-CN.md)

# ZyfoChem 1.1.1

Lightweight Offline Chemical Structure Editor

## 1. Overview

ZyfoChem is a local 2D structure editor for organic chemistry and materials research. Use **.zyfc for the complete editable drawing**, MOL or SMILES for a molecule and SVG or PNG for publication figures.

## 2. Screenshots

![Bisphenol A and calculated properties](docs/editor-en.png)

![Reaction layout](docs/reaction.png)

Captured from Chrome. The unbalanced reaction illustrates drawing layout only.

## 3. Main features

- Bond orders, stereobonds, chains, rings, periodic table, lasso, rotation, reflection and undo/redo.
- Editable reaction arrows, captions, plus signs, alignment and grouping. Per-molecule calculations and valence checks.
- Corey, ACS Document 1996 and custom settings. Change English, Japanese or Simplified Chinese at the top right without clearing the drawing.

## 4. System requirements

Windows 10 or 11 x64 with a recent Chrome or Edge, JavaScript and WebAssembly enabled, and the Windows .NET Framework 4.x runtime. End users do not need Node, Python or Java.

## 5. Download and installation

Select **Code → Download ZIP** on GitHub. In Windows Explorer, choose **Extract All**. Keep the files together and run the launcher from the extracted folder.

## 6. Windows startup and shutdown

Double-click **Start_ZyfoChem.bat**. A console displays the local URL and opens your default browser. If needed copy the complete URL into Chrome or Edge. The executable is unsigned. On managed devices consult the administrator if application control blocks it.

Before quitting use Ctrl+S and verify the .zyfc download. Close the browser tab and press Ctrl+C in the console or close that window. Closing only the tab leaves the server running.

## 7. Offline operation

The app directory holds all runtime assets. ZyfoLocal.exe serves static files only on 127.0.0.1, preferring port 18743 and requesting a free port when busy. No sign-in or network connection is needed. Use the launcher because the browser loads WebAssembly through local HTTP.

## 8. Drawing a structure

1. Choose the single bond on the top bar. Click once for ethane. Click highlighted endpoints to grow a zigzag chain. Drag to choose direction. Hold Ctrl for free angles.
2. Small corner triangles reveal additional tools. Attach a ring from the bottom strip to a free spot, an atom or a bond. Use PT for the periodic table. Double-click an atom for charge, isotope and radical settings.
3. Select one neutral terminal atom on a single bond and choose Ph on the right. Alternatively hover over the endpoint, type Ph and press Enter. The attachment atom replaces the endpoint. With no selection, choose a fragment then click to place it. Expand or collapse multi-atom abbreviations in Structure. Me follows skeletal notation. OH, NH2 and SH follow valence.
4. All fragments includes heterocycles, NCO, NCS, epoxide and thiirane. Ester is –C(=O)OCH₃, Urethane is –NHC(=O)OCH₃ and Thiourethane is –NHC(=O)SCH₃. Expand to check or replace the methyl end. Captions add no atoms.
5. Select a double bond or wedge and use Structure to cycle its side or reverse the wedge. Recheck stereochemistry after edits.

### 1.1.1 · T / NCO

Click a single-bond end with T. Enter the attachment atom first. Counts, leading isotopes and trailing charges are formatted automatically. Click empty space for plain text. OCN– on the left and –NCO on the right both attach via N. Enter NCO for –N=C=O or OCN for –O–C≡N. Examples include CH₂OH, N(CH₃)₂, NH₃⁺ and ¹³CH₃. Enter applies, Esc cancels. Draw unrecognized groups explicitly.

### 1.1.0 · Labels and SciFinder

NCO, NCS and other short multi-atom groups now start collapsed. Click an endpoint to replace it via the first atom of the fragment. Use Structure → Expand groups for the actual connectivity. An isolated NCO has an implicit H. A terminal NCO attached through N gives R–N=C=O.

Select one atom and use the right-hand electron panel. • toggles a doublet radical. ⊕ and ⊖ set formal charge to +1 or −1 and enable the document-wide circle option. ±0 clears the charge. ••, δ+, δ−, Int. and ‡ are freely movable text annotations for lone pairs, partial charges, intermediates and transition states. They are saved in .zyfc and figures, without altering chemistry. Reposition annotations after moving a molecule.

For an optional online search, select a whole molecule and choose SciFinder. Check the SMILES or save the V3000 MOL. Only “Copy & open CAS” opens the [official login](https://scifinder-n.cas.org/) in a separate tab. Sign in, then paste or import in the CAS structure editor and submit there. The application sends no structure in the link and requires no credentials. A subscription is required. The authenticated API is not integrated.

## 9. Corey Style

Click the style name. Choose Custom before typing several parameters for a live preview. Settings → Restore defaults returns to Corey.

Images 6 and 7 in the [reference article](https://www.chem-station.com/blog/2013/09/post-549.html) show **0.708 cm**, **15%** spacing and **Arial 12 pt bold** for both labels and captions. These correct the preliminary 0.508 cm, 18% and 10 pt. Image 8 describes saving a preset. No original style file is distributed.

Chains default to 120°. Line, bold, label margin and target hash spacing are 0.053, 0.106, 0.071 and 0.106 cm. Black on white is the default. Element colors are optional. Rings and triple bonds retain their own geometry. One model bond is rendered at 40 drawing units. Physical output uses 96 px/in and 72 pt/in. The printed length does not set MOL coordinates or an interatomic distance.

## 10. Drawing reactions

Use File → Import SMILES / MOL → Add to canvas separately for CCO, CC(=O)O and CCOC(C)=O. Choose Reaction → Arrange left to right. For molecules alone the rightmost becomes the product and the editor inserts an arrow and plus signs. Verify order after importing disconnected components together because Indigo may reposition them.

Select an arrow and open Reaction conditions. Use H₂SO₄, Δ, hν, °C or multiline text. For linked captions use Select group before dragging. The T tool supports formatted text. Drag right to left for a reverse arrow. The arrow dropdown offers equilibrium, resonance, retrosynthesis and curved arrows. The dashed line command inserts a line or toggles selected lines. Arrange multistep schemes manually.

## 11. Properties and SMILES

The right pane reports formula, average molecular weight (g/mol), monoisotopic mass (Da), net charge, total atoms including H, heavy atoms and SMILES. Click a row to copy. Select one molecule or use the dropdown. Disconnected ions are evaluated separately. Invalid valence or query features may prevent calculation. Check isotopes, valence and protonation before relying on results.

## 12. MOL import and export

File → Open accepts .mol, .smi, .smiles, .txt and .zyfc. Paste one SMILES or an entire MOL including its first line. Export MOL V2000, MOL V3000 or SMILES. Choose the target when other molecules or graphics are present. Projects contain a version, KET, style, zoom, groups, dashes and bond sides. Undo history is session-specific.

## 13. SVG and PNG

Export crops the selection or whole drawing. Uncheck Transparent for white. SVG uses paths and scalable text. PNG supports 1×, 2×, 4× or a specified width at 300 or 600 DPI. At 80 mm and 300 DPI the result is 945 pixels wide. Copy image places a 4× PNG of the selection or drawing on the clipboard for Word, PowerPoint or Excel. If blocked, insert a saved PNG or SVG using Insert → Pictures.

## 14. Keyboard shortcuts

Ctrl+O opens, Ctrl+S saves, Ctrl+Z/Y undo and redo, Ctrl+C/V/X copy, paste and cut, Ctrl+A selects all, Ctrl+D or Alt+U duplicates. Delete removes and Esc cancels. Use 1/2/3 for bond order and +/− for charge. Type over an atom or selection, then press Enter or wait 0.7 s.

If the browser intercepts Ctrl+N, Ctrl+Shift+C or Ctrl+Shift+K, use Alt+N for new, Alt+M to copy SMILES or Alt+K to clean. Alt+I imports, Alt+X exports and Alt+Q fits the drawing. Menu actions remain available.

## 15. Privacy and local data

Preferences use local browser storage and may differ between ports or browsers. Save explicitly before closing. Files are browser downloads. Clipboard actions use the system clipboard. The app does not upload structures. Consider clipboard history, synced directories and browser extensions when handling sensitive work.

## 16. Windows distribution

This repository contains the packaged application. Full development sources and build scripts are not included.

## 17. Files

The launcher serves app/ locally. Screenshots are in docs/ and third-party notices are in licenses/.

## 18. License

Individuals and organizations may use ZyfoChem free of charge, including at work. Modification and redistribution of original material require permission, subject to the exceptions in the [license](LICENSE). Third-party terms apply separately.

[Third-party notices](THIRD_PARTY_NOTICES.md) · [Dependencies](licenses/DEPENDENCIES.tsv)

## 19. Known limitations

Some Ketcher dialogs and Indigo diagnostics remain in English. Drawing settings are approximations where Ketcher uses discrete geometry, including hash count. Custom angles affect click extension, leaving existing coordinates unchanged. Advanced queries, polymers, macromolecules and image objects are outside the exchange scope. Inspect dense labels. Groups, dashes and bond sides depend on object order and may need reassignment after extensive edits. These settings are not fully tracked by structural undo. Automatic layout does not interpret, balance or link all steps.

## 20. Roadmap

Improve persistent group identity and undo coverage, stereo regression cases, multistep condition placement and Japanese dialogs. Verify on additional Windows and Office versions.

## 21. Author

Zyf
