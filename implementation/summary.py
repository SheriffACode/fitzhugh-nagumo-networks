import numpy as np
import matplotlib.pyplot as plt


def simulate(current, dt=0.02, duration=240):
    def rhs(v, w):
        return np.array([v - v**3 / 3 - w + current, 0.08 * (v + 0.7 - 0.8 * w)])

    t = np.arange(round(duration / dt) + 1) * dt
    state = np.empty((len(t), 2))
    state[0] = (-1.2, -0.6)
    for j, y in enumerate(state[:-1]):
        k1 = rhs(*y)
        k2 = rhs(*(y + dt * k1 / 2))
        k3 = rhs(*(y + dt * k2 / 2))
        k4 = rhs(*(y + dt * k3))
        state[j + 1] = y + dt * (k1 + 2*k2 + 2*k3 + k4) / 6
    return t, state[:, 0], state[:, 1]


def spike_count(t, v):
    return np.count_nonzero((t[1:] > 80) & (v[:-1] < 0) & (v[1:] >= 0))



import pandas as pd

def main(out):
    cases=pd.read_csv("data/currents.csv")
    rows=[]
    fig, (trace, phase) = plt.subplots(1, 2, figsize=(9.4, 3.65),
                                      gridspec_kw={"width_ratios": [1.5, 1]})
    for case,color in zip(cases.itertuples(),["#1e497d","#ba4f20"]):
        current=case.current
        t, v, w = simulate(current,case.dt,case.duration)
        count = spike_count(t, v)
        # Repeat with half the step size to check the spike count.
        t2, v2, _ = simulate(current,case.dt/2,case.duration)
        assert spike_count(t2, v2) == count
        print(f"I = {current:.1f} gives {count} upward crossings after t = 80.")
        rows.append(dict(current=current,dt=case.dt,after_time=80,crossings=count,half_step_crossings=spike_count(t2,v2)))
        trace.plot(t, v, color=color, label=f"I = {current}", lw=1.6)
        keep = t > 80
        phase.plot(v[keep], w[keep], color=color, lw=1.8)
        phase.scatter(v[-1], w[-1], color=color, s=33, zorder=3)

    trace.axvspan(0, 80, color="#eaeff5", zorder=-1)
    trace.set(xlabel="Time (model units)", ylabel="Voltage v", xlim=(0, 240))
    trace.legend(frameon=False, ncol=2, loc="lower center", bbox_to_anchor=(0.5, -0.42))
    phase.set(xlabel="Voltage v", ylabel="Recovery w")
    for ax, title in zip((trace, phase), ("Voltage over time", "Phase plane after t = 80")):
        ax.set_title(title, loc="left", fontweight="bold", pad=12)
        ax.spines["top"].set_visible(False)
        ax.spines["right"].set_visible(False)
    fig.tight_layout(w_pad=2)
    fig.savefig(out/"neuron.png",dpi=130,bbox_inches="tight")
    plt.close(fig)
    pd.DataFrame(rows).to_csv(out/"spike_counts.csv",index=False)
