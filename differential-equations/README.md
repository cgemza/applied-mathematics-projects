# Aquifer Pump Model

## Project Overview

I developed this project after completing my Differential Equations course to explore how differential equations can be applied to a real-world problem involving rainfall, soil saturation, and water removal. We had recently received a lot of rain on our ranch and the gravel road turned into mud. I imagined a water management system where water was collected in an underground aquifer and then removed via a pump when it reached capacity.

![Road Conditions](Picture_of_Road.jpg)

## Mathematical Model

The system is modeled using a first-order ordinary differential equation:

$$
\frac{ds}{dt}=r\left(1-\frac{s}{k}\right)-W\frac{s}{k}
$$

| Variable | Description | Units |
|---|---|---|
| t | Time | Minutes |
| s | Soil saturation | Gallons |
| k | Maximum saturation capacity | Gallons |
| r | Rainfall inflow rate | Gallons/minute |
| W | Maximum pump removal rate | Gallons/minute |
| s₀ | Initial soil saturation | Gallons |

[View my handwritten differential equation work](solved_differential_equation.pdf)

## Model Assumptions

- Maximum soil saturation capacity is 100 gallons.
- Rainfall absorption decreases linearly as soil saturation increases.
- Pump removal increases linearly as soil saturation increases.
- Rainfall and maximum pump removal rates remain constant within each scenario.
- Each simulation runs for 90 minutes.

## MATLAB Implementation

I developed the model using MATLAB-compatible code in Visual Studio Code and tested it using GNU Octave Online.

The built-in `ode45` solver uses an adaptive Runge-Kutta method to approximate the solution to the differential equation. I used a matrix and a `for` loop to run five scenarios and plot the results on a single graph.

[View MATLAB source code](aquifer_model.m)

## Simulation Scenarios

| Scenario | Rainfall (gal/min) | Pump (gal/min) | Initial Saturation (gal) |
|---|---:|---:|---:|
| Baseline | 0 | 5 | 0 |
| Rainfall Only | 10 | 0 | 0 |
| Drainage Only | 0 | 5 | 100 |
| Rainfall and Pumping | 10 | 5 | 0 |
| Stronger Pumping | 10 | 20 | 0 |

## Simulation Results

![Simulation Results](simulation_results.png)

The results demonstrate how different rainfall and pumping rates affect soil saturation over time.

- The baseline scenario remains at zero saturation.
- Rainfall without pumping causes soil saturation to approach maximum capacity.
- Pumping without rainfall causes soil saturation to decrease over time.
- Simultaneous rainfall and pumping result in an equilibrium saturation level.
- Increasing the maximum pump removal rate reduces the equilibrium saturation level.

## Running the Model

The script can be executed in MATLAB or GNU Octave using the following command:

```matlab
aquifer_model
```

## Limitations and Future Improvements

This is a simplified mathematical model intended to explore the practical application of differential equations rather than accurately predict groundwater conditions.

Potential improvements include:

- Incorporating variable rainfall rates over time.
- Accounting for different soil properties.
- Modeling a pump that activates at a specified saturation threshold.
- Comparing numerical and analytical solutions.
- Evaluating pump capacity requirements under different rainfall conditions.

## Tools and Concepts

- MATLAB
- GNU Octave
- Visual Studio Code
- First-order ordinary differential equations
- Numerical methods
- Mathematical modeling
- Parametric analysis
- Data visualization
