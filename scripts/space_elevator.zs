import crafttweaker.api.tag.MCTag;
import crafttweaker.api.recipe.type.Recipe;

// =====================================================================
// 太空电梯 —— 强化硅岩合金 / 超高强度混凝土 / 结构方块
// =====================================================================


// 一、强化硅岩合金

// --- 1. 强化批次 ---
<recipetype:techreborn:large_chemical_reactor>.addJsonRecipe("space.reinforced_alloy.dust", {type: "techreborn:large_chemical_reactor",
    time: 1200,
    power: 256,
    outputs: [
        {id: "jsonreg:reinforced_naquadah_alloy_dust", count: 20}
    ],
    ingredients: [
        {item: "jsonreg:naquadah_alloy_dust", count: 10},
        {item: "techreborn:titanium_dust", count: 4},
        {item: "techreborn:chrome_dust", count: 3},
        {item: "jsonreg:silicon_carbide_dust", count: 3}
    ]
});

// --- 2. 热强化锭（电高炉）---
<recipetype:techreborn:blast_furnace>.addJsonRecipe("space.reinforced_alloy.hot_ingot", {type: "techreborn:blast_furnace",
    outputs: [
        {id: "jsonreg:hot_reinforced_naquadah_alloy_ingot", count: 1}
    ],
    time: 1200,
    heat: 5000,
    power: 256,
    ingredients: [
        {item: "jsonreg:reinforced_naquadah_alloy_dust", count: 1}
    ]
});
// 催化剂变体：2 单元灵魂注入催化剂把热量压到 4000，催化剂(cell)原样返还
<recipetype:techreborn:blast_furnace>.addJsonRecipe("space.reinforced_alloy.hot_ingot_catalyzed", {type: "techreborn:blast_furnace",
    outputs: [
        {id: "jsonreg:hot_reinforced_naquadah_alloy_ingot", count: 1},
        {id: "techreborn:cell", count: 1}
    ],
    time: 1200,
    heat: 4000,
    power: 256,
    ingredients: [
        {item: "jsonreg:reinforced_naquadah_alloy_dust", count: 1},
        {count: 1, components: {"techreborn:fluid": "jsonreg:soul_injection_catalyst"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// --- 3. 热锭 → 锭（真空冷冻机）---
<recipetype:techreborn:vacuum_freezer>.addJsonRecipe("space.reinforced_alloy.ingot", {type: "techreborn:vacuum_freezer",
    time: 400,
    power: 64,
    outputs: [
        {id: "jsonreg:reinforced_naquadah_alloy_ingot", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:hot_reinforced_naquadah_alloy_ingot", count: 1}
    ]
});

// --- 4. 锭 → 板（压缩机）---
<recipetype:techreborn:compressor>.addJsonRecipe("space.reinforced_alloy.plate", {type: "techreborn:compressor",
    outputs: [
        {id: "jsonreg:reinforced_naquadah_alloy_plate", count: 1}
    ],
    time: 300,
    power: 16,
    ingredients: [
        {item: "jsonreg:reinforced_naquadah_alloy_ingot", count: 1}
    ]
});

// --- 5. 锭 → 杆（车床）---
<recipetype:techreborn:lathe>.addJsonRecipe("space.reinforced_alloy.rod", {type: "techreborn:lathe",
    time: 40,
    power: 8,
    outputs: [
        {id: "jsonreg:reinforced_naquadah_alloy_rod", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:reinforced_naquadah_alloy_ingot", count: 1}
    ]
});

// --- 6. 太空电梯机械外壳（精密装配）---
// 形制对齐 multiblock_casing.zs 的既有 6 种外壳
<recipetype:techreborn:precise_assembler>.addJsonRecipe("space.elevator_casing", {type: "techreborn:precise_assembler",
    outputs: [
        {id: "techreborn:space_elevator_casing", count: 4}
    ],
    time: 200,
    power: 256,
    ingredients: [
        {count: 1, item: "jsonreg:reinforced_naquadah_alloy_plate"},
        {count: 1, item: "jsonreg:duratium_frame"}
    ]
});



// UHPC 线路

// --- 1. 生石灰（方解石煅烧路线）---
<recipetype:techreborn:blast_furnace>.addJsonRecipe("space.concrete.quicklime_from_calcite", {type: "techreborn:blast_furnace",
    outputs: [
        {id: "jsonreg:calcium_oxide_slag", count: 1}
    ],
    time: 200,
    heat: 1000,
    power: 64,
    ingredients: [
        {item: "techreborn:calcite_dust", count: 2}
    ]
});

// --- 2. 水泥熟料（高温烧结）---
<recipetype:techreborn:blast_furnace>.addJsonRecipe("space.concrete.clinker", {type: "techreborn:blast_furnace",
    outputs: [
        {id: "jsonreg:cement_clinker", count: 5}
    ],
    time: 400,
    heat: 1500,
    power: 128,
    ingredients: [
        {item: "jsonreg:calcium_oxide_slag", count: 3},
        {item: "techreborn:quartz_dust", count: 1},
        {item: "techreborn:aluminum_dust", count: 1}
    ]
});

// --- 3. 水泥（熟料掺石膏，约 5% 调凝）---
<recipetype:techreborn:chemical_reactor>.addJsonRecipe("space.concrete.cement", {type: "techreborn:chemical_reactor",
    time: 400,
    power: 128,
    outputs: [
        {id: "jsonreg:cement", count: 20}
    ],
    ingredients: [
        {item: "jsonreg:cement_clinker", count: 19},
        {item: "jsonreg:calcium_sulfate_dust", count: 1}
    ]
});

// --- 4. 钢纤维（钢板冷拔切断）---
<recipetype:techreborn:lathe>.addJsonRecipe("space.concrete.steel_fiber", {type: "techreborn:lathe",
    time: 40,
    power: 8,
    outputs: [
        {id: "jsonreg:steel_fiber", count: 4}
    ],
    ingredients: [
        {item: "techreborn:steel_plate", count: 1}
    ]
});

// --- 5. UHPC 拌合料（大化反）---
<recipetype:techreborn:large_chemical_reactor>.addJsonRecipe("space.concrete.uhpc", {type: "techreborn:large_chemical_reactor",
    time: 600,
    power: 128,
    outputs: [
        {id: "jsonreg:uhpc", count: 13},
        {id: "techreborn:cell", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:cement", count: 10},
        {item: "techreborn:quartz_dust", count: 2},
        {item: "jsonreg:steel_fiber", count: 1},
        {count: 1, components: {"techreborn:fluid": "minecraft:water"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// --- 6. 蒸汽养护（OR 流体离心 + 蒸汽）---
<recipetype:oritech:centrifuge_fluid>.addJsonRecipe("space.concrete.steam_curing", {type: "oritech:centrifuge_fluid",
    results: [{id: "jsonreg:structure_concrete", count: 1}],
    time: 200,
    fluidInput: {fluid: "oritech:still_steam", amount: 81000},
    ingredients: [{item: "jsonreg:uhpc", count: 1}]
});

// --- 7. 承压支撑混凝土（高钢纤维掺量 + 钨钢增强）---
<recipetype:techreborn:precise_assembler>.addJsonRecipe("space.concrete.support", {type: "techreborn:precise_assembler",
    outputs: [
        {id: "jsonreg:space_elevator_support_concrete", count: 4}
    ],
    time: 400,
    power: 128,
    ingredients: [
        {count: 4, item: "jsonreg:structure_concrete"},
        {count: 8, item: "jsonreg:steel_fiber"},
        {count: 2, item: "techreborn:tungstensteel_plate"}
    ]
});

// --- 8. 内部结构混凝土（轻量、铝质骨料）---
<recipetype:techreborn:precise_assembler>.addJsonRecipe("space.concrete.internal", {type: "techreborn:precise_assembler",
    outputs: [
        {id: "jsonreg:space_elevator_internal_concrete", count: 4}
    ],
    time: 400,
    power: 128,
    ingredients: [
        {count: 4, item: "jsonreg:structure_concrete"},
        {count: 2, item: "techreborn:aluminum_plate"}
    ]
});


// 三、太空电梯功能方块 

<recipetype:avaritia:extreme_crafting>.addJsonRecipe("space.elevator.main",
{type: "avaritia:extreme_shaped", result: {id: "techreborn:space_elevator", count: 1}, pattern: [
    "    B    ",
    "   BBB   ",
    "   BCB   ",
    "  BIIIB  ",
    "  BIHIB  ",
    " BGDHDGB ",
    " BGDEDGB ",
    "BFFDEDFFB",
    "BFFBABFFB"],
 key: {
    A: {item: "techreborn:elevator"},
    B: {item: "techreborn:space_elevator_casing"},
    C: {item: "jsonreg:gravi_star"},
    D: {item: "jsonreg:hv_electric_motor"},
    E: {item: "techreborn:computer_cube"},
    F: {item: "techreborn:universal_chemical_fuel_engine"},
    G: {item: "techreborn:large_compressor"},
    H: {item: "oritech:advanced_computing_engine"},
    I: {item: "jsonreg:naquadah_frame"}
}});

<recipetype:techreborn:precise_assembler>.addJsonRecipe("space.elevator.power_module", {type: "techreborn:precise_assembler",
    outputs: [
        {id: "techreborn:space_elevator_power_module", count: 1}
    ],
    time: 200,
    power: 256,
    ingredients: [
        {count: 1, item: "techreborn:space_elevator_casing"},
        {count: 2, item: "jsonreg:naquadah_alloy_plate"},
        {count: 2, item: "jsonreg:hv_electric_motor"}
    ]
});

<recipetype:techreborn:precise_assembler>.addJsonRecipe("space.elevator.assembler", {type: "techreborn:precise_assembler",
    outputs: [
        {id: "techreborn:space_elevator_assembler", count: 1}
    ],
    time: 600,
    power: 256,
    ingredients: [
        {count: 4, item: "techreborn:space_elevator_casing"},
        {count: 2, item: "oritech:advanced_computing_engine"},
        {count: 4, item: "jsonreg:hv_robot_arm"},
        {count: 2, item: "techreborn:precise_assembler"}
    ]
});

<recipetype:techreborn:precise_assembler>.addJsonRecipe("space.elevator.miner", {type: "techreborn:precise_assembler",
    outputs: [
        {id: "techreborn:space_elevator_miner", count: 1}
    ],
    time: 600,
    power: 256,
    ingredients: [
        {count: 4, item: "techreborn:space_elevator_casing"},
        {count: 2, item: "oritech:advanced_computing_engine"},
        {count: 4, item: "jsonreg:hv_robot_arm"},
        {count: 2, item: "techreborn:void_drill"}
    ]
});


// =====================================================================
// T1 太空计划 —— 航天器制造与注油（CraftTweaker 层）
// =====================================================================

<recipetype:techreborn:space_elevator_assembler>.removeByName("techreborn:space_elevator_assembler/test");
<recipetype:techreborn:space_elevator_miner>.removeByName("techreborn:space_elevator_miner/test");

// 太空无人机 MK1 —— 采矿主力。钻头 + 双 HV 马达 + 钛框架
<recipetype:techreborn:space_elevator_assembler>.addJsonRecipe("cmrh.space.t1.drone", {type: "techreborn:space_elevator_assembler",
    time: 1200,
    power: 512,
    outputs: [
        {id: "techreborn:space_drone_mk1", count: 1}
    ],
    ingredients: [
        {count: 2, item: "jsonreg:titanium_frame"},
        {count: 1, item: "techreborn:advanced_drill"},
        {count: 2, item: "jsonreg:hv_electric_motor"},
        {count: 4, item: "techreborn:advanced_circuit"}
    ]
});

// 测绘探测器 MK1 —— 传感 + 发射 + 钛板
<recipetype:techreborn:space_elevator_assembler>.addJsonRecipe("cmrh.space.t1.probe", {type: "techreborn:space_elevator_assembler",
    time: 600,
    power: 512,
    outputs: [
        {id: "techreborn:space_probe_mk1", count: 1}
    ],
    ingredients: [
        {count: 8, item: "techreborn:titanium_plate"},
        {count: 4, item: "jsonreg:mv_sensor"},
        {count: 2, item: "jsonreg:mv_emitter"},
        {count: 4, item: "techreborn:advanced_circuit"}
    ]
});

// 登陆舱 MK1 —— 结构 + 四台 HV 马达
<recipetype:techreborn:space_elevator_assembler>.addJsonRecipe("cmrh.space.t1.lander", {type: "techreborn:space_elevator_assembler",
    time: 1800,
    power: 512,
    outputs: [
        {id: "techreborn:space_lander_mk1", count: 1}
    ],
    ingredients: [
        {count: 4, item: "jsonreg:titanium_frame"},
        {count: 16, item: "techreborn:titanium_plate"},
        {count: 4, item: "jsonreg:hv_electric_motor"},
        {count: 8, item: "techreborn:advanced_circuit"}
    ]
});

// 据点核心 MK1 —— 计算 + 结构，建据点时消耗
<recipetype:techreborn:space_elevator_assembler>.addJsonRecipe("cmrh.space.t1.core", {type: "techreborn:space_elevator_assembler",
    time: 2400,
    power: 512,
    outputs: [
        {id: "techreborn:core_mk1", count: 1}
    ],
    ingredients: [
        {count: 4, item: "jsonreg:titanium_frame"},
        {count: 16, item: "techreborn:titanium_plate"},
        {count: 16, item: "techreborn:advanced_circuit"},
        {count: 4, item: "oritech:advanced_computing_engine"}
    ]
});


// 二、注油（精密组装机，512 EU/t / 100 tick）

// --- 无人机 ---
<recipetype:techreborn:precise_assembler>.addJsonRecipe("cmrh.space.t1.drone.rp1", {type: "techreborn:precise_assembler",
    time: 100,
    power: 512,
    outputs: [
        {id: "techreborn:space_drone_mk1_powered", count: 1},
        {id: "techreborn:cell", count: 4, components: {"techreborn:fluid": "minecraft:empty"}}
    ],
    ingredients: [
        {count: 1, item: "techreborn:space_drone_mk1"},
        {count: 4, components: {"techreborn:fluid": "jsonreg:rocket_fuel_rp1"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:precise_assembler>.addJsonRecipe("cmrh.space.t1.drone.methane", {type: "techreborn:precise_assembler",
    time: 100,
    power: 512,
    outputs: [
        {id: "techreborn:space_drone_mk1_powered", count: 1},
        {id: "techreborn:cell", count: 2, components: {"techreborn:fluid": "minecraft:empty"}}
    ],
    ingredients: [
        {count: 1, item: "techreborn:space_drone_mk1"},
        {count: 2, components: {"techreborn:fluid": "jsonreg:rocket_fuel_methane"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// --- 探测器 ---
<recipetype:techreborn:precise_assembler>.addJsonRecipe("cmrh.space.t1.probe.rp1", {type: "techreborn:precise_assembler",
    time: 100,
    power: 512,
    outputs: [
        {id: "techreborn:space_probe_mk1_powered", count: 1},
        {id: "techreborn:cell", count: 4, components: {"techreborn:fluid": "minecraft:empty"}}
    ],
    ingredients: [
        {count: 1, item: "techreborn:space_probe_mk1"},
        {count: 4, components: {"techreborn:fluid": "jsonreg:rocket_fuel_rp1"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:precise_assembler>.addJsonRecipe("cmrh.space.t1.probe.methane", {type: "techreborn:precise_assembler",
    time: 100,
    power: 512,
    outputs: [
        {id: "techreborn:space_probe_mk1_powered", count: 1},
        {id: "techreborn:cell", count: 2, components: {"techreborn:fluid": "minecraft:empty"}}
    ],
    ingredients: [
        {count: 1, item: "techreborn:space_probe_mk1"},
        {count: 2, components: {"techreborn:fluid": "jsonreg:rocket_fuel_methane"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// --- 登陆舱 ---
<recipetype:techreborn:precise_assembler>.addJsonRecipe("cmrh.space.t1.lander.rp1", {type: "techreborn:precise_assembler",
    time: 100,
    power: 512,
    outputs: [
        {id: "techreborn:space_lander_mk1_powered", count: 1},
        {id: "techreborn:cell", count: 4, components: {"techreborn:fluid": "minecraft:empty"}}
    ],
    ingredients: [
        {count: 1, item: "techreborn:space_lander_mk1"},
        {count: 4, components: {"techreborn:fluid": "jsonreg:rocket_fuel_rp1"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:precise_assembler>.addJsonRecipe("cmrh.space.t1.lander.methane", {type: "techreborn:precise_assembler",
    time: 100,
    power: 512,
    outputs: [
        {id: "techreborn:space_lander_mk1_powered", count: 1},
        {id: "techreborn:cell", count: 2, components: {"techreborn:fluid": "minecraft:empty"}}
    ],
    ingredients: [
        {count: 1, item: "techreborn:space_lander_mk1"},
        {count: 2, components: {"techreborn:fluid": "jsonreg:rocket_fuel_methane"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
