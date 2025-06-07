#include <windows.h>
import Graphics_module;
import Board;

int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPSTR lpCmdLine, int nCmdShow)
{
    Graphics Graphics_handler;
    Graphics_handler.initialize_board();
    while (Graphics_handler.isWindowOpen())
    {
        Graphics_handler.frame();
    }
    return 0;
}
