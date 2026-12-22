local v1 = {}

local function pose(a3, a4)
    --[[
      name: pose
      line: 9
    ]]
    local values = table.clone(a3)

    for valueKey, v7 in a4 do
        values[valueKey] = v7
    end

    return values
end

local guard = {Root = {0, 0, 0, 0, -0.45, 0}, Waist = {-8, -25, 0}, Neck = {6, 25, 0}, RightShoulder = {54, 0, 50}, RightElbow = {100, 0, 0}, RightWrist = {-32, 0, 0}, LeftShoulder = {75, 0, -20}, LeftElbow = {40, 0, 0}, RightHip = {-20, 0, 8}, RightKnee = {-30, 0, 0}, RightAnkle = {15, 0, 0}, LeftHip = {25, 0, -5}, LeftKnee = {-35, 0, 0}, LeftAnkle = {10, 0, 0}}
v1.GUARD = guard
local v9 = {Root = {0, 2, 0, 0, -0.52, 0}, Waist = {-10, -28, 1}, RightWrist = {-38, 0, 0}, LeftShoulder = {72, 0, -22}}
local values = table.clone(guard)

for valueName, v12 in v9 do
    values[valueName] = v12
end

v1.guard = {loop = true, keys = {{0, guard}, {1.5, values}, {3, guard}}}
local v13 = {Root = {4, 10, 0, 0.05, -0.55, 0.12}, Waist = {6, -48, -4}, Neck = {10, 42, 3}, RightShoulder = {128, 0, 78, 0.1, 0.4, 0.3}, RightElbow = {105, 0, 0}, RightWrist = {-50, 0, 0}, LeftShoulder = {45, 0, -45}, LeftElbow = {60, 0, 0}, RightHip = {-26, 0, 8}, RightKnee = {-42, 0, 0}, LeftHip = {32, 0, -6}, LeftKnee = {-30, 0, 0}}
local coil = table.clone(guard)

for valueKey, v16 in v13 do
    coil[valueKey] = v16
end

local v17 = {Waist = {8, -52, -4}, RightWrist = {-55, 0, 0}, Neck = {12, 44, 3}}
local values2 = table.clone(coil)

for valueName, v20 in v17 do
    values2[valueName] = v20
end

local v21 = {Root = {-2, -18, 0, -0.05, -0.62, -0.3}, Waist = {-8, 32, 4}, Neck = {16, -22, 0}, RightShoulder = {42, 0, -8, 0, 0, -0.25}, RightElbow = {14, 0, 0}, RightWrist = {-72, 0, 0}, LeftShoulder = {-35, 0, -42}, LeftElbow = {55, 0, 0}, RightHip = {-48, 0, 10}, RightKnee = {-12, 0, 0}, RightAnkle = {42, 0, 0}, LeftHip = {48, 0, -6}, LeftKnee = {-62, 0, 0}, LeftAnkle = {14, 0, 0}}
local strike = table.clone(guard)

for valueKey, v24 in v21 do
    strike[valueKey] = v24
end

local v25 = {Waist = {-10, 36, 5}, RightShoulder = {36, 0, -10, 0, 0, -0.28}, RightWrist = {-76, 0, 0}}
local values3 = table.clone(strike)

for valueName, v28 in v25 do
    values3[valueName] = v28
end

local v29 = {Waist = {-9, 35, 5}, Neck = {14, -20, 0}}
local values4 = table.clone(values3)

for valueName, v32 in v29 do
    values4[valueName] = v32
end

v1.slash = {lead = "strike", keys = {{0, guard}, {0.24, coil}, {0.35, values2, "snap"}, {0.47, strike, "hit"}, {0.51, values3}, {0.68, values4}, {1.08, guard}}}
local v33 = {Root = {2, 18, 0, 0.1, -0.6, 0.08}, Waist = {-4, -58, -6}, Neck = {0, 50, 4}, RightShoulder = {95, 0, 95, 0.05, 0.25, 0.15}, RightElbow = {95, 0, 0}, RightWrist = {0, 90, 0}, LeftShoulder = {80, 0, -5}, LeftElbow = {45, 0, 0}, RightHip = {-24, 0, 6}, RightKnee = {-44, 0, 0}}
local scoil = table.clone(guard)

for valueKey, v36 in v33 do
    scoil[valueKey] = v36
end

local v37 = {Waist = {-4, -62, -6}, Neck = {0, 54, 4}}
local values5 = table.clone(scoil)

for valueName, v40 in v37 do
    values5[valueName] = v40
end

local v41 = {Root = {-4, -24, 0, -0.1, -0.7, -0.35}, Waist = {-12, 46, 2}, Neck = {6, -36, 0}, RightShoulder = {88, 0, -48, -0.1, 0, -0.3}, RightElbow = {6, 0, 0}, RightWrist = {-40, 90, 0}, LeftShoulder = {-20, 0, -70}, LeftElbow = {30, 0, 0}, RightHip = {-40, 0, 14}, RightKnee = {-10, 0, 0}, RightAnkle = {38, 0, 0}, LeftHip = {44, 0, -10}, LeftKnee = {-58, 0, 0}}
local sweep = table.clone(guard)

for valueKey, v44 in v41 do
    sweep[valueKey] = v44
end

local v45 = {Waist = {-13, 52, 2}, RightShoulder = {86, 0, -56, -0.12, 0, -0.32}}
local values6 = table.clone(sweep)

for valueName, v48 in v45 do
    values6[valueName] = v48
end

local sweep2 = {lead = "whip", keys = nil}
local keys = {}
local v51 = {0, guard}
local v52 = {0.22, scoil}
local v53 = {0.33, values5, "snap"}
local v54 = {0.45, sweep, "hit"}
local v55 = {0.48, values6}
local v56 = {}
local v57 = {Neck = {8, -32, 0}}
local values7 = table.clone(values6)

for valueName, v60 in v57 do
    values7[valueName] = v60
end

v56[1], v56[2] = 0.66, values7
keys[1], keys[2], keys[3], keys[4], keys[5], keys[6], keys[7] = v51, v52, v53, v54, v55, v56, {1.05, guard}
sweep2.keys = keys
v1.sweep = sweep2
v1.P = {SCOIL = scoil, SWEEP = sweep, COIL = coil, STRIKE = strike}
v1.HIT = {slash = 0.47, sweep = 0.535}
v1.TRAIL = {slash = {0.35, 0.5}, sweep = {0.41, 0.57}}
local v61 = {Root = {12, 0, 0, 0, -0.3, 0.2}, Waist = {26, -10, 0}, Neck = {32, 10, 0}, RightShoulder = {55, 0, 100}, RightElbow = {30, 0, 0}, RightWrist = {-20, 0, 0}, LeftShoulder = {45, 0, -100}, LeftElbow = {20, 0, 0}, RightHip = {10, 0, 10}, RightKnee = {-45, 0, 0}, LeftHip = {20, 0, -10}, LeftKnee = {-50, 0, 0}}
local values8 = table.clone(guard)

for valueKey, v64 in v61 do
    values8[valueKey] = v64
end

local function tremble(values, a67: number)
    --[[
      name: tremble
      line: 175
    ]]
    local waist = values.Waist
    local neck = values.Neck
    local v70 = {Waist = {waist[1], waist[2], waist[3] + (a67 * 3)}, Neck = {neck[1] + (a67 * 2), neck[2], neck[3] - (a67 * 4)}}
    local values2 = table.clone(values)

    for valueName, v73 in v70 do
        values2[valueName] = v73
    end

    return values2
end

local v74 = {Root = {-4, 0, 0, 0, -0.62, 0}, Waist = {-22, -10, 0}, Neck = {-28, 10, 0}, RightShoulder = {28, 0, 30}, RightElbow = {40, 0, 0}, RightWrist = {10, 0, 0}, LeftShoulder = {12, 0, -15}, LeftElbow = {20, 0, 0}}
local values9 = table.clone(guard)

for valueName, v77 in v74 do
    values9[valueName] = v77
end

local struck = {lead = "whip", keys = nil}
local keys2 = {}
local v80 = {0, guard}
local v81 = {0.06, values8, "hit"}
local v82 = {0.12, (tremble(values8, 1))}
local v83 = {0.18, (tremble(values8, -1))}
local v84 = {0.24, (tremble(values8, 0.7))}
local v85 = {0.3, (tremble(values8, -0.5))}
local v86 = {0.5, values9}
local v87 = {}
local v88 = {Neck = {-24, 30, 0}}
local values10 = table.clone(values9)

for valueName, v91 in v88 do
    values10[valueName] = v91
end

v87[1], v87[2] = 0.62, values10
local v92 = {}
local v93 = {Neck = {-22, -12, 0}}
local values11 = table.clone(values9)

for valueName, v96 in v93 do
    values11[valueName] = v96
end

v92[1], v92[2] = 0.72, values11
local v97 = {}
local v98 = {Neck = {-18, 18, 0}}
local values12 = table.clone(values9)

for valueName, v101 in v98 do
    values12[valueName] = v101
end

v97[1], v97[2] = 0.82, values12
keys2[1], keys2[2], keys2[3], keys2[4], keys2[5], keys2[6], keys2[7], keys2[8], keys2[9], keys2[10], keys2[11] = v80, v81, v82, v83, v84, v85, v86, v87, v92, v97, {1.15, guard}
struck.keys = keys2
v1.struck = struck
local v102 = {Root = {0, 0, 0, 0, -0.72, 0}, Waist = {-16, -15, 0}, Neck = {-12, 15, 0}, RightShoulder = {40, 0, 40}, RightElbow = {95, 0, 0}}
local values13 = table.clone(guard)

for valueName, v105 in v102 do
    values13[valueName] = v105
end

local v106 = {Root = {0, 0, 0, 0, -0.3, 0}, Waist = {16, -10, 4}, Neck = {34, 10, 0}, RightShoulder = {172, 0, 12, 0, 0.5, 0}, RightElbow = {6, 0, 0}, RightWrist = {-90, 0, 0}, LeftShoulder = {20, 0, -65}, LeftElbow = {35, 0, 0}, RightHip = {-15, 0, 14}, LeftHip = {20, 0, -12}}
local values14 = table.clone(guard)

for valueKey, v109 in v106 do
    values14[valueKey] = v109
end

local raise = {hold = true, lead = "body", keys = nil}
local keys3 = {}
local v112 = {0, guard}
local v113 = {0.26, values13}
local v114 = {}
local v115 = {RightShoulder = {120, 0, 25, 0, 0.3, 0}, RightElbow = {50, 0, 0}}
local values15 = table.clone(values14)

for valueName, v118 in v115 do
    values15[valueName] = v118
end

v114[1], v114[2] = 0.4, values15
keys3[1], keys3[2], keys3[3], keys3[4], keys3[5], keys3[6], keys3[7] = v112, v113, v114, {0.6, values14}, {0.75, (tremble(values14, 1))}, {0.85, (tremble(values14, -0.6))}, {1, values14}
raise.keys = keys3
v1.raise = raise

return v1