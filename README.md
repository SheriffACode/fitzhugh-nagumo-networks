# Excitability and rhythm in FitzHugh–Nagumo networks

A neuron can fire just after an inhibitory signal is released. How can this rebound organize a rhythm across a small network? I studied that question by moving from a single excitable cell to pairs and then to three coupled neurons.

**[Run the single-neuron example](single_neuron.ipynb)** · This companion notebook plots the voltage and phase plane for two currents. It uses Python 3, NumPy and Matplotlib.

## One neuron

The fast variable $v$ represents membrane voltage, and $w$ is a slower recovery variable. With external current $I$, the model used in the project is

$$
\frac{dv}{dt}=v-\frac{v^3}{3}-w+I
$$

$$
\frac{dw}{dt}=0.08(v+0.7-0.8w).
$$

The voltage nullcline is the cubic $w=v-v^3/3+I$. The recovery nullcline is the line $w=(v+0.7)/0.8$. Their intersection gives the equilibrium. Changing the input current shifts the cubic and can change the stability of this equilibrium.

## From a pair to a network

For a pair of neurons, I compared electrical coupling with excitatory and inhibitory chemical synapses. With inhibition, the important event can occur when the input is released. The suppressed cell can rebound and fire, changing which cell is active next.

The three-cell study considered three firing patterns.

| Pattern | Firing order | What to look for in a voltage trace |
| --- | --- | --- |
| Forward sequence | 1 → 2 → 3 | Peaks occur in a repeating order. |
| Reverse sequence | 3 → 2 → 1 | The order reverses when the direction of coupling changes. |
| Divergent rhythm | 2 → 1 and 3 | The two outer cells rebound at nearly the same time. |

A phase portrait helps explain the response of one cell. Aligned voltage traces show whether the cells fire together or take turns. Reading the two views together connects the geometry of the equations to the timing of the network.

## Run the network experiments

[run_networks.m](run_networks.m) brings together ten adapted experiments. Run `run_networks(1)` in MATLAB for the first experiment or `run_networks` to generate the full set of PNGs in results/run_networks. Each experiment has its own local function and retains the original source filename in a comment.

| Cases | Experiment |
| --- | --- |
| 1–3 | Chemical coupling, rebound and electrical coupling |
| 4–5 | Saddle-node and supercritical Hopf sweeps using fsolve from the Optimization Toolbox |
| 6–8 | Excitatory and inhibitory pairs with different recovery functions |
| 9–10 | Inhibitory pairs with explicit synaptic variables |

## Project background

This study was completed for Dynamical Foundations in Neuroscience at Georgia State University in Spring 2025. The MATLAB experiments are adaptations of course examples. The three unmodified examples are excluded.

Sheriff A. Akeeb
