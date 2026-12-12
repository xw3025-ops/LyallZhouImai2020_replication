"""
04_figures.py  (run from the repository root after the R scripts)

Draws the three essay figures from the CSV tables in output/tables:
  fig1_ri.png      sampling distributions under the sharp null (Extension 1)
  fig2_attrition.png  published estimates vs. inverse probability weighting and trimming bounds (Extension 2)
  fig3_cace.png    CACE as a function of an excludability violation (Extension 3)

Usage: python code/04_figures.py [tables_dir] [figures_dir]
"""
import sys
from pathlib import Path

import numpy as np
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

BLUE, ORANGE, PURPLE, GREY = "#0072B2", "#D55E00", "#7B3294", "#9A9A9A"
WIDTH = 6.5  # text width of the essay, inches

SHORT = {
    "TVET -> cash earned (E2)": "TVET → earned cash (E2)",
    "UCT -> RR Pro-Tal vs Pro-Gov (E1)": "UCT → RR index (E1)",
    "UCT x TVET -> RR (E2)": "UCT × TVET → RR index (E2)",
    "UCT within TVET control -> RR (E2)": "UCT, TVET control → RR (E2)",
    "UCT -> violence justified, family (E2)": "UCT → violence justified (E2)",
    "UCT -> disputes with neighbor (E2)": "UCT → neighbor disputes (E2)",
}


def style():
    plt.rcParams.update({
        "font.size": 9, "axes.titlesize": 9, "axes.labelsize": 9,
        "legend.fontsize": 8, "xtick.labelsize": 7, "ytick.labelsize": 7,
        "axes.spines.top": False, "axes.spines.right": False,
        "axes.titlelocation": "left", "legend.frameon": False,
        "savefig.dpi": 400, "savefig.bbox": "tight",
        "pdf.fonttype": 42, "ps.fonttype": 42,
    })


def fig1_ri(tables):
    draws = pd.read_csv(tables / "ri_distributions.csv")
    obs = pd.read_csv(tables / "ri_observed.csv")
    fig, axes = plt.subplots(2, 3, figsize=(WIDTH, 3.9))
    for ax, (_, row) in zip(axes.flat, obs.iterrows()):
        d = draws.loc[draws.Estimand == row.Estimand, "draw"].to_numpy()
        lim = max(np.abs(d).max(), abs(row.observed)) * 1.15
        bins = np.linspace(-lim, lim, 41)
        ax.hist(d, bins=bins, color="#C8C8C8", edgecolor="white", linewidth=0.3)
        ax.axvline(row.observed, color=BLUE, lw=1.6)
        ax.axvline(-row.observed, color=BLUE, lw=0.9, ls=(0, (2, 2)))
        ax.set_xlim(-lim, lim)
        ax.set_title(SHORT[row.Estimand], fontsize=8)
        ax.text(0.5, 0.97, f"RI p = {row.RI_p:.3f}", transform=ax.transAxes,
                ha="center", va="top", fontsize=7, color=BLUE)
        ax.set_yticks([])
        ax.spines["left"].set_visible(False)
        ax.set_ylim(0, ax.get_ylim()[1] * 1.25)
    for ax in axes[1]:
        ax.set_xlabel("Estimate under the sharp null")
    fig.tight_layout(h_pad=1.2, w_pad=1.0)
    return fig


def fig2_attrition(tables):
    ri = pd.read_csv(tables / "ext1_randomization_inference.csv")
    ipw = pd.read_csv(tables / "ext2b_ipw.csv")
    lee = pd.read_csv(tables / "ext2c_bounds.csv")
    df = ri.merge(ipw, on="Estimand")
    fig, ax = plt.subplots(figsize=(5.3, 2.9))
    y = np.arange(len(df))[::-1]
    lo = df.Authors_est - 1.96 * df.Authors_SE
    hi = df.Authors_est + 1.96 * df.Authors_SE
    ax.axvline(0, color=GREY, lw=0.8)
    ax.hlines(y, lo, hi, color="black", lw=1.2)
    ax.plot(df.Authors_est, y, "o", color="black", ms=5, label="Published (95% CI)")
    ax.plot(df.IPW, y - 0.22, "^", mfc="white", mec=BLUE, mew=1.3, ms=6,
            label="Inverse probability weighted", ls="none")
    for _, r in lee.iterrows():
        yy = y[df.index[df.Estimand == r.Estimand][0]] + 0.24
        ax.hlines(yy, r.lee_lo, r.lee_hi, color=ORANGE, lw=3.5)
    ax.plot([], [], color=ORANGE, lw=3.5, label="Trimming bounds")
    ax.set_yticks(y)
    ax.set_yticklabels([SHORT[e] for e in df.Estimand], fontsize=8)
    ax.set_xlabel("Intent-to-treat effect (ITT)")
    ax.set_ylim(-0.7, len(df) - 0.3)
    ax.margins(x=0.04)
    ax.legend(loc="lower left", bbox_to_anchor=(0.0, 1.0), ncol=3, handlelength=1.6,
              columnspacing=1.2, borderaxespad=0.2)
    return fig


def fig3_cace(tables):
    c = pd.read_csv(tables / "ext3_cace.csv")
    deltas = np.linspace(-0.35, 0.35, 141)
    fig, ax = plt.subplots(figsize=(5.4, 3.0))
    ax.axhline(0, color=GREY, lw=0.8)
    ax.axvline(0, color=GREY, lw=0.8, ls=(0, (2, 2)))
    styles = [(BLUE, "-"), (ORANGE, (0, (5, 2))), (PURPLE, (0, (1.5, 1.5)))]
    labels = ["UCT → RR index (E1)", "UCT, TVET control → RR (E2)", "UCT → violence justified (E2)"]
    for (_, r), (col, ls), lab in zip(c.iterrows(), styles, labels):
        cace = (r.ITT - (1 - r.ITT_D) * deltas) / r.ITT_D
        ax.plot(deltas, cace, color=col, ls=ls, lw=1.6)
        ax.plot([0], [r.CACE], "o", color=col, ms=4.5)
        ax.plot([r.delta_that_zeroes_CACE], [0], "o", mfc="white", mec=col, mew=1.3, ms=5.5)
        ax.text(deltas[-1] + 0.01, cace[-1], lab, color=col, fontsize=8, va="center")
    ax.set_xlabel("Direct effect of assignment on Never-Takers (δ)")
    ax.set_ylabel("CACE(δ)")
    ax.text(0.01, 0.03, "filled dot: excludability holds (δ = 0)\nopen dot: δ that sets the CACE to zero",
            transform=ax.transAxes, ha="left", va="bottom", fontsize=7, color="#6B6B6B")
    ax.set_xlim(deltas[0], deltas[-1])
    ax.margins(y=0.06)
    return fig


def main(tables, out):
    out.mkdir(parents=True, exist_ok=True)
    style()
    figs = {"fig1_ri.png": fig1_ri(tables), "fig2_attrition.png": fig2_attrition(tables),
            "fig3_cace.png": fig3_cace(tables)}
    for name, fig in figs.items():
        fig.savefig(out / name)
    return figs


if __name__ == "__main__":
    root = Path(__file__).resolve().parent.parent
    tables = Path(sys.argv[1]) if len(sys.argv) > 1 else root / "output" / "tables"
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else root / "output" / "figures"
    for fig in main(tables, out).values():
        plt.close(fig)
