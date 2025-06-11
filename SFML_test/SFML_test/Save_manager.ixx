export module Save_manager;
import Board;
import Logger;
import <regex>;
import <filesystem>;
import <vector>;
import <string>;
import <fstream>;
import <ranges>;
import <algorithm>;

namespace fs = std::filesystem;

export class Save_manager
{
private:
    static const int N = 9;
    std::vector<std::string> save_files;
    Logger log;
public:
    Save_manager();
    const std::vector<std::string>& get_save_files() const;
    void load_save_files();
    void save_to_json(const Sudoku_board& board_obj);
    void load_from_json(Sudoku_board& board_obj, int save_slot);
};
