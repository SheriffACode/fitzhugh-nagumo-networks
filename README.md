# Excitability and rhythm in FitzHugh–Nagumo networks

Can inhibition help organize a rhythm? A suppressed cell can rebound when its inhibitory input ends. I studied this behavior by moving from a single neuron to electrical and chemical coupling, then comparing the firing order of small networks.

[Interactive notebook](implementation/single_neuron.ipynb) · [Ten MATLAB cases](implementation/run_networks.m) · [Input currents](data/) · [Results](results/) · [Course references](course-materials/)

![Voltage trajectories and phase plane](results/neuron.png)

## What changes when the current increases?

After the initial 80 time units, the run with current 0.2 produced **0** upward voltage crossings. The run with current 0.5 produced **4**. Halving the integration step from 0.02 to 0.01 preserved both counts. The phase plane shows the voltage and recovery variable together, so a single transient can be distinguished from a persistent cycle.

The model uses $dv/dt = v-v^3/3-w+I$ and $dw/dt=0.08(v+0.7-0.8w)$. The voltage nullcline moves with current. Its intersection with the recovery nullcline determines the equilibrium.

## Run it on GitHub

[Open Run project](https://github.com/SheriffACode/fitzhugh-nagumo-networks/actions/workflows/run-project.yml) and select **Run workflow** on `main`. Open the completed run and download the results under **Artifacts**. The workflow runs two single-neuron experiments with a half-step convergence check. It has read-only access to the repository. If you are visiting the project, fork it and run the workflow from the Actions tab of your fork.

For a local run, use Python 3.11 in a fresh environment at the repository root.

```bash
python -m pip install -r requirements.txt
python run.py
```

[run.py](run.py) writes to `outputs/`. The [saved results](results/) remain available for comparison.

## Explore the network experiments in MATLAB

From the root, run `addpath('implementation')` then `run_networks` for the full series, or `run_networks(2)` for the post-inhibitory rebound experiment. Cases 4 and 5 require the Optimization Toolbox for `fsolve`. The Python run covers the reference neuron. MATLAB is required to regenerate the network figures.

| Cases | Focus | What to inspect |
| --- | --- | --- |
| 1–3 | Chemical coupling, rebound and electrical coupling | Does firing resume after inhibition ends? |
| 4–5 | Saddle-node and Hopf behavior | Which equilibria persist as the current changes? |
| 6–10 | Coupling functions and inhibition | Compare the order and spacing of successive peaks. |

The [source guide](course-materials/) identifies the course examples separately from my adaptations.
