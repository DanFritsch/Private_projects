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

	Sudoku_board()
	{
		log.log("Created Sudoku Board");
	}

	int get_value(int x, int y)
	{
		return board[x][y];
	}

	void initialize_from_arrays(const int(&new_board)[N][N], const int(&new_solution)[N][N], const bool(&new_editable)[N][N]) 
	{
		for (int i = 0; i < N; ++i) {
			for (int j = 0; j < N; ++j) {
				board[i][j] = new_board[i][j];
				solution[i][j] = new_solution[i][j];
				editable[i][j] = new_editable[i][j];
			}
		}
		log.log("Board initialised");
	}

	void generate_puzzle(int difficulty)
	{
		Board_generator generator;
		generator.fill_board();
		generator.hide_cells(difficulty);
		initialize_from_arrays(generator.get_board(), generator.get_solution(), generator.get_editable());
	}

	void insert(int x,int y, int num)
	{
		if (editable[x][y])
			board[x][y] = num;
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

	const int(&get_board() const)[N][N]
	{
		return board;
	}

	const int(&get_solution() const)[N][N]
	{
		return solution;
	}

	const bool(&get_editable() const)[N][N]
{
		return editable;
	}

};