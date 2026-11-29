from qubovert import boolean_var
from qubovert import QUBO
import numpy as np
from qubovert.sim import anneal_qubo
import networkx as nx
import matplotlib.pyplot as plt



num_nodes = None
num_colors = None
edges = []
i = 0
with open("graph_coloring.txt") as f:
    for line in f:
        line = line.split()
        if i!=0:
            edges.append((int(line[0]),int(line[1])))
        else:
            num_nodes,num_colors = int(line[0]), int(line[1])
        i+=1

#the number of rows are the nodes
#the number of columns are the colors
variables = [[0 for _ in range(num_colors)] for _ in range(num_nodes)]
for i in range(num_nodes):
    for j in range(num_colors):
        variables[i][j] = boolean_var(f'x_{i}{j}')

model = QUBO()
for j in range(num_nodes):
    model_round = QUBO()
    model_round += 1
    for i in range(num_colors):
        model_round += -variables[j][i]

    model_round = model_round**2
    model += model_round

for edge in edges:
    i,j = edge[0],edge[1]
    for c in range(num_colors):
        model += variables[i][c]*variables[j][c]

solution = anneal_qubo(model,num_anneals=100)
best = solution.best.state
print(best)
print(f'Valid solution: {model.value(best) == 0}')


#for visualize the solution
palette = plt.cm.Set3.colors
assigned_color = {}
node_colors = []

for i in range(num_nodes):
    active = [c for c in range(num_colors) if best[f'x_{i}{c}'] == 1]
    if len(active) == 1:
        assigned_color[i] = active[0]
        node_colors.append(palette[active[0] % len(palette)])
    else:
        assigned_color[i] = None
        node_colors.append("lightgray")

#build thw graph
G = nx.Graph()
G.add_nodes_from(range(num_nodes))
G.add_edges_from(edges)

#mark with red the wrong assignments
edge_colors = [
    "red" if (assigned_color[u] is not None and assigned_color[u] == assigned_color[v]) else "black"
    for u, v in G.edges()
]

plt.figure(figsize=(7, 5))
pos = nx.spring_layout(G, seed=42)
nx.draw(
    G, pos,
    nodelist=list(range(num_nodes)),
    with_labels=True,
    node_color=node_colors,
    edge_color=edge_colors,
    node_size=700,
    font_color="black",
    font_weight="bold",
    width=2,
)
plt.show()


