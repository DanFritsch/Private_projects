export module Board;
import <iostream>;
import <algorithm>;
import <random>;
import <vector>;
import <numeric>;
import <functional>;
import <thread>;
import<mutex>;

export class Sudoku_board
{
private:
	static const int N = 9;
	int board[N][N] = { 0 };
	int solution[N][N] = { 0 };
	bool editable[N][N] = { 0 };
public:

	int get_value(int x, int y)
	{
		return board[x][y];
	}

	void insert(int x,int y, int num)
	{
		if (editable[x][y])
			board[x][y] = num;
	}

	void insert_console()
	{
		int row, col, num;
		std::cin >> row >> col >> num;
		board[row - 1][col - 1] = num;
	}

	void check_cells()
	{
		int invalid_cells = 0;
		std::mutex mtx;

		auto validate_row = [&](int start, int end) {
			int local_invalid_cells = 0;
			for (int i = start; i < end; i++)
			{
				for (int j = 0; j < N; j++)
				{
					if (not is_valid(i, j))
					{
						std::lock_guard<std::mutex> lock(mtx);
						std::cout << "Invalid move at cell (" << i + 1 << ", " << j + 1 << ")" << std::endl;
						local_invalid_cells++;
					}
				}
			}
			std::lock_guard<std::mutex> lock(mtx);
			invalid_cells += local_invalid_cells;
			};

		int num_threads = std::thread::hardware_concurrency();
		int rows_per_thread = N / num_threads;
		std::vector<std::thread> threads;

		for (int t = 0; t < num_threads; t++)
		{
			int start = t * rows_per_thread;
			int end = (t == num_threads - 1) ? N : start + rows_per_thread;
			threads.emplace_back(validate_row, start, end);
		}

		for (auto& thread : threads)
			thread.join();

		if (invalid_cells == 0)
			std::cout << "All cells are valid" << std::endl;
		else
			std::cout << invalid_cells << " invalid cells found" << std::endl;
	}

	void clear_board()
	{
		for (int i = 0; i < N; i++)
		{
			for (int j = 0; j < N; j++)
			{
				board[i][j] = 0;
			}
		}

	}

	void fill_board()
	{
		clear_board();

		std::random_device rd;
		std::mt19937 gen(rd());
		std::vector<int> numbers(N);
		std::iota(numbers.begin(), numbers.end(), 1);

		std::shuffle(numbers.begin(), numbers.end(), gen);

		std::function<bool(int, int)> backtrack = [&](int row, int col) -> bool 
		{
			if (row == N) return true; // Successfully filled the board
			if (col == N) return backtrack(row + 1, 0); // Move to the next row
			if (board[row][col] != 0) return backtrack(row, col + 1); // Skip pre-filled cells

			for (int num : numbers) 
			{
				board[row][col] = num;
				if (is_valid(row, col) && backtrack(row, col + 1)) 
				{
					return 1;
				}
				else
					board[row][col] = 0; // Backtrack
			}

			return 0; // No valid number found, trigger backtracking
		};

		backtrack(0, 0);
	}

	void fill_board_custom()
	{
		int temp_board[N][N] = {
		{0, 1, 0, 0, 7, 0, 0, 0, 0},
		{6, 2, 0, 1, 9, 5, 0, 0, 0},
		{0, 9, 8, 0, 0, 0, 0, 6, 0},
		{8, 5, 0, 0, 6, 0, 0, 0, 3},
		{4, 0, 0, 8, 0, 3, 0, 0, 1},
		{7, 3, 0, 0, 2, 0, 0, 0, 6},
		{0, 6, 0, 0, 0, 0, 2, 8, 0},
		{0, 8, 0, 4, 1, 9, 0, 0, 5},
		{0, 7, 0, 0, 8, 0, 0, 0, 9}
		};

		for (int i = 0; i < N; i++)
		{
			for (int j = 0; j < N; j++)
			{
				board[i][j] = temp_board[i][j];
			}
		}
	}

	void hide_cells(int difficulty_level)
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

		for (int i=0; i < N; i++)
		{
			for (int j=0; j < N; j++)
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

			// Skip if the cell is already empty
			if (board[row][col] == 0)
				continue;

			// Temporarily remove the cell value
			int temp = board[row][col];
			board[row][col] = 0;

			if (possible_solutions() == 1)
			{
				// Keep the cell empty if the solution is still unique
				cells_hidden++;
			}
			else
			{
				// Restore the cell value if the solution is no longer unique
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

	}

	bool is_valid(int row, int col)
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

	bool is_editable(int x, int y)
	{
		return editable[x][y];
	}

	bool filled_correctly()
	{
		for (int i = 0; i < N; i++)
		{
			for (int j = 0; j < N; j++)
			{
				if (!is_valid(i, j) || board[i][j] == 0)
					return 0;
			}
		}
		return 1;
	}

	int possible_solutions()
	{
		std::atomic<int> solutions = 0;
		std::mutex mtx;

		std::function<void(int, int)> solve = [&](int row, int col) {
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

				if (is_valid(row, col))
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
				if (is_valid(0, 0))
					solve(0, 1);
				board[0][0] = 0;
				});
		}

		for (auto& thread : threads)
			thread.join();

		return solutions.load();
	}

};