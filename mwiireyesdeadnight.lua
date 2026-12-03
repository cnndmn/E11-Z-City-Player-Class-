-- 模型仅【外部引用】：本包不内置模型/材质，需由外部已挂载的 addon 提供
--   职业实际用的路径在 sh_mtfe11.lua 的 MODEL_PATH，这里只登记给 player_manager / 手臂
player_manager.AddValidModel( "ntfrepm_operator", "models/scp_cb_hd/humans/mtf/mtf_e11_pm.mdl" )
player_manager.AddValidHands( "ntfrepm_operator", "models/scp_cb_hd/humans/mtf/c_arms_mtfre.mdl", 0, "00000000" )

-- 原两条 NPC 列表（E-11 Hostile / Friendly Trooper）引用 models/kyo/... 的旧模型，
-- 本包已不内置模型 → 移除，避免刷怪菜单出现 ERROR 模型
