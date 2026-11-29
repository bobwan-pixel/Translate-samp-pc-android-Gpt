script_name("Custom Dance")
script_author("Bobwan")
script_version("2.0")

local IFP = "DANCING"
local dancing = false
local current = 1

-- Durasi berdasarkan timestamp keyframe yang dibaca dari dancing.ifp (ms).
local animations = {
    {"bd_clap",     3200},
    {"bd_clap1",    2633},
    {"dance_loop",  1167},
    {"DAN_Down_A",  9033},
    {"DAN_Left_A",  5733},
    {"DAN_Loop_A", 17167},
    {"DAN_Right_A",20000},
    {"DAN_Up_A",   14900},
    {"dnce_M_a",   2133},
    {"dnce_M_b",   1933},
    {"dnce_M_c",   1933},
    {"dnce_M_d",   2433},
    {"dnce_M_e",    900}
}

local function stopDance()
    dancing = false
    if doesCharExist(PLAYER_PED) then
        clearCharTasks(PLAYER_PED)
    end
end

function main()
    repeat
        wait(100)
    until isSampAvailable()

    sampAddChatMessage(
        "[Custom Dance] Loaded! Commands: /dc and /dcof",
        0x00FF00
    )

    sampRegisterChatCommand("dc", function()
        if not doesCharExist(PLAYER_PED) then
            sampAddChatMessage("[Custom Dance] Player belum siap.", 0xFF0000)
            return
        end

        if dancing then
            sampAddChatMessage("[Custom Dance] Dance sedang berjalan.", 0xFFFF00)
            return
        end

        if not hasAnimationLoaded(IFP) then
            requestAnimation(IFP)
            loadAllModelsNow()
        end

        if hasAnimationLoaded(IFP) then
            current = 1
            dancing = true
            sampAddChatMessage("[Custom Dance] Sequence dimulai!", 0x00FF00)
        else
            sampAddChatMessage("[Custom Dance] Gagal memuat library DANCING.", 0xFF0000)
        end
    end)

    sampRegisterChatCommand("dcof", function()
        stopDance()
        sampAddChatMessage("[Custom Dance] Sequence dihentikan.", 0xFFFF00)
    end)

    while true do
        wait(0)

        if dancing then
            if not doesCharExist(PLAYER_PED) then
                dancing = false
            else
                local anim = animations[current]

                taskPlayAnim(
                    PLAYER_PED,
                    anim[1],
                    IFP,
                    4.1,
                    false,
                    false,
                    false,
                    false,
                    anim[2]
                )

                -- Tunggu bertahap agar /dcof tetap bisa menghentikan sequence.
                local elapsed = 0
                while dancing and elapsed < anim[2] do
                    wait(50)
                    elapsed = elapsed + 50
                end

                if dancing then
                    current = current + 1
                    if current > #animations then
                        current = 1
                    end
                end
            end
        end
    end
end
