#include <iostream>
import Graphics_module;
import Board;

int main()
   {
       Graphics Graphics_handler;
       Graphics_handler.initialize_board();
       while (Graphics_handler.isWindowOpen())
       {
           Graphics_handler.visualise(); // Redraw the board
       }

       return 0;
   }

//Change