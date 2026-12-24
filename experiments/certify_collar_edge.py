"""Certified second and third Dirichlet tests on the degree 12 shape.
Use the same ball arithmetic and Schur bound as certify_collar.py.
"""
from certify_collar import A, C, data, potential, inertia_test

M, N, T, d = 15, 14, 44, 12
R, ell, f, q, grad = data("1083614f", d, -1)
modes = [(n, m) for n in range(1, N+1) for m in range(-M, M+1)]
pi2 = (A.pi()/ell)**2
high = min(((N+1)**2*pi2).lower(), (pi2+(M+1)**2).lower())
upper = grad**2*(1+1/(4*(R-q*R)**2))
gap = A("1e-9")
tau = (high-upper-gap).lower()
print("M N", M, N, "Bmax", upper, "tau", tau, flush=True)
assert tau > 0
B = potential(R, ell, f, q, grad, d, M, N, T, modes, 1)
L = -B
for j, (n, m) in enumerate(modes):
    L[j, j] += n*n*pi2+m*m+gap
a = inertia_test(L, True)
E = potential(R, ell, f, q, grad, d, M, N, T, modes, 2)
for j in range(len(modes)):
    L[j, j] -= 2*gap
b = inertia_test(L-(E-B*B)*C(1/tau), False)
print("1083614f", -1, "certified", a, b, "gap", gap, flush=True)
assert a and b
