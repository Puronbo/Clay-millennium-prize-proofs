#!/usr/bin/env python3
"""
Simple Q_L parameter test to verify the fix is working.
"""

import sys
import os
from dirichlet_lfunctions import DirichletCharacter, find_zeros_in_interval, compute_normalized_gaps
import numpy as np
import warnings
warnings.filterwarnings('ignore')

def compute_q_l(zeros):
    """Compute Q_L parameter for zeros."""
    if len(zeros) < 2:
        return None
    gaps = compute_normalized_gaps(zeros)
    if len(gaps) < 2:
        return None
    var_gap = np.var(gaps)
    q_l = abs(var_gap - 0.153000)  # GUE variance
    return q_l

def main():
    print("Simple Q_L Test")
    print("=" * 30)

    # Test Riemann zeta
    chi = DirichletCharacter(1)
    print(f"Testing Riemann zeta (q={chi.q}, parity={'even' if chi.parity()==0 else 'odd'})")

    # Test at different heights
    for height in [200, 500, 1000]:
        try:
            zeros = find_zeros_in_interval(0, height, chi, max_zeros=2000)
            q_l = compute_q_l(zeros)
            print(f"  Height {height:4d}: {len(zeros):4d} zeros, Q_L = {q_l:.6f}" if q_l is not None else f"  Height {height:4d}: Failed to compute Q_L")
        except Exception as e:
            print(f"  Height {height:4d}: Error - {e}")

    # Test a quadratic character
    chi2 = DirichletCharacter(3)
    print(f"\nTesting quadratic char mod 3 (q={chi2.q}, parity={'even' if chi2.parity()==0 else 'odd'})")

    for height in [200, 500, 1000]:
        try:
            zeros = find_zeros_in_interval(0, height, chi2, max_zeros=2000)
            q_l = compute_q_l(zeros)
            print(f"  Height {height:4d}: {len(zeros):4d} zeros, Q_L = {q_l:.6f}" if q_l is not None else f"  Height {height:4d}: Failed to compute Q_L")
        except Exception as e:
            print(f"  Height {height:4d}: Error - {e}")

if __name__ == "__main__":
    main()