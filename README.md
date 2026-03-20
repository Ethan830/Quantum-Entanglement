# Quantum Entanglement
Quantum Entanglement Lab: Bell Inequality &amp; Malus’s Law Analysis using Photon Polarization Experiments

This project explores quantum entanglement through experimental analysis of photon polarization correlations. Using entangled photon pairs generated via spontaneous parametric downconversion (SPDC), the lab investigates the violation of Bell’s Inequality (CHSH form) and validates Malus’s Law behavior.


## Objectives
- Measure polarization correlations of entangled photons  
- Compute expectation values E(alpha, beta)  
- Evaluate the Bell parameter S  
- Compare experimental results with classical (hidden variable) predictions  
- Verify sinusoidal behavior predicted by Malus’s Law  

---

## Experimental Setup
- 405 nm diagonally polarized laser  
- Beta Barium Borate (BBO) crystal for SPDC  
- Two polarizers at angles alpha and beta  
- Coincidence photon detection system  

Entangled state used:
|ψ⟩ = (1/√2)(|H_A H_B⟩ + |V_A V_B⟩)

---

## Results
- Measured Bell parameter: S = 2.00 ± 0.10  
- Result is inconclusive: slightly exceeds classical limit |S| ≤ 2, but uncertainty overlaps  
- Coincidence counts follow:  
  P(alpha, beta) = (1/2)cos²(beta − alpha)  
- Malus’s Law behavior observed with a sinusoidal pattern, though with angular offset  

---

## Data and Analysis
- 16 coincidence measurements across different polarizer angles  
- MATLAB used to compute S from experimental data  
- Sinusoidal fit compared with theoretical Malus’s Law curve  

---

## Sources of Error
- Misalignment of laser and optical components  
- Imperfect polarization of photons  
- BBO crystal tilt and calibration issues  
- Sensitivity to angular precision  

---

## Key Concepts
- Quantum Entanglement  
- Bell Inequality (CHSH)  
- Hidden Variable Theories  
- Polarization States  
- Malus’s Law  
