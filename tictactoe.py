board = list("123456789")
lines = [(0,1,2), (3,4,5), (6,7,8), (0,3,6), (1,4,7), (2,5,8), (0,4,8), (2,4,6)]

def print_board():
    print()
    for i in (0, 3, 6):
        print(f" {board[i]} | {board[i+1]} | {board[i+2]}")
        if i < 6:
            print("---|---|---")
    print()

def winner():
    return any(board[a] == board[b] == board[c] for a, b, c in lines)

player = "X"
while True:
    print_board()
    pos = input(f"Player {player}, position (1-9): ").strip()

    if len(pos) != 1 or pos not in board or pos in "XO":
        print("Galat position, dobara try karo")
        continue

    board[board.index(pos)] = player

    if winner():
        print_board()
        print(f"Player {player} jeet gaya!")
        break
    if all(c in "XO" for c in board):
        print_board()
        print("Draw ho gaya")
        break

    player = "O" if player == "X" else "X"