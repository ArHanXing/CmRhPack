import crafttweaker.api.tag.MCTag;
import crafttweaker.api.recipe.type.Recipe;
/*
<recipetype:avaritia:extreme_crafting>.addJsonRecipe("t2.", {type: "avaritia:extreme_shaped", result: {id: "", count: 1}, pattern: 
 [
 "         ", 
 "         ", 
 "         ", 
 "         ", 
 "         ", 
 "         ", 
 "         ", 
 "         "], 
 key: {A: { },}});

*/
//EBF线圈
<recipetype:oritech:assembler>.addJsonRecipe("t2.or.coil.cupronickel", {type: "oritech:assembler",
    time: 80, results: [{id: "techreborn:coil_cupronickel", count: 1}],
    ingredients: [
        {item: "techreborn:cupronickel_heating_coil"},
        {item: "techreborn:tin_plate"},
        {item: "techreborn:cupronickel_heating_coil"},
        {item: "techreborn:tin_plate"}
    ]
});
<recipetype:oritech:assembler>.addJsonRecipe("t2.or.coil.kanthal", {type: "oritech:assembler",
    time: 80, results: [{id: "techreborn:coil_kanthal", count: 1}],
    ingredients: [
        {item: "techreborn:kanthal_heating_coil"},
        {item: "techreborn:tin_plate"},
        {item: "techreborn:kanthal_heating_coil"},
        {item: "techreborn:tin_plate"}
    ]
});
<recipetype:oritech:assembler>.addJsonRecipe("t2.or.coil.nichrome", {type: "oritech:assembler",
    time: 80, results: [{id: "techreborn:coil_nichrome", count: 1}],
    ingredients: [
        {item: "techreborn:nichrome_heating_coil"},
        {item: "techreborn:tin_plate"},
        {item: "techreborn:nichrome_heating_coil"},
        {item: "techreborn:tin_plate"}
    ]
});
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.pa.duratium_coil", {type: "techreborn:precise_assembler", 
    outputs: [
        {id: "techreborn:coil_molybdenum_disilicide", count: 1},
    ],
    time: 400, power: 128,
    ingredients: [
        {count: 4, item:"techreborn:tin_cable"},
        {count: 1, item:"techreborn:titanium_plate"},
        {count: 2, item:"jsonreg:duratium_rod"}
    ]
});
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.pa.tungstensteel_coil", {type: "techreborn:precise_assembler", 
    outputs: [
        {id: "techreborn:coil_tungstensteel", count: 1},
    ],
    time: 400, power: 128,
    ingredients: [
        {count: 4, item:"techreborn:tin_cable"},
        {count: 1, item:"techreborn:tungstensteel_plate"},
        {count: 2, item:"jsonreg:tungsten_steel_rod"}
    ]
});
<recipetype:minecraft:crafting>.removeByName("techreborn:crafting_table/machine/naquadah_deresonator");
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.pa.naquadah_deresonator", {type: "techreborn:precise_assembler", 
    outputs: [
        {id: "techreborn:naquadah_deresonator", count: 1}
    ],
    time: 800, power: 256,
    ingredients: [
        {count: 8, item:"techreborn:tungstensteel_plate"},
        {count: 2, item:"techreborn:industrial_machine_frame"},
        {count: 4, item:"jsonreg:aluminum_frame"},
        {count: 4, item:"oritech:advanced_computing_engine"},
        {count: 16, item:"jsonreg:mv_electric_motor"},
        {count: 2, item:"techreborn:large_centrifuge"}
    ]
});
//铬锭
<recipetype:techreborn:blast_furnace>.removeByName("techreborn:blast_furnace/chrome_ingot");
<recipetype:techreborn:blast_furnace>.removeByName("techreborn:blast_furnace/chrome_ingot_from_small_dust");
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.techreborn.blast_furnace/chrome_ingot", {type: "techreborn:blast_furnace", outputs: [{id: "techreborn:chrome_ingot", count: 1}], time: 800, heat: 1000, power: 128, ingredients: [{item: "techreborn:chrome_dust"}]});
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.techreborn.blast_furnace/chrome_ingot_from_small_dust", {type: "techreborn:blast_furnace", outputs: [{id: "techreborn:chrome_ingot", count: 1}], time: 800, heat: 1000, power: 128, ingredients: [{count: 4, item: "techreborn:chrome_small_dust"}]});

//T2马达
<recipetype:oritech:assembler>.addJsonRecipe("t2.or.t2coil", {type: "oritech:assembler",
    time: 40, results: [{id: "jsonreg:mv_voltage_coil", count: 4}],
    ingredients: [
        {item: "techreborn:insulated_gold_cable"},
        {item: "jsonreg:aluminum_rod"},
        {item: "techreborn:insulated_gold_cable"}
    ]
});
//我不知道我在这里写钛会不会导致平衡问题 但是我先写着
<recipetype:oritech:assembler>.addJsonRecipe("t2.or.t2motor", {type: "oritech:assembler",
    time: 40, results: [{id: "jsonreg:mv_electric_motor", count: 1}],
    ingredients: [
        {item: "jsonreg:titanium_rod"},
        {item: "techreborn:aluminum_ingot"},
        {item: "jsonreg:mv_voltage_coil"},
        {item: "jsonreg:mv_voltage_coil"}
    ]
});


//工业高炉主机
craftingTable.removeByName("techreborn:crafting_table/machine/industrial_blast_furnace");
<recipetype:avaritia:extreme_crafting>.addJsonRecipe("t2.techreborn.ebf", {type: "avaritia:extreme_shaped", result: {id: "techreborn:industrial_blast_furnace", count: 1}, pattern: 
 [
 "         ", 
 "         ", 
 "  AABAA  ", 
 "  ACECA  ", 
 "  BEDEB  ", 
 "  ACECA  ", 
 "  AABAA  ", 
 "         "],
 key: {A: {item: "techreborn:invar_plate" }, B: {item:"oritech:plastic_sheet"}, C:{item:"techreborn:advanced_circuit"},D:{item:"techreborn:advanced_machine_frame"},E:{item:"techreborn:cupronickel_heating_coil"}}});

//铝制钻石研磨头，卡一下磨粉和虚采的阶段
craftingTable.removeByName("techreborn:crafting_table/parts/diamond_grinding_head");
craftingTable.addShaped("t2.techreborn/crafting_table/parts/diamond_grinding_head", <item:techreborn:diamond_grinding_head> * 3, [
    [<item:techreborn:aluminum_plate>, <tag:item:c:ingots/steel>, <item:techreborn:aluminum_plate>], 
    [<tag:item:c:ingots/steel>, <item:jsonreg:silicon_carbide_dust>, <tag:item:c:ingots/steel>], 
    [<item:techreborn:aluminum_plate>, <tag:item:c:ingots/steel>, <item:techreborn:aluminum_plate>]]);
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.techreborn.blast_furnace/silicon_carbide_dust", {type: "techreborn:blast_furnace", 
    outputs: [
        {id: "jsonreg:silicon_carbide_dust", count: 1},
        {id: "techreborn:cell", count: 2}
    ],
    time: 600, heat: 1000, power: 128,
    ingredients: [
        {count: 1, components: {"techreborn:fluid": "techreborn:silicon"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 1, components: {"techreborn:fluid": "techreborn:carbon"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});


//昶铂需要电高 2100K
<recipetype:techreborn:alloy_smelter>.removeByName("oritech:compat/techreborn/alloysmelter/duratium");
<recipetype:oritech:foundry>.removeByName("oritech:foundry/alloy/duratium");
<recipetype:oritech:atomic_forge>.removeByName("oritech:atomicforge/duratium");
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.techreborn.blast_furnace/duratium_ingot", {type: "techreborn:blast_furnace", 
outputs: [{id: "oritech:duratium_ingot", count: 1}], time: 1200, heat: 2000, power: 128, ingredients: [{tag: "c:ingots/platinum"}, {item:"minecraft:netherite_ingot"}]});

//虚空碎片
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.techreborn.blast_furnace/void_fragment", {type: "techreborn:blast_furnace", 
outputs: [{id: "transmog:void_fragment", count: 1}], time: 600, heat: 1500, power: 128, ingredients: [{item:"techreborn:ender_pearl_dust"}, {item:"minecraft:echo_shard"}]});

//原子锻炉
craftingTable.removeByName("oritech:crafting/atomicforge");
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.assembly/atomic_forge", {type: "techreborn:precise_assembler", 
    outputs: [
        {id: "oritech:atomic_forge_block", count: 1},
        {id: "techreborn:cell", count: 2}
    ],
    time: 600, power: 128,
    ingredients: [
        {count: 16, item:"jsonreg:duratium_plate"},
        {count: 4, item:"techreborn:advanced_machine_frame"},
        {count: 4, item:"oritech:laser_arm_block"},
        {count: 4, item:"techreborn:advanced_circuit"},
        {count: 2, item:"jsonreg:mv_emitter"},
        {count: 2, item:"jsonreg:mv_electric_piston"},
        {count: 4, item:"oritech:plastic_sheet"},
        {count: 2, components: {"techreborn:fluid": "techreborn:carbon"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

//基岩钻机
craftingTable.remove(<item:oritech:deep_drill_block>);
<recipetype:avaritia:extreme_crafting>.addJsonRecipe("t2.oritech.deep_drill", {type: "avaritia:extreme_shaped", result: {id: "oritech:deep_drill_block", count: 2}, pattern: 
 [
 "         ", 
 " E     E ", 
 " E     E ", 
 " E HHH E ", 
 " E FCF E ", 
 " EDCFCDE ", 
 "HBHDCDHBH", 
 "  HGGGH  "], 
key: {
    B:{item:"techreborn:iridium_storage_block"},C:{item:"techreborn:advanced_machine_frame"},
    D:{item:"techreborn:advanced_alloy_plate"},E:{item:"jsonreg:mv_electric_motor"},F:{item:"techreborn:advanced_circuit"},
    G:{item:"techreborn:diamond_grinding_head"},H:{tag:"oritech:plating"}
}});

//灵魂注入环氧树脂
<recipetype:techreborn:chemical_reactor>.addJsonRecipe("t2.tr.chemical_reactor/soul_infused_epoxy_resin_plate", {
    type: "techreborn:chemical_reactor",
    time: 200,
    outputs: [
        {id: "jsonreg:soul_infused_epoxy_resin_plate", count: 1},
        {id: "techreborn:cell", count: 1}
    ],
    power: 128,
    ingredients: [
        {count: 1, components: {"techreborn:fluid": "jsonreg:soul_injection_catalyst"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 1, item:"jsonreg:epoxy_resin_plate"}
    ]
});
//进阶电路基板
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.assembly/advanced_circuit_board", {type: "techreborn:precise_assembler", 
    outputs: [
        {id: "jsonreg:advanced_circuit_board", count: 1},
        {id: "techreborn:cell", count: 1}
    ],
    time: 200, power: 128,
    ingredients: [
        {count: 2, item:"jsonreg:soul_infused_epoxy_resin_plate"},
        {count: 32, item:"techreborn:hv_cable"},
        {count: 16, item:"jsonreg:smd_capacitor"},
        {count: 16, item:"jsonreg:smd_diode"},
        {count: 16, item:"jsonreg:smd_inductor"},
        {count: 16, item:"jsonreg:smd_resistor"},
        {count: 16, item:"jsonreg:smd_transistor"},
        {count: 1, components: {"techreborn:fluid": "techreborn:sodium_persulfate"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
//单晶硅和硅晶圆
<recipetype:oritech:centrifuge_fluid>.removeByName("oritech:centrifuge/fluid/siliconwafers");
<recipetype:oritech:atomic_forge>.removeByName("oritech:atomicforge/wafer");
<recipetype:oritech:refinery>.removeByName("oritech:refinery/siliconwashing");
<recipetype:oritech:refinery>.addJsonRecipe("t2.oritech.refinery/siliconwashing", {type: "oritech:refinery",
    results: [{id: "jsonreg:silicon_boule", count: 1}], time: 160,
    fluidInput: {fluid: "oritech:still_silicon_wash",amount: 81000}, ingredients: [{item:"oritech:silicon"}]
});
<recipetype:techreborn:industrial_sawmill>.addJsonRecipe("t2.tr.industrial_sawmill/wafer", {type: "techreborn:industrial_sawmill",
    outputs: [{id: "oritech:silicon_wafer", count: 2}],
    time: 100,
    fluid: {fluid: {fluid: "homeostatic:purified_water"}, amount: {value: 81000}},
    power: 30,
    ingredients: [{item: "jsonreg:silicon_boule"}]
});
//t2主机
<recipetype:oritech:atomic_forge>.removeByName("oritech:atomicforge/advcomputer");
<recipetype:oritech:atomic_forge>.addJsonRecipe("t2.or.atomicforge/advcomp", {type: "oritech:atomic_forge",
    time: 50,
    results: [
        {id: "oritech:advanced_computing_engine", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:advanced_circuit_board"},
        {item: "oritech:silicon_wafer"},
        {item: "oritech:silicon_wafer"}
    ]
});


//工业框架
craftingTable.removeByName("techreborn:crafting_table/machine_block/industrial_machine_frame");
craftingTable.removeByName("techreborn:crafting_table/machine_block/industrial_machine_casing_alt");
<recipetype:oritech:assembler>.addJsonRecipe("t2.oritech.assembler/industrial_machine_frame", 
{type: "oritech:assembler", fluidOutput: {fluid: "minecraft:empty", amount: 0}, results: [{id: "techreborn:industrial_machine_frame", count: 2}], 
time: 60, fluidInput: {fluid: "minecraft:empty", amount: 0}, 
ingredients: [{item: "techreborn:advanced_machine_frame"}, {item: "techreborn:iridium_alloy_plate"}, {item: "techreborn:advanced_circuit"}, {item: "oritech:flux_gate"}]});

//纳米剑配方easier
craftingTable.remove(<item:techreborn:nanosaber>);
craftingTable.addShaped("t2.techreborn.crafting_table/tool/nanosaber", <item:techreborn:nanosaber>, [
    [<tag:item:c:plates/diamond>, <item:techreborn:carbon_plate>, <item:minecraft:air>], 
    [<tag:item:c:plates/diamond>, <item:techreborn:carbon_plate>, <item:minecraft:air>], 
    [<item:techreborn:glowstone_small_dust>, <item:techreborn:energy_crystal>, <item:techreborn:glowstone_small_dust>]]);

//便宜的兰波顿
craftingTable.remove(<item:techreborn:lapotron_crystal>);
<recipetype:oritech:assembler>.addJsonRecipe("t2.oritech.assembler/lapotron", 
{type: "oritech:assembler", fluidOutput: {fluid: "minecraft:empty", amount: 0}, results: [{id: "techreborn:lapotron_crystal"}], 
time: 60, fluidInput: {fluid: "minecraft:empty", amount: 0}, 
ingredients: [{item: "techreborn:lazurite_plate"}, {item: "techreborn:industrial_circuit"}, {item: "techreborn:lazurite_plate"}, {item: "techreborn:energy_crystal"}]});

//便宜的红石水晶
<recipetype:techreborn:chemical_reactor>.removeByName("techreborn:chemical_reactor/synthetic_redstone_crystal");
<recipetype:techreborn:chemical_reactor>.addJsonRecipe("t2.techreborn.chemical_reactor/synthetic_redstone_crystal", {type: "techreborn:chemical_reactor", 
  time: 1200, outputs: [{id: "techreborn:synthetic_redstone_crystal", count: 1}], power: 50, 
  ingredients: [{item: "minecraft:redstone", count: 16}, {item: "minecraft:diamond"}]});

//钨钢的简单法
<recipetype:techreborn:large_chemical_reactor>.addJsonRecipe("t2.tr.lcr/tungstensteel_catalyzed", {type: "techreborn:large_chemical_reactor",
    outputs: [
        {id: "techreborn:hot_tungstensteel_ingot", count: 8},
        {id: "techreborn:cell", count: 4}
    ],
    time: 6400,
    power: 128,
    ingredients: [
        {item: "techreborn:tungsten_ingot", count: 8},
        {item: "techreborn:steel_ingot", count: 8},
        {item: "botania:orechid_ignem", count: 1},
        {count: 4, components: {"techreborn:fluid": "jsonreg:soul_injection_catalyst"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

//大型柴油、燃气主机
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.pa.large_combustion_engine", {type: "techreborn:precise_assembler", 
    outputs: [
        {id: "techreborn:large_combustion_engine", count: 1},
    ],
    time: 400, power: 64,
    ingredients: [
        {count: 2, item:"techreborn:diesel_generator"},
        {count: 4, item:"techreborn:advanced_circuit"},
        {count: 8, item:"techreborn:aluminum_plate"},
        {count: 8, item:"techreborn:steel_plate"},
        {count: 2, item:"jsonreg:steel_frame"}
    ]
});
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.pa.large_gas_turbine", {type: "techreborn:precise_assembler", 
    outputs: [
        {id: "techreborn:large_gas_turbine", count: 1},
    ],
    time: 400, power: 64,
    ingredients: [
        {count: 2, item:"techreborn:gas_turbine"},
        {count: 4, item:"techreborn:advanced_circuit"},
        {count: 4, item:"techreborn:aluminum_plate"},
        {count: 8, item:"techreborn:steel_plate"},
        {count: 2, item:"jsonreg:steel_frame"}
    ]
});

// ---- TODO ----
//过充水晶
craftingTable.removeByName("oritech:motor/overchargedcrystal");
craftingTable.removeByName("oritech:particle/overcharged_crystal");//变成了2kJ，但是必须对撞
<recipetype:oritech:particle_collision>.addJsonRecipe("t2.oritech.particle/overcharged_crystal", {type: "oritech:particle_collision", 
fluidOutput: {fluid: "minecraft:empty", amount: 0}, results: [{id: "oritech:overcharged_crystal", count: 1}], time: 2000, 
fluidInput: {fluid: "minecraft:empty", amount: 0}, ingredients: [{item: "oritech:fluxite"}, {item: "oritech:energite_dust"}]});

//粒子加速器的便宜配方
craftingTable.addShaped("t2.oritech.crafting/particlecontroller_alt", <item:oritech:accelerator_controller>, [
    [<tag:item:oritech:plating>, <item:oritech:duratium_ingot>, <tag:item:oritech:plating>], 
    [<item:oritech:advanced_computing_engine>, <item:minecraft:dropper>, <item:oritech:advanced_computing_engine>], 
    [<item:oritech:flux_gate>, <item:oritech:accelerator_motor>, <item:oritech:flux_gate>]]);
//钷
<recipetype:oritech:atomic_forge>.removeByName("oritech:atomicforge/prometheum");
<recipetype:oritech:particle_collision>.addJsonRecipe("t2.oritech.particle/prometheum", {type: "oritech:particle_collision", 
fluidOutput: {fluid: "minecraft:empty", amount: 0}, results: [{id: "oritech:prometheum_ingot", count: 1}], time: 2500, 
fluidInput: {fluid: "minecraft:empty", amount: 0}, ingredients: [{item: "oritech:overcharged_crystal"}, {item: "oritech:heisenberg_compensator"}]});

//t3大电路
<recipetype:oritech:atomic_forge>.removeByName("oritech:atomicforge/aicomputer");

//uu物质
craftingTable.removeByName("techreborn:crafting_table/machine/recycler");
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.techreborn.blast_furnace/scrap", {type: "techreborn:blast_furnace", 
outputs: [{id: "techreborn:scrap", count: 64}], time: 10, heat: 3000, power: 128, ingredients: [{item:"avaritia:neutron_pile"}]});
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.techreborn.blast_furnace/scrap_box", {type: "techreborn:blast_furnace", 
outputs: [{id: "techreborn:scrap_box", count: 64}], time: 10, heat: 3000, power: 128, ingredients: [{item:"avaritia:neutron_nugget"}]});
craftingTable.removeByName("techreborn:crafting_table/machine/matter_fabricator");
<recipetype:avaritia:extreme_crafting>.addJsonRecipe("t2.techreborn.matter_fabricator", {type: "avaritia:extreme_shaped", result: {id: "techreborn:matter_fabricator", count: 1}, pattern: 
 [
 "         ", 
 "         ", 
 "         ", 
 "H  FDF  H", 
 "ECF B FCE", 
 "H EAAAE H", 
 "H  CBC  H", 
 "HHHFXFHHH"], 
 key: {X:{item:"techreborn:computer_cube"},A: {item:"techreborn:industrial_machine_frame"},B:{item:"techreborn:extractor"},C:{item:"techreborn:energy_flow_chip"},D:{item:"techreborn:lapotronic_orb"},E:{item:"oritech:heisenberg_compensator"},H:{tag:"oritech:plating"},F:{item:"techreborn:titanium_plate"}}});
<recipetype:oritech:centrifuge_fluid>.addJsonRecipe("t2.oritech.centrifuge/uu", {type: "oritech:centrifuge_fluid", 
    fluidOutput: {fluid: "minecraft:empty", amount: 0}, 
    results: [{id: "techreborn:uu_matter", count: 4}], 
    time: 800, 
    fluidInput: {fluid: "oritech:still_strange_matter", amount: 81000}, 
    ingredients: [{item: "jsonreg:naquadah_rod",count: 1}]});

//T2末地烛
craftingTable.remove(<item:justarod:basic_electric_rod>);
<recipetype:oritech:assembler>.addJsonRecipe("t2.oritech.assembler/jart2rod", 
{type: "oritech:assembler", fluidOutput: {fluid: "minecraft:empty", amount: 0}, results: [{id: "justarod:basic_electric_rod"}], 
time: 60, fluidInput: {fluid: "minecraft:empty", amount: 0}, 
ingredients: [{item: "justarod:redstone_rod"}, {item: "oritech:advanced_computing_engine"}, {item: "affinity:fairly_attuned_amethyst_shard"}, {item: "techreborn:lithium_ion_battery"}]});

//日冕核心
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.tr.ebf.eclipsecore", {type: "techreborn:blast_furnace",
    outputs: [
        {id: "eternal_starlight:eclipse_core", count: 1},
        {id: "techreborn:cell", count: 2}
    ],
    time: 1000,
    heat: 5000,
    power: 256,
    ingredients: [
        {item: "jsonreg:photon_dust", count: 16},
        {count: 2, components: {"techreborn:fluid": "jsonreg:shine_soul_injection_catalyst"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
//避雷针
<recipetype:avaritia:extreme_crafting>.addJsonRecipe("t2.techreborn.lightning_rod", {type: "avaritia:extreme_shaped",
result: {id: "techreborn:lightning_rod", count: 1}, pattern: 
 [
 "    H    ", 
 "    H    ", 
 "  BAHAB  ", 
 "  ACECA  ", 
 "   EDE   ", 
 "  ACECA  ", 
 "  BA AB  ", 
 "         "],
 key: {H:{item: "techreborn:copper_cable"},A: {item: "jsonreg:naquadah_plate" }, B: {item:"jsonreg:epoxy_resin_plate"}, C:{item:"techreborn:advanced_circuit"},D:{item:"techreborn:advanced_machine_frame"},E:{item:"techreborn:energy_flow_chip"}}});

//核电，轻而易举啊！（Ori）
/*
[18:18:04.146][INFO][CraftTweaker-Commands]: Recipe type: '<recipetype:oritech:reactor>'
  <recipetype:oritech:reactor>.addJsonRecipe("oritech:reactorgen/pellet", {type: "oritech:reactor", time: 4000, results: [], ingredients: [{item: "oritech:uranium_pellet"}]});
  <recipetype:oritech:reactor>.addJsonRecipe("oritech:reactorgen/plutoniumpellet", {type: "oritech:reactor", time: 40000, results: [], ingredients: [{item: "oritech:plutonium_pellet"}]});
  <recipetype:oritech:reactor>.addJsonRecipe("oritech:reactorgen/smallpellet", {type: "oritech:reactor", time: 400, results: [], ingredients: [{item: "oritech:small_uranium_pellet"}]});
  <recipetype:oritech:reactor>.addJsonRecipe("oritech:reactorgen/smallplutoniumpellet", {type: "oritech:reactor", time: 4000, results: [], ingredients: [{item: "oritech:small_plutonium_pellet"}]});
*/
<recipetype:oritech:reactor>.removeAll();
// 注：反应堆配方里的 time 是**燃料丸的燃料容量**，不是燃烧时长。
//   实际燃烧时长 = time ÷ 棒数；能量 = P × 64 RF/t × 堆叠高度；热量 = ⌊P/2⌋ × P + 4。
//   容量随棒数线性（单:双 = 1:2），使匹配棒型下烧一颗丸的时长一致；
//   差异只体现在能效（单联 64 / 双联 128 / 四联 192 EU per 容量）。
//   基准：四联棒 + 6 邻（P=36，2304 RF/t）下铀丸烧 7.5 分钟 ⇒ 36000；梯级 铀1× / 钍2× / MOX3× / 超能硅岩10×。
//   反应堆只输出能量、不产出物品 ⇒ 本包做不了燃料循环。详见 scripts/nuclear_balance.md。
function _reactor(_recipe as string, _id as string, _time as int) as void { 
    <recipetype:oritech:reactor>.addJsonRecipe(_recipe, {type: "oritech:reactor", time: _time, results: [], ingredients: [{item: _id}]});
}

_reactor("t2.ori.reactor.uranium", "jsonreg:uranium_fuel_rod", 36000);
_reactor("t2.ori.reactor.uraniumx2", "jsonreg:dual_uranium_fuel_rod", 72000);
_reactor("t2.ori.reactor.thorium", "jsonreg:thorium_fuel_rod", 72000);
_reactor("t2.ori.reactor.thoriumx2", "jsonreg:dual_thorium_fuel_rod", 144000);
_reactor("t2.ori.reactor.mox", "jsonreg:mox_fuel_rod", 108000);
_reactor("t2.ori.reactor.moxx2", "jsonreg:dual_mox_fuel_rod", 216000);
_reactor("t2.ori.reactor.nqdria", "jsonreg:naquadria_fuel_rod", 360000);
_reactor("t2.ori.reactor.nqdriamx2", "jsonreg:dual_naquadria_fuel_rod", 720000);

//燃料棒制作
<recipetype:techreborn:assembling_machine>.addJsonRecipe("t2.tr.assembling.empty_fuel_rod", {type: "techreborn:assembling_machine",
    time: 200,
    outputs: [
        {id: "jsonreg:fuel_rod", count: 4}
    ],
    power: 20,
    ingredients: [
        {item: "jsonreg:duratium_plate", count: 1},
        {item: "techreborn:lead_plate", count: 1}
    ]
});

//cb板
<recipetype:techreborn:compressor>.addJsonRecipe("t2.tr.duratium_plate", {type: "techreborn:compressor",
    time: 600,
    outputs: [{id: "jsonreg:duratium_plate", count: 1}],
    power: 16,
    ingredients: [{item: "oritech:duratium_ingot"}]
});
<recipetype:techreborn:compressor>.addJsonRecipe("t2.tr.unrealium_plate", {type: "techreborn:compressor",
    time: 600,
    outputs: [{id: "jsonreg:unrealium_plate", count: 1}],
    power: 16,
    ingredients: [{item: "eternal_starlight:unrealium_ingot"}]
});

// T2 金红石 → 钛 科学处理线（氯化法）
// 1~1d 的临时处理配方（磨矿/工业磨粉共 4 条）**已删除**，
//   金红石现已接入 scripts/ore_process/ 的通用增产线
//   （T1 → T1.5 → T2a/T2b → T2.3，与其他矿物同级）。
//   入口两条矿石：jsonreg:voidstone_rutile_ore（星光）、jsonreg:end_rutile_ore（末地）。

// 2. 加碳氯化（改为了大化反）
<recipetype:techreborn:large_chemical_reactor>.addJsonRecipe("t2.tr.largechemreactor.chlorinate_rutile", {type: "techreborn:large_chemical_reactor",
    time: 400,
    power: 256,
    outputs: [
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:titanium_tetrachloride"}},
        {id: "techreborn:cell", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:rutile_dust", count: 1},
        {item: "techreborn:coal_dust", count: 1},
        {count: 2, components: {"techreborn:fluid": "jsonreg:chlorine"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// 3. Hunter 钠还原（化反, 1A MV）: TiCl4 + 4Na → Ti + 4NaCl
<recipetype:techreborn:hunter_process_reactor>.addJsonRecipe("t2.tr.hunter_reduction", {type: "techreborn:hunter_process_reactor",
    time: 400,
    outputs: [
        {id: "techreborn:titanium_dust", count: 1},
        {id: "jsonreg:salt_dust", count: 4},
        {id: "techreborn:cell", count: 5}
    ],
    power: 128,
    ingredients: [
        {count: 1, components: {"techreborn:fluid": "jsonreg:titanium_tetrachloride"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 4, components: {"techreborn:fluid": "techreborn:sodium"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// 3. Kroll 镁还原（化反, 1A MV）: TiCl4 + 2Mg → Ti + MgCl2
// 无需镁！
<recipetype:techreborn:kroll_reduction_vessel>.addJsonRecipe("t2.tr.kroll_reduction", {type: "techreborn:kroll_reduction_vessel",
    time: 200,
    outputs: [
        {id: "techreborn:titanium_ingot", count: 1},
        {id: "techreborn:cell", count: 4, components: {"techreborn:fluid": "jsonreg:chlorine"}}
    ],
    power: 128,
    ingredients: [
        {count: 1, components: {"techreborn:fluid": "jsonreg:titanium_tetrachloride"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {item: "techreborn:cell", count: 4}
    ]
});

// 钛粉 → 钛锭燃烧配方，时间砍一半还是
<recipetype:techreborn:blast_furnace>.removeByName("techreborn:blast_furnace/titanium_ingot");
<recipetype:techreborn:blast_furnace>.removeByName("techreborn:blast_furnace/titanium_ingot_from_small_dust");
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.tr.blast_furnace/titanium_ingot_fast", {type: "techreborn:blast_furnace",
    time: 200,
    heat: 1500,
    power: 128,
    outputs: [{id: "techreborn:titanium_ingot", count: 1}],
    ingredients: [{tag: "c:dusts/titanium"}]
});
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.tr.blast_furnace/titanium_ingot_from_small_dust_fast", {type: "techreborn:blast_furnace",
    time: 1800,
    heat: 1500,
    power: 128,
    outputs: [{id: "techreborn:titanium_ingot", count: 1}],
    ingredients: [{item: "techreborn:titanium_small_dust", count: 4}]
});

// 氟石处理
// 工艺链（两步，并让硫闭环）：
//   ① 氟石粉 + 硫酸 → 氢氟酸 + 石膏粉              CaF₂ + H₂SO₄ → 2HF + CaSO₄
//   ② 石膏粉 →(电高炉煅烧)→ 氧化钙渣 + 三氧化硫     CaSO₄ → CaO + SO₃
//      SO₃ 再走既有的 oil.other.so3_to_h2so4 回到硫酸，抵消 ① 的硫酸消耗。
// ① 氢氟酸 (TR 化反, 2 进 2 出)
<recipetype:techreborn:chemical_reactor>.addJsonRecipe("t2.tr.chemical_reactor/hf_from_fluorite", {type: "techreborn:chemical_reactor",
    time: 200,
    power: 128,
    outputs: [
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:hydrofluoric_acid"}},
        {id: "jsonreg:calcium_sulfate_dust", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:fluorite_dust", count: 1},
        {count: 1, components: {"techreborn:fluid": "oritech:still_sulfuric_acid"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// ② 石膏煅烧 (TR 电高炉)
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.tr.blast_furnace/gypsum_calcination", {type: "techreborn:blast_furnace",
    time: 400,
    heat: 1500,
    power: 128,
    outputs: [
        {id: "jsonreg:calcium_oxide_slag", count: 1},
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:sulfur_trioxide"}}
    ],
    ingredients: [
        {item: "jsonreg:calcium_sulfate_dust", count: 1},
        {count: 1, components: {"techreborn:fluid": "minecraft:empty"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// HF -> H2+F2
<recipetype:techreborn:industrial_electrolyzer>.addJsonRecipe("t2.tr.electrolyzer/fluorine_from_hf", {type: "techreborn:industrial_electrolyzer",
    time: 200,
    outputs: [
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "techreborn:hydrogen"}},
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:fluorine"}}
    ],
    power: 60,
    ingredients: [
        {count: 1, components: {"techreborn:fluid": "minecraft:empty"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 1, components: {"techreborn:fluid": "jsonreg:hydrofluoric_acid"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

//化工TNT
<recipetype:techreborn:large_chemical_reactor>.addJsonRecipe("t2.tr.lcr.tnt_synthesis", {type: "techreborn:large_chemical_reactor",
    time: 20,
    power: 128,
    outputs: [
        {id: "minecraft:tnt", count: 16},
        {id: "techreborn:cell", count: 6, components: {"techreborn:fluid": "minecraft:water"}},
        {id: "techreborn:cell", count: 2}
    ],
    ingredients: [
        {count: 2, components: {"techreborn:fluid": "jsonreg:toluene"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 6, components: {"techreborn:fluid": "jsonreg:nitric_acid"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

//镁铝合金板
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.tr.blast_furnace/magnalium_plate", {type: "techreborn:blast_furnace",
    time: 200,
    heat: 1500,
    power: 128,
    outputs: [
        {id: "techreborn:magnalium_plate", count: 1},
    ],
    ingredients: [
        {item: "techreborn:aluminum_plate", count: 2},
        {item: "techreborn:magnesium_dust", count: 1}
    ]
});

// =====================================================================
// 硅岩合金 / 高速钢-G —— T2.4 收尾的两档合金 + 对应 EBF 线圈
// =====================================================================
// ---------- 1. 合金粉（大化反） ----------
// 硅岩合金：7 钨 + 2 硅岩 + 1 镍 → 10 粉（质量 1:1，不额外放大）
<recipetype:techreborn:large_chemical_reactor>.addJsonRecipe("t2.tr.lcr.naquadah_alloy_dust", {type: "techreborn:large_chemical_reactor",
    time: 1000,
    power: 128,
    outputs: [
        {id: "jsonreg:naquadah_alloy_dust", count: 10}
    ],
    ingredients: [
        {item: "jsonreg:tungsten_dust", count: 7},
        {item: "jsonreg:enriched_naquadah_dust", count: 2},
        {item: "techreborn:nickel_dust", count: 1}
    ]
});
// 高速钢-G：2 铁 + 1 钨 + 1 铬 + 1 锰 → 5 粉（同样 1:1）
<recipetype:techreborn:large_chemical_reactor>.addJsonRecipe("t2.tr.lcr.hssg_dust", {type: "techreborn:large_chemical_reactor",
    time: 600,
    power: 128,
    outputs: [
        {id: "jsonreg:hssg_dust", count: 5}
    ],
    ingredients: [
        {item: "oritech:iron_dust", count: 2},
        {item: "jsonreg:tungsten_dust", count: 1},
        {item: "techreborn:chrome_dust", count: 1},
        {item: "techreborn:manganese_dust", count: 1}
    ]
});

// ---------- 2. 粉 → 热锭（电高炉） ----------
// 高速钢-G：heat 3000，钨钢线圈即可
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.tr.ebf.hot_hssg_ingot", {type: "techreborn:blast_furnace",
    outputs: [
        {id: "jsonreg:hot_hssg_ingot", count: 1}
    ],
    time: 800,
    heat: 3000,
    power: 128,
    ingredients: [
        {item: "jsonreg:hssg_dust", count: 1}
    ]
});
// 硅岩合金：heat 4500 裸烧（预留，见文件头注释）
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.tr.ebf.hot_naquadah_alloy_ingot", {type: "techreborn:blast_furnace",
    outputs: [
        {id: "jsonreg:hot_naquadah_alloy_ingot", count: 1}
    ],
    time: 1200,
    heat: 4500,
    power: 256,
    ingredients: [
        {item: "jsonreg:naquadah_alloy_dust", count: 1}
    ]
});
// 硅岩合金：灵魂注入催化剂把热量压到 3500（需要高速钢线圈），催化剂(cell)原样返还
<recipetype:techreborn:blast_furnace>.addJsonRecipe("t2.tr.ebf.hot_naquadah_alloy_ingot_catalyzed", {type: "techreborn:blast_furnace",
    outputs: [
        {id: "jsonreg:hot_naquadah_alloy_ingot", count: 2},
        {id: "techreborn:cell", count: 1}
    ],
    time: 1200,
    heat: 3500,
    power: 256,
    ingredients: [
        {item: "jsonreg:naquadah_alloy_dust", count: 2},
        {count: 1, components: {"techreborn:fluid": "jsonreg:soul_injection_catalyst"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});

// ---------- 3. 热锭 → 锭（真空冷冻机） ----------
<recipetype:techreborn:vacuum_freezer>.addJsonRecipe("t2.tr.freeze.hssg_ingot", {type: "techreborn:vacuum_freezer",
    time: 400,
    power: 64,
    outputs: [
        {id: "jsonreg:hssg_ingot", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:hot_hssg_ingot", count: 1}
    ]
});
<recipetype:techreborn:vacuum_freezer>.addJsonRecipe("t2.tr.freeze.naquadah_alloy_ingot", {type: "techreborn:vacuum_freezer",
    time: 400,
    power: 64,
    outputs: [
        {id: "jsonreg:naquadah_alloy_ingot", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:hot_naquadah_alloy_ingot", count: 1}
    ]
});

// ---------- 4. 锭 → 板（压缩机） ----------
<recipetype:techreborn:compressor>.addJsonRecipe("t2.tr.compress.hssg_plate", {type: "techreborn:compressor",
    outputs: [
        {id: "jsonreg:hssg_plate", count: 1}
    ],
    time: 300,
    power: 16,
    ingredients: [
        {item: "jsonreg:hssg_ingot", count: 1}
    ]
});
<recipetype:techreborn:compressor>.addJsonRecipe("t2.tr.compress.naquadah_alloy_plate", {type: "techreborn:compressor",
    outputs: [
        {id: "jsonreg:naquadah_alloy_plate", count: 1}
    ],
    time: 300,
    power: 16,
    ingredients: [
        {item: "jsonreg:naquadah_alloy_ingot", count: 1}
    ]
});

// ---------- 5. 锭 → 杆（车床） ----------
// 注：lathe.zs 里有 <recipetype:techreborn:lathe>.removeAll()，
//     但脚本按文件名字母序加载，lathe.zs 先于 t2.zs，所以这里追加安全。
<recipetype:techreborn:lathe>.addJsonRecipe("t2.tr.lathe.hssg_rod", {type: "techreborn:lathe",
    time: 40,
    power: 8,
    outputs: [
        {id: "jsonreg:hssg_rod", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:hssg_ingot", count: 1}
    ]
});
<recipetype:techreborn:lathe>.addJsonRecipe("t2.tr.lathe.naquadah_alloy_rod", {type: "techreborn:lathe",
    time: 40,
    power: 8,
    outputs: [
        {id: "jsonreg:naquadah_alloy_rod", count: 1}
    ],
    ingredients: [
        {item: "jsonreg:naquadah_alloy_ingot", count: 1}
    ]
});

// ---------- 6. EBF 线圈（精密装配） ----------
// 沿用既有两档（昶铂线圈 2500 / 钨钢线圈 3000）的形制：4 锡线缆 + 板 + 杆
// 高速钢线圈 → 3500K
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.pa.hssg_coil", {type: "techreborn:precise_assembler",
    outputs: [
        {id: "techreborn:coil_hssg", count: 1}
    ],
    time: 600, power: 256,
    ingredients: [
        {count: 4, item: "techreborn:tin_cable"},
        {count: 2, item: "jsonreg:hssg_plate"},
        {count: 2, item: "jsonreg:hssg_rod"}
    ]
});
// 硅岩线圈 → 5000K
<recipetype:techreborn:precise_assembler>.addJsonRecipe("t2.tr.pa.naquadah_coil", {type: "techreborn:precise_assembler",
    outputs: [
        {id: "techreborn:coil_naquadah", count: 1}
    ],
    time: 800, power: 256,
    ingredients: [
        {count: 4, item: "techreborn:tin_cable"},
        {count: 4, item: "jsonreg:naquadah_alloy_plate"},
        {count: 2, item: "jsonreg:naquadah_alloy_rod"}
    ]
});

// =====================================================================
// 榧木 → 绯夜脂（raw_amaramber）产线
// =====================================================================

<recipetype:techreborn:blast_furnace>.addJsonRecipe("amaramber.1.pyrolysis", {type: "techreborn:blast_furnace",
    time: 600,
    heat: 1500,
    power: 64,
    outputs: [
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:torreya_tar"}},
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:carbon_dioxide"}}
    ],
    ingredients: [
        {item: "eternal_starlight:torreya_log", count: 1},
        {count: 2, components: {"techreborn:fluid": "minecraft:empty"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:chemical_reactor>.addJsonRecipe("amaramber.2.extract", {type: "techreborn:chemical_reactor",
    time: 200,
    power: 64,
    outputs: [
        {id: "techreborn:cell", count: 2, components: {"techreborn:fluid": "jsonreg:torreya_resin"}},
        {id: "techreborn:cell", count: 2, components: {"techreborn:fluid": "jsonreg:recovered_ethanol"}}
    ],
    ingredients: [
        {count: 2, components: {"techreborn:fluid": "jsonreg:torreya_tar"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 2, components: {"techreborn:fluid": "jsonreg:ethanol"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:chemical_reactor>.addJsonRecipe("amaramber.2b.recover_ethanol", {type: "techreborn:chemical_reactor",
    time: 200,
    power: 30,
    outputs: [
        {id: "techreborn:cell", count: 2, components: {"techreborn:fluid": "jsonreg:ethanol"}},
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:wisp_water"}}
    ],
    ingredients: [
        {count: 2, components: {"techreborn:fluid": "jsonreg:recovered_ethanol"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 1, components: {"techreborn:fluid": "minecraft:water"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:distillation_tower>.addJsonRecipe("amaramber.3.crack_resin", {type: "techreborn:distillation_tower",
    time: 200,
    power: 64,
    outputs: [
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:amaramber_precursor"}},
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:coke_gas"}},
        {id: "techreborn:cell", count: 2}
    ],
    ingredients: [
        {count: 2, components: {"techreborn:fluid": "jsonreg:torreya_resin"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 2, components: {"techreborn:fluid": "minecraft:empty"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:chemical_reactor>.addJsonRecipe("amaramber.4.activate", {type: "techreborn:chemical_reactor",
    time: 200,
    power: 128,
    outputs: [
        {id: "eternal_starlight:raw_amaramber", count: 1},
        {id: "techreborn:cell", count: 1}
    ],
    ingredients: [
        {count: 1, components: {"techreborn:fluid": "jsonreg:amaramber_precursor"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {item: "minecraft:blaze_powder", count: 2}
    ]
});
// 榧木焦油的出口（避免死产物）
<recipetype:techreborn:semi_fluid_generator>.addJsonRecipe("oil.burn.trsemi_fluid/torreya_tar", {type: "techreborn:semi_fluid_generator", power: 42, fluid: "jsonreg:torreya_tar"});
<recipetype:oritech:fuel_generator>.addJsonRecipe("oil.burn.orfuelgen/torreya_tar", {type: "oritech:fuel_generator", results: [], time: 8, fluidInput: {fluid: "jsonreg:torreya_tar", amount: 8100}, ingredients: []});


// 二氧化碳（jsonreg:carbon_dioxide）的固有配方
<recipetype:techreborn:chemical_reactor>.addJsonRecipe("amaramber.co2.combustion", {type: "techreborn:chemical_reactor",
    time: 40,
    power: 30,
    outputs: [
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:carbon_dioxide"}}
    ],
    ingredients: [
        {item: "techreborn:coal_dust", count: 1},
        {count: 1, components: {"techreborn:fluid": "techreborn:compressed_air"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:industrial_electrolyzer>.addJsonRecipe("amaramber.co2.electrolysis", {type: "techreborn:industrial_electrolyzer",
    time: 100,
    power: 128,
    outputs: [
        {id: "techreborn:cell", count: 2, components: {"techreborn:fluid": "jsonreg:carbon_monoxide"}},
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "jsonreg:liquid_oxygen"}}
    ],
    ingredients: [
        {count: 2, components: {"techreborn:fluid": "jsonreg:carbon_dioxide"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 1, components: {"techreborn:fluid": "minecraft:empty"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});
<recipetype:techreborn:large_chemical_reactor>.addJsonRecipe("amaramber.co2.sabatier", {type: "techreborn:large_chemical_reactor",
    time: 100,
    power: 256,
    outputs: [
        {id: "techreborn:cell", count: 1, components: {"techreborn:fluid": "techreborn:methane"}},
        {id: "techreborn:cell", count: 2, components: {"techreborn:fluid": "minecraft:water"}},
        {id: "techreborn:cell", count: 2}
    ],
    ingredients: [
        {count: 1, components: {"techreborn:fluid": "jsonreg:carbon_dioxide"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"},
        {count: 4, components: {"techreborn:fluid": "techreborn:hydrogen"}, base: {item: "techreborn:cell"}, "fabric:type": "fabric:components"}
    ]
});


