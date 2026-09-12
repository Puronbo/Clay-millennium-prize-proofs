#!/usr/bin/env python3
"""
Test higher order Dirichlet characters (cubic, quartic) to verify
parity-based predictions: even characters -> GUE, odd characters -> GSE.
"""

import sys
import os
import numpy as np
import math
from dirichlet_lfunctions import DirichletCharacter, find_zeros_in_interval, compute_normalized_gaps
import warnings
warnings.filterwarnings('ignore')

def create_cubic_character_mod(q):
    """
    Create a cubic character modulo q when possible.
    For prime q ≡ 1 mod 3, there exist cubic characters.
    """
    if q < 3 or not is_prime(q):
        return None

    # For simplicity, let's create a specific example
    # Cubic character mod 7: values are 0, 1, ω, ω², ... where ω = e^(2πi/3)
    if q == 7:
        # Primitive cubic character mod 7
        # Using generator 3 of (Z/7Z)* = {1,2,3,4,5,6}
        # 3^0=1, 3^1=3, 3^2=2, 3^3=6, 3^4=4, 3^5=5 (mod 7)
        # Assign: χ(3^k) = ω^k where ω = e^(2πi/3)
        omega = complex(-0.5, math.sqrt(3)/2)  # e^(2πi/3)
        values = [0] * 7
        powers = [1, 3, 2, 6, 4, 5]
        for k, val in enumerate(powers):
            values[val] = omega ** k
        return DirichletCharacter(q, values)

    return None

def create_quartic_character_mod(q):
    """
    Create a quartic character modulo q when possible.
    For prime q ≡ 1 mod 4, there exist quartic characters.
    """
    if q < 4 or not is_prime(q):
        return None

    # Quartic character mod 5
    if q == 5:
        # Using generator 2 of (Z/5Z)* = {1,2,3,4}
        # 2^0=1, 2^1=2, 2^2=4, 2^3=3 (mod 5)
        # Assign: χ(2^k) = i^k where i = sqrt(-1)
        i = complex(0, 1)
        values = [0] * 5
        powers = [1, 2, 4, 3]
        for k, val in enumerate(powers):
            values[val] = i ** k
        return DirichletCharacter(q, values)

    # Quartic character mod 13
    if q == 13:
        # Using generator 2 of (Z/13Z)*
        values = [0] * 13
        # 2 is a primitive root mod 13: 2^0=1, 2^1=2, 2^2=4, 2^3=8, 2^4=3, 2^5=6, 2^6=12, 2^7=11, 2^8=9, 2^9=5, 2^10=10, 2^11=7
        powers = [1, 2, 4, 8, 3, 6, 12, 11, 9, 5, 10, 7]
        # i = sqrt(-1), so i^4 = 1
        i = complex(0, 1)
        for k, val in enumerate(powers):
            values[val] = i ** k
        return DirichletCharacter(q, values)

    return None

def is_prime(n):
    """Check if n is prime."""
    if n < 2:
        return False
    if n == 2:
        return True
    if n % 2 == 0:
        return False
    for i in range(3, int(math.isqrt(n)) + 1, 2):
        if n % i == 0:
            return False
    return True

def test_character_higher_order(chi, name, t_max=800):
    """Test a character for higher order analysis."""
    print(f"\n{name}:")
    print(f"  Modulus: {chi.q}, Conductor: {chi.conductor()}, Parity: {'even' if chi.parity()==0 else 'odd'}")

    # Find zeros
    print(f"  Computing zeros up to height t = {t_max}...")
    zeros = find_zeros_in_interval(0, t_max, chi, max_zeros=1000)
    print(f"  Found {len(zeros)} zeros")

    if len(zeros) < 10:
        print(f"  Warning: Too few zeros found for meaningful statistics")
        return None

    # Compute normalized gaps
    gaps = compute_normalized_gaps(zeros)
    print(f"  Computed {len(gaps)} normalized gaps")

    if len(gaps) < 5:
        print(f"  Warning: Too few gaps for statistics")
        return None

    # Compute statistics
    mean_gap = np.mean(gaps)
    var_gap = np.var(gaps)
    median_gap = np.median(gaps)

    print(f"  Statistics:")
    print(f"    Mean gap: {mean_gap:.6f}")
    print(f"    Gap variance: {var_gap:.6f}")
    print(f"    Median gap: {median_gap:.6f}")

    # Determine expected RMT behavior based on character parity
    if chi.parity() == 0:  # Even character -> expect GUE
        expected_mean, expected_var = 1.0, 0.153
        rmt_type = "GUE"
        mean_dev = abs(mean_gap - expected_mean)
        var_dev = abs(var_gap - expected_var) if var_gap is not None else None
        print(f"  Expected ({rmt_type}): mean={expected_mean:.6f}, var={expected_var:.6f}")
        print(f"  Deviations: Dmean={mean_dev:.6f}", end="")
        if var_dev is not None:
            print(f", Dvar={var_dev:.6f}")
            # Calculate percentage agreement
            mean_agree = (1 - mean_dev/expected_mean) * 100 if expected_mean != 0 else 0
            var_agree = (1 - var_dev/expected_var) * 100 if expected_var != 0 else 0
            print(f"  Agreement (%): mean={mean_agree:.1f}%, var={var_agree:.1f}%")
        else:
            print()
    else:  # Odd character -> could be GOE or GSE
        print(f"  Expected for odd char: mean=1.0")
        print(f"    GOE: var~0.199")
        print(f"    GSE: var~0.068")

        goe_dev = abs(var_gap - 0.199) if var_gap is not None else None
        gse_dev = abs(var_gap - 0.068) if var_gap is not None else None

        if goe_dev is not None and gse_dev is not None:
            print(f"  Deviations from GOE: Dmean={abs(mean_gap-1.0):.6f}, Dvar={goe_dev:.6f}")
            print(f"  Deviations from GSE: Dmean={abs(mean_gap-1.0):.6f}, Dvar={gse_dev:.6f}")

            # Determine which is closer
            if goe_dev < gse_dev:
                closer = "GOE"
                closer_dev = goe_dev
                closer_var = 0.199
            else:
                closer = "GSE"
                closer_dev = gse_dev
                closer_var = 0.068

            print(f"  -> Closer to {closer} (Dvar={closer_dev:.6f})")
            # Calculate percentage agreement
            mean_agree = (1 - abs(mean_gap-1.0)/1.0) * 100
            var_agree = (1 - closer_dev/closer_var) * 100 if closer_var != 0 else 0
            print(f"  Agreement (%): mean={mean_agree:.1f}%, var={var_agree:.1f}%")

    # Additional diagnostics
    print(f"  Zero height range: {zeros[0]:.2f} to {zeros[-1]:.2f}")
    if len(zeros) > 1:
        avg_spacing = (zeros[-1] - zeros[0]) / (len(zeros) - 1)
        print(f"  Average raw spacing: {avg_spacing:.6f}")
        # Expected average spacing ~ 2π / log(T/(2π))
        if zeros[-1] > 2*np.pi:
            expected_spacing = 2*np.pi / np.log(zeros[-1]/(2*np.pi))
            print(f"  Expected avg spacing: {expected_spacing:.6f}")
            print(f"  Spacing ratio: {avg_spacing/expected_spacing:.6f}")

    return {
        'zeros': zeros,
        'gaps': gaps,
        'mean_gap': mean_gap,
        'var_gap': var_gap,
        'median_gap': median_gap,
        'parity': chi.parity()
    }

def main():
    print("Higher Order Character Analysis for Dirichlet L-functions")
    print("=" * 60)

    results = []

    # Test Riemann zeta for reference
    chi_trivial = DirichletCharacter(1)
    result = test_character_higher_order(chi_trivial, "Riemann zeta (trivial character)", t_max=800)
    if result:
        results.append(('Riemann zeta', result))

    # Test quadratic characters for reference
    for mod in [3, 5]:
        chi = DirichletCharacter(mod)
        name = f"Quadratic char mod {mod}"
        result = test_character_higher_order(chi, name, t_max=800)
        if result:
            results.append((name, result))

    # Test cubic characters
    cubic_chars = []
    for mod in [7]:  # Known to have cubic characters
        chi = create_cubic_character_mod(mod)
        if chi is not None and chi.is_primitive():
            cubic_chars.append((chi, f"Cubic char mod {mod}"))

    for chi, name in cubic_chars:
        result = test_character_higher_order(chi, name, t_max=600)
        if result:
            results.append((name, result))

    # Test quartic characters
    quartic_chars = []
    for mod in [5, 13]:  # Known to have quartic characters
        chi = create_quartic_character_mod(mod)
        if chi is not None and chi.is_primitive():
            quartic_chars.append((chi, f"Quartic char mod {mod}"))

    for chi, name in quartic_chars:
        result = test_character_higher_order(chi, name, t_max=600)
        if result:
            results.append((name, result))

    print(f"\n{'='*60}")
    print("HIGHER ORDER CHARACTER SUMMARY")
    print(f"{'='*60}")
    for name, result in results:
        parity_str = "even" if result['parity'] == 0 else "odd"
        print(f"{name:25} | Parity: {parity_str:4} | Mean gap: {result['mean_gap']:6.4f} | Var gap: {result['var_gap']:6.4f}")

if __name__ == "__main__":
    main()