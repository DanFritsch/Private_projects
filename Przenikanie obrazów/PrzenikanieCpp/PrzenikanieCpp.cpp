#include "PrzenikanieCpp.h"
#include "pch.h"
#include <windows.h>

#include <cstdint>

extern "C" __declspec(dllexport)
void SetPixelsCpp(
    uint8_t* res,
    uint8_t* top,
    int begin,
    int end,
    double ratio
)
{
    float r = (float)ratio;
    float inv = 1.0f - r;

    // Advance pointers by begin offset
    uint8_t* rPtr = res + begin;
    uint8_t* tPtr = top + begin;

    int offset = begin;

    while (offset < end)
    {
        // Process BGRA
        for (int c = 0; c < 4; c++)
        {
            float rf = (float)rPtr[c];
            float tf = (float)tPtr[c];

            float blended = rf * inv + tf * r;

            int iv = (int)blended;
            if (iv < 0) iv = 0;
            if (iv > 255) iv = 255;

            rPtr[c] = (uint8_t)iv;
        }

        rPtr += 4;
        tPtr += 4;
        offset += 4;
    }
}
