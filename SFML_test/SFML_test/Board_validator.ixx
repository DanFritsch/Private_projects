export module Board_validator;
import Logger;

export class Board_validator
{
private:
    static const int N = 9;
    Logger log;
public:
    Board_validator();
    bool is_valid(int row, int col, const int(&board)[N][N]);
};
