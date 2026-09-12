#!/usr/bin/env python3
"""
Visualization script for comparing empirical gap distributions
with Random Matrix Theory predictions.
"""

import sys
import os
import numpy as np
import matplotlib.pyplot as plt
from dirichlet_lfunctions import DirichletCharacter, find_zeros_in_interval, compute_normalized_gaps
import warnings
warnings.filterwarnings('ignore')

def gue_distribution(s):
    """GUE (Gaussian Unitary Ensemble) distribution for normalized gaps."""
    # Approximation: (32/π^3) * s^2 * exp(-4*s^2/π)
    return (32/(np.pi**3)) * s**2 * np.exp(-4*s**2/np.pi)

def gse_distribution(s):
    """GSE (Gaussian Symplectic Ensemble) distribution for normalized gaps."""
    # Approximation for GSE
    # This is a simplified form - actual GSE is more complex
    s4 = s**4
    exp_term = np.exp(-s**2)
    poly = (4/np.pi - 5/2) * s**2 + (4 - 9/np.pi) * s + (2 - 8/np.pi)
    return (2**18 / (3**6 * np.pi**3)) * s**4 * exp_term * poly

def goe_distribution(s):
    """GOE (Gaussian Orthogonal Ensemble) distribution for normalized gaps."""
    # Approximation: (πs/2) * exp(-πs^2/4)
    return (np.pi*s/2) * np.exp(-np.pi*s**2/4)

def plot_character_distribution(chi, name, t_max=1000, bins=50):
    """Plot gap distribution for a character compared to RMT predictions."""
    print(f"Computing zeros for {name}...")

    # Find zeros
    zeros = find_zeros_in_interval(0, t_max, chi, max_zeros=5000)
    if len(zeros) < 10:
        print(f"  Not enough zeros found for {name}")
        return

    # Compute normalized gaps
    gaps = compute_normalized_gaps(zeros)
    if len(gaps) < 10:
        print(f"  Not enough gaps for {name}")
        return

    print(f"  Found {len(zeros)} zeros, {len(gaps)} gaps")

    # Create plot
    plt.figure(figsize=(10, 6))

    # Plot histogram of empirical gaps
    plt.hist(gaps, bins=bins, density=True, alpha=0.7, label='Empirical', color='blue', edgecolor='black')

    # Generate theoretical distributions
    s_vals = np.linspace(0, 4, 200)

    # Determine expected RMT based on parity
    if chi.parity() == 0:  # Even character -> GUE
        theory_vals = gue_distribution(s_vals)
        plt.plot(s_vals, theory_vals, 'r-', linewidth=2, label='GUE Prediction')
        rmt_name = "GUE"
    else:  # Odd character -> GSE (for simplicity, assuming GSE for odd characters)
        theory_vals = gse_distribution(s_vals)
        plt.plot(s_vals, theory_vals, 'r-', linewidth=2, label='GSE Prediction')
        rmt_name = "GSE"

    # Formatting
    plt.xlabel('Normalized Gap Size', fontsize=12)
    plt.ylabel('Density', fontsize=12)
    plt.title(f'{name}: Gap Distribution vs {rmt_name} Prediction\n'
              f'Modulus={chi.q}, Parity={"even" if chi.parity()==0 else "odd"}, Zeros={len(zeros)}',
              fontsize=14)
    plt.legend(fontsize=11)
    plt.grid(True, alpha=0.3)
    plt.xlim(0, 3)

    # Save plot
    safe_name = name.replace(' ', '_').replace('(', '').replace(')', '').replace('/', '_')
    filename = f"{safe_name}_gap_distribution.png"
    plt.tight_layout()
    plt.savefig(filename, dpi=150)
    print(f"  Plot saved as {filename}")
    plt.close()

def plot_comparison():
    """Create comparison plots for several characters."""
    print("Creating RMT comparison visualizations...")
    print("=" * 50)

    # Characters to visualize
    characters = [
        (DirichletCharacter(1), "Riemann zeta (trivial)"),
        (DirichletCharacter(3), "Quadratic char mod 3"),
        (DirichletCharacter(4), "Quadratic char mod 4"),
        (DirichletCharacter(5), "Quadratic char mod 5"),
        (DirichletCharacter(7), "Quadratic char mod 7"),
    ]

    for chi, name in characters:
        try:
            plot_character_distribution(chi, name, t_max=800)
        except Exception as e:
            print(f"  Error plotting {name}: {e}")

    print("=" * 50)
    print("Visualization complete!")

def plot_q_l_evolution():
    """Plot how Q_L evolves with height for Riemann zeta."""
    print("\nPlotting Q_L evolution with height...")

    chi = DirichletCharacter(1)
    heights = []
    q_l_values = []

    for height in range(100, 1501, 100):
        try:
            zeros = find_zeros_in_interval(0, height, chi, max_zeros=2000)
            if len(zeros) >= 10:
                gaps = compute_normalized_gaps(zeros)
                if len(gaps) >= 10:
                    var_gap = np.var(gaps)
                    q_l = abs(var_gap - 0.153000)
                    heights.append(height)
                    q_l_values.append(q_l)
        except Exception as e:
            print(f"  Error at height {height}: {e}")

    if heights:
        plt.figure(figsize=(10, 6))
        plt.plot(heights, q_l_values, 'b-o', linewidth=2, markersize=4)
        plt.xlabel('Height T', fontsize=12)
        plt.ylabel('Q_L = |Var(gap) - 0.153|', fontsize=12)
        plt.title('Q_L Parameter Evolution for Riemann Zeta Function\n(Demonstrating convergence to GUE)', fontsize=14)
        plt.grid(True, alpha=0.3)
        plt.yscale('log')
        plt.tight_layout()
        plt.savefig("riemann_zeta_q_l_evolution.png", dpi=150)
        print("  Q_L evolution plot saved as riemann_zeta_q_l_evolution.png")
        plt.close()

def main():
    """Main function to run all visualizations."""
    print("RMT Visualization Suite for Dirichlet L-functions")
    print("=" * 55)

    # Create individual distribution plots
    plot_comparison()

    # Create Q_L evolution plot
    plot_q_l_evolution()

    print("\nAll visualizations completed!")
    print("Generated files:")
    print("  - *_gap_distribution.png (individual character comparisons)")
    print("  - riemann_zeta_q_l_evolution.png (Q_L evolution)")

if __name__ == "__main__":
    main()