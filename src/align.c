#include "helper.h"

void alignment_test(void)
{
    asm volatile ("nop");
    asm volatile ("nop");
}

void alignment_test_2(void)
{
    asm volatile ("nop");
    add(10, 20);
}