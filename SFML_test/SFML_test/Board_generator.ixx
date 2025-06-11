export module Board_generator;
import <algorithm>;
import <random>;
import <numeric>;
import <functional>;
import <thread>;
import <mutex>;
import Logger;
import Board_validator;

export class Board_generator
{
private:
    static const int N = 9;
    int board[N][N] = { 0 };
    int solution[N][N] = { 0 };
    bool editable[N][N] = { 0 };
    Logger log;
    Board_validator validator;
public:
    Board_generator();
    void clear_board();
    void fill_board();
    void hide_cells(int difficulty_level);
    int possible_solutions();
    const int(&get_board() const)[N][N];
    const int(&get_solution() const)[N][N];
    const bool(&get_editable() const)[N][N];
};
