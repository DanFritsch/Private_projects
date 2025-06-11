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

    Save_manager()
    {
        log.log("Save manager created");
    }

    const std::vector<std::string>& get_save_files() const 
    {
        return save_files;
    }

    void load_save_files()
    {
        save_files.clear();
        const fs::path save_dir = "SaveFiles";

        if (!fs::exists(save_dir))
            fs::create_directory(save_dir);

        std::regex save_pattern(R"(Save\d+\.json)");
        for (const auto& entry : fs::directory_iterator(save_dir))
        {
            if (entry.is_regular_file())
            {
                const std::string filename = entry.path().filename().string();
                if (std::regex_match(filename, save_pattern))
                {
                    save_files.push_back(entry.path().string());
                }
            }
        }


    }

    void save_to_json(const Sudoku_board& board_obj) 
    {
        const fs::path save_dir = "SaveFiles";
        if (!fs::exists(save_dir))
            fs::create_directory(save_dir);

        const int(&board)[N][N] = board_obj.get_board();
        const int(&solution)[N][N] = board_obj.get_solution();
        const bool(&editable)[N][N] = board_obj.get_editable();

        int save_index = 1;
        std::string filename;
        do 
        {
            filename = "Save" + std::to_string(save_index) + ".json";
            save_index++;
        } 
        while (fs::exists(save_dir / filename));

        std::ofstream ofs(save_dir / filename);
        if (!ofs.is_open()) return;

        ofs << "{\n";

        ofs << "  \"board\": [\n";

        for (int i = 0; i < N; ++i) {
            ofs << "    [";
            for (int j = 0; j < N; ++j) {
                ofs << board[i][j];
                if (j < N - 1) ofs << ", ";
            }
            ofs << "]";
            if (i < N - 1) ofs << ",";
            ofs << "\n";
        }
        ofs << "  ],\n";

        ofs << "  \"solution\": [\n";

        for (int i = 0; i < N; ++i) {
            ofs << "    [";
            for (int j = 0; j < N; ++j) {
                ofs << solution[i][j];
                if (j < N - 1) ofs << ", ";
            }
            ofs << "]";
            if (i < N - 1) ofs << ",";
            ofs << "\n";
        }

        ofs << "  ],\n";

        ofs << "  \"editable\": [\n";

        for (int i = 0; i < N; ++i) {
            ofs << "    [";
            for (int j = 0; j < N; ++j) {
                ofs << (editable[i][j] ? "true" : "false");
                if (j < N - 1) ofs << ", ";
            }
            ofs << "]";
            if (i < N - 1) ofs << ",";
            ofs << "\n";
        }
        ofs << "  ]\n";

        ofs << "}\n";

        ofs.close();
        log.log("Saved game to Save" + std::to_string(save_index));
    }

    void load_from_json(Sudoku_board& board_obj, int save_slot)
    {
        const fs::path save_dir = "SaveFiles";
        std::string filename = "Save" + std::to_string(save_slot) + ".json";
        std::ifstream ifs(save_dir / filename);
        if (!ifs.is_open()) return;

        int board[N][N] = {};
        int solution[N][N] = {};
        bool editable[N][N] = {};

        std::string line;
        enum Section { NONE, BOARD, SOLUTION, EDITABLE } section = NONE;
        int row = 0;

        while (std::getline(ifs, line)) {
            line.erase(0, line.find_first_not_of(" \t\r\n"));

            if (line.find("\"board\"") != std::string::npos) {
                section = BOARD;
                row = 0;
                continue;
            }
            if (line.find("\"solution\"") != std::string::npos) {
                section = SOLUTION;
                row = 0;
                continue;
            }
            if (line.find("\"editable\"") != std::string::npos) {
                section = EDITABLE;
                row = 0;
                continue;
            }
            if (line.find(']') != std::string::npos && line.find('[') == std::string::npos) {
                section = NONE;
                continue;
            }
            if (section == NONE) continue;

            size_t start = line.find('[');
            size_t end = line.find(']');
            if (start == std::string::npos || end == std::string::npos) continue;
            std::string values = line.substr(start + 1, end - start - 1);

            size_t pos = 0;
            int col = 0;
            while (pos < values.size() && col < N) {
                size_t next = values.find(',', pos);
                std::string token = (next == std::string::npos) ? values.substr(pos) : values.substr(pos, next - pos);
                token.erase(0, token.find_first_not_of(" \t\r\n"));
                token.erase(token.find_last_not_of(" \t\r\n") + 1);

                if (section == BOARD) {
                    board[row][col] = std::stoi(token);
                }
                else if (section == SOLUTION) {
                    solution[row][col] = std::stoi(token);
                }
                else if (section == EDITABLE) {
                    editable[row][col] = (token == "true");
                }
                col++;
                if (next == std::string::npos) break;
                pos = next + 1;
            }
            row++;
        }
        ifs.close();

        board_obj.initialize_from_arrays(board,solution,editable);

        log.log("Game loaded from file " + std::to_string(save_slot));
    }



};