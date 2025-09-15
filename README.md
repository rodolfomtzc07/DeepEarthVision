# 🌍 DeepEarthVision  
**Doctoral Research Repository**  
**Author:** Rodolfo Martínez Cadena  
**Program:** PhD in Computational Sciences – Universidad Juárez Autónoma de Tabasco (UJAT)  

---

# 📌 TECHNICAL PROJECT SHEET

**Title:** *Physics-Informed Generative Architecture for Seismic Inversion and Energy-related Inverse Problems*  
**Lead Researcher:** Rodolfo Martínez Cadena  
**Institution:** UJAT – PhD in Computational Sciences  

---

## 🎯 General Objective
To develop a **Physics-Informed Generative Architecture** (PI-GAN + PINNs) integrating **Relational Attention Bias** and **Multi-Path Reasoning (vectorial CoT)** to solve inverse problems in seismic exploration, with direct impact on the energy industry in Tabasco and international projection.  

---

## 🔑 Innovation
- Science–Industry integration through *Physics-Informed Neural Networks (PINNs)*.  
- Relational Bias to capture structural and geological connectivity.  
- Multi-Path Reasoning (CoT) to overcome local minima in FWI.  
- Validation with the open benchmark dataset **[OPENFWI](https://openfwi-lanl.github.io/)**.  

---

## 📍 Expected Impact
- **Academic:** Publications in high-impact journals (GJI, Commun. Comput. Phys., The Innovation Energy).  
- **Industrial:** Reduced costs and improved accuracy in seismic exploration for the Tabasco energy sector.  
- **Social:** Technology transfer and training of local talent in AI applied to geosciences.  
- **International:** Participation in global research consortia on *AI for Science*.  

---

## 📊 Project Stages
1. **Stage 1 (2025–2028): Doctoral Research**  
   Development and validation of the PI-GAN + PINNs architecture.  
   Publication of results using OPENFWI benchmarks.  

2. **Stage 2 (2028–2030): Technology Transfer**  
   Application to reservoir exploration in Tabasco.  
   Collaboration with the energy industry.  

3. **Stage 3 (2030–2032): International Consolidation**  
   Extension to sustainable geoenergy (geothermal, CO₂ storage).  
   Establishment of a regional *AI for Geoscience* hub in Tabasco.  

---

👉 More info: [OPENFWI benchmark datasets](https://openfwi-lanl.github.io/)  

---

# 🧭 Scientific Context

## Motivation  
Full Waveform Inversion (FWI) is a cornerstone in seismic imaging, but conventional approaches face persistent challenges: **cycle skipping, high computational cost, and sensitivity to noise or incomplete data**.  

Physics-Informed Neural Networks (PINNs)【1-s2.0-S0021999118307125-am.pdf】and GAN-based inversion【2009.04544v5.pdf】offer promising alternatives, yet existing methods lack the ability to capture **geological connectivity** and to exploit **multi-path reasoning** for robust inversion.  

---

## Research Goal  
To design a **Physics-Informed Generative Architecture (PI-GAN)** enhanced with:  
- **Relational Attention Bias** → structural/topological inductive priors.  
- **Multi-Path Reasoning (CoCT)** → exploration of multiple latent inversion trajectories.  
- **PINN/XPINN regularization**【XPINNs_Paper.pdf】 → consistency with PDE constraints.  
- **Validation** with the OPENFWI dataset【openfwi.pdf】.  

---

## Methodology & Roadmap  

- **2025–2026:**  
  Literature review, baseline PINNs, XPINNs, and state-of-the-art replication.  

- **2026–2027:**  
  Development of relational attention modules and CoCT-based generators.  
  Validation on 2D subsets of OPENFWI.  

- **2027–2028:**  
  Full PI-GAN + PINN framework integration.  
  Evaluation on 3D Kimberlina CO₂ storage datasets.  

- **2028:**  
  Publications, doctoral dissertation, and technology transfer pilot projects.  

---

# 📚 Key References  

- Raissi, M. et al. (2019). *Physics-Informed Neural Networks (PINNs): A Deep Learning Framework for Solving PDEs.* JCP【1-s2.0-S0021999118307125-am.pdf】.  
- Jagtap, A. & Karniadakis, G. (2020). *XPINNs: Extended Physics-Informed Neural Networks for nonlinear PDEs.* Commun. Comput. Phys.【XPINNs_Paper.pdf】.  
- Negahdari, V. et al. (2024). *Integrating Physics into Elastic FWI.* arXiv:2406.05153【2406.05153v2.pdf】.  
- Mu, X. et al. (2025). *SeparationPINN: Physics-informed neural networks for P- and S-wave separation.* arXiv:2504.07544【2504.07544v1.pdf】.  
- Zhou, Y. et al. (2025). *LT-PINNs: Lagrangian Topology-conscious PINNs.* arXiv:2506.06300【2506.06300v3.pdf】.  
- Tronci, C. et al. (2024). *Physics-informed machine learning for wave inversion problems.* J. Sci. Comput.【Tronci2024PhysicsInformedMachine.pdf】.  
- Deng, C. et al. (2022). *OPENFWI: Large-scale benchmark datasets for seismic inversion.* NeurIPS Datasets & Benchmarks【openfwi.pdf】.  
- Wang, N. et al. (2025). *Physics-informed deep learning in geoenergy.* The Innovation Energy【XINNENERGY-2024-0097.pdf】.  

---

# 🌍 Expected Contributions  

1. A novel **PI-GAN framework** combining physics-informed constraints with generative modeling.  
2. Improved **robustness and efficiency** in FWI under incomplete or noisy data.  
3. Extension to **sustainable geoenergy applications** (geothermal, CO₂ storage).  
4. **Open-source release** ensuring reproducibility in *AI for Geoscience*.  

---

# 📂 Repository Structure  

