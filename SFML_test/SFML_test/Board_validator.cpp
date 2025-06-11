module Board_validator;
import Logger;

Board_validator::Board_validator()
{
    log.log("Created board validator");
}

bool Board_validator::is_valid(int row, int col, const int(&board)[N][N])
{
    if (board[row][col] == 0)
        return 0;
    else
    {
        for (int i = 0; i < N; i++)
        {
            if (i != col && board[row][i] == board[row][col]) return 0;
            if (i != row && board[i][col] == board[row][col]) return 0;
        }

        int startRow = row - row % 3;
        int startCol = col - col % 3;

        for (int i = 0; i < 3; i++)
        {
            for (int j = 0; j < 3; j++)
            {
                if ((startRow + i != row || startCol + j != col) &&
                    board[startRow + i][startCol + j] == board[row][col])
                    return 0;
            }
        }
    }
    return 1;
}
