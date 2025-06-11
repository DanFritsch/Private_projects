module Board_generator;
import <algorithm>;
import <random>;
import <numeric>;
import <functional>;
import <thread>;
import <mutex>;
import Logger;
import Board_validator;

Board_generator::Board_generator()
{
    log.log("Created Board_generator");
}

void Board_generator::clear_board()
{
    for (int i = 0; i < N; i++)
    {
        for (int j = 0; j < N; j++)
        {
            board[i][j] = 0;
        }
    }
}

void Board_generator::fill_board()
{
    clear_board();

    std::random_device rd;
    std::mt19937 gen(rd());
    std::vector<int> numbers(N);
    std::iota(numbers.begin(), numbers.end(), 1);

    std::shuffle(numbers.begin(), numbers.end(), gen);

    std::function<bool(int, int)> backtrack = [&](int row, int col) -> bool
        {
            if (row == N) return 1;
            if (col == N) return backtrack(row + 1, 0);
            if (board[row][col] != 0) return backtrack(row, col + 1);

            for (int num : numbers)
            {
                board[row][col] = num;
                if (validator.is_valid(row, col, board) && backtrack(row, col + 1))
                {
                    return 1;
                }
                else
                    board[row][col] = 0;
            }

            return 0;
        };

    backtrack(0, 0);
    log.log("Board filled");
}

void Board_generator::hide_cells(int difficulty_level)
{
    int cells_to_hide;
    switch (difficulty_level)
    {
    case 1:
        cells_to_hide = 32;
        break;
    case 2:
        cells_to_hide = 46;
        break;
    case 3:
        cells_to_hide = 50;
        break;
    default:
        cells_to_hide = 32;
        break;
    }

    for (int i = 0; i < N; i++)
    {
        for (int j = 0; j < N; j++)
        {
            solution[i][j] = board[i][j];
        }
    }

    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dist(0, N - 1);

    int cells_hidden = 0;

    while (cells_hidden < cells_to_hide)
    {
        int row = dist(gen);
        int col = dist(gen);

        if (board[row][col] == 0)
            continue;

        int temp = board[row][col];
        board[row][col] = 0;

        if (possible_solutions() == 1)
        {
            cells_hidden++;
        }
        else
        {
            board[row][col] = temp;
        }
    }

    for (int i = 0; i < N; i++)
    {
        for (int j = 0; j < N; j++)
        {
            editable[i][j] = (board[i][j] == 0);
        }
    }
    log.log("Puzzle generated");
}

int Board_generator::possible_solutions()
{
    std::atomic<int> solutions = 0;
    std::mutex mtx;

    std::function<void(int, int)> solve = [&](int row, int col)
        {
            if (row == N)
            {
                solutions++;
                return;
            }

            if (col == N)
            {
                solve(row + 1, 0);
                return;
            }

            if (board[row][col])
            {
                solve(row, col + 1);
                return;
            }

            for (int i = 1; i <= N; i++)
            {
                board[row][col] = i;

                if (validator.is_valid(row, col, board))
                {
                    solve(row, col + 1);
                    if (solutions >= 25)
                        return;
                }

                board[row][col] = 0;
            }
        };

    std::vector<std::thread> threads;
    for (int i = 1; i <= N; i++)
    {
        threads.emplace_back([&, i]() {
            board[0][0] = i;
            if (validator.is_valid(0, 0, board))
                solve(0, 1);
            board[0][0] = 0;
            });
    }

    for (auto& thread : threads)
        thread.join();

    return solutions.load();
}

const int(&Board_generator::get_board() const)[N][N]
{
    return board;
}

const int(&Board_generator::get_solution() const)[N][N]
{
    return solution;
}

const bool(&Board_generator::get_editable() const)[N][N]
{
    return editable;
}
