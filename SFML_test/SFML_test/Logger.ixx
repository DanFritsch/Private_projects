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

    void log(std::string message)
    {
        auto now = std::chrono::system_clock::now();
        std::time_t now_time = std::chrono::system_clock::to_time_t(now);

        std::ostringstream time_stream;
        std::tm local_time;
        if (_localtime64_s(&local_time, &now_time) == 0) {
            time_stream << std::put_time(&local_time, "%Y-%m-%d %H:%M:%S");
        }

        std::filesystem::path log_path = log_file;
        if (log_path.has_parent_path()) {
            std::filesystem::create_directories(log_path.parent_path());
        }

        std::ofstream ofs(log_file, std::ios::app);
        if (ofs.is_open()) {
            ofs << "[" << time_stream.str() << "] " << message << std::endl;
        }
    }
};