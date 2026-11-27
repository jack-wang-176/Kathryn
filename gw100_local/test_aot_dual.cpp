#include <cassert>
#include <iostream>
#include "mini_counter_core.hh"

int main() {
    gw100_aot::MiniCounterCore tile0, tile1; // 双实例模拟 gem5 双 Compute Tile

    // 同步低有效复位 1 拍（刻意给 tile0 拉高 en=1，检验复位优先级压过业务使能）
    tile0.set_rst_n(0); tile0.set_en(1); tile0.stepCycle();
    tile1.set_rst_n(0); tile1.set_en(0); tile1.stepCycle();
    assert(tile0.get_out_cnt() == 0x10);
    assert(tile1.get_out_cnt() == 0x10);

    // 释放复位，交错推进 20 拍（tile0 每拍+1，tile1 每 2 拍+1）
    tile0.set_rst_n(1);
    tile1.set_rst_n(1);
    for (int c = 0; c < 20; ++c) {
        tile0.set_en(1);
        tile1.set_en(c % 2);
        tile0.stepCycle();
        tile1.stepCycle();
    }
    assert(tile0.get_out_cnt() == 0x10 + 20);
    assert(tile1.get_out_cnt() == 0x10 + 10);
    std::cout << "[PASS] Zero-dependency dual-instance AOT & non-zero reset verified!\n";
    return 0;
}
