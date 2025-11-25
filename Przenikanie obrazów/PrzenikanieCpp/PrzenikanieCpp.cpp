#include "PrzenikanieCpp.h"
#include "pch.h"
#include <windows.h>

#include <cstdint>

extern "C" __declspec(dllexport)
void SetPixelsCpp(uint8_t* res, uint8_t* top, int begin, int end, int stride, double ratio)
{
    double inv = 1.0 - ratio;

    // convert byte offsets to row indices
    int startRow = begin / stride;
    int endRow = end / stride;

    for (int row = startRow; row < endRow; row++)
    {
        uint8_t* rRow = res + row * stride;
        uint8_t* tRow = top + row * stride;

        for (int p = 0; p < stride; p += 4)
        {
            uint8_t* r = rRow + p;
            uint8_t* t = tRow + p;

            for (int c = 0; c < 4; c++)
            {
                double v = r[c] * inv + t[c] * ratio;
                int iv = (int)(v + 0.5);
                if (iv > 255) iv = 255;
                if (iv < 0) iv = 0;
                r[c] = (uint8_t)iv;
            }
        }
    }
}



