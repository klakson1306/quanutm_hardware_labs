from qubovert import boolean_var
from qubovert import QUBO
import numpy as np
from qubovert.sim import anneal_qubo
import pandas as pd

def create_expr(clause: list,variables: list,y: boolean_var) -> QUBO:
    '''Function that returns a QUBO formulation constraint of  a single clause, that is an unsatisfied clause'''

    var1,var2,var3 = variables[abs(clause[0])-1],variables[abs(clause[1])-1],variables[abs(clause[2])-1]
    expr = QUBO()
    expr += 1
    if clause[0] < 0:
        var1 = 1 - var1
    if clause[1] < 0:
        var2 = 1 - var2
    if clause[2] < 0:
        var3 = 1 - var3
    expr += -var1-var2 -var3 +var1*var2 +var2*var3 +var3*var1 +y*(2 - var1 -var2 -var3)
    return expr


#read and store the data
num_var = None
num_clauses = None
clauses = []
with open('./clauses.txt') as f:
    first = True
    for line in f:
        line = line.split()
        if first:
            num_var,num_clauses = int(line[0]),int(line[1])
            first = False
            continue
        clauses.append([int(line[0]),int(line[1]),int(line[2])])

#the construction of the expression is explained during the laboratory session, here i report the result:
# q(x) = - x1 - x2 - x3 + x1x2 + x1x3 +x2x3 + y(2 - x1 - x2 -x 3)
#
#i must create an expression for each clause, and the final function to optimize will be the sum of these expressions (see function at the beginning)

#create the boolean variables (x_i represents the i-th variable in the CNF expression, y_i represents the slack variable of the i-th clause)
variables = []
for i in range(num_var):
    variables.append(boolean_var(name=f'x_{i+1}'))
s_variables = []
for j in range(num_clauses):
    s_variables.append(boolean_var(name=f'y_{j+1}'))

#create the cost function (the sum of the unsatisfied clauses, we must minimize this number)
f = QUBO()
for i,clause in enumerate(clauses):
    f+= create_expr(clause=clause,variables=variables,y=s_variables[i])

#solve with simulating annealing
solution = anneal_qubo(f,num_anneals=100).best.state
print(solution)
score = f.value(solution)
print(f'Score of the cost function: {score}')

#check number of satisfied clauses
num_satisfied = 0
for clause in clauses:
    sat = False
    for var in clause:
        val = solution[f'x_{abs(var)}']
        if (val == 1 and var > 0) or (val == 0 and var < 0):
            sat = True
    if sat:
        num_satisfied+=1
print(f'Number of satisfied clauses: {num_satisfied}/{num_clauses}')
