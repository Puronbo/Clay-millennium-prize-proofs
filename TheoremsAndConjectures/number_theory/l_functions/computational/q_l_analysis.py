#!/usr/bin/env python3
"""
Deeper analysis of the Q_L parameter as a quantitative universality diagnostic.
Examines how Q_L varies with height and across different characters.
"""

import sys
import os
import numpy as np
import math
from dirichlet_lfunctions import DirichletCharacter, find_zeros_in_interval, compute_normalized_gaps
import warnings
warnings.filterwarnings('ignore')

def compute_q_l_statistics(zeros, gaps):
    """
    Compute Q_L parameter and related statistics.

    Q_L = |var_gap - var_GUE| where var_GUE = 0.153000
    """
    if len(gaps) < 2:
        return None

    mean_gap = np.mean(gaps)
    var_gap = np.var(gaps)

    # Expected values for GUE
    expected_mean = 1.0
    expected_var = 0.153000

    # Q_L parameter: absolute deviation from GUE variance
    q_l = abs(var_gap - expected_var)

    # Relative errors
    mean_error = abs(mean_gap - expected_mean) / expected_mean if expected_mean != 0 else 0
    var_error = abs(var_gap - expected_var) / expected_var if expected_var != 0 else 0

    return {
        'mean_gap': mean_gap,
        'var_gap': var_gap,
        'q_l': q_l,
        'mean_error': mean_error,
        'var_error': var_error,
        'num_zeros': len(zeros),
        'num_gaps': len(gaps)
    }

def analyze_q_l_by_height(chi, name, max_height=2000, height_step=200):
    """
    Analyze how Q_L varies with height for a given character.
    """
    print(f"\n{name}: Q_L Analysis by Height")
    print(f"  Modulus: {chi.q}, Conductor: {chi.conductor()}, Parity: {'even' if chi.parity()==0 else 'odd'}")
    print(f"  {'Height':>7} {'Zeros':>7} {'Q_L':>10} {'Mean Err':>10} {'Var Err':>10}")
    print(f"  {'-'*55}")

    results = []

    for height in range(height_step, max_height + 1, height_step):
        try:
            zeros = find_zeros_in_interval(0, height, chi, max_zeros=10000)
            if len(zeros) < 10:
                continue

            gaps = compute_normalized_gaps(zeros)
            if len(gaps) < 5:
                continue

            stats = compute_q_l_statistics(zeros, gaps)
            if stats is None:
                continue

            results.append({
                'height': height,
                'zeros': len(zeros),
                'q_l': stats['q_l'],
                'mean_error': stats['mean_error'],
                'var_error': stats['var_error']
            })

            print(f"  {height:7d} {len(zeros):7d} {stats['q_l']:10.6f} {stats['mean_error']:10.6f} {stats['var_error']:10.6f}")

        except Exception as e:
            print(f"  {height:7d} {'Error':>7} {'N/A':>10} {'N/A':>10} {'N/A':>10}")
            continue

    return results

def analyze_q_l_by_character(characters, max_height=1000):
    """
    Compare Q_L across different characters at a fixed height.
    """
    print(f"\n{'='*60}")
    print(f"Q_L Comparison Across Characters (Height ≤ {max_height})")
    print(f"{'='*60}")
    print(f"  {'Character':<25} {'Parity':<6} {'Zeros':<7} {'Q_L':<10} {'Mean A%':<8} {'Var A%':<8}")
    print(f"  {'-'*60}")

    results = []

    for chi, name in characters:
        try:
            zeros = find_zeros_in_interval(0, max_height, chi, max_zeros=10000)
            if len(zeros) < 10:
                continue

            gaps = compute_normalized_gaps(zeros)
            if len(gaps) < 5:
                continue

            stats = compute_q_l_statistics(zeros, gaps)
            if stats is None:
                continue

            mean_agreement = (1 - stats['mean_error']) * 100
            var_agreement = (1 - stats['var_error']) * 100

            results.append({
                'name': name,
                'parity': 'even' if chi.parity() == 0 else 'odd',
                'zeros': len(zeros),
                'q_l': stats['q_l'],
                'mean_agreement': mean_agreement,
                'var_agreement': var_agreement
            })

            print(f"  {name:<25} {('even' if chi.parity()==0 else 'odd'):<6} {len(zeros):<7} {stats['q_l']:<10.6f} {mean_agreement:<8.2f} {var_agreement:<8.2f}")

        except Exception as e:
            print(f"  {name:<25} {'Error':<6} {'N/A':<7} {'N/A':<10} {'N/A':<8} {'N/A':<8}")
            continue

    return results

def main():
    print("Q_L Parameter Analysis for Dirichlet L-functions")
    print("=" * 55)

    # Define characters to test
    characters = [
        (DirichletCharacter(1), "Riemann zeta (trivial)"),
        (DirichletCharacter(3), "Quadratic mod 3"),
        (DirichletCharacter(4), "Quadratic mod 4"),
        (DirichletCharacter(5), "Quadratic mod 5"),
        (DirichletCharacter(7), "Quadratic mod 7"),
        (DirichletCharacter(8), "Quadratic mod 8"),
        (DirichletCharacter(11), "Quadratic mod 11"),
    ]

    # Analyze Q_L by height for Riemann zeta
    print("\n" + "="*55)
    print("Q_L BY HEIGHT ANALYSIS")
    print("="*55)
    zeta_results = analyze_q_l_by_height(DirichletCharacter(1), "Riemann zeta", max_height=1500, height_step=150)

    # Analyze Q_L by character at fixed height
    char_results = analyze_q_l_by_character(characters, max_height=1000)

    # Summary and insights
    print(f"\n{'='*55}")
    print("Q_L ANALYSIS SUMMARY")
    print(f"="*55)

    if zeta_results:
        # Show how Q_L changes with height
        initial_q_l = zeta_results[0]['q_l'] if zeta_results else None
        final_q_l = zeta_results[-1]['q_l'] if zeta_results else None

        if initial_q_l is not None and final_q_l is not None:
            print(f"Riemann zeta Q_L evolution:")
            print(f"  At low height:  Q_L = {initial_q_l:.6f}")
            print(f"  At high height: Q_L = {final_q_l:.6f}")
            print(f"  Change:         {final_q_l - initial_q_l:+.6f}")

            # Check if Q_L decreases with height (convergence to GUE)
            if final_q_l < initial_q_l:
                print(f"  Trend: Q_L decreases with height → convergence to GUE")
            else:
                print(f"  Trend: Q_L increases with height → deviation from GUE")

    if char_results:
        # Find character with smallest Q_L (closest to GUE)
        best_char = min(char_results, key=lambda x: x['q_l'])
        worst_char = max(char_results, key=lambda x: x['q_l'])

        print(f"\nCharacter comparison at height ≤ 1000:")
        print(f"  Closest to GUE: {best_char['name']} (Q_L = {best_char['q_l']:.6f})")
        print(f"  Farthest from GUE: {worst_char['name']} (Q_L = {worst_char['q_l']:.6f})")

        # Separate by parity
        even_chars = [c for c in char_results if c['parity'] == 'even']
        odd_chars = [c for c in char_results if c['parity'] == 'odd']

        if even_chars:
            best_even = min(even_chars, key=lambda x: x['q_l'])
            print(f"  Best even character: {best_even['name']} (Q_L = {best_even['q_l']:.6f})")

        if odd_chars:
            best_odd = min(odd_chars, key=lambda x: x['q_l'])
            print(f"  Best odd character:  {best_odd['name']} (Q_L = {best_odd['q_l']:.6f})")

if __name__ == "__main__":
    main()