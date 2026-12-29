"""Render the exact sampling laws of coin proportions; use --check to verify the SVG."""

import argparse
from io import BytesIO
from math import comb, isclose, sqrt
from pathlib import Path

import matplotlib as mpl
from matplotlib.figure import Figure
from matplotlib.ticker import PercentFormatter


OUTPUT = Path(__file__).resolve().parents[1] / 'assets/diagrams/coin_sampling_distribution.svg'
P = 0.6


def _distribution(n):
    x = [k / n for k in range(n + 1)]
    mass = [comb(n, k) * P**k * (1 - P)**(n - k) for k in range(n + 1)]
    variance = sum(w * (t - P)**2 for t, w in zip(x, mass))
    if not (isclose(sum(mass), 1) and isclose(sum(t*w for t, w in zip(x, mass)), P)
            and isclose(variance, P * (1 - P) / n)):
        raise ValueError(f'Incorrect binomial moments for n={n}')
    return x, mass, sqrt(variance)


def _render():
    fig = Figure(figsize=(10, 3.45))
    axes = fig.subplots(1, 3, sharey=True)
    fig.subplots_adjust(left=.095, right=.98, bottom=.24, top=.78, wspace=.14)
    for ax, n in zip(axes, (5, 20, 100)):
        x, mass, se = _distribution(n)
        ax.set_axisbelow(True)
        ax.grid(axis='y', color='#dce5ec', linewidth=.8)
        ax.axvline(P, color='#b85a25', linestyle='--', linewidth=1.6)
        ax.vlines(x, 0, mass, color='#246392', linewidth={5: 5, 20: 3, 100: 1.1}[n])
        ax.set(xlim=(-.04, 1.04), ylim=(0, .4), xticks=[0, .2, .4, .6, .8, 1],
               yticks=[0, .1, .2, .3, .4])
        ax.yaxis.set_major_formatter(PercentFormatter(1, decimals=0))
        ax.set_title(f'n = {n}     SE = {se:.3f}', fontsize=14, pad=12, color='#183b57')
        ax.spines[['top', 'right', 'left']].set_visible(False)
        ax.spines['bottom'].set_color('#8296a8')
        ax.tick_params(length=0, pad=7, labelsize=11, colors='#354e63')
    axes[0].set_ylabel('Probability', fontsize=13, labelpad=8)
    fig.supxlabel('Fraction of heads in one experiment', fontsize=13, y=.035)
    buf = BytesIO()
    fig.savefig(buf, format='svg', metadata={'Date': None})
    return buf.getvalue()


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    with mpl.rc_context({'svg.hashsalt': 'coin-sampling', 'font.family': 'DejaVu Sans'}):
        svg = _render()
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_bytes() != svg:
            parser.error(f'Regenerate {OUTPUT}')
    else:
        OUTPUT.write_bytes(svg)
