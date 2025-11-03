export module Graphics_module;

import <SFML/Graphics.hpp>;
import <SFML/Graphics/Color.hpp>;
import <SFML/Graphics/Font.hpp>;
import <SFML/Window/Mouse.hpp>;
import <SFML/Window/Keyboard.hpp>;
import Board;
import Save_manager;
import Logger;

export class Graphics
{
private:
    int select_x = 0;
    int select_y = 0;
    int button_float = 0;
    int selected_num = 0;
    int game_state;
    int difficulty = 0;
    int N = 9;
    float narrow = 1.f, thick = 3.f;
    float windowWidth = 1600.f, windowHeight = 900.f, cellSize, gridOffsetX, gridOffsetY, buttonWidth, buttonHeight, menuOffsetX, menuOffsetY, amount_scrolled;
    Sudoku_board board;
    Save_manager saver;
    Logger log;
    sf::RenderWindow Window;
    sf::Color BackgroundColor, Gray, Blue, cell_color;
    sf::Font font;
    sf::Vector2i mousePos;

public:
    Graphics();
    bool isWindowOpen() const;
    void check_board_events(const float& cellSize, const float& gridOffsetX, const float& gridOffsetY);
    void draw_menu();
    void check_menu_events();
    void difficulty_selection();
    void draw_grid(const float& cellSize, const float& gridOffsetX, const float& gridOffsetY);
    void draw_side_menu();
    void draw_save_files();
    void check_load_events();
    void frame();
};
