export module Logger;
import <string>;
import <filesystem>;
import <fstream>;
import <chrono>;
import <iomanip>;
import <sstream>;

export class Logger
{
private:
    std::string log_file = "SudokuLogs.txt";
public:
    void log(std::string message);
};
