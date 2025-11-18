#include "PrzenikanieCpp.h"
#include "pch.h"
#include <windows.h>

#include <cstdint>

extern "C" __declspec(dllexport)
void SetPixelsCpp(uint8_t* scan0, int begin, int end)
{
    uint8_t* ptr = scan0 + begin;

    for (int p = begin; p < end; p += 4)
    {
        uint8_t* pixel = scan0 + p;   // 4 bytes per pixel: B, G, R, A

        uint8_t r = pixel[2];         // red channel

        if (r > 155)
        {
            pixel[2] = 255;           // clamp to max
        }
        else
        {
            uint16_t newR = r + 100;
            if (newR > 255) newR = 255;
            pixel[2] = (uint8_t)newR;
        }
    }
}


