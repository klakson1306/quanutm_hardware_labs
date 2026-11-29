from qubovert import boolean_var
from qubovert import QUBO
import numpy as np
from qubovert.sim import anneal_qubo
import pandas as pd
from dwave.samplers import SimulatedAnnealingSampler

solver = "qubovert" #choose the solver: "qubovert" or "dwaves"

if solver == "qubovert":
    df = pd.read_csv('./guests.csv',header=0,index_col=0)
    num_tables = 4
    num_guests = len(df)
    seats_table = num_guests // num_tables

    variables = [[boolean_var(name=f'x_{k}_{df.columns[i]}') for i in range(num_guests)]
                for k in range(num_tables)] #x_ki where k is the table number and i is the guest

    #write the function to minimize
    cost_f = QUBO()
    for k in range(num_tables):
        for i in range(num_guests):
            for j in range(i+1,num_guests):
                cost_f-= variables[k][i]*variables[k][j]*df.values[i][j]

    #the first constraint (each table must have 5 seats)
    costraint_1 = QUBO()
    for k in range(num_tables):
        sub = QUBO()
        sub-=seats_table
        for i in range(num_guests):
            sub+= variables[k][i]
        sub = sub**2
        costraint_1+=sub

    #the second constraint (each guest must be in 1 and only 1 table)
    costraint_2 = QUBO()
    for i in range(num_guests):
        sub = QUBO()
        sub-=1
        for k in range(num_tables):
            sub+=variables[k][i]
        sub = sub**2
        costraint_2+=sub

    #calculating the weights of the constraints
    W = df.fillna(0).to_numpy()
    W = W + W.T 

    max_move_gain = max(
        np.sort(np.delete(W[i], i))[-seats_table:].sum()
        - np.sort(np.delete(W[i], i))[:seats_table - 1].sum()
        for i in range(num_guests)
    )
    max_top = max(np.sort(np.delete(W[i], i))[-(seats_table - 1):].sum() for i in range(num_guests))
    min_bot = min(np.sort(np.delete(W[i], i))[:seats_table - 1].sum() for i in range(num_guests))

    p1 = max_move_gain / 2 + 2        # 8.0
    p2 = (max_top - min_bot) / 2 + 2  # 7.5
    model = cost_f + p1*costraint_1 + p2*costraint_2
    solution = anneal_qubo(model, num_anneals=4000).best.state
    p_guests = costraint_2.value(solution)
    p_table = costraint_1.value(solution)
    score = -cost_f.value(solution)

    print(f'Penalty guests: {p_guests}\nPenaly tables: {p_table}\nScore cost function: {score}')
    for k in range(num_tables):
        seated = [df.columns[i] for i in range(num_guests) if solution[f'x_{k}_{df.columns[i]}'] == 1]
        print(f"Table {k} ({len(seated)}): {seated}")

elif solver == "dwave":

    df = pd.read_csv("./guests.csv", header=0, index_col=0)
    guests = list(df.index)
    raw_matrix = df.to_numpy()

    N = len(guests)
    T = 4
    C = 5

    A = np.zeros((N, N), dtype=float)
    for i in range(N):
        for j in range(i + 1, N):
            val = int(raw_matrix[i, j])
            if not np.isnan(val):
                A[i, j] = val
                A[j, i] = val

    x = [[boolean_var(f"x_{i}_{t}") for t in range(T)] for i in range(N)]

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

    qubo = H.to_qubo()
    res = SimulatedAnnealingSampler().sample_qubo(qubo.Q, num_reads=1000, num_sweeps=400)

    sol = H.convert_solution(res.first.sample)

    assign = np.zeros((N, T), dtype=int)
    for i in range(N):
        for t in range(T):
            assign[i, t] = int(sol[f"x_{i}_{t}"])

    per_guest = assign.sum(axis=1)
    per_table = assign.sum(axis=0)
    is_valid = np.all(per_guest == 1) and np.all(per_table == C)

    total_affinity = 0.0
    conflict_pairs = []
    strong_bonds_together = []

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

else:
    raise ValueError(f"Unknown solver: {solver}. Use 'qubovert' or 'dwave'.")