
export module Graphics_module;

import <SFML/Graphics.hpp>;
import <SFML/Graphics/Color.hpp>;
import <SFML/Graphics/Font.hpp>;
import <SFML/Window/Mouse.hpp>;
import <SFML/Window/Keyboard.hpp>;
import Board;

export class Graphics
{
private:
    int select_x = 0;
    int select_y = 0;
    int selected_num = 0;
    float narrow = 1.f,
        thick = 3.f;
    Sudoku_board board;
    sf::RenderWindow Window;
    sf::Color BackgroundColor, Gray, Blue, cell_color;
    sf::Font font;

public:
    // Constructor to initialize the window
    Graphics()
        : Window(sf::VideoMode({ 800, 600 }), "Sudoku"),
        BackgroundColor(sf::Color(252, 235, 165)),
        Gray(sf::Color(150, 150, 150)),
        Blue(sf::Color(131, 209, 255)),
        font("arial.ttf")
    {}

    bool isWindowOpen() const
    {
        return Window.isOpen();
    }

    void initialize_board()
    {
        board.fill_board();
        board.hide_cells(1);
    }

    void check_window_events(const float& cellSize, const float& gridOffsetX, const float& gridOffsetY)
    {
        while (const std::optional event = Window.pollEvent())
        {
            if (event->is<sf::Event::Closed>())
                Window.close();

            if (const auto* keyPressed = event->getIf<sf::Event::KeyPressed>())
            {
                if (keyPressed->scancode == sf::Keyboard::Scancode::Escape)
                {
                    Window.close();
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Backspace)
                {
                    board.insert(select_y, select_x, 0);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num1 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad1)
                {

                    board.insert(select_y, select_x, 1);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num2 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad2)
                {

                    board.insert(select_y, select_x, 2);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num3 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad3)
                {

                    board.insert(select_y, select_x, 3);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num4 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad4)
                {

                    board.insert(select_y, select_x, 4);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num5 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad5)
                {

                    board.insert(select_y, select_x, 5);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num6 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad6)
                {

                    board.insert(select_y, select_x, 6);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num7 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad7)
                {

                    board.insert(select_y, select_x, 7);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num8 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad8)
                {

                    board.insert(select_y, select_x, 8);
                }
                else if (keyPressed->scancode == sf::Keyboard::Scancode::Num9 || keyPressed->scancode == sf::Keyboard::Scancode::Numpad9)
                {

                    board.insert(select_y, select_x, 9);
                }

            }
            if (board.get_value(select_y, select_x) != 0)
                selected_num = board.get_value(select_y, select_x);

            if (event->is<sf::Event::MouseButtonPressed>())
            {
                if (sf::Mouse::isButtonPressed(sf::Mouse::Button::Left))
                {
                    sf::Vector2u windowSize = Window.getSize();
                    float scaleX = static_cast<float>(windowSize.x) / 800.f;
                    float scaleY = static_cast<float>(windowSize.y) / 600.f;
                    sf::Vector2i mousePos = sf::Mouse::getPosition(Window);

                    float adjustedX = (mousePos.x / scaleX - gridOffsetX) / cellSize;
                    float adjustedY = (mousePos.y / scaleY - gridOffsetY) / cellSize;

                    int cellX = static_cast<int>(adjustedX);
                    int cellY = static_cast<int>(adjustedY);

                    // Only update selection if within board bounds
                    if (cellX >= 0 && cellX < 9 && cellY >= 0 && cellY < 9)
                    {
                        select_x = cellX;
                        select_y = cellY;
                    }
                }
            }


        }
    }

    void draw_grid(const float& cellSize, const float& gridOffsetX, const float& gridOffsetY)
    {
        for (int row = 0; row < 9; ++row)
        {
            for (int col = 0; col < 9; ++col)
            {
                if (board.filled_correctly())
                    cell_color = (sf::Color::Green);
                else
                    cell_color = (sf::Color::White);
                sf::RectangleShape cell({ cellSize, cellSize });
                cell.setPosition(sf::Vector2f(gridOffsetX + col * cellSize, gridOffsetY + row * cellSize));
                if (board.get_value(row, col) == selected_num && board.get_value(row, col) != 0 && !board.filled_correctly())
                    cell.setFillColor(Blue);
                else
                    cell.setFillColor(cell_color);
                cell.setOutlineColor(sf::Color::Black);
                cell.setOutlineThickness(narrow);
                Window.draw(cell);

                if (board.get_value(row, col) != 0)
                {
                    sf::Text text(font, std::to_string(board.get_value(row, col)));
                    text.setCharacterSize(24);
                    if (board.is_editable(row, col))
                        text.setFillColor(Gray);
                    else
                        text.setFillColor(sf::Color::Black);
                    text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
                    text.setPosition(cell.getPosition() + cell.getSize() / 2.f);
                    Window.draw(text);
                }
            }
        }

        for (int row = 0; row < 3; ++row)
        {
            for (int col = 0; col < 3; ++col)
            {
                sf::RectangleShape cell({ cellSize*3, cellSize*3 });
                cell.setPosition(sf::Vector2f(gridOffsetX + col * cellSize * 3, gridOffsetY + row * cellSize * 3));
                cell.setFillColor(sf::Color::Transparent);
                cell.setOutlineColor(sf::Color::Black);
                cell.setOutlineThickness(thick);
                Window.draw(cell);
            }
        }
    }

    void visualise()
    {
        
        const float cellSize = 50.f,
        gridOffsetX = 100.f,
        gridOffsetY = 50.f;
     
        check_window_events(cellSize, gridOffsetX, gridOffsetY);

        Window.clear(BackgroundColor);

        // Draw the grid
        draw_grid(cellSize, gridOffsetX, gridOffsetY);

        sf::RectangleShape selected({ cellSize, cellSize });
        selected.setPosition(sf::Vector2f(gridOffsetX + select_x * cellSize, gridOffsetY + select_y * cellSize));
        selected.setOutlineColor(sf::Color::Black);
        selected.setFillColor(sf::Color::Transparent);
        selected.setOutlineThickness(thick);
        Window.draw(selected);

        Window.display();
    }
};