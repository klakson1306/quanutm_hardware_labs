from qubovert import boolean_var
from qubovert import QUBO
import numpy as np
from qubovert.sim import anneal_qubo
import networkx as nx
import matplotlib.pyplot as plt

#parsing for the file txt
num_nodes = 0
edges = []
weights = []
with open("max_cut.txt") as f:
    for line in f:
        line = line.split()
        if len(line)>1:
            edges.append((int(line[0]),int(line[1])))
            weights.append(int(line[2]))
        else:
            num_nodes = int(line[0])

w = [[0 for _ in range(num_nodes)] for _ in range(num_nodes)]
for i in range(num_nodes):
    for j in range(num_nodes):
        if (i,j) in edges:
            index = edges.index((i,j))
            w[i][j] = weights[index]
        else:
            w[i][j] = 0 

nodes = []
model = QUBO()
for i in range(num_nodes):
    nodes.append(boolean_var(f'x_{i}'))

for i in range(num_nodes):
    for j in range(num_nodes):
        if w[i][j] != 0:
            model += w[i][j]*(2*nodes[i]*nodes[j] - nodes[i] - nodes[j])

solution = anneal_qubo(model,num_anneals=100)
best = solution.best.state


#for visualize the solution
G = nx.Graph()
G.add_nodes_from(range(num_nodes))
for (u, v), weight in zip(edges, weights):
    G.add_edge(u, v, weight=weight)

#Color nodes by subset: S1 (x_i = 0) vs S2 (x_i = 1)
node_colors = [
    "skyblue" if best[f'x_{i}'] == 0 else "lightsalmon"
    for i in range(num_nodes)
]

#Separate edges in the cut from edges inside the same subset
cut_edges = [(u, v) for u, v in G.edges() if best[f'x_{u}'] != best[f'x_{v}']]
other_edges = [(u, v) for u, v in G.edges() if best[f'x_{u}'] == best[f'x_{v}']]
cut_value = sum(G[u][v]['weight'] for u, v in cut_edges)

#Draw graph, edges, and weight labels
plt.figure(figsize=(7, 5))
pos = nx.spring_layout(G, seed=42)

nx.draw_networkx_nodes(G, pos, nodelist=list(range(num_nodes)),
                       node_color=node_colors, edgecolors="black", node_size=700)
nx.draw_networkx_labels(G, pos, font_weight="bold")

nx.draw_networkx_edges(G, pos, edgelist=other_edges, edge_color="black", width=2)
nx.draw_networkx_edges(G, pos, edgelist=cut_edges, edge_color="crimson",
                       width=2.5, style="dashed")

edge_labels = nx.get_edge_attributes(G, "weight")
nx.draw_networkx_edge_labels(G, pos, edge_labels=edge_labels, font_weight="bold")

plt.title(f"Max Cut (Total Cut Weight = {cut_value})")
plt.axis("off")
plt.tight_layout()
plt.show()

# for printing in terminal
s1 = [i for i in range(num_nodes) if best[f'x_{i}'] == 0]
s2 = [i for i in range(num_nodes) if best[f'x_{i}'] == 1]

print(f"Subset S1 (0): {s1}")
print(f"Subset S2 (1): {s2}")
print(f"Edges in cut: {cut_edges}")
print(f"Total cut weight: {cut_value} (QUBO energy: {model.value(best)})")

