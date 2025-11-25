#pragma once

extern "C" __declspec(dllexport)
void SetPixelsCpp(uint8_t* res, uint8_t* top, int begin, int end, int stride, double ratio);

