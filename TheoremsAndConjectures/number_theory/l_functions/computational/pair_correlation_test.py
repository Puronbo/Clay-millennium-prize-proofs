#!/usr/bin/env python3
"""
Pair correlation test for Dirichlet L-functions to test universality
beyond nearest-neighbor spacing.
"""

import sys
import os
import numpy as np
from dirichlet_lfunctions import DirichletCharacter, find_zeros_in_interval
import warnings
warnings.filterwarnings('ignore')

def pair_correlation(zeros, max_lag=10, bin_width=0.005):
    """
    Compute pair correlation function for zeros.

    For a sequence of zeros {ζ_j}, the pair correlation function R_2(r)
    measures the density of pairs with normalized spacing r.

    Args:
        zeros: array of zero heights (normalized to have unit mean spacing)
        max_lag: maximum lag to consider for pairs
        bin_width: width of bins for histogram

    Returns:
        bins: bin centers
        counts: normalized pair counts
    """
    # Normalize zeros to unit mean spacing
    if len(zeros) < 2:
        return np.array([]), np.array([])

    # Compute normalized zeros (unfolding)
    normalized_zeros = zeros.copy()
    # For now, we'll use the simple normalization assuming unit mean spacing
    # A more sophisticated approach would use the cumulative zero counting function

    # Compute differences between pairs
    pairs = []
    n_zeros = len(normalized_zeros)

    for i in range(n_zeros):
        for j in range(i+1, min(i+max_lag+1, n_zeros)):
            spacing = normalized_zeros[j] - normalized_zeros[i]
            if spacing > 0:  # Avoid zero spacing
                pairs.append(spacing)

    if not pairs:
        return np.array([]), np.array([])

    pairs = np.array(pairs)

    # Create histogram
    max_pair = np.max(pairs) if len(pairs) > 0 else 1
    bins = np.arange(0, max_pair + bin_width, bin_width)
    counts, bin_edges = np.histogram(pairs, bins=bins, density=True)
    bin_centers = (bin_edges[:-1] + bin_edges[1:]) / 2

    return bin_centers, counts

def theoretical_pair_correlation_gue(r):
    """
    Theoretical pair correlation for GUE (Gaussian Unitary Ensemble).
    R_2(r) = 1 - (sin(πr)/(πr))^2
    """
    if np.isscalar(r):
        if r == 0:
            return 0
        else:
            return 1 - (np.sin(np.pi * r) / (np.pi * r))**2
    else:
        result = np.ones_like(r, dtype=float)
        mask = r != 0
        result[mask] = 1 - (np.sin(np.pi * r[mask]) / (np.pi * r[mask]))**2
        result[~mask] = 0  # Limit as r->0
        return result

def theoretical_pair_correlation_gse(r):
    """
    Theoretical pair correlation for GSE (Gaussian Symplectic Ensemble).
    Approximate form for odd characters.
    """
    # GSE pair correlation: R_2(r) = 1 - (sin(2πr)/(2πr))^2 + (sin(πr)/(πr))^2
    if np.isscalar(r):
        if r == 0:
            return 0
        else:
            term1 = (np.sin(2 * np.pi * r) / (2 * np.pi * r))**2
            term2 = (np.sin(np.pi * r) / (np.pi * r))**2
            return 1 - term1 + term2
    else:
        result = np.ones_like(r, dtype=float)
        mask = r != 0
        term1 = (np.sin(2 * np.pi * r[mask]) / (2 * np.pi * r[mask]))**2
        term2 = (np.sin(np.pi * r[mask]) / (np.pi * r[mask]))**2
        result[mask] = 1 - term1 + term2
        result[~mask] = 0  # Limit as r->0
        return result

def test_pair_character(chi, name, t_max=1000):
    """Test pair correlation for a character."""
    print(f"\n{name}:")
    print(f"  Modulus: {chi.q}, Conductor: {chi.conductor()}, Parity: {'even' if chi.parity()==0 else 'odd'}")

    # Find zeros
    print(f"  Computing zeros up to height t = {t_max}...")
    zeros = find_zeros_in_interval(0, t_max, chi, max_zeros=2000)
    print(f"  Found {len(zeros)} zeros")

    if len(zeros) < 20:
        print(f"  Warning: Too few zeros found for pair correlation")
        return None

    # Compute pair correlation
    bins, counts = pair_correlation(zeros, max_lag=20, bin_width=0.02)

    if len(bins) > 0:
        # Theoretical predictions
        if chi.parity() == 0:  # Even character -> GUE
            theory_counts = theoretical_pair_correlation_gue(bins)
            ensemble_name = "GUE"
        else:  # Odd character -> GSE
            theory_counts = theoretical_pair_correlation_gse(bins)
            ensemble_name = "GSE"

        # Compute agreement
        if len(theory_counts) == len(counts):
            # Normalize both to compare shapes
            norm_counts = counts / np.max(counts) if np.max(counts) > 0 else counts
            norm_theory = theory_counts / np.max(theory_counts) if np.max(theory_counts) > 0 else theory_counts

            # Correlation coefficient
            if np.std(norm_counts) > 0 and np.std(norm_theory) > 0:
                correlation = np.corrcoef(norm_counts, norm_theory)[0,1]
            else:
                correlation = 0

            print(f"  Pair correlation analysis:")
            print(f"    Correlation with {ensemble_name}: {correlation:.4f}")
            print(f"    Mean spacing from data: {np.mean(np.diff(zeros)):.4f}")

            return {
                'zeros': zeros,
                'bins': bins,
                'counts': counts,
                'theory': theory_counts,
                'correlation': correlation,
                'ensemble': ensemble_name
            }

    print(f"  Could not compute reliable pair correlation")
    return None

def main():
    print("Pair Correlation Analysis for Dirichlet L-functions")
    print("=" * 55)

    results = []

    # Test Riemann zeta
    chi_trivial = DirichletCharacter(1)
    result = test_pair_character(chi_trivial, "Riemann zeta (trivial character)", t_max=1500)
    if result:
        results.append(('Riemann zeta', result))

    # Test quadratic characters
    for mod in [3, 4, 5, 7, 8]:
        chi = DirichletCharacter(mod)
        name = f"Quadratic char mod {mod}"
        result = test_pair_character(chi, name, t_max=800)
        if result:
            results.append((name, result))

    print(f"\n{'='*55}")
    print("PAIR CORRELATION SUMMARY")
    print(f"{'='*55}")
    for name, result in results:
        print(f"{name:25} | {result['ensemble']:3} | Correlation: {result['correlation']:6.4f}")

if __name__ == "__main__":
    main()