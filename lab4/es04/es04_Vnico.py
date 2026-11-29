from dwave.samplers import SimulatedAnnealingSampler  #
import numpy as np
import pandas as pd
from qubovert import boolean_var  #

# 1. Lettura del file guests.csv e costruzione della matrice simmetrica
df = pd.read_csv("./guests.csv", header=0, index_col=0)  #[cite: 8]
guests = list(df.index)
raw_matrix = df.to_numpy()

N = len(guests)  # 20 invitati[cite: 7]
T = 4  # 4 tavoli[cite: 7]
C = 5  # 5 posti per tavolo[cite: 7]

A = np.zeros((N, N), dtype=float)
for i in range(N):
  for j in range(i + 1, N):
    val = int(raw_matrix[i, j])
    if not np.isnan(val):
      A[i, j] = val
      A[j, i] = val  #[cite: 7]

# 2. Variabili binarie x[i][t] = 1 se l'invitato i siede al tavolo t[cite: 7, 11]
x = [[boolean_var(f"x_{i}_{t}") for t in range(T)] for i in range(N)]

# 3. Funzione obiettivo + vincoli di penalità[cite: 5, 7]
H = 0
for t in range(T):
  for i in range(N):
    for j in range(i + 1, N):
      H += -A[i, j] * x[i][t] * x[j][t]

P1 = 14.0
P2 = 14.0

for i in range(N):
  H += P1 * (sum(x[i][t] for t in range(T)) - 1) ** 2

for t in range(T):
  H += P2 * (sum(x[i][t] for i in range(N)) - C) ** 2

# 4. Conversione in QUBO e risoluzione con D-Wave SimulatedAnnealingSampler
qubo = H.to_qubo()
res = SimulatedAnnealingSampler().sample_qubo(qubo.Q, num_reads= 1000, num_sweeps = 400)

# Usa H.convert_solution(...)
sol = H.convert_solution(res.first.sample)

assign = np.zeros((N, T), dtype=int)
for i in range(N):
  for t in range(T):
    assign[i, t] = int(sol[f"x_{i}_{t}"])

# 5. Verifica di VALIDITÀ e QUALITÀ[cite: 7]
per_guest = assign.sum(axis=1)
per_table = assign.sum(axis=0)
is_valid = np.all(per_guest == 1) and np.all(per_table == C)

total_affinity = 0.0
conflict_pairs = []  # Coppie con affinità -1 allo stesso tavolo[cite: 7]
strong_bonds_together = []  # Coppie con affinità +2 allo stesso tavolo[cite: 7]

for t in range(T):
  seated = [i for i in range(N) if assign[i, t] == 1]
  for idx_a in range(len(seated)):
    for idx_b in range(idx_a + 1, len(seated)):
      u, v = seated[idx_a], seated[idx_b]
      score = A[u, v]
      total_affinity += score
      if score < 0:
        conflict_pairs.append((t, guests[u], guests[v], int(score)))
      elif score == 2:
        strong_bonds_together.append((t, guests[u], guests[v], score))

print(f"Valid solution: {is_valid}")
print("Guests per table:", per_table.tolist())
print(
    "Max/Min assignments per guest:",
    per_guest.max(),
    "/",
    per_guest.min(),
)
print(f"Total affinity: {total_affinity}")
print(f"Number of couples with negative affinity in the same table: {len(conflict_pairs)}")
for item in conflict_pairs:
  print(" Conflict:", item)
print(f"Unseparable couples in the same table: {len(strong_bonds_together)}")

print("\nGuests arrangement:")
for t in range(T):
  table_guests = [guests[i] for i in range(N) if assign[i, t] == 1]
  print(f"  Table {t+1}: {table_guests}")
