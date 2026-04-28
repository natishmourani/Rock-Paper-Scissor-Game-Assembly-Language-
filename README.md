# Rock Paper Scissors — x86 Assembly (8086)

A fully functional **Rock Paper Scissors** game built in **x86 Assembly (MASM)** for the 8086 processor. Runs in a DOS environment using `INT 21h` system calls. Features randomized computer moves, persistent score tracking, and a replay loop — all written in low-level assembly.

---

## Preview

```
--- Rock Paper Scissors Game ---
Score -> You: 2  Computer: 1

Enter your choice (R/P/S): R

You chose: R
Computer chose: S

You Win!

Play again? (Y/N):
```

---

## Features

- **User input** via keyboard (`R`, `P`, `S`)
- **Randomized computer choice** using `INT 21h` (system time via `AH=2Ch`)
- **Win/Lose/Draw detection** with full game logic
- **Live score tracking** displayed each round
- **Replay loop** — keep playing until you choose to quit (`Y/N`)
- Written entirely in **MASM syntax** for the 8086 architecture

---

## Requirements

| Tool | Purpose |
|------|---------|
| [MASM](https://www.masm32.com/) or [TASM](https://sourceforge.net/projects/guitasm8086/) | Assembler |
| [DOSBox](https://www.dosbox.com/) | DOS emulator to run the `.exe` |
| 8086-compatible environment | Target architecture |

---

## How to Run

### 1. Assemble & Link (using MASM/TASM inside DOSBox)

```bash
# Using MASM
masm project.asm;
link project.obj;
project.exe

# Using TASM
tasm project.asm
tlink project.obj
project.exe
```

### 2. Run in DOSBox

```bash
# Mount your project folder and run
mount c C:\path\to\project
c:
rps.exe
```

---

## How It Works

### Game Logic

The program uses conditional jumps (`cmp` / `je` / `jmp`) to evaluate the outcome:

| You \ Computer | R | P | S |
|:--------------:|:-:|:-:|:-:|
| **R** | Draw | Lose | Win |
| **P** | Win | Draw | Lose |
| **S** | Lose | Win | Draw |

### Randomization

Computer choice is generated using `INT 21h` with `AH=2Ch` (Get System Time). The centiseconds value (`DL`) is taken and masked with `AND AL, 03h` to get a value in range `0–2`, then mapped to R / P / S.

```asm
mov ah, 2Ch     ; Get system time
int 21h
mov al, dl      ; Use centiseconds
and al, 03      ; Limit to 0, 1, or 2
```

### Score Tracking

Scores are stored as single bytes (`db 0`) and incremented using `inc` on win/lose. They're displayed each round by converting the byte to ASCII (`add al, '0'`) before printing.

---

## Project Structure

```
rock-paper-scissors-asm/
│
├── rps.asm        # Main source file (MASM syntax)
└── README.md      # Project documentation
```

---

## Concepts Demonstrated

- `INT 21h` system calls (input, output, time)
- `.model small` memory model with `.stack` and `.data`/`.code` segments
- Conditional branching with `cmp`, `je`, `jmp`
- ASCII character arithmetic
- Single-byte variable manipulation in registers
- Loop control via unconditional jumps

---

## Author

**Natish**  
BS Computer Science — Mohammad Ali Jinnah University, Karachi  
[GitHub](https://github.com/natishmourani) · [LinkedIn](https://www.linkedin.com/in/natish-mourani-566949375/)

---

## License

This project is free to use — anyone can download, run, and build on it.

