#include <windows.h>
import Graphics_module;
import Board;
import Save_manager;

int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPSTR lpCmdLine, int nCmdShow)
{
    Graphics Graphics_handler;

    while (Graphics_handler.isWindowOpen())
    {
        Graphics_handler.frame();
    }
    return 0;
}
