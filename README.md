# Tower of Hanoi — Bash Script

**Coding Challenge:** Broadening the RISC-V High Precision Code Base and Reach

---

## Overview

A fully self-contained Tower of Hanoi implementation in Bash, with ASCII graphics rendered at each step. The script demonstrates two core programming concepts annotated directly in the source:

- **Recursion** — the core `hanoi()` function solves the puzzle by breaking it into smaller identical sub-problems, calling itself with `n-1` disks until it reaches the base case of zero disks.
- **Iteration** — `for` loops handle peg initialization, row-by-row ASCII rendering, and disk drawing.

---

## Files

| File | Description |
|------|-------------|
| `hanoi.sh` | Main bash script — run this |
| `README.md` | This file |

---

## Usage

No dependencies or setup required. Bash is available by default on Linux and macOS.

```bash
# Default: 3 disks
bash hanoi.sh

# Specify number of disks (1–10)
bash hanoi.sh 5
```

### Example output (3 disks)

```
============================================
  Tower of Hanoi — 3 disk(s)
  Minimum moves required: 7
============================================

  ── Initial state ──

    [=]        |         |
   [===]       |         |
  [=====]      |         |
  ------------------------------------
  Peg A        Peg B        Peg C

  ── Move 1: disk 1 — Peg A → Peg C ──
  ...

  Solved in 7 move(s)!  (2^3 − 1 = 7)
============================================
```

---

## How It Works

### Recursion — `hanoi(n, from, to, via)`

```bash
hanoi() {
    local n="$1" from="$2" to="$3" via="$4"

    # BASE CASE: zero disks — unwind the call stack
    if (( n == 0 )); then return; fi

    hanoi $(( n - 1 )) "$from" "$via" "$to"   # recursive call 1
    move_disk "$from" "$to"                    # actual disk move
    hanoi $(( n - 1 )) "$via" "$to" "$from"   # recursive call 2
}
```

Each call reduces `n` by 1, guaranteeing termination. The total number of moves is always **2ⁿ − 1** — the theoretical minimum.

### Iteration — supporting functions

```bash
# Init: push disks N..1 onto peg A
for (( i=N; i>=1; i-- )); do PEG_A+=("$i"); done

# Render: draw every row of every peg
for (( row=height-1; row>=0; row-- )); do
    for peg_name in A B C; do ... done
done
```

---

## Configuration

At the top of `hanoi.sh`:

| Variable | Default | Description |
|----------|---------|-------------|
| `N` | `3` (or `$1`) | Number of disks |
| `DELAY` | `0.4` | Seconds between moves; set to `0` for instant output |

---

## Complexity

| Metric | Value |
|--------|-------|
| Moves | 2ⁿ − 1 |
| Call stack depth | O(n) |
| Time complexity | O(2ⁿ) |
| Space complexity | O(n) |
