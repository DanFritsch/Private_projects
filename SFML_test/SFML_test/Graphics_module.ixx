
export module Graphics_module;

import <SFML/Graphics.hpp>;
import <SFML/Graphics/Color.hpp>;
import <SFML/Graphics/Font.hpp>;
import <SFML/Window/Mouse.hpp>;
import <SFML/Window/Keyboard.hpp>;
import Board;
import Save_manager;

export class Graphics
{
private:
    int select_x = 0;
    int select_y = 0;
    int button_float = 0;
    int selected_num = 0;
    int game_state;
    int difficulty = 0;
    float narrow = 1.f,
        thick = 3.f;
    float 
        windowWidth = 1600.f,
        windowHeight = 900.f,
        cellSize,
        gridOffsetX,
        gridOffsetY,
        buttonWidth,
        buttonHeight,
        menuOffsetX,
        menuOffsetY,
        amount_scrolled;
    Sudoku_board board;
    Save_manager saver;
    sf::RenderWindow Window;
    sf::Color BackgroundColor, Gray, Blue, cell_color;
    sf::Font font;
    sf::Vector2i mousePos;

public:

    Graphics()
        : Window(sf::VideoMode({ static_cast<unsigned int>(windowWidth), static_cast<unsigned int>(windowHeight) }), "Sudoku"),
        BackgroundColor(sf::Color(252, 235, 165)),
        Gray(sf::Color(150, 150, 150)),
        Blue(sf::Color(131, 209, 255)),
        font("arial.ttf"),
        game_state(0)
    {
        cellSize = windowHeight / 12;
        gridOffsetX = windowWidth/8.0;
        gridOffsetY = windowHeight/10.0;
        buttonWidth = windowWidth/3.2;
        buttonHeight = windowHeight / 10.0;
        menuOffsetX = windowWidth/2 - buttonWidth/2;
        menuOffsetY = windowHeight / 6;
    }

    bool isWindowOpen() const
    {
        return Window.isOpen();
    }

    void initialize_board()
    {
        board.fill_board();
        board.hide_cells(difficulty);
    }

    void check_board_events(const float& cellSize, const float& gridOffsetX, const float& gridOffsetY)
    {
        sf::Vector2u windowSize = Window.getSize();
        float scaleX = static_cast<float>(windowSize.x) / windowWidth;
        float scaleY = static_cast<float>(windowSize.y) / windowHeight;
        mousePos = sf::Mouse::getPosition(Window);

        float adjustedX = (mousePos.x / scaleX - gridOffsetX) / cellSize;
        float adjustedY = (mousePos.y / scaleY - gridOffsetY) / cellSize;

        int cellX = static_cast<int>(adjustedX);
        int cellY = static_cast<int>(adjustedY);

        if (mousePos.x / scaleX >= windowWidth - menuOffsetX && mousePos.x / scaleX <= windowWidth - menuOffsetX + buttonWidth)
        {
            button_float = static_cast<int>((mousePos.y / scaleY - menuOffsetY) / (buttonHeight * 1.5));
        }
        else button_float = 4;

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

                    if (cellX >= 0 && cellX < 9 && cellY >= 0 && cellY < 9)
                    {
                        select_x = cellX;
                        select_y = cellY;
                    }

                    switch (button_float)
                    {
                    case 0:
                        game_state = 0;
                        break;
                    case 1:
                        game_state = 4;
                        break;
                    case 2:
                        Window.close();
                    default:
                        break;
                    }
                }
            }


        }
    }

    void draw_menu()
    {
        const int buttonCount = 3;
        const std::wstring buttonTexts[buttonCount] = { L"Nowa Gra", L"Wczytaj Grę", L"Wyjdź" };

        for (int i = 0; i < buttonCount; ++i)
        {
            float x = menuOffsetX;
            float y = menuOffsetY + buttonHeight * 1.5 * i;

            sf::RectangleShape button(sf::Vector2f(buttonWidth, buttonHeight));
            button.setPosition(sf::Vector2f(x,y));
            button.setFillColor(sf::Color::White);
            button.setOutlineColor(sf::Color::Black);
            if (i == button_float)
                button.setOutlineThickness(5.f);
            else
                button.setOutlineThickness(2.f);
            Window.draw(button);

            sf::Text text(font, sf::String(buttonTexts[i]));
            text.setCharacterSize(windowWidth / 40);
            text.setFillColor(sf::Color::Black);
            sf::FloatRect textRect = text.getLocalBounds();
            text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
            text.setPosition(button.getPosition() + button.getSize() / 2.f);
            Window.draw(text);
        }
    }

    void check_menu_events()
    {
        sf::Vector2u windowSize = Window.getSize();
        float scaleX = static_cast<float>(windowSize.x) / windowWidth;
        float scaleY = static_cast<float>(windowSize.y) / windowHeight;
        mousePos = sf::Mouse::getPosition(Window);

        if (mousePos.x / scaleX >= menuOffsetX && mousePos.x / scaleX <= menuOffsetX + buttonWidth)
        {
            button_float = static_cast<int>((mousePos.y / scaleY - menuOffsetY - buttonHeight/2) / buttonHeight);
        }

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

            }

            if (event->is<sf::Event::MouseButtonPressed>())
            {
                if (sf::Mouse::isButtonPressed(sf::Mouse::Button::Left))
                {
                   if (game_state == 0)
                   {
                       switch (button_float)
                       {
                       case 0:
                           game_state = 1;
                           break;
                       case 1:
                           game_state = 3;
                           break;
                       case 2:
                           Window.close();
                           break;
                       }
                   }
                   else
                   {
                       difficulty = button_float;
                       initialize_board();
                       selected_num = 0;
                       select_x = 0;
                       select_y = 0;
                       game_state = 2;
                   }
                }
            }

        }
        
    }

    void difficulty_selection()
    {
        sf::Text text(font, sf::String(L"Wybierz poziom trudności"));
        text.setCharacterSize(windowWidth/30);
        text.setFillColor(sf::Color::Black);
        sf::FloatRect textRect = text.getLocalBounds();
        text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
        text.setPosition(sf::Vector2f(windowWidth/2, windowHeight/12));
        Window.draw(text);


        const int buttonCount = 3;
        const std::wstring buttonTexts[buttonCount] = { L"Łatwy", L"Średni", L"Trudny" };

        for (int i = 0; i < buttonCount; ++i)
        {
            float x = menuOffsetX;
            float y = menuOffsetY + buttonHeight * 1.5 * i;

            sf::RectangleShape button(sf::Vector2f(buttonWidth, buttonHeight));
            button.setPosition(sf::Vector2f(x, y));
            button.setFillColor(sf::Color::White);
            button.setOutlineColor(sf::Color::Black);
            if (i == button_float)
                button.setOutlineThickness(5.f);
            else
                button.setOutlineThickness(2.f);
            Window.draw(button);

            sf::Text text(font, sf::String(buttonTexts[i]));
            text.setCharacterSize(windowWidth / 40);
            text.setFillColor(sf::Color::Black);
            sf::FloatRect textRect = text.getLocalBounds();
            text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
            text.setPosition(button.getPosition() + button.getSize() / 2.f);
            Window.draw(text);
        }
    }


    void draw_grid(const float& cellSize, const float& gridOffsetX, const float& gridOffsetY)
    {

        for (int row = 0; row < 9; ++row)
        {
            for (int col = 0; col < 9; ++col)
            {
                if (board.filled_correctly())
                {
                    cell_color = (sf::Color::Green);
                    sf::Text text(font, "Gratulacje!");
                    text.setCharacterSize(windowWidth / 30);
                    text.setFillColor(sf::Color::Black);
                    text.setPosition(sf::Vector2f(windowWidth/2 - buttonWidth/2, windowHeight - buttonHeight));
                    Window.draw(text);
                }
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
                    text.setCharacterSize(windowWidth / 40);
                    if (board.is_editable(row, col))
                        text.setFillColor(Gray);
                    else
                        text.setFillColor(sf::Color::Black);
                    text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
                    text.setPosition(cell.getPosition() + cell.getSize() / 2.f);
                    Window.draw(text);
                }
            }
            sf::RectangleShape selected({ cellSize, cellSize });
            selected.setPosition(sf::Vector2f(gridOffsetX + select_x * cellSize, gridOffsetY + select_y * cellSize));
            selected.setOutlineColor(sf::Color::Black);
            selected.setFillColor(sf::Color::Transparent);
            selected.setOutlineThickness(thick);
            Window.draw(selected);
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


    void draw_side_menu()
    {
        const int buttonCount = 3;
        const std::wstring buttonTexts[buttonCount] = { L"Powrót do Menu", L"Zapisz Grę", L"Wyjdź" };

        for (int i = 0; i < buttonCount; ++i)
        {
            float x = windowWidth - menuOffsetX;
            float y = menuOffsetY + buttonHeight * 1.5 * i;

            sf::RectangleShape button(sf::Vector2f(buttonWidth, buttonHeight));
            button.setPosition(sf::Vector2f(x, y));
            button.setFillColor(sf::Color::White);
            button.setOutlineColor(sf::Color::Black);
            if (i == button_float)
                button.setOutlineThickness(5.f);
            else
                button.setOutlineThickness(2.f);
            Window.draw(button);

            sf::Text text(font, sf::String(buttonTexts[i]));
            text.setCharacterSize(windowWidth / 40);
            text.setFillColor(sf::Color::Black);
            sf::FloatRect textRect = text.getLocalBounds();
            text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
            text.setPosition(button.getPosition() + button.getSize() / 2.f);
            Window.draw(text);
        }
    }

    void draw_save_files()
    {
        int i = 0;

        sf::Text text(font, sf::String(L"Wybierz Plik"));
        text.setCharacterSize(windowWidth / 30);
        text.setFillColor(sf::Color::Black);
        sf::FloatRect textRect = text.getLocalBounds();
        text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
        text.setPosition(sf::Vector2f(windowWidth / 5, windowHeight / 2));
        Window.draw(text);

        for (const auto& saveFile : saver.get_save_files())
        {
            float x = menuOffsetX;
            float y = menuOffsetY + buttonHeight * 1.5 * i + amount_scrolled;
            sf::RectangleShape button(sf::Vector2f(buttonWidth, buttonHeight));
            button.setPosition(sf::Vector2f(x, y));
            button.setFillColor(sf::Color::White);
            button.setOutlineColor(sf::Color::Black);
            if (i == button_float)
                button.setOutlineThickness(5.f);
            else
                button.setOutlineThickness(2.f);
            Window.draw(button);

            sf::Text text(font, saveFile);
            text.setCharacterSize(windowWidth / 40);
            text.setFillColor(sf::Color::Black);
            sf::FloatRect textRect = text.getLocalBounds();
            text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
            text.setPosition(button.getPosition() + button.getSize() / 2.f);
            i++;
            Window.draw(text);
        }

        if (i == 0)
        {
            sf::Text text(font, sf::String(L"Nie znaleziono plików"));
            text.setCharacterSize(windowWidth / 30);
            text.setFillColor(sf::Color::Black);
            sf::FloatRect textRect = text.getLocalBounds();
            text.setOrigin(text.getGlobalBounds().size / 2.f + text.getLocalBounds().position);
            text.setPosition(sf::Vector2f(windowWidth / 2, windowHeight / 2));
            Window.draw(text);
        }
    }

    void check_load_events()
    {
        sf::Vector2u windowSize = Window.getSize();
        float scaleX = static_cast<float>(windowSize.x) / windowWidth;
        float scaleY = static_cast<float>(windowSize.y) / windowHeight;
        mousePos = sf::Mouse::getPosition(Window);

        if (mousePos.x / scaleX >= menuOffsetX && mousePos.x / scaleX <= menuOffsetX + buttonWidth)
        {
            button_float = static_cast<int>((mousePos.y / scaleY - menuOffsetY - amount_scrolled) / (buttonHeight * 1.5));
        }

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

            }

            if (event->is<sf::Event::MouseButtonPressed>())
            {
                
                    if (sf::Mouse::isButtonPressed(sf::Mouse::Button::Left))
                    {
                        if (saver.get_save_files().size())
                        {
                            saver.load_from_json(board, button_float + 1);
                            game_state = 2;
                        }
                        else
                            game_state = 0;
                    }
            }

            if (const auto* wheelEvent = event->getIf<sf::Event::MouseWheelScrolled>())
            {
                amount_scrolled += wheelEvent->delta * 10;
                if (amount_scrolled >= 0)
                    amount_scrolled = 0;
            }

        }
    }

    void frame()
    {
        Window.clear(BackgroundColor);

        switch (game_state)
        {
        case 0:
            check_menu_events();
            draw_menu();
            break;
        case 1:
            check_menu_events();
            difficulty_selection();
            break;
        case 2:

            check_board_events(cellSize, gridOffsetX, gridOffsetY);

            draw_grid(cellSize, gridOffsetX, gridOffsetY);
            draw_side_menu();
            break;
        case 3:
            
            saver.load_save_files();
            draw_save_files();
            check_load_events();

            break;
        case 4:

            saver.save_to_json(board);
            game_state = 0;

            break;
        }

        Window.display();
    }
};