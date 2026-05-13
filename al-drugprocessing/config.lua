Config = Config or {}
Config.Debug = false

Config.Locations = {
    ['lean'] = {
        job = 'lean',
        process = {
            model = {
                [1] = {
                    obj = `bkr_prop_coke_table01a`, 
                    coords = vector4(3868.7993, 4191.9897, 7.5262, 56.5832),
                }
            },
            targets = {
                [1] = {
                    identifier = 'char1:2cdc15ceea4239a586e9976b655075052907bbfe',
                    progress = {label = 'Processing...', duration = 5000},
                    coords = vector4(3868.7993, 4191.9897, 7.5262, 56.5832),
                    neededItems = {
                        ['codeine_lean'] = 3,
                        ['styrofoam_cup'] = 3,
                        ['soda_lean'] = 3,
                        ['drug_scale'] = 1,
                    },
                    returnItems = {
                        ['lean_cup'] = 8
                    },
                },
            },
        },
        farm = {
            model = {
                [1] = {
                    obj = `prop_barrel_02a`, 
                    coords = vector4(3850.0913, 4262.1289, 5.5721, 65.1844),
                },
                [2] = {
                    obj = `bkr_prop_coke_table01a`,
                    coords = vector4(3848.42, 4258.34, 5.47, 280),
                }
            },
            targets = {
                [1] = {
                    progress = {label = 'Farming...', duration = 5000},
                    coords = vector3(3850.0913, 4262.1289, 5.5721),
                    neededItems = {},
                    returnItems = {
                        ['codeine_lean'] = 1
                    },
                },
                [2] = {
                    progress = {label = 'Farming...', duration = 5000},
                    coords = vector3(3848.42, 4258.34, 5.47),
                    neededItems = {},
                    returnItems = {
                        ['styrofoam_cup'] = 1
                    },
                },
            },
        },
    },
    -- ['coke'] = {
    --     job = 'coke',
    --     process = {
    --         model = {
    --             [1] = {
    --                 obj = `bkr_prop_coke_table01a`, 
    --                 coords = vector4(1385.27, 2163.68, 97.85, 180),
    --             },
    --         },
    --         targets = {
    --             [1] = {
    --                 identifier = 'char1:36809276170d72db70eead9d41b27542206651f3',
    --                 progress = {label = 'Processing...', duration = 5000},
    --                 coords = vector3(1385.27, 2163.68, 97.85),
    --                 neededItems = {
    --                     ['baggy'] = 3,
    --                     ['coca_leaf'] = 3,
    --                     ['drug_scale'] = 1,
    --                 },
    --                 returnItems = {
    --                     ['cokebag'] = 4
    --                 },
    --             },
    --         },
    --     },
    --     farm = {
    --         model = {
    --             [1] = {
    --                 obj = `bkr_prop_coke_table01a`, 
    --                 coords = vector4(1541.94, 2178.47, 78.81, 92),
    --             },
    --         },
    --         targets = {
    --             [1] = {
    --                 progress = {label = 'Farming...', duration = 5000},
    --                 coords = vector3(1541.94, 2178.47, 78.81),
    --                 neededItems = {},
    --                 returnItems = {
    --                     ['baggy'] = 1
    --                 },
    --             },
    --         },
    --     },
    --     harvest = {
    --         targets = {
    --             [1] = {
    --                 progress = {label = 'Picking...', duration = 5000},
    --                 neededItems = {},
    --                 returnItems = {
    --                     ['coca_leaf'] = 1
    --                 },
    --             },
    --         },
    --     }
    -- },

    ['lottery'] = {
        job = 'lottery',
        process = {
            model = {
                [1] = {
                    obj = `bkr_prop_fakeid_papercutter`, 
                    coords = vector4(150.05, -2203.26, 4.69, 270),
                },
            },
            targets = {
                [1] = {
                    identifier = 'char1:c9f47bc63e5f4898da38760b2428fb50d629cfca',
                    progress = {label = 'Cutting...', duration = 5000, icon = "fas fa-computer"},
                    coords = vector3(150.05, -2203.26, 4.50),
                    neededItems = {
                        ['large_lottery_ticket'] = 2,
                    },
                    returnItems = {
                        ['lottery_ticket'] = 2
                    },
                },
            },
        },
        farm = {
            model = {
                [1] = {
                    obj = `v_res_printer`, 
                    coords = vector4(1168.13, -3199.08, -38.1, 184),
                },
            },
            targets = {
                [1] = {
                    progress = {label = 'Designing...', duration = 5000, icon = "fas fa-computer"},
                    coords = vector4(1169.55, -3196.99, -39.18, 269),
                    neededItems = {},
                    returnItems = {
                        ['ticket_design'] = 1
                    },
                },
                [2] = {
                    progress = {label = 'Printing...', duration = 5000, icon = "fas fa-computer"},
                    coords = vector3(1168.13, -3199.08, -39.21),
                    neededItems = {
                        ['ticket_design'] = 1,
                        ['ticket_paper'] = 1,
                        ['money'] = 100,
                    },
                    returnItems = {
                        ['unlam_lottery_ticket'] = 1
                    },
                },
                [3] = {
                    progress = {label = 'Laminating...', duration = 5000, icon = "fas fa-computer"},
                    coords = vector3(1164.68, -3197.16, -39.21),
                    neededItems = {
                        ['unlam_lottery_ticket'] = 1,
                    },
                    returnItems = {
                        ['large_lottery_ticket'] = 1
                    },
                },
            },
        }
    },
    ['radio'] = {
        job = 'radio',
        process = {
            model = {
                [1] = {
                    obj = `v_serv_radio`, 
                    coords = vector4(-1637.49, 158.87, 56.76, 230),
                },
                [2] = {
                    obj = `v_serv_radio`, 
                    coords = vector4(-1637.30, 158.71, 56.77, 230),
                },
                [3] = {
                    obj = `v_serv_radio`, 
                    coords = vector4(-1637.10, 158.81, 56.77, 317),
                },
                [4] = {
                    obj = `prop_cs_hand_radio`, 
                    coords = vector4(-1637.24, 158.87, 56.77, 266),
                },
            },
            targets = {
                [1] = {
                    identifier = 'char1:f3692d6d17c96d54f89c917be3e33e504b6c34ea',
                    progress = {label = 'Crafting...', duration = 5000, icon = "fas fa-computer"},
                    coords = vector4(-1637.24, 158.87, 55.77, 266),
                    neededItems = {
                        ['electronics'] = 2,
                        ['plastic'] = 15,
                        ['antenna'] = 1,
                    },
                    returnItems = {
                        ['radio'] = 1
                    },
                },
            },
        },
        farm = {
            model = {
                [1] = {
                    obj = `ex_office_swag_electronic2`, 
                    coords = vector4(-1638.02, 162.98, 56.77, 110),
                },
            },
            targets = {
                [1] = {
                    identifier = 'char1:f3692d6d17c96d54f89c917be3e33e504b6c34ea',
                    progress = {label = 'Collecting...', duration = 5000, icon = "fas fa-computer"},
                    coords = vector4(-1638.02, 162.98, 55.77, 110),
                    neededItems = {},
                    returnItems = {
                        ['antenna'] = 1
                    },
                },
            },
        }
    },

    ['crack'] = {
        job = 'crack',
        process = {
            model = {
                [1] = {
                    obj = `prop_container_03_ld`,
                    coords = vector4(503.07, -3147.23, 6.07, 88.00)
                },
                [2] = {
                    obj = `prop_container_03mb`,
                    coords = vector4(503.20, -3144.45, 6.07, 88.00)
                },
                [3] = {
                    obj = `prop_container_03mb`,
                    coords = vector4(503.21, -3145.68, 8.89, 92.00)
                },
                [4] = {
                    obj = `prop_container_door_mb_l`,
                    coords = vector4(506.43, -3148.62, 6.15, 74.00)
                },
                [5] = {
                    obj = `bkr_prop_fertiliser_pallet_02a`,
                    coords = vector4(501.41, -3147.05, 6.27, 86.0)
                },
                [6] = {
                    obj = `bkr_prop_fertiliser_pallet_02a`,
                    coords = vector4(501.41, -3147.05, 7.32, 86.00)
                },
            },
            targets = {
                [1] = {
                    identifier = 'char1:adf4e8c2ade7e6f527a240424966d88b426d328f',
                    progress = {label = 'Processing...', duration = 5000},
                    coords = vector3(1982.543945, -2610.001709, 3.550171),
                    neededItems = {
                        ['crack_rock'] = 2,
                        ['baggy'] = 2,
                        ['drug_scale'] = 1,
                    },
                    returnItems = {
                        ['crackbag'] = 2
                    },
                },
            },
        },
        farm = {
            targets = {
                [1] = {
                    progress = {label = 'Farming...', duration = 5000},
                    coords = vector3(502.536255, -3147.177979, 6.26306),
                    neededItems = {},
                    returnItems = {
                        ['coke_brick'] = 1
                    },
                },
                [2] = {
                    progress = {label = 'Farming...', duration = 5000},
                    coords = vector3(1977.552710, -2611.273545, 3.550171),
                    neededItems = {
                        ['baking_soda'] = 1,
                        ['coke_brick'] = 1
                    },
                    returnItems = {
                        ['crack_rock'] = 2
                    },
                },
            },
        },
    },

}

Config.Enter = {
    ['lottery'] = {
        coords = vector4(105.30, -1569.62, 29.73, 140),
        teleport = vector4(1173.54, -3196.63, -39.01, 248.52),
        shell = nil,
    },
}

Config.Zones = {
    ['lean'] = {
        vector2(3887.38, 4282.54),
        vector2(3794.61, 4263.63),
        vector2(3863.52, 4160.20),
        vector2(3919.22, 4195.83)
    },
    -- ['coke'] = {
    --     vector2(1311.66, 2070.10),
    --     vector2(1309.69, 2253.68),
    --     vector2(1598.99, 2269.85),
    --     vector2(1611.41, 2037.63)
    -- },
    ['radio'] = {
        vector2(-1644.63, 169.38),
        vector2(-1634.54, 174.01),
        vector2(-1628.85, 161.97),
        vector2(-1638.98, 157.25)
    },
    ['lottery'] = {
        vector2(1155.29, -3199.97),
        vector2(1173.96, -3199.98),
        vector2(1174.13, -3193.22),
        vector2(1166.06, -3193.79),
        vector2(1165.87, -3190.12),
        vector2(1156.66, -3189.96)
    },
    ['crack'] = {
        vector2(1981.4847412109, -2617.28125),
        vector2(1964.4387207031, -2607.876953125),
        vector2(1970.5875244141, -2599.5607910156),
        vector2(1996.3217773438, -2615.8291015625),
        vector2(1997.6135253906, -2629.5622558594)
    },
}

Config.Harvest = {
    -- ['crack'] = {
    --     vector3(2383.97, 2450.60, 62.20),
    -- },
}

Config.plantData = { 
    -- ['crack'] = { model = mw_coke_plant, harvest = { dict = 'amb@world_human_gardener_plant@male@idle_a', anim = 'idle_a' } },
}

Config.Metadata = {
    ['radio'] = {
        serial = 'PLUG'
    },
}