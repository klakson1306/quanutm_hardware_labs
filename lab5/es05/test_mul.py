import random

N = 8

def generate_inputs(filename="input_data.txt", n_random=50):
    pairs = [
        (0, 0), (0, 255), (255, 0), (1, 255), (255, 1),
        (255, 255), (16, 16), (128, 128), (170, 85), (15, 17), (123, 45)
    ]
    for _ in range(n_random):
        pairs.append((random.randint(0, 2**N - 1), random.randint(0, 2**N - 1)))

    with open(filename, "w") as f:
        for a, b in pairs:
            f.write(f"{a:0{N}b} {b:0{N}b}\n")

def check_outputs(in_file="input_data.txt", out_file="output_data.txt"):
    errors = 0
    with open(in_file) as fi, open(out_file) as fo:
        for idx, (lin, lout) in enumerate(zip(fi, fo), start=1):
            a_str, b_str = lin.split()
            p_str, p_beh = lout.split()
            expected = int(a_str, 2) * int(b_str, 2)
            if int(p_str, 2) != expected or int(p_beh, 2) != expected:
                print(f"Error at row {idx}: {int(a_str,2)}*{int(b_str,2)} = {expected}, "
                      f"obtained str={int(p_str,2)}, beh={int(p_beh,2)}")
                errors += 1
    print(f"Check completed: {errors} errors found.")

#generate_inputs(n_random=0)

check_outputs()
