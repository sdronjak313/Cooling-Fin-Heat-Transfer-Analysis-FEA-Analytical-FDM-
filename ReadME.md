# 🔥 Cooling Fin Heat Transfer Analysis (FEA, Analytical & FDM)

![ANSYS](https://img.shields.io/badge/ANSYS-Workbench-orange?style=for-the-badge&logo=ansys)
![MATLAB](https://img.shields.io/badge/MATLAB-Numerical_Analysis-blue?style=for-the-badge&logo=mathworks)
![Excel](https://img.shields.io/badge/Microsoft_Excel-Data_Comparison-217346?style=for-the-badge&logo=microsoft-excel)
![CAD](https://img.shields.io/badge/CAD-STEP_3D_Model-lightgrey?style=for-the-badge)

A comprehensive thermal engineering study comparing **Analytical Solutions**, the **Finite Difference Method (FDM)**, and **Finite Element Analysis (FEA)** in ANSYS Workbench for a 3D cooling fin geometry.

---

## 📊 Visual Overview & Simulation Results

### Temperature Distribution
<p align="center">
  <img src="3D%20Model%20%26%20Photo/Heat_Transfer.png" alt="Heat Transfer Temperature Distribution" width="800"/>
</p>

### Heat Reaction Probes
<p align="center">
  <img src="3D%20Model%20%26%20Photo/Reaction_Probe.png" alt="Reaction Probe 1" width="48%" />
  <img src="3D%20Model%20%26%20Photo/Reaction_Probe2.png" alt="Reaction Probe 2" width="48%" />
</p>

---

## 🎥 Thermal Simulation Animation

> **⚠️ Note on Video Playback:** GitHub natively supports `.mp4` and `.mov` videos for inline playback, whereas `.wmv` files must be downloaded to view. 
> * **Download/View original file:** [Heat_Transfer_Video.wmv](3D%20Model%20%26%20Photo/Heat_Transfer_Video.wmv)
> * *Tip for auto-play on GitHub:* Convert `Heat_Transfer_Video.wmv` to `Heat_Transfer_Video.mp4` (or `.gif`), upload it to the same folder, and uncomment the line below:
> ```markdown
> ```

---

## 🗂️ Repository Structure

```text
├── 3D Model & Photo/
│   ├── Fin.STEP                      # 3D CAD geometry of the cooling fin
│   ├── Heat_Transfer.png             # Temperature contour plot
│   ├── Heat_Transfer_Video.wmv       # Transient/steady-state thermal animation
│   ├── Reaction_Probe.png            # Heat flux / reaction probe result 1
│   └── Reaction_Probe2.png           # Heat flux / reaction probe result 2
├── ansys/
│   └── Heat Transfer.wbpz            # Archived ANSYS Workbench project file
├── exel/
│   ├── Mash_Density_Check.xlsx       # Mesh independence & density verification
│   ├── Table_of_parameters.xlsx      # Boundary conditions & material properties
│   └── comparison_of_solutions.xlsx  # Error & accuracy comparison (FEA vs Analytical vs FDM)
├── Hand Calculations/
│   ├── Analitical.pdf                # Exact analytical derivation & hand calculations
│   └── Finite Difference Method.pdf  # Discretization & FDM hand calculations
├── matlab/
│   ├── convergence_study.m           # MATLAB script for mesh/grid convergence analysis
│   └── data_Table.m                  # MATLAB script for automated data tabulation
└── Cooling_Fin_Heat_Transfer_Analysis.pdf  # Complete engineering project report
```

---

## 🔬 Methodology & Workflow

1. **Analytical Solution (`Hand Calculations/Analitical.pdf`)**
   * Derived the exact 1D/2D steady-state temperature profile and total heat dissipation rate using classical heat transfer equations (conduction and convection).
2. **Numerical Hand Calculations (`Hand Calculations/Finite Difference Method.pdf`)**
   * Discretized the fin domain into nodes and solved the system of linear algebraic equations using the Finite Difference Method (FDM).
3. **3D CAD & FEA Simulation (`3D Model & Photo/` & `ansys/`)**
   * Modeled the cooling fin (`Fin.STEP`) and performed steady-state thermal analysis in **ANSYS Workbench** (`Heat Transfer.wbpz`).
   * Extracted temperature contours and reaction probes to evaluate heat flux at the base and convective surfaces.
4. **Mesh Convergence & Validation (`matlab/` & `exel/`)**
   * Conducted a mesh sensitivity study (`Mash_Density_Check.xlsx` and `convergence_study.m`) to ensure grid-independent results.
   * Cross-referenced all three approaches in `comparison_of_solutions.xlsx` to validate accuracy.

---

## 📄 Full Report

For detailed equations, boundary conditions, mesh metrics, and conclusions, please refer to the main project report:
* 📘 **[Cooling_Fin_Heat_Transfer_Analysis.pdf](Cooling_Fin_Heat_Transfer_Analysis.pdf)**

---

## 🛠️ Software Requirements

* **ANSYS Workbench** (to open `.wbpz` archive)
* **MATLAB** (to run `.m` convergence and data scripts)
* **Any CAD Software** (SolidWorks, Fusion 360, FreeCAD, etc. for `.STEP` file)
* **Microsoft Excel** (for parameter and comparison spreadsheets)