# Predator–Prey Ecosystem Modelling & Simulation

## Overview
This project explores predator–prey dynamics using a combination of analytical modelling, numerical simulation, and agent-based methods.

The focus is on comparing continuous dynamical systems (ODEs) with stochastic simulations, and understanding when and why their behaviour diverges.

---

## Model Description

### Logistic Growth (Prey Only)
The baseline model incorporates a carrying capacity, producing:
- Sigmoidal growth toward equilibrium
- Stability at the carrying capacity
- Dependence on growth and death rates

---

### Predator–Prey System
The model is extended to a coupled nonlinear system:
- Prey (rabbits) follow logistic growth with predation
- Predators (foxes) depend on prey for reproduction

This system exhibits:
- Multiple equilibria (extinction, prey-only, coexistence)
- Parameter-dependent stability
- Oscillatory dynamics in phase space

---

### Mathematical Model
We model the system using a logistic Lotka–Volterra framework:

dR/dt = (α − β)R(1 − R/K) − γRF  
dF/dt = λRF − ξF  

- The logistic term introduces a carrying capacity for the prey
- Predator growth depends on prey interaction

---

## Phase Space Analysis

### Phase Portraits (Different Parameter Regimes)
<img width="1506" height="763" alt="Phase Portraits" src="https://github.com/user-attachments/assets/3e327ed0-30b6-4ef0-9eab-ca45aa25beb9" />


- Stable spiral behaviour appears when coexistence conditions are satisfied  
- Trajectories converge to a non-trivial equilibrium point  
- Changing parameters (e.g. carrying capacity, interaction rates) alters stability  

---

### Numerical Trajectories
<img width="1506" height="763" alt="Numerical Trajectories" src="https://github.com/user-attachments/assets/1d99d856-e478-4032-8950-1de38dee6c96" />


- Time evolution confirms convergence to equilibrium in stable regimes  
- When coexistence conditions fail, predator extinction occurs  
- Strong agreement with analytical predictions in continuous models  

---

## Agent-Based Simulation (NetLogo)

An agent-based model was implemented to test the analytical results:

- Individual rabbits and foxes simulated as discrete agents  
- Random movement and probabilistic interactions  
- Finite population effects explicitly captured  

### Key Observation
Simulations frequently resulted in:
- Predator extinction  
- Convergence to prey-only equilibrium  

---

## Core Insight

Deterministic and stochastic models can produce fundamentally different outcomes.

> Even when ODE models predict stable coexistence, stochastic simulations may fail to realise it due to randomness and finite population effects.

Contributing factors:
- Discrete populations (integer constraints)
- Low interaction rates at small population sizes
- Random fluctuations dominating dynamics

---

## Tools & Technologies
- **Mathematica** — numerical ODE solving and phase space analysis  
- **NetLogo** — agent-based simulation  
- **Mathematical modelling** — nonlinear dynamical systems  

---

## Skills Demonstrated
- Nonlinear dynamical systems  
- Differential equation modelling  
- Numerical simulation  
- Agent-based modelling  
- Scientific computing  
- Model validation and critical analysis  
