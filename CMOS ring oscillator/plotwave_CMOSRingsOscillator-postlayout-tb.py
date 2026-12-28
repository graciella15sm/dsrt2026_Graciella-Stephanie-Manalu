import matplotlib.pyplot as plt
import numpy as np

data = np.loadtxt("out_wave.txt", comments="#")
t = data[:, 0] * 1e9   # konversi detik ke ns
v_out = data[:, 1]

plt.figure(figsize=(8, 4))
plt.plot(t, v_out, linewidth=1.2)
plt.title("Post-Layout CMOS Ring Oscillator Output (out)")
plt.xlabel("Time (ns)")
plt.ylabel("Voltage (V)")
plt.grid(True)
plt.tight_layout()
plt.show()
