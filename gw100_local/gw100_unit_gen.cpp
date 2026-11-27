#include <filesystem>
#include <iostream>
#include "kathryn.h"

using namespace kathryn;

class MiniCounter : public Module {
public:
    mWire(en,1);
    mReg(cnt,8);
    mWire(out_cnt,8);

    explicit MiniCounter(int) : Module(){
        en.asInputGlob("en");
        out_cnt.asOutputGlob("out_cnt");
        cnt.makeResetEvent(0x10);
    }

    void flow() override{
        out_cnt = cnt;
        zif(en){
            cnt <<= cnt + 1;
        }
    }
};

int main() {
    std::filesystem::create_directories("gw100_out");
    
    mMod(dut,MiniCounter,1);

    //先进行 aot 后进行 veirlog 部分
    startModelKathryn();
    startAotExportKathryn("gw100_out/mini_counter_core.hh", "MiniCounterCore", "gw100_aot", false);

    PARAM genParams;
    genParams["genFolder"]   = "gw100_out";
    genParams["topFileName"] = "mini_counter";
    genParams["topModName"]  = "MiniCounter";
    startGenKathryn(genParams);

    resetKathryn();
    std::cout << "[OK] Generated gw100_out/mini_counter.v\n";
    return 0;
}