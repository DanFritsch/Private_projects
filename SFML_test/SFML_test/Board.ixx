export module Board;
import Board_generator;
import Logger;

export class Sudoku_board
{
private:
    static const int N = 9;
    int board[N][N] = { 0 };
    int solution[N][N] = { 0 };
    bool editable[N][N] = { 0 };
    Logger log;
public:
    Sudoku_board();
    int get_value(int x, int y);
    void initialize_from_arrays(const int(&new_board)[N][N], const int(&new_solution)[N][N], const bool(&new_editable)[N][N]);
    void generate_puzzle(int difficulty);
    void insert(int x, int y, int num);
    bool is_valid(int row, int col);
    bool is_editable(int x, int y);
    bool filled_correctly();
    const int(&get_board() const)[N][N];
    const int(&get_solution() const)[N][N];
    const bool(&get_editable() const)[N][N];
};
