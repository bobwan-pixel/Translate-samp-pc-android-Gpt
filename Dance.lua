
script_name("Custom Dance")
script_author("Bobwan")
script_version("1.0")

local IFP = "DANCING"
local ANIMATION = "bd_clap"

function main()
    repeat
        wait(100)
    until isSampAvailable()

    sampAddChatMessage(
        "[Custom Dance] Script berhasil dimuat!",
        0x00FF00
    )

    -- COMMAND: /dance
    sampRegisterChatCommand("dc", function()

        if not doesCharExist(PLAYER_PED) then
            return
        end

        -- Load animation library
        if not hasAnimationLoaded(IFP) then
            requestAnimation(IFP)
            loadAllModelsNow()
        end

        if hasAnimationLoaded(IFP) then

            taskPlayAnim(
                PLAYER_PED,
                ANIMATION,
                IFP,
                4.0,
                true,
                false,
                false,
                false,
                -1
            )

            sampAddChatMessage(
                "[Custom Dance] Animasi dimulai!",
                0x00FF00
            )

        else
            sampAddChatMessage(
                "[Custom Dance] Gagal memuat DANCING!",
                0xFF0000
            )
        end
    end)

    -- COMMAND: /danceoff
    sampRegisterChatCommand("dcof", function()

        if doesCharExist(PLAYER_PED) then
            clearCharTasks(PLAYER_PED)
        end

        sampAddChatMessage(
            "[Custom Dance] Animasi dihentikan.",
            0xFFFF00
        )
    end)

    while true do
        wait(0)
    end
end
