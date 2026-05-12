#!/usr/bin/env bash

N=${1:-3}
MOVE=0
DELAY=0.4

declare -a PEG_A PEG_B PEG_C

init_pegs() {
    PEG_A=()
    PEG_B=()
    PEG_C=()
    for (( i=N; i>=1; i-- )); do
        PEG_A+=("$i")
    done
}

draw_pegs() {
    local label="$1"
    local height=$N
    local width=$(( N * 2 + 3 ))

    echo ""
    echo "  ── $label ──"
    echo ""

    for (( row=height-1; row>=0; row-- )); do
        printf "  "
        for peg_name in A B C; do
            local -n peg="PEG_$peg_name"
            local disk=0
            if (( row < ${#peg[@]} )); then
                disk=${peg[$row]}
            fi

            local pad=$(( N - disk ))
            printf "%${pad}s" ""
            if (( disk > 0 )); then
                printf "["
                for (( d=0; d<disk*2-1; d++ )); do printf "="; done
                printf "]"
            else
                printf "|"
            fi
            printf "%${pad}s   " ""
        done
        echo ""
    done

    printf "  "
    for peg_name in A B C; do
        local base_w=$(( N * 2 + 3 ))
        printf "%${base_w}s   " "" | tr ' ' '-'
    done
    echo ""
    printf "  "
    for peg_name in A B C; do
        local center=$(( N + 1 ))
        printf "%${center}s%-$(( N + 2 ))s   " "Peg $peg_name" ""
    done
    echo ""
    echo ""
}

move_disk() {
    local from_name="$1"
    local to_name="$2"
    local -n from_peg="PEG_$from_name"
    local -n to_peg="PEG_$to_name"

    local top_idx=$(( ${#from_peg[@]} - 1 ))
    local disk="${from_peg[$top_idx]}"
    unset 'from_peg[$top_idx]'
    from_peg=("${from_peg[@]}")

    to_peg+=("$disk")

    (( MOVE++ ))

    draw_pegs "Move $MOVE: disk $disk — Peg $from_name → Peg $to_name"
    sleep "$DELAY"
}

hanoi() {
    local n="$1"
    local from="$2"
    local to="$3"
    local via="$4"

    if (( n == 0 )); then
        return
    fi

    hanoi $(( n - 1 )) "$from" "$via" "$to"

    move_disk "$from" "$to"

    hanoi $(( n - 1 )) "$via" "$to" "$from"
}

main() {
    if ! [[ "$N" =~ ^[0-9]+$ ]] || (( N < 1 || N > 10 )); then
        echo "Usage: bash hanoi.sh [1-10]"
        exit 1
    fi

    local total=$(( (1 << N) - 1 ))   # 2^N - 1

    echo "============================================"
    echo "  Tower of Hanoi — $N disk(s)"
    echo "  Minimum moves required: $total"
    echo "============================================"

    init_pegs
    draw_pegs "Initial state"
    sleep "$DELAY"

    hanoi "$N" A C B

    echo "============================================"
    echo "  Solved in $MOVE move(s)!  (2^$N − 1 = $total)"
    echo "============================================"
    echo ""
}

main