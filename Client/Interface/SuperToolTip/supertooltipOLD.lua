local CU_MONEY			= 1	-- Ç®
local CU_GOODBAD		= 2	-- ÉÆ¶ñÖµ
local CU_MORALPOINT	= 3	-- Ê¦µÂµã
local CU_TICKET			= 4 -- ¹ÙÆ±Ç®
local CU_YUANBAO		= 5	-- Ôª±¦
local CU_ZENGDIAN		= 6 -- Ôùµã
local CU_MENPAI_POINT	= 7 -- Ê¦ÃÅ¹±Ï×¶È
local CU_MONEYJZ		= 8 -- ½»×Ó
local CU_BIND_YUANBAO	= 9 -- °ó¶¨Ôª±¦
local VoHon = {}
local VoHon_Exp = {}
	VoHon_Exp[1] = {1500}
	VoHon_Exp[2] = {1510}
	VoHon_Exp[3] = {1540}
	VoHon_Exp[4] = {1580}
	VoHon_Exp[5] = {1640}
	VoHon_Exp[6] = {1710}
	VoHon_Exp[7] = {1800}
	VoHon_Exp[8] = {1890}
	VoHon_Exp[9] = {2000}
	VoHon_Exp[10] = {2120}
	VoHon_Exp[11] = {2250}
	VoHon_Exp[12] = {2390}
	VoHon_Exp[13] = {2540}
	VoHon_Exp[14] = {2700}
	VoHon_Exp[15] = {2870}
	VoHon_Exp[16] = {3060}
	VoHon_Exp[17] = {3250}
	VoHon_Exp[18] = {3450}
	VoHon_Exp[19] = {3660}
	VoHon_Exp[20] = {3880}
	VoHon_Exp[21] = {4120}
	VoHon_Exp[22] = {4360}
	VoHon_Exp[23] = {4610}
	VoHon_Exp[24] = {4870}
	VoHon_Exp[25] = {5130}
	VoHon_Exp[26] = {5410}
	VoHon_Exp[27] = {5700}
	VoHon_Exp[28] = {5990}
	VoHon_Exp[29] = {6300}
	VoHon_Exp[30] = {6610}
	VoHon_Exp[31] = {6930}
	VoHon_Exp[32] = {7260}
	VoHon_Exp[33] = {7600}
	VoHon_Exp[34] = {7950}
	VoHon_Exp[35] = {8310}
	VoHon_Exp[36] = {8670}
	VoHon_Exp[37] = {9040}
	VoHon_Exp[38] = {9430}
	VoHon_Exp[39] = {9820}
	VoHon_Exp[40] = {10210}
	VoHon_Exp[41] = {10620}
	VoHon_Exp[42] = {11040}
	VoHon_Exp[43] = {11460}
	VoHon_Exp[44] = {11890}
	VoHon_Exp[45] = {12330}
	VoHon_Exp[46] = {12780}
	VoHon_Exp[47] = {13230}
	VoHon_Exp[48] = {13690}
	VoHon_Exp[49] = {14170}
	VoHon_Exp[50] = {14640}
	VoHon_Exp[51] = {15130}
	VoHon_Exp[52] = {15630}
	VoHon_Exp[53] = {16130}
	VoHon_Exp[54] = {16640}
	VoHon_Exp[55] = {17160}
	VoHon_Exp[56] = {17680}
	VoHon_Exp[57] = {18220}
	VoHon_Exp[58] = {18760}
	VoHon_Exp[59] = {19310}
	VoHon_Exp[60] = {19860}
	VoHon_Exp[61] = {20430}
	VoHon_Exp[62] = {21000}
	VoHon_Exp[63] = {21580}
	VoHon_Exp[64] = {22170}
	VoHon_Exp[65] = {22760}
	VoHon_Exp[66] = {23360}
	VoHon_Exp[67] = {23970}
	VoHon_Exp[68] = {24590}
	VoHon_Exp[69] = {25210}
	VoHon_Exp[70] = {25840}
	VoHon_Exp[71] = {26480}
	VoHon_Exp[72] = {27130}
	VoHon_Exp[73] = {27780}
	VoHon_Exp[74] = {28440}
	VoHon_Exp[75] = {29110}
	VoHon_Exp[76] = {29790}
	VoHon_Exp[77] = {30470}
	VoHon_Exp[78] = {31160}
	VoHon_Exp[79] = {31860}
	VoHon_Exp[80] = {32560}
	VoHon_Exp[81] = {33270}
	VoHon_Exp[82] = {33990}
	VoHon_Exp[83] = {34720}
	VoHon_Exp[84] = {35450}
	VoHon_Exp[85] = {36190}
	VoHon_Exp[86] = {36940}
	VoHon_Exp[87] = {37690}
	VoHon_Exp[88] = {38450}
	VoHon_Exp[89] = {39220}
	VoHon_Exp[90] = {40000}
	VoHon_Exp[91] = {40780}
	VoHon_Exp[92] = {41570}
	VoHon_Exp[93] = {42360}
	VoHon_Exp[94] = {43170}
	VoHon_Exp[95] = {43980}
	VoHon_Exp[96] = {44790}
	VoHon_Exp[97] = {45620}
	VoHon_Exp[98] = {46450}
	VoHon_Exp[99] = {47280}
	VoHon_Exp[100] = {48130}
	VoHon_Exp[101] = {48980}
	VoHon_Exp[102] = {49840}
	VoHon_Exp[103] = {50700}
	VoHon_Exp[104] = {51580}
	VoHon_Exp[105] = {52450}
	VoHon_Exp[106] = {53340}
	VoHon_Exp[107] = {54230}
	VoHon_Exp[108] = {55130}
	VoHon_Exp[109] = {56040}
	VoHon_Exp[110] = {56950}
	VoHon_Exp[111] = {57870}
	VoHon_Exp[112] = {58790}
	VoHon_Exp[113] = {59730}
	VoHon_Exp[114] = {60660}
	VoHon_Exp[115] = {61610}
	VoHon_Exp[116] = {62560}
	VoHon_Exp[117] = {63520}
	VoHon_Exp[118] = {64490}
	VoHon_Exp[119] = {65460}
	VoHon_Exp[120] = {66440}

local VoHon_Base = {"S½ c¤p", "Xu¤t s¡c", "Ki®t xu¤t", "Trác vi®t", "Toàn mÛ"}

local VoHon_Property = {}
	VoHon_Property[1] = {3, 2, 2, 2, 2, 3, 2, 2, 2, 2, 3, 2, 3, 3, 3, 5, 2, 3, 3, 3, 5, 2, 3, 3, 3}
	VoHon_Property[2] = {3, 2, 3, 2, 2, 5, 2, 5, 2, 2, 5, 2, 5, 3, 3, 6, 2, 6, 3, 3, 6, 2, 6, 3, 3}
	VoHon_Property[3] = {5, 2, 3, 3, 3, 6, 2, 5, 5, 5, 6, 2, 5, 5, 5, 8, 2, 6, 6, 6, 8, 2, 6, 6, 6}
	VoHon_Property[4] = {6, 2, 6, 3, 3, 6, 2, 6, 5, 5, 8, 2, 8, 5, 5, 8, 2, 8, 6, 6, 9, 2, 9, 6, 6}
	VoHon_Property[5] = {8, 2, 6, 6, 6, 9, 2, 6, 6, 6, 11, 3, 8, 8, 8, 12, 3, 8, 8, 8, 14, 3, 9, 9, 9}
	VoHon_Property[6] = {9, 2, 8, 6, 6, 11, 2, 9, 6, 6, 12, 3, 9, 8, 8, 14, 3, 11, 8, 8, 15, 3, 12, 9, 9}
	VoHon_Property[7] = {11, 2, 8, 6, 6, 12, 2, 9, 6, 6, 14, 3, 9, 8, 8, 15, 3, 11, 8, 8, 17, 3, 12, 9, 9}
	VoHon_Property[8] = {11, 2, 9, 8, 8, 12, 2, 11, 9, 9, 15, 3, 12, 9, 9, 17, 3, 14, 11, 11, 18, 3, 15, 12, 12}
	VoHon_Property[9] = {12, 2, 9, 8, 8, 14, 2, 11, 9, 9, 15, 3, 12, 9, 9, 18, 3, 14, 11, 11, 20, 3, 15, 12, 12}
	VoHon_Property[10] = {15, 3, 11, 9, 9, 17, 3, 12, 11, 11, 20, 3, 15, 12, 12, 21, 5, 17, 14, 14, 24, 5, 18, 15, 15}
	VoHon_Property[11] = {15, 3, 11, 9, 9, 18, 3, 12, 11, 11, 21, 3, 15, 12, 12, 23, 5, 17, 14, 14, 26, 5, 18, 15, 15}
	VoHon_Property[12] = {17, 3, 12, 9, 9, 20, 3, 15, 11, 11, 21, 3, 17, 12, 12, 24, 5, 20, 14, 14, 27, 5, 21, 15, 15}
	VoHon_Property[13] = {17, 3, 12, 11, 11, 20, 3, 15, 12, 12, 23, 3, 17, 15, 15, 26, 5, 20, 17, 17, 29, 5, 21, 18, 18}
	VoHon_Property[14] = {18, 3, 15, 11, 11, 21, 3, 17, 12, 12, 24, 3, 20, 15, 15, 27, 5, 21, 17, 17, 30, 5, 24, 18, 18}
	VoHon_Property[15] = {21, 3, 15, 12, 12, 24, 5, 17, 15, 15, 27, 5, 20, 17, 17, 32, 6, 21, 20, 20, 35, 6, 24, 21, 21}
	VoHon_Property[16] = {21, 3, 17, 12, 12, 26, 5, 20, 15, 15, 29, 5, 21, 17, 17, 33, 6, 24, 20, 20, 36, 6, 27, 21, 21}
	VoHon_Property[17] = {23, 3, 17, 12, 12, 27, 5, 20, 15, 15, 30, 5, 21, 17, 17, 35, 6, 24, 20, 20, 38, 6, 27, 21, 21}
	VoHon_Property[18] = {24, 3, 18, 15, 15, 27, 5, 21, 17, 17, 32, 5, 24, 20, 20, 35, 6, 27, 21, 21, 39, 6, 30, 24, 24}
	VoHon_Property[19] = {24, 3, 18, 15, 15, 29, 5, 21, 17, 17, 33, 5, 24, 20, 20, 36, 6, 27, 21, 21, 41, 6, 30, 24, 24}
	VoHon_Property[20] = {27, 5, 20, 17, 17, 32, 6, 23, 20, 20, 36, 6, 27, 21, 21, 41, 8, 30, 24, 24, 45, 8, 33, 27, 27}
	VoHon_Property[21] = {29, 5, 20, 17, 17, 33, 6, 23, 20, 20, 38, 6, 27, 21, 21, 42, 8, 30, 24, 24, 47, 8, 33, 27, 27}
	VoHon_Property[22] = {29, 5, 21, 17, 17, 33, 6, 26, 20, 20, 39, 6, 29, 21, 21, 44, 8, 33, 24, 24, 48, 8, 36, 27, 27}
	VoHon_Property[23] = {30, 5, 21, 18, 18, 35, 6, 26, 21, 21, 39, 6, 29, 24, 24, 45, 8, 33, 27, 27, 50, 8, 36, 30, 30}
	VoHon_Property[24] = {30, 5, 24, 18, 18, 36, 6, 27, 21, 21, 41, 6, 32, 24, 24, 47, 8, 35, 27, 27, 51, 8, 39, 30, 30}
	VoHon_Property[25] = {33, 6, 24, 20, 20, 39, 6, 27, 23, 23, 45, 8, 32, 27, 27, 50, 8, 35, 30, 30, 56, 9, 39, 33, 33}
	VoHon_Property[26] = {35, 6, 26, 20, 20, 41, 6, 30, 23, 23, 45, 8, 33, 27, 27, 51, 8, 38, 30, 30, 57, 9, 42, 33, 33}
	VoHon_Property[27] = {35, 6, 26, 20, 20, 41, 6, 30, 23, 23, 47, 8, 33, 27, 27, 53, 8, 38, 30, 30, 59, 9, 42, 33, 33}
	VoHon_Property[28] = {36, 6, 27, 21, 21, 42, 6, 32, 26, 26, 48, 8, 36, 29, 29, 54, 8, 41, 33, 33, 60, 9, 45, 36, 36}
	VoHon_Property[29] = {38, 6, 27, 21, 21, 44, 6, 32, 26, 26, 50, 8, 36, 29, 29, 56, 8, 41, 33, 33, 62, 9, 45, 36, 36}
	VoHon_Property[30] = {39, 6, 29, 24, 24, 47, 8, 33, 27, 27, 53, 9, 39, 32, 32, 60, 9, 44, 35, 35, 66, 11, 48, 39, 39}
	VoHon_Property[31] = {41, 6, 29, 24, 24, 48, 8, 33, 27, 27, 54, 9, 39, 32, 32, 62, 9, 44, 35, 35, 68, 11, 48, 39, 39}
	VoHon_Property[32] = {42, 6, 30, 24, 24, 48, 8, 36, 27, 27, 56, 9, 41, 32, 32, 62, 9, 47, 35, 35, 69, 11, 51, 39, 39}
	VoHon_Property[33] = {42, 6, 30, 26, 26, 50, 8, 36, 30, 30, 57, 9, 41, 33, 33, 63, 9, 47, 38, 38, 71, 11, 51, 42, 42}
	VoHon_Property[34] = {44, 6, 33, 26, 26, 51, 8, 38, 30, 30, 57, 9, 44, 33, 33, 65, 9, 48, 38, 38, 72, 11, 54, 42, 42}
	VoHon_Property[35] = {47, 8, 33, 27, 27, 54, 9, 38, 32, 32, 62, 9, 44, 36, 36, 69, 11, 48, 41, 41, 77, 12, 54, 45, 45}
	VoHon_Property[36] = {47, 8, 35, 27, 27, 54, 9, 41, 32, 32, 63, 9, 45, 36, 36, 71, 11, 51, 41, 41, 78, 12, 57, 45, 45}
	VoHon_Property[37] = {48, 8, 35, 27, 27, 56, 9, 41, 32, 32, 63, 9, 45, 36, 36, 72, 11, 51, 41, 41, 80, 12, 57, 45, 45}
	VoHon_Property[38] = {48, 8, 36, 29, 29, 57, 9, 42, 33, 33, 65, 9, 48, 39, 39, 74, 11, 54, 44, 44, 81, 12, 60, 48, 48}
	VoHon_Property[39] = {50, 8, 36, 29, 29, 59, 9, 42, 33, 33, 66, 9, 48, 39, 39, 75, 11, 54, 44, 44, 83, 12, 60, 48, 48}
	VoHon_Property[40] = {53, 8, 38, 30, 30, 62, 9, 44, 36, 36, 69, 11, 51, 41, 41, 78, 12, 57, 47, 47, 87, 14, 63, 51, 51}
	VoHon_Property[41] = {53, 8, 38, 30, 30, 62, 9, 44, 36, 36, 71, 11, 51, 41, 41, 80, 12, 57, 47, 47, 89, 14, 63, 51, 51}
	VoHon_Property[42] = {54, 8, 39, 30, 30, 63, 9, 47, 36, 36, 72, 11, 53, 41, 41, 81, 12, 60, 47, 47, 90, 14, 66, 51, 51}
	VoHon_Property[43] = {56, 8, 39, 33, 33, 65, 9, 47, 38, 38, 74, 11, 53, 44, 44, 83, 12, 60, 48, 48, 92, 14, 66, 54, 54}
	VoHon_Property[44] = {56, 8, 42, 33, 33, 65, 9, 48, 38, 38, 75, 11, 56, 44, 44, 84, 12, 62, 48, 48, 93, 14, 69, 54, 54}
	VoHon_Property[45] = {59, 9, 42, 35, 35, 69, 11, 48, 41, 41, 78, 12, 56, 45, 45, 89, 14, 62, 51, 51, 98, 15, 69, 57, 57}
	VoHon_Property[46] = {60, 9, 44, 35, 35, 69, 11, 51, 41, 41, 80, 12, 57, 45, 45, 89, 14, 65, 51, 51, 99, 15, 72, 57, 57}
	VoHon_Property[47] = {60, 9, 44, 35, 35, 71, 11, 51, 41, 41, 81, 12, 57, 45, 45, 90, 14, 65, 51, 51, 101, 15, 72, 57, 57}
	VoHon_Property[48] = {62, 9, 45, 36, 36, 72, 11, 53, 42, 42, 81, 12, 60, 48, 48, 92, 14, 68, 54, 54, 102, 15, 75, 60, 60}
	VoHon_Property[49] = {62, 9, 45, 36, 36, 72, 11, 53, 42, 42, 83, 12, 60, 48, 48, 93, 14, 68, 54, 54, 104, 15, 75, 60, 60}
	VoHon_Property[50] = {65, 11, 47, 38, 38, 75, 12, 54, 44, 44, 87, 14, 63, 51, 51, 98, 15, 71, 57, 57, 108, 17, 78, 63, 63}
	VoHon_Property[51] = {66, 11, 47, 38, 38, 77, 12, 54, 44, 44, 87, 14, 63, 51, 51, 99, 15, 71, 57, 57, 110, 17, 78, 63, 63}
	VoHon_Property[52] = {66, 11, 48, 38, 38, 78, 12, 57, 44, 44, 89, 14, 65, 51, 51, 101, 15, 74, 57, 57, 111, 17, 81, 63, 63}
	VoHon_Property[53] = {68, 11, 48, 39, 39, 80, 12, 57, 47, 47, 90, 14, 65, 53, 53, 102, 15, 74, 60, 60, 113, 17, 81, 66, 66}
	VoHon_Property[54] = {69, 11, 51, 39, 39, 80, 12, 59, 47, 47, 92, 14, 68, 53, 53, 102, 15, 75, 60, 60, 114, 17, 84, 66, 66}
	VoHon_Property[55] = {71, 11, 51, 42, 42, 83, 12, 59, 48, 48, 95, 15, 68, 56, 56, 107, 17, 75, 62, 62, 119, 18, 84, 69, 69}
	VoHon_Property[56] = {72, 11, 53, 42, 42, 84, 12, 62, 48, 48, 96, 15, 69, 56, 56, 108, 17, 78, 62, 62, 120, 18, 87, 69, 69}
	VoHon_Property[57] = {74, 11, 53, 42, 42, 86, 12, 62, 48, 48, 98, 15, 69, 56, 56, 110, 17, 78, 62, 62, 122, 18, 87, 69, 69}
	VoHon_Property[58] = {74, 11, 54, 44, 44, 86, 12, 63, 51, 51, 99, 15, 72, 57, 57, 111, 17, 81, 65, 65, 123, 18, 90, 72, 72}
	VoHon_Property[59] = {75, 11, 54, 44, 44, 87, 12, 63, 51, 51, 99, 15, 72, 57, 57, 113, 17, 81, 65, 65, 125, 18, 90, 72, 72}
	VoHon_Property[60] = {78, 12, 56, 45, 45, 90, 14, 65, 53, 53, 104, 15, 75, 60, 60, 116, 18, 84, 68, 68, 129, 20, 93, 75, 75}
	VoHon_Property[61] = {78, 12, 56, 45, 45, 92, 14, 65, 53, 53, 105, 15, 75, 60, 60, 117, 18, 84, 68, 68, 131, 20, 93, 75, 75}
	VoHon_Property[62] = {80, 12, 57, 45, 45, 93, 14, 68, 53, 53, 105, 15, 77, 60, 60, 119, 18, 87, 68, 68, 132, 20, 96, 75, 75}
	VoHon_Property[63] = {80, 12, 57, 47, 47, 93, 14, 68, 54, 54, 107, 15, 77, 63, 63, 120, 18, 87, 71, 71, 134, 20, 96, 78, 78}
	VoHon_Property[64] = {81, 12, 60, 47, 47, 95, 14, 69, 54, 54, 108, 15, 80, 63, 63, 122, 18, 89, 71, 71, 135, 20, 99, 78, 78}
	VoHon_Property[65] = {84, 12, 60, 48, 48, 98, 15, 69, 57, 57, 111, 17, 80, 65, 65, 126, 20, 89, 74, 74, 140, 21, 99, 81, 81}
	VoHon_Property[66] = {84, 12, 62, 48, 48, 99, 15, 72, 57, 57, 113, 17, 81, 65, 65, 128, 20, 92, 74, 74, 141, 21, 102, 81, 81}
	VoHon_Property[67] = {86, 12, 62, 48, 48, 101, 15, 72, 57, 57, 114, 17, 81, 65, 65, 129, 20, 92, 74, 74, 143, 21, 102, 81, 81}
	VoHon_Property[68] = {87, 12, 63, 51, 51, 101, 15, 74, 59, 59, 116, 17, 84, 68, 68, 129, 20, 95, 75, 75, 144, 21, 105, 84, 84}
	VoHon_Property[69] = {87, 12, 63, 51, 51, 102, 15, 74, 59, 59, 117, 17, 84, 68, 68, 131, 20, 95, 75, 75, 146, 21, 105, 84, 84}
	VoHon_Property[70] = {90, 14, 65, 53, 53, 105, 17, 75, 62, 62, 120, 18, 87, 69, 69, 135, 21, 98, 78, 78, 150, 23, 108, 87, 87}
	VoHon_Property[71] = {92, 14, 65, 53, 53, 107, 17, 75, 62, 62, 122, 18, 87, 69, 69, 137, 21, 98, 78, 78, 152, 23, 108, 87, 87}
	VoHon_Property[72] = {92, 14, 66, 53, 53, 107, 17, 78, 62, 62, 123, 18, 89, 69, 69, 138, 21, 101, 78, 78, 153, 23, 111, 87, 87}
	VoHon_Property[73] = {93, 14, 66, 54, 54, 108, 17, 78, 63, 63, 123, 18, 89, 72, 72, 140, 21, 101, 81, 81, 155, 23, 111, 90, 90}
	VoHon_Property[74] = {93, 14, 69, 54, 54, 110, 17, 80, 63, 63, 125, 18, 92, 72, 72, 141, 21, 102, 81, 81, 156, 23, 114, 90, 90}
	VoHon_Property[75] = {96, 15, 69, 56, 56, 113, 17, 80, 65, 65, 129, 20, 92, 75, 75, 144, 21, 102, 84, 84, 161, 24, 114, 93, 93}
	VoHon_Property[76] = {98, 15, 71, 56, 56, 114, 17, 83, 65, 65, 129, 20, 93, 75, 75, 146, 21, 105, 84, 84, 162, 24, 117, 93, 93}
	VoHon_Property[77] = {98, 15, 71, 56, 56, 114, 17, 83, 65, 65, 131, 20, 93, 75, 75, 147, 21, 105, 84, 84, 164, 24, 117, 93, 93}
	VoHon_Property[78] = {99, 15, 72, 57, 57, 116, 17, 84, 68, 68, 132, 20, 96, 77, 77, 149, 21, 108, 87, 87, 165, 24, 120, 96, 96}
	VoHon_Property[79] = {101, 15, 72, 57, 57, 117, 17, 84, 68, 68, 134, 20, 96, 77, 77, 150, 21, 108, 87, 87, 167, 24, 120, 96, 96}
	VoHon_Property[80] = {102, 15, 74, 60, 60, 120, 18, 86, 69, 69, 137, 21, 99, 80, 80, 155, 23, 111, 89, 89, 171, 26, 123, 99, 99}
	VoHon_Property[81] = {104, 15, 74, 60, 60, 122, 18, 86, 69, 69, 138, 21, 99, 80, 80, 156, 23, 111, 89, 89, 173, 26, 123, 99, 99}
	VoHon_Property[82] = {105, 15, 75, 60, 60, 122, 18, 89, 69, 69, 140, 21, 101, 80, 80, 156, 23, 114, 89, 89, 174, 26, 126, 99, 99}
	VoHon_Property[83] = {105, 15, 75, 62, 62, 123, 18, 89, 72, 72, 141, 21, 101, 81, 81, 158, 23, 114, 92, 92, 176, 26, 126, 102, 102}
	VoHon_Property[84] = {107, 15, 78, 62, 62, 125, 18, 90, 72, 72, 141, 21, 104, 81, 81, 159, 23, 116, 92, 92, 177, 26, 129, 102, 102}
	VoHon_Property[85] = {110, 17, 78, 63, 63, 128, 20, 90, 74, 74, 146, 21, 104, 84, 84, 164, 24, 116, 95, 95, 182, 27, 129, 105, 105}
	VoHon_Property[86] = {110, 17, 80, 63, 63, 128, 20, 93, 74, 74, 147, 21, 105, 84, 84, 165, 24, 119, 95, 95, 183, 27, 132, 105, 105}
	VoHon_Property[87] = {111, 17, 80, 63, 63, 129, 20, 93, 74, 74, 147, 21, 105, 84, 84, 167, 24, 119, 95, 95, 185, 27, 132, 105, 105}
	VoHon_Property[88] = {111, 17, 81, 65, 65, 131, 20, 95, 75, 75, 149, 21, 108, 87, 87, 168, 24, 122, 98, 98, 186, 27, 135, 108, 108}
	VoHon_Property[89] = {113, 17, 81, 65, 65, 132, 20, 95, 75, 75, 150, 21, 108, 87, 87, 170, 24, 122, 98, 98, 188, 27, 135, 108, 108}
	VoHon_Property[90] = {116, 17, 83, 66, 66, 135, 20, 96, 78, 78, 153, 23, 111, 89, 89, 173, 26, 125, 101, 101, 192, 29, 138, 111, 111}
	VoHon_Property[91] = {116, 17, 83, 66, 66, 135, 20, 96, 78, 78, 155, 23, 111, 89, 89, 174, 26, 125, 101, 101, 194, 29, 138, 111, 111}
	VoHon_Property[92] = {117, 17, 84, 66, 66, 137, 20, 99, 78, 78, 156, 23, 113, 89, 89, 176, 26, 128, 101, 101, 195, 29, 141, 111, 111}
	VoHon_Property[93] = {119, 17, 84, 69, 69, 138, 20, 99, 80, 80, 158, 23, 113, 92, 92, 177, 26, 128, 102, 102, 197, 29, 141, 114, 114}
	VoHon_Property[94] = {119, 17, 87, 69, 69, 138, 20, 101, 80, 80, 159, 23, 116, 92, 92, 179, 26, 129, 102, 102, 198, 29, 144, 114, 114}
	VoHon_Property[95] = {122, 18, 87, 71, 71, 143, 21, 101, 83, 83, 162, 24, 116, 93, 93, 183, 27, 129, 105, 105, 203, 30, 144, 117, 117}
	VoHon_Property[96] = {123, 18, 89, 71, 71, 143, 21, 104, 83, 83, 164, 24, 117, 93, 93, 183, 27, 132, 105, 105, 204, 30, 147, 117, 117}
	VoHon_Property[97] = {123, 18, 89, 71, 71, 144, 21, 104, 83, 83, 165, 24, 117, 93, 93, 185, 27, 132, 105, 105, 206, 30, 147, 117, 117}
	VoHon_Property[98] = {125, 18, 90, 72, 72, 146, 21, 105, 84, 84, 165, 24, 120, 96, 96, 186, 27, 135, 108, 108, 207, 30, 150, 120, 120}
	VoHon_Property[99] = {125, 18, 90, 72, 72, 146, 21, 105, 84, 84, 167, 24, 120, 96, 96, 188, 27, 135, 108, 108, 209, 30, 150, 120, 120}
	VoHon_Property[100] = {128, 20, 92, 74, 74, 149, 23, 107, 86, 86, 171, 26, 123, 99, 99, 192, 29, 138, 111, 111, 213, 32, 153, 123, 123}
	VoHon_Property[101] = {129, 20, 92, 74, 74, 150, 23, 107, 86, 86, 171, 26, 123, 99, 99, 194, 29, 138, 111, 111, 215, 32, 153, 123, 123}
	VoHon_Property[102] = {129, 20, 93, 74, 74, 152, 23, 110, 86, 86, 173, 26, 125, 99, 99, 195, 29, 141, 111, 111, 216, 32, 156, 123, 123}
	VoHon_Property[103] = {131, 20, 93, 75, 75, 153, 23, 110, 89, 89, 174, 26, 125, 101, 101, 197, 29, 141, 114, 114, 218, 32, 156, 126, 126}
	VoHon_Property[104] = {132, 20, 96, 75, 75, 153, 23, 111, 89, 89, 176, 26, 128, 101, 101, 197, 29, 143, 114, 114, 219, 32, 159, 126, 126}
	VoHon_Property[105] = {134, 20, 96, 78, 78, 156, 23, 111, 90, 90, 179, 27, 128, 104, 104, 201, 30, 143, 116, 116, 224, 33, 159, 129, 129}
	VoHon_Property[106] = {135, 20, 98, 78, 78, 158, 23, 114, 90, 90, 180, 27, 129, 104, 104, 203, 30, 146, 116, 116, 225, 33, 162, 129, 129}
	VoHon_Property[107] = {137, 20, 98, 78, 78, 159, 23, 114, 90, 90, 182, 27, 129, 104, 104, 204, 30, 146, 116, 116, 227, 33, 162, 129, 129}
	VoHon_Property[108] = {137, 20, 99, 80, 80, 159, 23, 116, 93, 93, 183, 27, 132, 105, 105, 206, 30, 149, 119, 119, 228, 33, 165, 132, 132}
	VoHon_Property[109] = {138, 20, 99, 80, 80, 161, 23, 116, 93, 93, 183, 27, 132, 105, 105, 207, 30, 149, 119, 119, 230, 33, 165, 132, 132}
	VoHon_Property[110] = {141, 21, 101, 81, 81, 164, 24, 117, 95, 95, 188, 27, 135, 108, 108, 210, 32, 152, 122, 122, 234, 35, 168, 135, 135}
	VoHon_Property[111] = {141, 21, 101, 81, 81, 165, 24, 117, 95, 95, 189, 27, 135, 108, 108, 212, 32, 152, 122, 122, 236, 35, 168, 135, 135}
	VoHon_Property[112] = {143, 21, 102, 81, 81, 167, 24, 120, 95, 95, 189, 27, 137, 108, 108, 213, 32, 155, 122, 122, 237, 35, 171, 135, 135}
	VoHon_Property[113] = {143, 21, 102, 83, 83, 167, 24, 120, 96, 96, 191, 27, 137, 111, 111, 215, 32, 155, 125, 125, 239, 35, 171, 138, 138}
	VoHon_Property[114] = {144, 21, 105, 83, 83, 168, 24, 122, 96, 96, 192, 27, 140, 111, 111, 216, 32, 156, 125, 125, 240, 35, 174, 138, 138}
	VoHon_Property[115] = {147, 21, 105, 84, 84, 171, 26, 122, 99, 99, 195, 29, 140, 113, 113, 221, 33, 156, 128, 128, 245, 36, 174, 141, 141}
	VoHon_Property[116] = {147, 21, 107, 84, 84, 173, 26, 125, 99, 99, 197, 29, 141, 113, 113, 222, 33, 159, 128, 128, 246, 36, 177, 141, 141}
	VoHon_Property[117] = {149, 21, 107, 84, 84, 174, 26, 125, 99, 99, 198, 29, 141, 113, 113, 224, 33, 159, 128, 128, 248, 36, 177, 141, 141}
	VoHon_Property[118] = {150, 21, 108, 87, 87, 174, 26, 126, 101, 101, 200, 29, 144, 116, 116, 224, 33, 162, 129, 129, 249, 36, 180, 144, 144}
	VoHon_Property[119] = {150, 21, 108, 87, 87, 176, 26, 126, 101, 101, 201, 29, 144, 116, 116, 225, 33, 162, 129, 129, 251, 36, 180, 144, 144}
	VoHon_Property[120] = {
	  153, 23, 110, 89, 89
	, 179, 27, 128, 104, 104
	, 204, 30, 147, 117, 117
	, 230, 35, 165, 132, 132
	, 255, 38, 183, 147, 147}

local VoHon_Option = {}
	VoHon_Option[1] = {"Bång công (C¤p 1) +", 18, 21, 24, 27, 30}
	VoHon_Option[2] = {"Bång công (C¤p 2) +", 25, 29, 33, 37, 41}
	VoHon_Option[3] = {"Bång công (C¤p 3) +", 38, 44, 50, 57, 63}
	VoHon_Option[4] = {"Bång công (C¤p 4) +", 56, 65, 74, 84, 93}
	VoHon_Option[5] = {"Bång công (C¤p 5) +", 79, 92, 105, 118, 131}
	VoHon_Option[6] = {"Bång công (C¤p 6) +", 104, 122, 139, 157, 174}
	VoHon_Option[7] = {"Bång công (C¤p 7) +", 134, 156, 178, 201, 223}
	VoHon_Option[8] = {"Bång công (C¤p 8) +", 166, 194, 222, 249, 277}
	VoHon_Option[9] = {"Bång công (C¤p 9) +", 202, 235, 269, 302, 336}
	VoHon_Option[10] = {"Bång công (C¤p 10) +", 240, 280, 320, 360, 400}
	VoHon_Option[11] = {"Höa công (C¤p 1) +", 18, 21, 24, 27, 30}
	VoHon_Option[12] = {"Höa công (C¤p 2) +", 25, 29, 33, 37, 41}
	VoHon_Option[13] = {"Höa công (C¤p 3) +", 38, 44, 50, 57, 63}
	VoHon_Option[14] = {"Höa công (C¤p 4) +", 56, 65, 74, 84, 93}
	VoHon_Option[15] = {"Höa công (C¤p 5) +", 79, 92, 105, 118, 131}
	VoHon_Option[16] = {"Höa công (C¤p 6) +", 104, 122, 139, 157, 174}
	VoHon_Option[17] = {"Höa công (C¤p 7) +", 134, 156, 178, 201, 223}
	VoHon_Option[18] = {"Höa công (C¤p 8) +", 166, 194, 222, 249, 277}
	VoHon_Option[19] = {"Höa công (C¤p 9) +", 202, 235, 269, 302, 336}
	VoHon_Option[20] = {"Höa công (C¤p 10) +", 240, 280, 320, 360, 400}
	VoHon_Option[21] = {"Huy«n công (C¤p 1) +", 18, 21, 24, 27, 30}
	VoHon_Option[22] = {"Huy«n công (C¤p 2) +", 25, 29, 33, 37, 41}
	VoHon_Option[23] = {"Huy«n công (C¤p 3) +", 38, 44, 50, 57, 63}
	VoHon_Option[24] = {"Huy«n công (C¤p 4) +", 56, 65, 74, 84, 93}
	VoHon_Option[25] = {"Huy«n công (C¤p 5) +", 79, 92, 105, 118, 131}
	VoHon_Option[26] = {"Huy«n công (C¤p 6) +", 104, 122, 139, 157, 174}
	VoHon_Option[27] = {"Huy«n công (C¤p 7) +", 134, 156, 178, 201, 223}
	VoHon_Option[28] = {"Huy«n công (C¤p 8) +", 166, 194, 222, 249, 277}
	VoHon_Option[29] = {"Huy«n công (C¤p 9) +", 202, 235, 269, 302, 336}
	VoHon_Option[30] = {"Huy«n công (C¤p 10) +", 240, 280, 320, 360, 400}
	VoHon_Option[31] = {"Ðµc công (C¤p 1) +", 18, 21, 24, 27, 30}
	VoHon_Option[32] = {"Ðµc công (C¤p 2) +", 25, 29, 33, 37, 41}
	VoHon_Option[33] = {"Ðµc công (C¤p 3) +", 38, 44, 50, 57, 63}
	VoHon_Option[34] = {"Ðµc công (C¤p 4) +", 56, 65, 74, 84, 93}
	VoHon_Option[35] = {"Ðµc công (C¤p 5) +", 79, 92, 105, 118, 131}
	VoHon_Option[36] = {"Ðµc công (C¤p 6) +", 104, 122, 139, 157, 174}
	VoHon_Option[37] = {"Ðµc công (C¤p 7) +", 134, 156, 178, 201, 223}
	VoHon_Option[38] = {"Ðµc công (C¤p 8) +", 166, 194, 222, 249, 277}
	VoHon_Option[39] = {"Ðµc công (C¤p 9) +", 202, 235, 269, 302, 336}
	VoHon_Option[40] = {"Ðµc công (C¤p 10) +", 240, 280, 320, 360, 400}
	VoHon_Option[41] = {"Kháng bång (C¤p 1) +", 5, 6, 6, 7, 8}
	VoHon_Option[42] = {"Kháng bång (C¤p 2) +", 7, 8, 9, 10, 11}
	VoHon_Option[43] = {"Kháng bång (C¤p 3) +", 10, 11, 13, 14, 16}
	VoHon_Option[44] = {"Kháng bång (C¤p 4) +", 14, 17, 19, 22, 24}
	VoHon_Option[45] = {"Kháng bång (C¤p 5) +", 20, 23, 26, 30, 33}
	VoHon_Option[46] = {"Kháng bång (C¤p 6) +", 26, 31, 35, 40, 44}
	VoHon_Option[47] = {"Kháng bång (C¤p 7) +", 34, 39, 45, 50, 56}
	VoHon_Option[48] = {"Kháng bång (C¤p 8) +", 42, 49, 56, 63, 70}
	VoHon_Option[49] = {"Kháng bång (C¤p 9) +", 50, 59, 67, 76, 84}
	VoHon_Option[50] = {"Kháng bång (C¤p 10) +", 60, 70, 80, 90, 100}
	VoHon_Option[51] = {"Kháng höa (C¤p 1) +", 5, 6, 6, 7, 8}
	VoHon_Option[52] = {"Kháng höa (C¤p 2) +", 7, 8, 9, 10, 11}
	VoHon_Option[53] = {"Kháng höa (C¤p 3) +", 10, 11, 13, 14, 16}
	VoHon_Option[54] = {"Kháng höa (C¤p 4) +", 14, 17, 19, 22, 24}
	VoHon_Option[55] = {"Kháng höa (C¤p 5) +", 20, 23, 26, 30, 33}
	VoHon_Option[56] = {"Kháng höa (C¤p 6) +", 26, 31, 35, 40, 44}
	VoHon_Option[57] = {"Kháng höa (C¤p 7) +", 34, 39, 45, 50, 56}
	VoHon_Option[58] = {"Kháng höa (C¤p 8) +", 42, 49, 56, 63, 70}
	VoHon_Option[59] = {"Kháng höa (C¤p 9) +", 50, 59, 67, 76, 84}
	VoHon_Option[60] = {"Kháng höa (C¤p 10) +", 60, 70, 80, 90, 100}
	VoHon_Option[61] = {"Kháng huy«n (C¤p 1) +", 5, 6, 6, 7, 8}
	VoHon_Option[62] = {"Kháng huy«n (C¤p 2) +", 7, 8, 9, 10, 11}
	VoHon_Option[63] = {"Kháng huy«n (C¤p 3) +", 10, 11, 13, 14, 16}
	VoHon_Option[64] = {"Kháng huy«n (C¤p 4) +", 14, 17, 19, 22, 24}
	VoHon_Option[65] = {"Kháng huy«n (C¤p 5) +", 20, 23, 26, 30, 33}
	VoHon_Option[66] = {"Kháng huy«n (C¤p 6) +", 26, 31, 35, 40, 44}
	VoHon_Option[67] = {"Kháng huy«n (C¤p 7) +", 34, 39, 45, 50, 56}
	VoHon_Option[68] = {"Kháng huy«n (C¤p 8) +", 42, 49, 56, 63, 70}
	VoHon_Option[69] = {"Kháng huy«n (C¤p 9) +", 50, 59, 67, 76, 84}
	VoHon_Option[70] = {"Kháng huy«n (C¤p 10) +", 60, 70, 80, 90, 100}
	VoHon_Option[71] = {"Kháng ðµc (C¤p 1) +", 5, 6, 6, 7, 8}
	VoHon_Option[72] = {"Kháng ðµc (C¤p 2) +", 7, 8, 9, 10, 11}
	VoHon_Option[73] = {"Kháng ðµc (C¤p 3) +", 10, 11, 13, 14, 16}
	VoHon_Option[74] = {"Kháng ðµc (C¤p 4) +", 14, 17, 19, 22, 24}
	VoHon_Option[75] = {"Kháng ðµc (C¤p 5) +", 20, 23, 26, 30, 33}
	VoHon_Option[76] = {"Kháng ðµc (C¤p 6) +", 26, 31, 35, 40, 44}
	VoHon_Option[77] = {"Kháng ðµc (C¤p 7) +", 34, 39, 45, 50, 56}
	VoHon_Option[78] = {"Kháng ðµc (C¤p 8) +", 42, 49, 56, 63, 70}
	VoHon_Option[79] = {"Kháng ðµc (C¤p 9) +", 50, 59, 67, 76, 84}
	VoHon_Option[80] = {"Kháng ðµc (C¤p 10) +", 60, 70, 80, 90, 100}
	VoHon_Option[81] = {"Xuyên kháng bång (C¤p 1) +", 5, 6, 6, 7, 8}
	VoHon_Option[82] = {"Xuyên kháng bång (C¤p 2) +", 7, 8, 9, 10, 11}
	VoHon_Option[83] = {"Xuyên kháng bång (C¤p 3) +", 10, 11, 13, 14, 16}
	VoHon_Option[84] = {"Xuyên kháng bång (C¤p 4) +", 14, 17, 19, 22, 24}
	VoHon_Option[85] = {"Xuyên kháng bång (C¤p 5) +", 20, 23, 26, 30, 33}
	VoHon_Option[86] = {"Xuyên kháng bång (C¤p 6) +", 26, 31, 35, 40, 44}
	VoHon_Option[87] = {"Xuyên kháng bång (C¤p 7) +", 34, 39, 45, 50, 56}
	VoHon_Option[88] = {"Xuyên kháng bång (C¤p 8) +", 42, 49, 56, 63, 70}
	VoHon_Option[89] = {"Xuyên kháng bång (C¤p 9) +", 50, 59, 67, 76, 84}
	VoHon_Option[90] = {"Xuyên kháng bång (C¤p 10) +", 60, 70, 80, 90, 100}
	VoHon_Option[91] = {"Xuyên kháng höa (C¤p 1) +", 5, 6, 6, 7, 8}
	VoHon_Option[92] = {"Xuyên kháng höa (C¤p 2) +", 7, 8, 9, 10, 11}
	VoHon_Option[93] = {"Xuyên kháng höa (C¤p 3) +", 10, 11, 13, 14, 16}
	VoHon_Option[94] = {"Xuyên kháng höa (C¤p 4) +", 14, 17, 19, 22, 24}
	VoHon_Option[95] = {"Xuyên kháng höa (C¤p 5) +", 20, 23, 26, 30, 33}
	VoHon_Option[96] = {"Xuyên kháng höa (C¤p 6) +", 26, 31, 35, 40, 44}
	VoHon_Option[97] = {"Xuyên kháng höa (C¤p 7) +", 34, 39, 45, 50, 56}
	VoHon_Option[98] = {"Xuyên kháng höa (C¤p 8) +", 42, 49, 56, 63, 70}
	VoHon_Option[99] = {"Xuyên kháng höa (C¤p 9) +", 50, 59, 67, 76, 84}
	VoHon_Option[100] = {"Xuyên kháng höa (C¤p 10) +", 60, 70, 80, 90, 100}
	VoHon_Option[101] = {"Xuyên kháng huy«n (C¤p 1) +", 5, 6, 6, 7, 8}
	VoHon_Option[102] = {"Xuyên kháng huy«n (C¤p 2) +", 7, 8, 9, 10, 11}
	VoHon_Option[103] = {"Xuyên kháng huy«n (C¤p 3) +", 10, 11, 13, 14, 16}
	VoHon_Option[104] = {"Xuyên kháng huy«n (C¤p 4) +", 14, 17, 19, 22, 24}
	VoHon_Option[105] = {"Xuyên kháng huy«n (C¤p 5) +", 20, 23, 26, 30, 33}
	VoHon_Option[106] = {"Xuyên kháng huy«n (C¤p 6) +", 26, 31, 35, 40, 44}
	VoHon_Option[107] = {"Xuyên kháng huy«n (C¤p 7) +", 34, 39, 45, 50, 56}
	VoHon_Option[108] = {"Xuyên kháng huy«n (C¤p 8) +", 42, 49, 56, 63, 70}
	VoHon_Option[109] = {"Xuyên kháng huy«n (C¤p 9) +", 50, 59, 67, 76, 84}
	VoHon_Option[110] = {"Xuyên kháng huy«n (C¤p 10) +", 60, 70, 80, 90, 100}
	VoHon_Option[111] = {"Xuyên kháng ðµc (C¤p 1) +", 5, 6, 6, 7, 8}
	VoHon_Option[112] = {"Xuyên kháng ðµc (C¤p 2) +", 7, 8, 9, 10, 11}
	VoHon_Option[113] = {"Xuyên kháng ðµc (C¤p 3) +", 10, 11, 13, 14, 16}
	VoHon_Option[114] = {"Xuyên kháng ðµc (C¤p 4) +", 14, 17, 19, 22, 24}
	VoHon_Option[115] = {"Xuyên kháng ðµc (C¤p 5) +", 20, 23, 26, 30, 33}
	VoHon_Option[116] = {"Xuyên kháng ðµc (C¤p 6) +", 26, 31, 35, 40, 44}
	VoHon_Option[117] = {"Xuyên kháng ðµc (C¤p 7) +", 34, 39, 45, 50, 56}
	VoHon_Option[118] = {"Xuyên kháng ðµc (C¤p 8) +", 42, 49, 56, 63, 70}
	VoHon_Option[119] = {"Xuyên kháng ðµc (C¤p 9) +", 50, 59, 67, 76, 84}
	VoHon_Option[120] = {"Xuyên kháng ðµc (C¤p 10) +", 60, 70, 80, 90, 100}
	VoHon_Option[121] = {"Giäm kháng bång ðªn âm (C¤p 1) +", 1, 1, 2, 2, 2}
	VoHon_Option[122] = {"Giäm kháng bång ðªn âm (C¤p 2) +", 2, 2, 2, 3, 3}
	VoHon_Option[123] = {"Giäm kháng bång ðªn âm (C¤p 3) +", 2, 3, 3, 4, 4}
	VoHon_Option[124] = {"Giäm kháng bång ðªn âm (C¤p 4) +", 3, 4, 4, 5, 5}
	VoHon_Option[125] = {"Giäm kháng bång ðªn âm (C¤p 5) +", 4, 5, 6, 6, 7}
	VoHon_Option[126] = {"Giäm kháng bång ðªn âm (C¤p 6) +", 5, 6, 7, 8, 9}
	VoHon_Option[127] = {"Giäm kháng bång ðªn âm (C¤p 7) +", 7, 8, 10, 11, 12}
	VoHon_Option[128] = {"Giäm kháng bång ðªn âm (C¤p 8) +", 8, 10, 11, 13, 14}
	VoHon_Option[129] = {"Giäm kháng bång ðªn âm (C¤p 9) +", 10, 12, 14, 15, 17}
	VoHon_Option[130] = {"Giäm kháng bång ðªn âm (C¤p 10) +", 12, 14, 16, 18, 20}
	VoHon_Option[131] = {"Giäm kháng höa ðªn âm (C¤p 1) +", 1, 1, 2, 2, 2}
	VoHon_Option[132] = {"Giäm kháng höa ðªn âm (C¤p 2) +", 2, 2, 2, 3, 3}
	VoHon_Option[133] = {"Giäm kháng höa ðªn âm (C¤p 3) +", 2, 3, 3, 4, 4}
	VoHon_Option[134] = {"Giäm kháng höa ðªn âm (C¤p 4) +", 3, 4, 4, 5, 5}
	VoHon_Option[135] = {"Giäm kháng höa ðªn âm (C¤p 5) +", 4, 5, 6, 6, 7}
	VoHon_Option[136] = {"Giäm kháng höa ðªn âm (C¤p 6) +", 5, 6, 7, 8, 9}
	VoHon_Option[137] = {"Giäm kháng höa ðªn âm (C¤p 7) +", 7, 8, 10, 11, 12}
	VoHon_Option[138] = {"Giäm kháng höa ðªn âm (C¤p 8) +", 8, 10, 11, 13, 14}
	VoHon_Option[139] = {"Giäm kháng höa ðªn âm (C¤p 9) +", 10, 12, 14, 15, 17}
	VoHon_Option[140] = {"Giäm kháng höa ðªn âm (C¤p 10) +", 12, 14, 16, 18, 20}
	VoHon_Option[141] = {"Giäm kháng huy«n ðªn âm (C¤p 1) +", 1, 1, 2, 2, 2}
	VoHon_Option[142] = {"Giäm kháng huy«n ðªn âm (C¤p 2) +", 2, 2, 2, 3, 3}
	VoHon_Option[143] = {"Giäm kháng huy«n ðªn âm (C¤p 3) +", 2, 3, 3, 4, 4}
	VoHon_Option[144] = {"Giäm kháng huy«n ðªn âm (C¤p 4) +", 3, 4, 4, 5, 5}
	VoHon_Option[145] = {"Giäm kháng huy«n ðªn âm (C¤p 5) +", 4, 5, 6, 6, 7}
	VoHon_Option[146] = {"Giäm kháng huy«n ðªn âm (C¤p 6) +", 5, 6, 7, 8, 9}
	VoHon_Option[147] = {"Giäm kháng huy«n ðªn âm (C¤p 7) +", 7, 8, 10, 11, 12}
	VoHon_Option[148] = {"Giäm kháng huy«n ðªn âm (C¤p 8) +", 8, 10, 11, 13, 14}
	VoHon_Option[149] = {"Giäm kháng huy«n ðªn âm (C¤p 9) +", 10, 12, 14, 15, 17}
	VoHon_Option[150] = {"Giäm kháng huy«n ðªn âm (C¤p 10) +", 12, 14, 16, 18, 20}
	VoHon_Option[151] = {"Giäm kháng ðµc ðªn âm (C¤p 1) +", 1, 1, 2, 2, 2}
	VoHon_Option[152] = {"Giäm kháng ðµc ðªn âm (C¤p 2) +", 2, 2, 2, 3, 3}
	VoHon_Option[153] = {"Giäm kháng ðµc ðªn âm (C¤p 3) +", 2, 3, 3, 4, 4}
	VoHon_Option[154] = {"Giäm kháng ðµc ðªn âm (C¤p 4) +", 3, 4, 4, 5, 5}
	VoHon_Option[155] = {"Giäm kháng ðµc ðªn âm (C¤p 5) +", 4, 5, 6, 6, 7}
	VoHon_Option[156] = {"Giäm kháng ðµc ðªn âm (C¤p 6) +", 5, 6, 7, 8, 9}
	VoHon_Option[157] = {"Giäm kháng ðµc ðªn âm (C¤p 7) +", 7, 8, 10, 11, 12}
	VoHon_Option[158] = {"Giäm kháng ðµc ðªn âm (C¤p 8) +", 8, 10, 11, 13, 14}
	VoHon_Option[159] = {"Giäm kháng ðµc ðªn âm (C¤p 9) +", 10, 12, 14, 15, 17}
	VoHon_Option[160] = {"Giäm kháng ðµc ðªn âm (C¤p 10) +", 12, 14, 16, 18, 20}

VoHon_Skill1 = {}
	VoHon_Skill1[1] = {"Thanh D§t Chi H°n (C¤p 1)", "Phiªn, Hoàn tång nµi ngoÕi công c½ bän 70%%"}
	VoHon_Skill1[2] = {"Thanh D§t Chi H°n (C¤p 2)", "Phiªn, Hoàn tång nµi ngoÕi công c½ bän 80%%"}
	VoHon_Skill1[3] = {"Thanh D§t Chi H°n (C¤p 3)", "Phiªn, Hoàn tång nµi ngoÕi công c½ bän 90%%"}
	VoHon_Skill1[4] = {"Thanh D§t Chi H°n (C¤p 4)", "Phiªn, Hoàn tång nµi ngoÕi công c½ bän 100%%"}
	VoHon_Skill1[5] = {"Thanh D§t Chi H°n (C¤p 5)", "Phiªn, Hoàn tång nµi ngoÕi công c½ bän 110%%"}
	VoHon_Skill1[6] = {"Thanh D§t Chi H°n (C¤p 6)", "Phiªn, Hoàn tång nµi ngoÕi công c½ bän 120%%"}
	VoHon_Skill1[7] = {"Hàn Phong Chi H°n (C¤p 1)", "Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 70%%"}
	VoHon_Skill1[8] = {"Hàn Phong Chi H°n (C¤p 2)", "Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 80%%"}
	VoHon_Skill1[9] = {"Hàn Phong Chi H°n (C¤p 3)", "Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 90%%"}
	VoHon_Skill1[10] = {"Hàn Phong Chi H°n (C¤p 4)", "Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 100%%"}
	VoHon_Skill1[11] = {"Hàn Phong Chi H°n (C¤p 5)", "Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 110%%"}
	VoHon_Skill1[12] = {"Hàn Phong Chi H°n (C¤p 6)", "Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 120%%"}
	VoHon_Skill1[13] = {"Võ Dûng Chi H°n (C¤p 1)", "Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 70%%"}
	VoHon_Skill1[14] = {"Võ Dûng Chi H°n (C¤p 2)", "Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 80%%"}
	VoHon_Skill1[15] = {"Võ Dûng Chi H°n (C¤p 3)", "Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 90%%"}
	VoHon_Skill1[16] = {"Võ Dûng Chi H°n (C¤p 4)", "Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 100%%"}
	VoHon_Skill1[17] = {"Võ Dûng Chi H°n (C¤p 5)", "Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 110%%"}
	VoHon_Skill1[18] = {"Võ Dûng Chi H°n (C¤p 6)", "Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 120%%"}
	VoHon_Skill1[19] = {"Ngñ Th¬ Chi H°n (C¤p 1)", "Phòng cø tång nµi ngoÕi thü c½ bän 70%%"}
	VoHon_Skill1[20] = {"Ngñ Th¬ Chi H°n (C¤p 2)", "Phòng cø tång nµi ngoÕi thü c½ bän 80%%"}
	VoHon_Skill1[21] = {"Ngñ Th¬ Chi H°n (C¤p 3)", "Phòng cø tång nµi ngoÕi thü c½ bän 90%%"}
	VoHon_Skill1[22] = {"Ngñ Th¬ Chi H°n (C¤p 4)", "Phòng cø tång nµi ngoÕi thü c½ bän 100%%"}
	VoHon_Skill1[23] = {"Ngñ Th¬ Chi H°n (C¤p 5)", "Phòng cø tång nµi ngoÕi thü c½ bän 110%%"}
	VoHon_Skill1[24] = {"Ngñ Th¬ Chi H°n (C¤p 6)", "Phòng cø tång nµi ngoÕi thü c½ bän 120%%"}

VoHon_Skill2 = {}
	VoHon_Skill2[1] = {"Du Thân Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång Thân pháp 56 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[2] = {"Du Thân Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång Thân pháp 63 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[3] = {"Du Thân Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång Thân pháp 69 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[4] = {"Du Thân Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång Thân pháp 76 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[5] = {"Du Thân Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång Thân pháp 82 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[6] = {"Du Thân Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång Thân pháp 89 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[7] = {"Thßþng Vû Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 34 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[8] = {"Thßþng Vû Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 39 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[9] = {"Thßþng Vû Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 44 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[10] = {"Thßþng Vû Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 49 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[11] = {"Thßþng Vû Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 54 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[12] = {"Thßþng Vû Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 59 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[13] = {"PhÕp Lñc Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 113 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[14] = {"PhÕp Lñc Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 126 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[15] = {"PhÕp Lñc Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 139 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[16] = {"PhÕp Lñc Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 152 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[17] = {"PhÕp Lñc Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 165 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[18] = {"PhÕp Lñc Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 178 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[19] = {"Di®t Linh Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 113 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[20] = {"Di®t Linh Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 126 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[21] = {"Di®t Linh Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 139 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[22] = {"Di®t Linh Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 152 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[23] = {"Di®t Linh Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 165 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[24] = {"Di®t Linh Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 178 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[25] = {"Phá Th¬ Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 113 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[26] = {"Phá Th¬ Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 126 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[27] = {"Phá Th¬ Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 139 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[28] = {"Phá Th¬ Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 152 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[29] = {"Phá Th¬ Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 165 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[30] = {"Phá Th¬ Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 178 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[31] = {"LoÕn Ð¸nh Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 113 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[32] = {"LoÕn Ð¸nh Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 126 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[33] = {"LoÕn Ð¸nh Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 139 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[34] = {"LoÕn Ð¸nh Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 152 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[35] = {"LoÕn Ð¸nh Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 165 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[36] = {"LoÕn Ð¸nh Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 178 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[37] = {"Tr÷ng Thân Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 56 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[38] = {"Tr÷ng Thân Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 63 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[39] = {"Tr÷ng Thân Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 69 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[40] = {"Tr÷ng Thân Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 76 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[41] = {"Tr÷ng Thân Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 82 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[42] = {"Tr÷ng Thân Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 89 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[43] = {"Tuy®t Tình Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 34 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[44] = {"Tuy®t Tình Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 39 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[45] = {"Tuy®t Tình Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 44 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[46] = {"Tuy®t Tình Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 49 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[47] = {"Tuy®t Tình Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 54 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[48] = {"Tuy®t Tình Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 59 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây"}
	VoHon_Skill2[49] = {"L® Cß½ng Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång NgoÕi công 1256 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[50] = {"L® Cß½ng Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång NgoÕi công 1396 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[51] = {"L® Cß½ng Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång NgoÕi công 1552 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[52] = {"L® Cß½ng Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång NgoÕi công 1724 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[53] = {"L® Cß½ng Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång NgoÕi công 1916 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[54] = {"L® Cß½ng Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång NgoÕi công 2131 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[55] = {"Toàn Nhu Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång Nµi công 1256 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[56] = {"Toàn Nhu Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång Nµi công 1396 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[57] = {"Toàn Nhu Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång Nµi công 1552 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[58] = {"Toàn Nhu Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång Nµi công 1724 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[59] = {"Toàn Nhu Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång Nµi công 1916 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[60] = {"Toàn Nhu Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång Nµi công 2131 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[61] = {"Vû Nh§n Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång NgoÕi thü 1249 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[62] = {"Vû Nh§n Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång NgoÕi thü 1388 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[63] = {"Vû Nh§n Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång NgoÕi thü 1544 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[64] = {"Vû Nh§n Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång NgoÕi thü 1716 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[65] = {"Vû Nh§n Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång NgoÕi thü 1908 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[66] = {"Vû Nh§n Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång NgoÕi thü 2121 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[67] = {"Âm Miên Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång Nµi thü 1249 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[68] = {"Âm Miên Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång Nµi thü 1388 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[69] = {"Âm Miên Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång Nµi thü 1544 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[70] = {"Âm Miên Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång Nµi thü 1716 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[71] = {"Âm Miên Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång Nµi thü 1908 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[72] = {"Âm Miên Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång Nµi thü 2121 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[73] = {"Tinh Chu¦n Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång Chính xác 1398 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[74] = {"Tinh Chu¦n Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång Chính xác 1555 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[75] = {"Tinh Chu¦n Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång Chính xác 1728 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[76] = {"Tinh Chu¦n Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång Chính xác 1920 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[77] = {"Tinh Chu¦n Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång Chính xác 2134 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[78] = {"Tinh Chu¦n Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång Chính xác 2372 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[79] = {"Linh Sái Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång Né tránh 464 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[80] = {"Linh Sái Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång Né tránh 516 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[81] = {"Linh Sái Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång Né tránh 574 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[82] = {"Linh Sái Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång Né tránh 638 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[83] = {"Linh Sái Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång Né tránh 710 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[84] = {"Linh Sái Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång Né tránh 790 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[85] = {"ÐoÕn Cß½ng Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1256 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[86] = {"ÐoÕn Cß½ng Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1396 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[87] = {"ÐoÕn Cß½ng Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1552 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[88] = {"ÐoÕn Cß½ng Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1724 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[89] = {"ÐoÕn Cß½ng Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1916 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[90] = {"ÐoÕn Cß½ng Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 2131 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[91] = {"Li®t Nhu Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1256 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[92] = {"Li®t Nhu Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1396 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[93] = {"Li®t Nhu Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1552 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[94] = {"Li®t Nhu Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1724 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[95] = {"Li®t Nhu Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1916 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[96] = {"Li®t Nhu Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 2131 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[97] = {"Äm Nh§n Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1249 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[98] = {"Äm Nh§n Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1388 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[99] = {"Äm Nh§n Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1544 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[100] = {"Äm Nh§n Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1716 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[101] = {"Äm Nh§n Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1908 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[102] = {"Äm Nh§n Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 2121 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[103] = {"ThÑ Miên Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1249 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[104] = {"ThÑ Miên Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1388 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[105] = {"ThÑ Miên Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1544 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[106] = {"ThÑ Miên Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1716 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[107] = {"ThÑ Miên Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1908 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[108] = {"ThÑ Miên Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 2121 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[109] = {"Nhi­u Chu¦n Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 1398 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[110] = {"Nhi­u Chu¦n Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 1555 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[111] = {"Nhi­u Chu¦n Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 1728 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[112] = {"Nhi­u Chu¦n Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 1920 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[113] = {"Nhi­u Chu¦n Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 2134 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[114] = {"Nhi­u Chu¦n Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 2372 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[115] = {"Tuy®t Sái Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 464 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[116] = {"Tuy®t Sái Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 516 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[117] = {"Tuy®t Sái Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 574 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[118] = {"Tuy®t Sái Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 638 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[119] = {"Tuy®t Sái Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 710 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[120] = {"Tuy®t Sái Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 790 ði¬m, liên tøc 10 giây"}
	VoHon_Skill2[121] = {"Cß¶ng Kích Chi H°n (C¤p 1)", "Khi t¤n công có tï l® gia tång Sát thß½ng 187 Ði¬m"}
	VoHon_Skill2[122] = {"Cß¶ng Kích Chi H°n (C¤p 2)", "Khi t¤n công có tï l® gia tång Sát thß½ng 208 Ði¬m"}
	VoHon_Skill2[123] = {"Cß¶ng Kích Chi H°n (C¤p 3)", "Khi t¤n công có tï l® gia tång Sát thß½ng 232 Ði¬m"}
	VoHon_Skill2[124] = {"Cß¶ng Kích Chi H°n (C¤p 4)", "Khi t¤n công có tï l® gia tång Sát thß½ng 259 Ði¬m"}
	VoHon_Skill2[125] = {"Cß¶ng Kích Chi H°n (C¤p 5)", "Khi t¤n công có tï l® gia tång Sát thß½ng 288 Ði¬m"}
	VoHon_Skill2[126] = {"Cß¶ng Kích Chi H°n (C¤p 6)", "Khi t¤n công có tï l® gia tång Sát thß½ng 320 Ði¬m"}
	VoHon_Skill2[127] = {"Tuy®t Khí Chi H°n (C¤p 1)", "Khi t¤n công có tï l® giäm Khí cüa møc tiêu 72 Ði¬m Khí"}
	VoHon_Skill2[128] = {"Tuy®t Khí Chi H°n (C¤p 2)", "Khi t¤n công có tï l® giäm Khí cüa møc tiêu 81 Ði¬m Khí"}
	VoHon_Skill2[129] = {"Tuy®t Khí Chi H°n (C¤p 3)", "Khi t¤n công có tï l® giäm Khí cüa møc tiêu 91 Ði¬m Khí"}
	VoHon_Skill2[130] = {"Tuy®t Khí Chi H°n (C¤p 4)", "Khi t¤n công có tï l® giäm Khí cüa møc tiêu 102 Ði¬m Khí"}
	VoHon_Skill2[131] = {"Tuy®t Khí Chi H°n (C¤p 5)", "Khi t¤n công có tï l® giäm Khí cüa møc tiêu 115 Ði¬m Khí"}
	VoHon_Skill2[132] = {"Tuy®t Khí Chi H°n (C¤p 6)", "Khi t¤n công có tï l® giäm Khí cüa møc tiêu 128 Ði¬m Khí"}

VoHon_Skill3 = {}
	VoHon_Skill3[1] = {"Di®t Thª Bát Phß½ng (C¤p 1)", "NgoÕi công tång 21858 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[2] = {"Di®t Thª Bát Phß½ng (C¤p 2)", "NgoÕi công tång 24820 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[3] = {"Di®t Thª Bát Phß½ng (C¤p 3)", "NgoÕi công tång 27778 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[4] = {"Di®t Thª Bát Phß½ng (C¤p 4)", "NgoÕi công tång 30739 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[5] = {"Di®t Thª Bát Phß½ng (C¤p 5)", "NgoÕi công tång 33702 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[6] = {"Di®t Thª Bát Phß½ng (C¤p 6)", "NgoÕi công tång 36664 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[7] = {"Tuy®t Cänh Tán Sát (C¤p 1)", "Nµi công tång 21858 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[8] = {"Tuy®t Cänh Tán Sát (C¤p 2)", "Nµi công tång 24820 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[9] = {"Tuy®t Cänh Tán Sát (C¤p 3)", "Nµi công tång 27778 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[10] = {"Tuy®t Cänh Tán Sát (C¤p 4)", "Nµi công tång 30739 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[11] = {"Tuy®t Cänh Tán Sát (C¤p 5)", "Nµi công tång 33702 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[12] = {"Tuy®t Cänh Tán Sát (C¤p 6)", "Nµi công tång 36664 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[13] = {"Bång Phong VÕn Lí (C¤p 1)", "Bång công tång 2128 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[14] = {"Bång Phong VÕn Lí (C¤p 2)", "Bång công tång 2415 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[15] = {"Bång Phong VÕn Lí (C¤p 3)", "Bång công tång 2703 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[16] = {"Bång Phong VÕn Lí (C¤p 4)", "Bång công tång 2992 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[17] = {"Bång Phong VÕn Lí (C¤p 5)", "Bång công tång 3280 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[18] = {"Bång Phong VÕn Lí (C¤p 6)", "Bång công tång 3567 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[19] = {"Thiên Höa Li®u Nguyên (C¤p 1)", "Höa công tång 2128 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[20] = {"Thiên Höa Li®u Nguyên (C¤p 2)", "Höa công tång 2415 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[21] = {"Thiên Höa Li®u Nguyên (C¤p 3)", "Höa công tång 2703 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[22] = {"Thiên Höa Li®u Nguyên (C¤p 4)", "Höa công tång 2992 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[23] = {"Thiên Höa Li®u Nguyên (C¤p 5)", "Höa công tång 3280 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[24] = {"Thiên Höa Li®u Nguyên (C¤p 6)", "Höa công tång 3567 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[25] = {"Cu°ng Lôi Thiên Hàng (C¤p 1)", "Huy«n công tång 2128 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[26] = {"Cu°ng Lôi Thiên Hàng (C¤p 2)", "Huy«n công tång 2415 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[27] = {"Cu°ng Lôi Thiên Hàng (C¤p 3)", "Huy«n công tång 2703 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[28] = {"Cu°ng Lôi Thiên Hàng (C¤p 4)", "Huy«n công tång 2992 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[29] = {"Cu°ng Lôi Thiên Hàng (C¤p 5)", "Huy«n công tång 3280 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[30] = {"Cu°ng Lôi Thiên Hàng (C¤p 6)", "Huy«n công tång 3567 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[31] = {"K¸ch Ðµc Ôn D¸ch (C¤p 1)", "Ðµc công tång 2128 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[32] = {"K¸ch Ðµc Ôn D¸ch (C¤p 2)", "Ðµc công tång 2415 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[33] = {"K¸ch Ðµc Ôn D¸ch (C¤p 3)", "Ðµc công tång 2703 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[34] = {"K¸ch Ðµc Ôn D¸ch (C¤p 4)", "Ðµc công tång 2992 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[35] = {"K¸ch Ðµc Ôn D¸ch (C¤p 5)", "Ðµc công tång 3280 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[36] = {"K¸ch Ðµc Ôn D¸ch (C¤p 6)", "Ðµc công tång 3567 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[37] = {"Nµ Ðào Liên Kích (C¤p 1)", "Gia tång sát thß½ng lên 2746 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[38] = {"Nµ Ðào Liên Kích (C¤p 2)", "Gia tång sát thß½ng lên 3118 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[39] = {"Nµ Ðào Liên Kích (C¤p 3)", "Gia tång sát thß½ng lên 3490 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[40] = {"Nµ Ðào Liên Kích (C¤p 4)", "Gia tång sát thß½ng lên 3862 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[41] = {"Nµ Ðào Liên Kích (C¤p 5)", "Gia tång sát thß½ng lên 3931 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[42] = {"Nµ Ðào Liên Kích (C¤p 6)", "Gia tång sát thß½ng lên 4000 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	VoHon_Skill3[43] = {"Cß½ng Mãnh Tr÷ng Kích (C¤p 1)", "NgoÕi công tång 21858 Ði¬m"}
	VoHon_Skill3[44] = {"Cß½ng Mãnh Tr÷ng Kích (C¤p 2)", "NgoÕi công tång 24820 Ði¬m"}
	VoHon_Skill3[45] = {"Cß½ng Mãnh Tr÷ng Kích (C¤p 3)", "NgoÕi công tång 27778 Ði¬m"}
	VoHon_Skill3[46] = {"Cß½ng Mãnh Tr÷ng Kích (C¤p 4)", "NgoÕi công tång 30739 Ði¬m"}
	VoHon_Skill3[47] = {"Cß½ng Mãnh Tr÷ng Kích (C¤p 5)", "NgoÕi công tång 33702 Ði¬m"}
	VoHon_Skill3[48] = {"Cß½ng Mãnh Tr÷ng Kích (C¤p 6)", "NgoÕi công tång 36664 Ði¬m"}
	VoHon_Skill3[49] = {"Nhu Xà Ðµt T§p (C¤p 1)", "Nµi công tång 21858 Ði¬m"}
	VoHon_Skill3[50] = {"Nhu Xà Ðµt T§p (C¤p 2)", "Nµi công tång 24820 Ði¬m"}
	VoHon_Skill3[51] = {"Nhu Xà Ðµt T§p (C¤p 3)", "Nµi công tång 27778 Ði¬m"}
	VoHon_Skill3[52] = {"Nhu Xà Ðµt T§p (C¤p 4)", "Nµi công tång 30739 Ði¬m"}
	VoHon_Skill3[53] = {"Nhu Xà Ðµt T§p (C¤p 5)", "Nµi công tång 33702 Ði¬m"}
	VoHon_Skill3[54] = {"Nhu Xà Ðµt T§p (C¤p 6)", "Nµi công tång 36664 Ði¬m"}
	VoHon_Skill3[55] = {"Hàn Bång Xuyên ThÑ (C¤p 1)", "Bång công tång 2128 Ði¬m"}
	VoHon_Skill3[56] = {"Hàn Bång Xuyên ThÑ (C¤p 2)", "Bång công tång 2415 Ði¬m"}
	VoHon_Skill3[57] = {"Hàn Bång Xuyên ThÑ (C¤p 3)", "Bång công tång 2703 Ði¬m"}
	VoHon_Skill3[58] = {"Hàn Bång Xuyên ThÑ (C¤p 4)", "Bång công tång 2992 Ði¬m"}
	VoHon_Skill3[59] = {"Hàn Bång Xuyên ThÑ (C¤p 5)", "Bång công tång 3280 Ði¬m"}
	VoHon_Skill3[60] = {"Hàn Bång Xuyên ThÑ (C¤p 6)", "Bång công tång 3567 Ði¬m"}
	VoHon_Skill3[61] = {"Li®t Di­m Chß¾c Thân (C¤p 1)", "Höa công tång 2128 Ði¬m"}
	VoHon_Skill3[62] = {"Li®t Di­m Chß¾c Thân (C¤p 2)", "Höa công tång 2415 Ði¬m"}
	VoHon_Skill3[63] = {"Li®t Di­m Chß¾c Thân (C¤p 3)", "Höa công tång 2703 Ði¬m"}
	VoHon_Skill3[64] = {"Li®t Di­m Chß¾c Thân (C¤p 4)", "Höa công tång 2992 Ði¬m"}
	VoHon_Skill3[65] = {"Li®t Di­m Chß¾c Thân (C¤p 5)", "Höa công tång 3280 Ði¬m"}
	VoHon_Skill3[66] = {"Li®t Di­m Chß¾c Thân (C¤p 6)", "Höa công tång 3567 Ði¬m"}
	VoHon_Skill3[67] = {"Thiên Lôi Oanh Ðính (C¤p 1)", "Huy«n công tång 2128 Ði¬m"}
	VoHon_Skill3[68] = {"Thiên Lôi Oanh Ðính (C¤p 2)", "Huy«n công tång 2415 Ði¬m"}
	VoHon_Skill3[69] = {"Thiên Lôi Oanh Ðính (C¤p 3)", "Huy«n công tång 2703 Ði¬m"}
	VoHon_Skill3[70] = {"Thiên Lôi Oanh Ðính (C¤p 4)", "Huy«n công tång 2992 Ði¬m"}
	VoHon_Skill3[71] = {"Thiên Lôi Oanh Ðính (C¤p 5)", "Huy«n công tång 3280 Ði¬m"}
	VoHon_Skill3[72] = {"Thiên Lôi Oanh Ðính (C¤p 6)", "Huy«n công tång 3567 Ði¬m"}
	VoHon_Skill3[73] = {"Vø Hü Thñc Ðµc (C¤p 1)", "Ðµc công tång 2128 Ði¬m"}
	VoHon_Skill3[74] = {"Vø Hü Thñc Ðµc (C¤p 2)", "Ðµc công tång 2415 Ði¬m"}
	VoHon_Skill3[75] = {"Vø Hü Thñc Ðµc (C¤p 3)", "Ðµc công tång 2703 Ði¬m"}
	VoHon_Skill3[76] = {"Vø Hü Thñc Ðµc (C¤p 4)", "Ðµc công tång 2992 Ði¬m"}
	VoHon_Skill3[77] = {"Vø Hü Thñc Ðµc (C¤p 5)", "Ðµc công tång 3280 Ði¬m"}
	VoHon_Skill3[78] = {"Vø Hü Thñc Ðµc (C¤p 6)", "Ðµc công tång 3567 Ði¬m"}
	VoHon_Skill3[79] = {"Lôi Ðình Mãnh Kích (C¤p 1)", "Gia tång sát thß½ng lên 2746 Ði¬m"}
	VoHon_Skill3[80] = {"Lôi Ðình Mãnh Kích (C¤p 2)", "Gia tång sát thß½ng lên 3118 Ði¬m"}
	VoHon_Skill3[81] = {"Lôi Ðình Mãnh Kích (C¤p 3)", "Gia tång sát thß½ng lên 3490 Ði¬m"}
	VoHon_Skill3[82] = {"Lôi Ðình Mãnh Kích (C¤p 4)", "Gia tång sát thß½ng lên 3862 Ði¬m"}
	VoHon_Skill3[83] = {"Lôi Ðình Mãnh Kích (C¤p 5)", "Gia tång sát thß½ng lên 3931 Ði¬m"}
	VoHon_Skill3[84] = {"Lôi Ðình Mãnh Kích (C¤p 6)", "Gia tång sát thß½ng lên 4000 Ði¬m"}
-- 40
local VoHon_CamTinh = {"ÐÆng c¤p hþp thành 5 là có th¬ khai phong!","C¥m tinh: Phong, kh¡c chª ð¸a, b¸ höa kh¡c chª.","C¥m tinh: Th±, kh¡c chª thüy, b¸ phong kh¡c chª.","C¥m tinh: Thüy, kh¡c chª höa, b¸ ð¸a kh¡c chª.","C¥m tinh: Höa, kh¡c chª phong, b¸ thüy kh¡c chª."}
local nLPGemMsg = {} --ºìÂÌÀ¶»Æ
nLPGemMsg["A"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Gi¾i HÕn Sinh Lñc","Gi¾i hÕn sinh lñc +",2069,210}
nLPGemMsg["B"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Cß¶ng Lñc","Cß¶ng Lñc +",20,2}
nLPGemMsg["C"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Nµi Lñc","Nµi Lñc +",20,2}
nLPGemMsg["D"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Th¬ Lñc","Th¬ Lñc +",20,2}
nLPGemMsg["E"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Trí Lñc","Trí Lñc +",20,2}
nLPGemMsg["F"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Thân Pháp","Thân Pháp +",20,2}
nLPGemMsg["G"]={"#-55#GThanh Long Bäo Châu - Bång Công","Bång Công +",25,3}
nLPGemMsg["H"]={"#-55#GThanh Long Bäo Châu - Höa Công","Höa Công +",25,3}
nLPGemMsg["I"]={"#-55#GThanh Long Bäo Châu - Huy«n Công","Huy«n Công +",25,3}
nLPGemMsg["J"]={"#-55#GThanh Long Bäo Châu - Ðµc Công","Ðµc Công +",25,3}
nLPGemMsg["K"]={"#-54#BHuy«n Vû Bäo Châu - Kháng Bång","Kháng Bång +",4,1}
nLPGemMsg["L"]={"#-54#BHuy«n Vû Bäo Châu - Kháng Höa","Kháng Höa +",4,1}
nLPGemMsg["M"]={"#-54#BHuy«n Vû Bäo Châu - Kháng Huy«n","Kháng Huy«n + ",4,1}
nLPGemMsg["N"]={"#-54#BHuy«n Vû Bäo Châu - Kháng Ðµc","Kháng Ðµc + ",4,1}
nLPGemMsg["O"]={"#-56#YBÕch H± Bäo Châu - Nµi công c½ bän","Nµi công c½ bän + ",148,24}
nLPGemMsg["P"]={"#-56#YBÕch H± Bäo Châu - NgoÕi công c½ bän","NgoÕi công c½ bän + ",148,24}
nLPGemMsg["Q"]={"#-56#YBÕch H± Bäo Châu - Nµi Thü","Nµi Thü +",162,28}
nLPGemMsg["R"]={"#-56#YBÕch H± Bäo Châu - NgoÕi Thü","NgoÕi Thü +",162,28}
nLPGemMsg["S"]={"#-56#YBÕch H± Bäo Châu - Chính Xác","Chính Xác +",155,26}
nLPGemMsg["T"]={"#-56#YBÕch H± Bäo Châu - Né Tránh","Né Tránh +",42,10}

local g_pos1;
local g_pos2;
local g_PurpleColor = "#c9107e1";
local g_BlueColor   = "#c00ccff";
local g_YellowColor = "#cfeff95";
local g_GreenColor	= "#c5bc257";
local g_Stars;

local g_nUnlockingTimeNeeded = 259200;
local ShopTime = 0
function GlobalWuhunAuthor()
	if string.find(SuperTooltips:GetTypeDesc(), "Võ H°n") then
		if SuperTooltips:GetAuthorInfo() then
			return string.sub(SuperTooltips:GetAuthorInfo(),9,50);
		else
			return "No_Author";
		end
	else
		return "No_Author";
	end
end
function g_GetUnlockingStr ( nUnlockElapsedTime )
	if nUnlockElapsedTime >= 235930000 then
		nUnlockElapsedTime = nUnlockElapsedTime - 235930000;
		--hd add fix hien thi thoi gian khoa 25/6/2014
	end
	local nLeftTime = g_nUnlockingTimeNeeded - nUnlockElapsedTime;
	local strLeftTime = "";

	if( nLeftTime <= 0 ) then
		strLeftTime = "Giäi khóa thành công! Xin ðång nh§p lÕi ho£c di chuy¬n sang vùng ð¤t khác m¾i có th¬ giäi khóa ðßþc";
	else
		nLeftTime = math.ceil( nLeftTime/3600 );
		if( nLeftTime >= 24 ) then
			strLeftTime = ""..math.floor(nLeftTime/24).." Ngày";
			nLeftTime = math.mod(nLeftTime,24);
		end
		if( nLeftTime > 0 ) then
			strLeftTime = strLeftTime.." "..nLeftTime.."  gi¶";
		end

		strLeftTime = strLeftTime.." sau chính thÑc giäi khóa";
	end

	return strLeftTime;
end

function SuperTooltip_PreLoad()
	this:RegisterEvent("SHOW_SUPERTOOLTIP");
	this:RegisterEvent("UPDATE_SUPERTOOLTIP");
	this:RegisterEvent("UNIT_MENPAI");
	this:RegisterEvent("UI_COMMAND");
end

function SuperTooltip_OnLoad()
	SuperTooltip_StaticPart_Money:SetClippedByParent(0);
	SuperTooltip_StaticPart_Money_JiaoZi:SetClippedByParent(0);
	g_Stars={
				SuperTooltip_StaticPart_Star1,
				SuperTooltip_StaticPart_Star2,
				SuperTooltip_StaticPart_Star3,
				SuperTooltip_StaticPart_Star4,
				SuperTooltip_StaticPart_Star5,
				SuperTooltip_StaticPart_Star6,
				SuperTooltip_StaticPart_Star7,
				SuperTooltip_StaticPart_Star8,
				SuperTooltip_StaticPart_Star9,
		};
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	--AxTrace(0, 2, "LoadSuperTooltips");
end
local JianDingPos = -1
local g_StarsNum = 0;

function SuperTooltip_OnEvent(event)

--	SuperTooltip_StaticPart_Money:Hide();
	if(event == "SHOW_SUPERTOOLTIP") then
		if( arg0 == "1" and SuperTooltips:IsPresent()) then

			SuperTooltips:SendAskItemInfoMsg();
			if(SuperTooltip_Update()==1) then
				g_pos1, g_pos2 = _SuperTooltip_:PositionSelf(arg2, arg3, arg4, arg5);
				this:Show();
			end;
			return;
		else
			this:Hide();
			return;

		end
	end

	if(event == "UPDATE_SUPERTOOLTIP") then
		if(this:IsVisible() and SuperTooltips:IsPresent()) then
			SuperTooltip_Update();
			_SuperTooltip_:PositionSelf(0, 0, g_pos1, g_pos2);
			return;
		end;
	end
	if (event == "UI_COMMAND") and tonumber(arg0) == 20200314 then
	    JianDingPos = tonumber(arg1)
	end	

end

function SuperTooltip_Update() --!!!reloadscript =SuperTooltip
		-- ÏÈÇå¿ÕÒÔÇ°ÏÔÊ¾µÄÎÄ×Ö
		SuperTooltip_ClearText();

		local SuperTooltip_Title = SuperTooltips:GetTitle()
		if string.sub(SuperTooltip_Title,1,8) == "#cff0000" then
			if string.sub(SuperTooltip_Title,10,13) == "Th¥n" then
				local GodWP1 = string.sub(SuperTooltip_Title, 1, 8)
				local GodWP2 = string.sub(SuperTooltip_Title, 16, string.len(SuperTooltip_Title))
				SuperTooltip_Title = GodWP1..GodWP2;
			end
		end
		local nLPType = 0
		local nBCType = 0
		local IconName = SuperTooltips:GetIconName()
		local typeDesc = SuperTooltips:GetTypeDesc();
		local nGemHoleCounts = SuperTooltips:GetGemHoleCounts();
		local nMoney1, szMoneyDesc1 = SuperTooltips:GetMoney1();
		local nMoney2, szMoneyDesc2 = SuperTooltips:GetMoney2();
		local szPropertys = SuperTooltips:GetPropertys();
		local szAuthor = SuperTooltips:GetAuthorInfo();
		local szExplain = SuperTooltips:GetExplain();
		local Gem_Fen = GetGemGrade(szAuthor)
		local ItemTitle = SuperTooltips:GetTitle()
		-- local IsVoHon,SkillPlus = GetThongTinVoHon()
		-- ThongBao(IsVoHon)
		if typeDesc then
			if string.find(typeDesc, "Võ H°n") then
				VoHon.Is = 1;
				if string.find(SuperTooltip_Title, "Lßu Ly Di­m") then
					VoHon.Type = 1;
				end
				if string.find(SuperTooltip_Title, "Ngñ Dao Bàn") then
					VoHon.Type = 2;
				end
				if not szAuthor then
					VoHon.Level = 1;
					VoHon.Exp = "#cC8B88EKinh nghi®m: 0/1500";
					VoHon.TrThanh = "#cff6633Ði¬m trß·ng thành: 500 (S½ c¤p)";
					if VoHon.Type == 1 then
						VoHon.CuongLuc = "Cß¶ng lñc +3 (Cß¶ng lñc ban ð¥u: 3)"; -- !!!reloadscript =SuperTooltip
						VoHon.NoiLuc = "Nµi lñc +2 (Nµi lñc ban ð¥u: 2)";
						VoHon.TheLuc = "Th¬ lñc +2 (Th¬ lñc ban ð¥u: 2)";
						VoHon.TriLuc = "Trí lñc +2 (Trí lñc ban ð¥u: 2)";
						VoHon.ThanPhap = "Thân pháp +2 (Thân pháp ban ð¥u: 2)";
					end
					if VoHon.Type == 2 then
						VoHon.CuongLuc = "Cß¶ng lñc +2 (Cß¶ng lñc ban ð¥u: 2)";
						VoHon.NoiLuc = "Nµi lñc +3 (Nµi lñc ban ð¥u: 3)";
						VoHon.TheLuc = "Th¬ lñc +2 (Th¬ lñc ban ð¥u: 2)";
						VoHon.TriLuc = "Trí lñc +2 (Trí lñc ban ð¥u: 2)";
						VoHon.ThanPhap = "Thân pháp +2 (Thân pháp ban ð¥u: 2)";
					end
					VoHon.BaseValue = "#r#cffcc00"..VoHon.CuongLuc.."#r"..VoHon.NoiLuc.."#r"..VoHon.TheLuc.."#r"..VoHon.TriLuc.."#r"..VoHon.ThanPhap;
					VoHon.HopThanh = "#r#cff6633ÐÆng c¤p hþp thành: 1";
					VoHon.SlotLevel = "#r#cff66ccS¯ khung thuµc tính m· rµng: 0";
					VoHon.OptionStr = "";
					VoHon.SkillStr = "";
					VoHon.CamTinh = "#r#c66ccff"..VoHon_CamTinh[1];
				else
					VoHon.Author = string.sub(szAuthor,9,65); --Del Color--

					VoHon.Level = tonumber(string.sub(VoHon.Author,1,3));
					VoHon.Exp = "#cC8B88EKinh nghi®m: "..tonumber(string.sub(VoHon.Author,4,8)).."/"..VoHon_Exp[VoHon.Level][1];
					VoHon.Base = tonumber(string.sub(VoHon.Author,9,9)) - 5;
					VoHon.TrThanh = "#cff6633Ði¬m trß·ng thành: "..string.sub(VoHon.Author,9,11).." ("..VoHon_Base[VoHon.Base+1]..")";
					if VoHon.Type == 1 then
						VoHon.CuongLuc = "Cß¶ng lñc +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 1].." (Cß¶ng lñc ban ð¥u: "..VoHon_Property[VoHon.Level][1]..")";
						VoHon.NoiLuc = "Nµi lñc +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 2].." (Nµi lñc ban ð¥u: "..VoHon_Property[VoHon.Level][2]..")";
						VoHon.TheLuc = "Th¬ lñc +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 3].." (Th¬ lñc ban ð¥u: "..VoHon_Property[VoHon.Level][3]..")";
						VoHon.TriLuc = "Trí lñc +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 4].." (Trí lñc ban ð¥u: "..VoHon_Property[VoHon.Level][4]..")";
						VoHon.ThanPhap = "Thân pháp +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 5].." (Thân pháp ban ð¥u: "..VoHon_Property[VoHon.Level][5]..")";
					end
					if VoHon.Type == 2 then
						VoHon.CuongLuc = "Cß¶ng lñc +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 2].." (Cß¶ng lñc ban ð¥u: "..VoHon_Property[VoHon.Level][2]..")";
						VoHon.NoiLuc = "Nµi lñc +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 1].." (Nµi lñc ban ð¥u: "..VoHon_Property[VoHon.Level][1]..")";
						VoHon.TheLuc = "Th¬ lñc +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 3].." (Th¬ lñc ban ð¥u: "..VoHon_Property[VoHon.Level][3]..")";
						VoHon.TriLuc = "Trí lñc +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 4].." (Trí lñc ban ð¥u: "..VoHon_Property[VoHon.Level][4]..")";
						VoHon.ThanPhap = "Thân pháp +"..VoHon_Property[VoHon.Level][VoHon.Base * 5 + 5].." (Thân pháp ban ð¥u: "..VoHon_Property[VoHon.Level][5]..")";
					end
					VoHon.BaseValue = "#r#cffcc00"..VoHon.CuongLuc.."#r"..VoHon.NoiLuc.."#r"..VoHon.TheLuc.."#r"..VoHon.TriLuc.."#r"..VoHon.ThanPhap;
					VoHon.HopThanh = "#r#cff6633ÐÆng c¤p hþp thành: "..string.sub(VoHon.Author,12,12);
					VoHon.SlotLevel = "#r#cff66ccS¯ khung thuµc tính m· rµng: "..string.sub(VoHon.Author,13,13);
					
					VoHon.OptionStr = "";
					VoHon.Option = string.sub(VoHon.Author,14,16);
					if VoHon.Option ~= "---" then
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..VoHon_Option[tonumber(VoHon.Option)][1]..VoHon_Option[tonumber(VoHon.Option)][VoHon.Base+2];
					end
					VoHon.Option = string.sub(VoHon.Author,17,19);
					if VoHon.Option ~= "---" then
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..VoHon_Option[tonumber(VoHon.Option)][1]..VoHon_Option[tonumber(VoHon.Option)][VoHon.Base+2];
					end
					VoHon.Option = string.sub(VoHon.Author,20,22);
					if VoHon.Option ~= "---" then
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..VoHon_Option[tonumber(VoHon.Option)][1]..VoHon_Option[tonumber(VoHon.Option)][VoHon.Base+2];
					end
					VoHon.Option = string.sub(VoHon.Author,23,25);
					if VoHon.Option ~= "---" then
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..VoHon_Option[tonumber(VoHon.Option)][1]..VoHon_Option[tonumber(VoHon.Option)][VoHon.Base+2];
					end
					VoHon.Option = string.sub(VoHon.Author,26,28);
					if VoHon.Option ~= "---" then
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..VoHon_Option[tonumber(VoHon.Option)][1]..VoHon_Option[tonumber(VoHon.Option)][VoHon.Base+2];
					end
					VoHon.Option = string.sub(VoHon.Author,29,31);
					if VoHon.Option ~= "---" then
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..VoHon_Option[tonumber(VoHon.Option)][1]..VoHon_Option[tonumber(VoHon.Option)][VoHon.Base+2];
					end
					VoHon.Option = string.sub(VoHon.Author,32,34);
					if VoHon.Option ~= "---" then
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..VoHon_Option[tonumber(VoHon.Option)][1]..VoHon_Option[tonumber(VoHon.Option)][VoHon.Base+2];
					end
					
					VoHon.SkillStr = "";
					VoHon.Skill = string.sub(VoHon.Author,35,36);
					if VoHon.Skill ~= "--" then
						VoHon.SkillStr = "#r#cff6633KÛ nång võ h°n lînh ngµ: ";
						VoHon.Skill = tonumber(VoHon.Skill);
						VoHon.SkillStr = VoHon.SkillStr.."#r#c009933"..VoHon_Skill1[VoHon.Skill][1].."#r#ccccccc"..VoHon_Skill1[VoHon.Skill][2];
					end
					VoHon.Skill = string.sub(VoHon.Author,37,39);
					if VoHon.Skill ~= "---" then
						VoHon.Skill = tonumber(VoHon.Skill);
						VoHon.SkillStr = VoHon.SkillStr.."#r#c009933"..VoHon_Skill2[VoHon.Skill][1].."#r#ccccccc"..VoHon_Skill2[VoHon.Skill][2];
					end
					VoHon.Skill = string.sub(VoHon.Author,40,41);
					if VoHon.Skill ~= "--" then
						VoHon.Skill = tonumber(VoHon.Skill);
						VoHon.SkillStr = VoHon.SkillStr.."#r#c009933"..VoHon_Skill3[VoHon.Skill][1].."#r#ccccccc"..VoHon_Skill3[VoHon.Skill][2];
					end
					VoHon.CamTinh = "#r#c66ccff"..VoHon_CamTinh[tonumber(string.sub(VoHon.Author,42,42))+1];
				end
				if szAuthor ~= nil then -- !!!reloadscript =SuperTooltip
					local WGActivate = string.sub(szAuthor,51,51)
					if WGActivate == "0" then
						VoHon.Property = VoHon.TrThanh..VoHon.BaseValue..VoHon.HopThanh..VoHon.SlotLevel..VoHon.OptionStr..VoHon.SkillStr..VoHon.CamTinh.."#r";
					else
						local WGattr = tonumber(string.sub(szAuthor,52,55))
						local strwg = ""
						local attrwg = {}
						attrwg["1"] = "#rÐµc công + "..WGattr
						attrwg["2"] = "#rBång công + "..WGattr
						attrwg["3"] = "#rHöa Công + "..WGattr
						attrwg["4"] = "#rHuy«n công + "..WGattr
						attrwg["5"] = "#rTh¬ lñc + "..WGattr
						attrwg["6"] = "#rThân pháp + "..WGattr
						strwg = attrwg[WGActivate]
						VoHon.Property = VoHon.TrThanh..VoHon.BaseValue..strwg..VoHon.HopThanh..VoHon.SlotLevel..VoHon.OptionStr..VoHon.SkillStr..VoHon.CamTinh.."#r";						
					end
				else
					VoHon.Property = VoHon.TrThanh..VoHon.BaseValue..VoHon.HopThanh..VoHon.SlotLevel..VoHon.OptionStr..VoHon.SkillStr..VoHon.CamTinh.."#r";
				end
				-- VoHon.Property = VoHon.TrThanh..VoHon.BaseValue..VoHon.HopThanh..VoHon.SlotLevel..VoHon.OptionStr..VoHon.SkillStr..VoHon.CamTinh.."#r";
				if string.find(szPropertys,"#cccffffÐã ðßþc c¯ ð¸nh #r") then
					szPropertys = string.gsub(szPropertys,"#cccffffÐã ðßþc c¯ ð¸nh #r","#cccffffÐã ðßþc c¯ ð¸nh #r"..VoHon.Property);
				elseif string.find(szPropertys,"#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r") then
					szPropertys = string.gsub(szPropertys,"#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r","#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r"..VoHon.Property);
				else
					szPropertys = VoHon.Property..szPropertys;
				end				
			elseif string.find(typeDesc,"WuhunSkill") then
				VoHon.IsSkill = 1;
			end
			if typeDesc == "#cffcc99Th¶i Trang" or typeDesc == "#cffcc99Thú CßÞi" then -- !!!reloadscript =SuperTooltip
				if not szAuthor then
					if tonumber(ShopTime) == 0 then
						szPropertys = szPropertys.."#c33ffccHÕn dùng vînh vi­n"
					else
						szPropertys = szPropertys.."Th¶i gian sØ døng "..ShopTime.." ngày k¬ t× khi nh§n ðßþc"
					end
				else
					local ItemTime = tonumber(string.sub(szAuthor,9,18))
					local AttrHp = string.sub(szAuthor,19,19)
					local AttrAll = string.sub(szAuthor,24,24)
					local nAttrHp = tonumber(string.sub(szAuthor,20,23))
					local nAttrAll = tonumber(string.sub(szAuthor,25,26))
					if ItemTime == 0 then
						if AttrHp == "A" then
							if nAttrHp > 0 then
								szPropertys = szPropertys.."#YMáu lên gi¾i hÕng + "..nAttrHp
							end
						end
						if AttrAll == "Z" then
							if nAttrAll > 0 then
								szPropertys = szPropertys.."#r#YCß¶ng lñc +"..nAttrAll
								szPropertys = szPropertys.."#r#YNµi lñc +"..nAttrAll
								szPropertys = szPropertys.."#r#YTh¬ lñc +"..nAttrAll
								szPropertys = szPropertys.."#r#YTrí lñc +"..nAttrAll
								szPropertys = szPropertys.."#r#YThân pháp +"..nAttrAll
							end
						end		
						szPropertys = szPropertys.."#c33ffcc#rHÕn dùng vînh vi­n"
					else
						if AttrHp == "A" then
							if nAttrHp > 0 then
								szPropertys = szPropertys.."#YMáu lên gi¾i hÕng + "..nAttrHp
							end
						end
						if AttrAll == "Z" then
							if nAttrAll > 0 then
								szPropertys = szPropertys.."#r#YCß¶ng lñc +"..nAttrAll
								szPropertys = szPropertys.."#r#YNµi lñc +"..nAttrAll
								szPropertys = szPropertys.."#r#YTh¬ lñc +"..nAttrAll
								szPropertys = szPropertys.."#r#YTrí lñc +"..nAttrAll
								szPropertys = szPropertys.."#r#YThân pháp +"..nAttrAll
							end
						end
						local Time,nTime = GetItemTime()
						if nTime <= 82800 then
							if nTime <= 3600 then
								szPropertys = szPropertys.."#r#c33ffccV§t ph¦m còn có th¬ sØ døng trong "..Time.." phút"
							else
								szPropertys = szPropertys.."#r#c33ffccV§t ph¦m còn có th¬ sØ døng trong "..Time.." gi¶"
							end
						else
							szPropertys = szPropertys.."#r#c33ffccV§t ph¦m còn có th¬ sØ døng trong "..Time.." ngày"
						end
					end
				end
				szAuthor = nil;
			end
			-- Xiulian
			if( typeDesc ~= nil) then 
				if string.find(typeDesc, "XL_BOOK") ~= nil or string.find(typeDesc, "XL_MIJI") ~= nil then
					local showattr = GetShowLevelTuLuyen(SuperTooltips:GetTitle())
					szPropertys = showattr;
					typeDesc = SuperTooltips:GetTitle()
				end
			end
			-- lenh bai
			if typeDesc ~= nil and szPropertys ~= nil then
				local Pos1_LP,Pos2_LP = string.find(typeDesc, "LP_")
				if Pos1_LP ~= nil and Pos2_LP ~= nil then
					local ShowLpPr,QualLp = GetLingPaiProperty(szAuthor)					
					local sPos1, ePos1 = string.find(szPropertys, "# LP=")
					if sPos1 ~=nil and ePos1 ~= nil then
						local str = string.sub(szPropertys,ePos1+1,ePos1+8)
						szPropertys= string.gsub(szPropertys,"# LP="..str,""..ShowLpPr)
					end
					SuperTooltip_ShowStar(QualLp)
					typeDesc = "#cC8B88EBang Hµi L®nh Bài"
					nLPType = 1
					szAuthor = nil;					
				end
			end
		end
		-- Long Van
		if( szPropertys ~= nil) then 
			if typeDesc == "#cffcc99Long Vån" then -- !!!reloadscript =SuperTooltip
				local LwGrInfo = GetGrowLevelLongWenInfo(szAuthor)
				local LwData = GetLongWenInfoData(szAuthor)
				if string.find(szPropertys,"#c00ccffÐã ðßþc tÕc kh¡c #r") ~= nil then
					szPropertys = string.gsub(szPropertys, "#c00ccffÐã ðßþc tÕc kh¡c", "#c00ccffÐã ðßþc tÕc kh¡c".."#r"..LwGrInfo);
				elseif string.find(szPropertys,"#cccffffÐã ðßþc c¯ ð¸nh") ~= nil then
					szPropertys = string.gsub(szPropertys, "#cccffffÐã ðßþc c¯ ð¸nh", "#cccffffÐã ðßþc c¯ ð¸nh".."#r"..LwGrInfo);
				elseif string.find(szPropertys,"#cccffffKhi nh§n ðã ðßþc c¯ ð¸nh") ~= nil then
					szPropertys = string.gsub(szPropertys, "#cccffffKhi nh§n ðã ðßþc c¯ ð¸nh", "#cccffffKhi nh§n ðã ðßþc c¯ ð¸nh".."#r"..LwGrInfo);
				elseif string.find(szPropertys,"#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh") ~= nil then
					szPropertys = string.gsub(szPropertys, "#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh", "#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh".."#r"..LwGrInfo);
				else
					szPropertys = LwGrInfo.."#r"..szPropertys;
				end
				local sPos1, ePos1 = string.find(szPropertys, "# WLemId=")
				if sPos1 ~=nil and ePos1 ~= nil then 
					local str = string.sub(szPropertys,ePos1+1,ePos1+8)	
					szPropertys= string.gsub(szPropertys,"# WLemId="..str,""..LwData)				
				end
			end
		end	
		local LS_Pos1,LS_Pos2 = string.find(ItemTitle, "Bäo Châu-")
		if  LS_Pos1 ~= nil and LS_Pos2 ~= nil then
			if szAuthor ~= nil then
				local starpos1,endpos1,nLSLevel = string.find(szAuthor,"&RS(%w%w)")
				if starpos1 ~= nil and  endpos1 ~= nil then
					szPropertys = szPropertys.."#c009933C¤p trß·ng thành: "..tonumber(nLSLevel).."\n"
					local LS_Sign = string.sub(typeDesc,string.len(typeDesc),string.len(typeDesc))
					local nFinalAdd_LS = nLPGemMsg[LS_Sign][3]
					for i = 1,tonumber(nLSLevel)-1 do
						nFinalAdd_LS = nFinalAdd_LS + nLPGemMsg[LS_Sign][4]
					end
					szPropertys = szPropertys.."#c0066ffKhäm : "..nLPGemMsg[LS_Sign][2]..nFinalAdd_LS.."\n"
					szPropertys = szPropertys..Gem_Fen
				end
			else
				szPropertys = szPropertys.."#c009933C¤p trß·ng thành: 1".."\n"
				local LS_Sign = string.sub(typeDesc,string.len(typeDesc),string.len(typeDesc))
				szPropertys = szPropertys.."#cfabf8fKhäm : "..nLPGemMsg[LS_Sign][2]..nLPGemMsg[LS_Sign][3].."\n"
				szPropertys = szPropertys..Gem_Fen
			end
			typeDesc = "#HTÑ Tßþng Bäo Châu"
			nBCType = 1
			szAuthor = nil;	
		end
		if szAuthor ~= nil then
			local DwType1,Type1Lv,Type1LvNow,DwType2,Type2Lv,Type2LvNow = GetDieuVanData(szAuthor)
			if DwType1 ~= "0" then
				local DwData,DwIcons = GetDieuVanInfo(szAuthor)
				SuperTooltip_StaticPart_DW:SetProperty("Image", "set:TattooShow image:"..DwIcons);
				SuperTooltip_StaticPart_DW:Show();
				if string.find(szPropertys,"#c00ccffÐã ðßþc tÕc kh¡c #r") ~= nil then
					szPropertys = string.gsub(szPropertys, "#c00ccffÐã ðßþc tÕc kh¡c", "#c00ccffÐã ðßþc tÕc kh¡c".."#r"..DwData);
				elseif string.find(szPropertys,"#cccffffÐã ðßþc c¯ ð¸nh") ~= nil then
					szPropertys = string.gsub(szPropertys, "#cccffffÐã ðßþc c¯ ð¸nh", "#cccffffÐã ðßþc c¯ ð¸nh".."#r"..DwData);
				elseif string.find(szPropertys,"#cccffffKhi nh§n ðã ðßþc c¯ ð¸nh") ~= nil then
					szPropertys = string.gsub(szPropertys, "#cccffffKhi nh§n ðã ðßþc c¯ ð¸nh", "#cccffffKhi nh§n ðã ðßþc c¯ ð¸nh".."#r"..DwData);
				elseif string.find(szPropertys,"#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh") ~= nil then
					szPropertys = string.gsub(szPropertys, "#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh", "#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh".."#r"..DwData);
				else
					szPropertys = DwData.."#r"..szPropertys;
				end
				szAuthor = nil;
			end
			if DwType1 == "0" then
				szAuthor = nil;
			end
		end
		
		-- !!!reloadscript =SuperTooltip
		-- end long van 
		local unLockingElapsedTime	= SuperTooltips:GetPUnlockElapsedTime();
		local IsProtectd	= SuperTooltips:GetDesc5();
		local nYuanbaotrade = SuperTooltips:GetYuanbaoTradeFlag();
		local nGoodsProtect = 0;--SuperTooltips:GetGoodsProtect_Goods();
		----------------------------------------------------------------------
		--ÏÔÊ¾¾²Ì¬Í·
		local toDisplay = "";
		
		if(SuperTooltip_Title~="" and IconName~="")then
			toDisplay = toDisplay .."SuperTooltip_PageHeader";
		end

		--Ê£Óà½âËøÊ±¼ä
		if( IsProtectd == "1" and unLockingElapsedTime ~= 0) then
			toDisplay = toDisplay .. ";SuperTooltip_UnlockingTimePart";
		end


		--¼ÓÉÏÀàÐÍÃèÊö
		if( typeDesc ~= nil and VoHon.IsSkill == 0) then
			toDisplay = toDisplay .. ";SuperTooltip_ShortDesc";
		end

		--Ôª±¦½»Ò×
		if (nYuanbaotrade == 1) then
			toDisplay = toDisplay .. ";SuperTooltip_StaticPart_Yuanbaojiaoyi";
			SuperTooltip_StaticPart_Yuanbaojiaoyi:SetText("#c00ff00 Giao d¸ch Nguyên Bäo");
		end

		--±¦Ê¯²¿·Ö
		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0 ) then
			toDisplay = toDisplay .. ";SuperTooltip_GemPart";
		end
		--½ðÇ®1
		if( nMoney1 ~= nil) then
			toDisplay = toDisplay .. ";SuperTooltip_MoneyPart";
		end

		--½ðÇ®2
		if(nMoney2 ~= nil) then
			toDisplay = toDisplay .. ";SuperTooltip_MoneyPart_2";
		end

		--¸ß¼¶±£»¤
		if nGoodsProtect == 1 then
			toDisplay = toDisplay .. ";SuperTooltip_Protect_Text";
		end

		--ÊôÐÔ
		if(szPropertys ~= nil) then
			toDisplay = toDisplay .. ";SuperTooltip_Property";
		end
		--local nAuthor = string.sub(szAuthor,1,10)		
		-- if nAuthor == "17" then
			-- toDisplay = toDisplay .. ";SuperTooltip_Manufacturer_Frame";
		-- end
		--×÷Õß
		if(szAuthor ~= nil) and (VoHon.Is ~= 1) then
			toDisplay = toDisplay .. ";SuperTooltip_Manufacturer_Frame";
		end

		--ÏêÏ¸½âÊÍ
		toDisplay = toDisplay .. ";SuperTooltip_Explain";

		--ÏÔÊ¾×é¼þÄÚÈÝ
		if(toDisplay=="") then
			this:Hide();
			return 0;
		end;
		AxTrace( 8,0,toDisplay );
		_SuperTooltip_:SetProperty("PageElements",  toDisplay);

		----------------------------------------------------------------------
		--ÏÔÊ¾ÐÂµÄÄÚÈÝ
		SuperTooltip_StaticPart_Title:SetText(SuperTooltip_Title);
		if string.find(SuperTooltip_Title, "Thú CßÞi: ") then
			SuperTooltip_StaticPart_Item1:SetText(string.gsub(SuperTooltips:GetDesc1()," v§t ph¦m",""))
		elseif VoHon.Type == 1 then
			SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
			if VoHon.Level > Player:GetData("LEVEL") then
				SuperTooltip_StaticPart_Item2:SetText("#cff0000C¤p: "..VoHon.Level);
			else
				SuperTooltip_StaticPart_Item2:SetText("#cC8B88EC¤p: "..VoHon.Level);
			end
			local StrNum = string.gsub(SuperTooltips:GetDesc2(),"Ðµ b«n: ","")
			SuperTooltip_StaticPart_Item3:SetText("#cFF0000Th÷ m®nh: "..StrNum);
			SuperTooltip_StaticPart_Item4:SetText(VoHon.Exp);
		elseif VoHon.Type == 2 then
			SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
			if VoHon.Level > Player:GetData("LEVEL") then
				SuperTooltip_StaticPart_Item2:SetText("#cff0000C¤p: "..VoHon.Level);
			else
				SuperTooltip_StaticPart_Item2:SetText("#cC8B88EC¤p: "..VoHon.Level);
			end
			local StrNum = string.gsub(SuperTooltips:GetDesc2(),"Ðµ b«n: ","")
			SuperTooltip_StaticPart_Item3:SetText("#cFF0000Th÷ m®nh: "..StrNum);			
			SuperTooltip_StaticPart_Item4:SetText(VoHon.Exp);
		elseif nLPType == 1 then
			SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
			SuperTooltip_StaticPart_Item2:SetText("#cC8B88EÐµ B«n:200/200");				
			SuperTooltip_StaticPart_Item3:SetText("#cC8B88ES¯ l¥n sØa chæa:3/3");			
		else
			if VoHon.IsSkill == 0 then
				SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
				SuperTooltip_StaticPart_Item3:SetText(SuperTooltips:GetDesc3());
			else
				SuperTooltip_StaticPart_Item1:SetText("");
				SuperTooltip_StaticPart_Item3:SetText("");
			end
			SuperTooltip_StaticPart_Item2:SetText(SuperTooltips:GetDesc2());
		end
		-- if typeDesc then
			-- if typeDesc == "#cffcc99LP_01" or typeDesc == "#cffcc99LP_02" or typeDesc == "#cffcc99LP_03" or typeDesc == "#cffcc99LP_04" or typeDesc == "#cffcc99LP_05"  then
			-- end
		-- end
		local StrongLevel = SuperTooltips:GetDesc4();
		if (StrongLevel ~= "" and tonumber(StrongLevel)>0) then
			SuperTooltip_StaticPart_Item4:SetText("#c0FFFFFCß¶ng hóa: +"..SuperTooltips:GetDesc4());
		end
		-- if szAuthor ~= nil or szAuthor == "" then
			-- local StrongLevel = string.sub(szAuthor,9,10) -- !!!reloadscript =SuperTooltip
			-- -- if tonumber(StrongLevel) > 9 then
				-- -- SuperTooltip_StaticPart_Item4:SetText("#c0FFFFFXuyên thích: +"..tonumber(StrongLevel));
			-- -- else
				-- SuperTooltip_StaticPart_Item4:SetText("#c0FFFFFCß¶ng hóa: +"..tonumber(StrongLevel));
			-- -- end
			-- -- ThongBao(StrongLevel)
		-- end
		-- local StrongLevel = tonumber(string.sub(szAuthor,9,18))
		--SuperTooltip_StaticPart_Item5:SetText(SuperTooltips:GetDesc5());
		SuperTooltip_StaticPart_Icon:SetImage(IconName);
		if (IsProtectd == "1" and unLockingElapsedTime ~= 0) then
			local strLeftTime = g_GetUnlockingStr(unLockingElapsedTime);
			SuperTooltip_UnlockingTimePart:SetText("#b#cFFFF00"..strLeftTime);
			SuperTooltip_StaticPart_Icon_Protected : SetProperty("Image","set:CommonFrame6 image:NewLock");
		else
			SuperTooltip_UnlockingTimePart:SetText("");
			SuperTooltip_StaticPart_Icon_Protected : SetProperty("Image","set:UIIcons image:Icon_Lock");
		end

		if nGoodsProtect == 1 then
			SuperTooltip_Protect_Text:SetText("#{GDWPBH_090507_4}")
		else
			SuperTooltip_Protect_Text:SetText("")
		end

		--tongxi modify ÏÔÊ¾ÐÇÐÇ
		--AxTrace( 5,0,StrongLevel );
		SuperTooltip_StaticPart_Icon_Animate:Hide();
		if typeDesc then
			if string.find(typeDesc,"Long Vån") then
				local nQual = 0
				if szAuthor == nil then
					nQual = 1
				else
					_,_,_,_,_,_,_,_,nQual = LuaFunGetLWData(szAuthor) -- !!!reloadscript =SuperTooltip
				end
				
				local starNum =	tonumber(nQual);
				g_StarsNum = starNum
				if(starNum < 10) then
					for i=1,starNum do
						if starNum <=4 then
							g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
						else
							g_Stars[i]:SetProperty("Animate", "Animate_Star");
						end
						g_Stars[i]:Show();
					end;
					for i=starNum+1, 9 do
						g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
						g_Stars[i]:Show();
					end
				end;				
			else
				local qual =SuperTooltips:GetEquipQual();
				if(type(qual) == "number" and tonumber(qual)>0)then
					local starNum	=	tonumber(qual);
					if(starNum < 10) then
						for i=1,starNum do
							if starNum <=4 then
								g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
							else
								g_Stars[i]:SetProperty("Animate", "Animate_Star");
							end
							g_Stars[i]:Show();
						end;
						for i=starNum+1, 9 do
							g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
							g_Stars[i]:Show();
						end
					end;
				end;
			end
		end
			-- local qual =SuperTooltips:GetEquipQual();
			-- if(type(qual) == "number" and tonumber(qual)>0)then
				-- local starNum	=	tonumber(qual);
				-- if(starNum < 10) then
					-- for i=1,starNum do
						-- if starNum <=4 then
							-- g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
						-- else
							-- g_Stars[i]:SetProperty("Animate", "Animate_Star");
						-- end
						-- g_Stars[i]:Show();
					-- end;
					-- for i=starNum+1, 9 do
						-- g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
						-- g_Stars[i]:Show();
					-- end
				-- end;
			-- end;
		SuperTooltip_ShortDesc_Text:SetText(typeDesc);		
		if(szAuthor ~= nil ) then -- !!!reloadscript =SuperTooltip
			if string.find(typeDesc,"Long Vån") then
				szAuthor = nil
			end
		end		
		if(IsProtectd=="1") then
			SuperTooltip_StaticPart_Icon_Protected:Show();
		end;
		--modify end
		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0) then
			AxTrace(5,1,"nGemHoleCounts="..nGemHoleCounts)
			if(nGemHoleCounts > 0) then
				SuperTooltip_StaticPart_Gem1:Show();
			end

			if(nGemHoleCounts > 1) then
				SuperTooltip_StaticPart_Gem2:Show();
			end

			if(nGemHoleCounts > 2) then
				SuperTooltip_StaticPart_Gem3:Show();
			end

			if(nGemHoleCounts > 3) then
				SuperTooltip_StaticPart_Gem4:Show();
			end

			local gemIcon = SuperTooltips:GetGemIcon1();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem1:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon2();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem2:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon3();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem3:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon4();
			
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem4:SetProperty("ShortImage", gemIcon);
			end

		end
		if(nMoney1 ~= nil)  then
			SuperTooltip_StaticPart_Money_Text:SetText(szMoneyDesc1);
			SetupMoneyPart(1,nMoney1);

		end
		if(nMoney2 ~= nil)  then
			SuperTooltip_StaticPart_Money_Text_2:SetText(szMoneyDesc2);
			SetupMoneyPart(2,nMoney2);
		end
		
		if( szPropertys ~= nil) then
			szPropertys = string.gsub(szPropertys, "£¨", "(");
			szPropertys = string.gsub(szPropertys, "£©", ")");
			szPropertys = string.gsub(szPropertys, "£º", " +");
			-- ThongBao(szPropertys)
			SuperTooltip_Property:SetText(szPropertys);
		end		
		if(szAuthor ~= nil) then	-- nguoi tao vat pham
			SuperTooltip_Manufacturer:SetText(szAuthor);
		end

		SuperTooltip_Explain:SetText(szExplain);

		AxTrace( 8,0,"Show tooltip  "..szExplain);
		return 1;
end

-------------------------------------------------------------------------------------------------------------------------------
--
-- Çå¿ÕÏÔÊ¾ÎÄ±¾
--
function SuperTooltip_ClearText() -- !!!reloadscript =SuperTooltip
	SuperTooltip_StaticPart_Title:SetText("");
	SuperTooltip_StaticPart_Item1:SetText("");
	SuperTooltip_StaticPart_Item2:SetText("");
	SuperTooltip_StaticPart_Item3:SetText("");
	SuperTooltip_StaticPart_Item4:SetText("");
	SuperTooltip_Protect_Text:SetText("");
	SuperTooltip_StaticPart_DW:SetImage("")
	SuperTooltip_StaticPart_DW:Hide()
	local starNum=9
	for i=1,starNum do
		g_Stars[i]:Hide();
	end;
	SuperTooltip_StaticPart_Gem1:SetImage("");
	SuperTooltip_StaticPart_Gem2:SetImage("");
	SuperTooltip_StaticPart_Gem3:SetImage("");
	SuperTooltip_StaticPart_Gem4:SetImage("");
	SuperTooltip_StaticPart_Gem1:Hide();
	SuperTooltip_StaticPart_Gem2:Hide()
	SuperTooltip_StaticPart_Gem3:Hide()
	SuperTooltip_StaticPart_Gem4:Hide()
	SuperTooltip_Explain:SetText("");
	SuperTooltip_Property:SetText("");
	SuperTooltip_Manufacturer:SetText("");
	SuperTooltip_StaticPart_Icon_Protected:Hide();
	
	--Clear Vo Hon--
	-- VoHon.Is = 0;
	-- VoHon.Type = 0;
	-- VoHon.IsSkill = 0;
	IsVoHon = 0
end

function ThongBao(strtext)
	if strtext == "" then
		return
	end
	return PushDebugMessage(strtext)
end
function SetupMoneyPart(type,nPrice)
	local StaticPart_GB_Ctl;
	local StaticPart_Money_Ctl;
		--Ê¹ÓÃÊ²Ã´×÷Îª»õ±Ò
	local nUnit =  SuperTooltips:GetMoney1Type();
	if(type==1)then
		StaticPart_GB_Ctl = SuperTooltip_StaticPart_GB;
		local isShowJiaoZi = SuperTooltips:GetIsShowJiaoZi();
		if ( CU_MONEYJZ == nUnit ) then
			isShowJiaoZi = 1;
		end
		if (isShowJiaoZi == 1) then
			SuperTooltip_StaticPart_Money:Hide();
			StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money_JiaoZi;
		else
			SuperTooltip_StaticPart_Money_JiaoZi:Hide()
			StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money;
		end
	else
		StaticPart_GB_Ctl = SuperTooltip_StaticPart_GB_2;
		StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money_2;
	end

	if(nUnit==nil)then
		nUnit = CU_MONEY;
	end;
	if(CU_MONEY	== nUnit or CU_TICKET == nUnit or CU_MONEYJZ == nUnit)       then      --Ç®£¬¹ÙÆ±Ç®, ½»×Ó
			StaticPart_GB_Ctl:Hide()
			StaticPart_Money_Ctl:Show();
			StaticPart_Money_Ctl:SetProperty("MoneyNumber", tostring(nPrice));

	elseif(CU_GOODBAD == nUnit) then			--ÉÆ¶ñÖµ

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("Giá tr¸ thi®n ác: " .. tostring(nPrice) .. " Ði¬m")


	elseif(CU_MORALPOINT == nUnit)  then	--Ê¦µÂµã

			StaticPart_GB_Ctl:Show()
			SuperTooltip_StaticPart_Money:Hide();
			StaticPart_GB_Ctl:SetText("Ði¬m Sß ÐÑc: " .. tostring(nPrice) .. " Ði¬m")

	elseif(CU_BIND_YUANBAO == nUnit) then	--°ó¶¨Ôª±¦

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("#{BDYB_090714_01}" .. tostring(nPrice))

	elseif(CU_YUANBAO == nUnit) then	--Ôª±¦

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("KNB: " .. tostring(nPrice))

	elseif(CU_ZENGDIAN == nUnit) then	--Ôùµã

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("Ði¬m t£ng: " .. tostring(nPrice))
	end
end
function ShopSendTime(nTime)
	ShopTime = nTime
end
function GetShowLevelTuLuyen(name)
	local nStr,nSpr,nCon,nInt,nDex,nStr2,nSpr2,nStr3,nSpr3,nHit,nMiss,nXx,nYy,nZz,nWw = GetAttrTuLuyen()
	local text = ""
	local nName = ""
	if name == "#cfff263Ngû Hành Bäo Ði¬n" then
		text = "#HCänh gi¾i tu luy®n hi®n tÕi: T¥ng thÑ #cFF0000"..GetHumanData(402)
	elseif name == "#cfff263Vô Nhai Di Thß" then
		text = "#HCänh gi¾i tu luy®n hi®n tÕi: T¥ng thÑ #cFF0000"..GetHumanData(403)	
	elseif name == "#cfff263HÕo Thiên Chân Kinh" then
		text = "#HCänh gi¾i tu luy®n hi®n tÕi: T¥ng thÑ #cFF0000"..GetHumanData(404)	
	elseif name == "#cfff263Lñc BÕt S½n H« Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(387).." #HCß¶ng Lñc + #cFF0000"..nStr
	elseif name == "#cfff263Khí Quán Trß¶ng H°ng Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(388).." #HNµi Lñc + #cFF0000"..nSpr	
	elseif name == "#cfff263Kim Cang B¤t BÕi Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(389).." #HTh¬ Lñc + #cFF0000"..nCon		
	elseif name == "#cfff263Häi NÕp Bách Xuyên Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(390).." #HTrí Lñc + #cFF0000"..nInt			
	elseif name == "#cfff263T§t Phong Hoá Änh Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(391).." #HThân Pháp + #cFF0000"..nDex
	elseif name == "#cfff263Ðäo Häi Phiên Giang Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(392).." #HNgoÕi Công + #cFF0000"..nStr2
	elseif name == "#cfff263Tích Thüy Xuyên ThÕch Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(393).." #HNµi Công + #cFF0000"..nSpr2
	
	elseif name == "#cfff263Ð°ng Tß¶ng Thiªt Bích Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(394).." #HNgoÕi Thü + #cFF0000"..nStr3
	
	elseif name == "#cfff263Khí Ð¸nh S½n Hà Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(395).." #HNµi Thü + #cFF0000"..nSpr3
	
	elseif name == "#cfff263Bách B¤t Th¤t Nh¤t Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(396).." #HChính Xác + #cFF0000"..nHit
	
	elseif name == "#cfff263Cao Phi Vi­n T§p Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(397).." #HNé Tránh + #cFF0000"..nMiss
	
	elseif name == "#cfff263Thü Thiªu Dß½ng Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(398).." #HChßa c§p nh§t + #cFF0000"..nXx
	
	elseif name == "#cfff263Túc Thái Âm Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(399).." #HChßa c§p nh§t + #cFF0000"..nYy
	
	elseif name == "#cfff263Nhâm MÕch Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(400).." #HChßa c§p nh§t + #cFF0000"..nZz
	
	elseif name == "#cfff263Ð¯c MÕch Quy¬n" then
		text = "#HC¤p tu luy®n hi®n tÕi: #cFF0000"..GetHumanData(401).." #HChßa c§p nh§t + #cFF0000"..nWw
	end
	return text
end
function GetGrowLevelLongWenInfo(szAuthor)
	local NeedGrNew = {1,1,1,1,1,1,1,1,1,1,2,2,2,2,2,2,2,2,2,2,3,3,3,3,3,3,3,3,3,3,5,5,5,5,5,5,5,5,5,5,8,8,8,8,8,8,8,8,8,8,13,13,13,13,13,13,13,13,13,13,21,21,21,21,21,21,21,21,21,21,34,34,34,34,34,34,34,34,34,34,55,55,55,55,55,55,55,55,55,55,89,89,89,89,89,89,89,89,89,89,-1}
	local Finaldata = ""
	local str1 = "#GC¤p trß·ng thành: 0#r"
	local str2 = "#GÐi¬m trß·ng thành: 0/1"
	if szAuthor ~= nil then
		local nLV,nLv2,_,_,_,_,_,_,_ = LuaFunGetLWData(szAuthor)	
		str1 = "#GC¤p trß·ng thành: "..nLV.."#r"
		str2 = "#GÐi¬m trß·ng thành: "..nLv2.."/"..NeedGrNew[nLV]
		Finaldata = str1..str2
	else
		Finaldata = str1..str2
	end
	return Finaldata
end
--max = "&LW08000AVBFGHM09A09B095"
-- client
-- 9 - 11 name
-- 12 - 14 level
-- 15 - 16 growlevel
-- 17 - 23 attrinfo
-- 24 - 25 hp
-- 26 - 28 type 1
-- 29 - 31 type 1
-- 32 qual
function GetLongWenInfoData(szAuthor) -- !!!reloadscript =SuperTooltip
	local Finaldata = ""
	local str1 = "#r"
	local str2 = "#cff66ccM· rµng thuµc tính#r"
	local str3 = "#GMÑc HP:chßa h÷c#r"
	local str4 = "#GGiäm mÑc ch¯ng:chßa h÷c#r"
	local str5 = "#GT¤n Công Thuµc Tính:chßa h÷c"
	if szAuthor ~= nil then
		local nLV,nLvGr,AttrData,HpLevel,Dame1,Dame1Lv,Dame2,Dame2Lv,Qual = LuaFunGetLWData(szAuthor)
		str1 = GetLongWenDataAttr(AttrData,Qual,nLV)
		if tonumber(nLV) >= 30 then
			if HpLevel > 0 then
				local nBloodAdd = {2,3,4,6,8,10,12,14,17,20}
				str3 = "#GGi¾i hÕn sinh lñc ( C¤p "..HpLevel.." ) + "..nBloodAdd[HpLevel].."%%#r"
			else
				str3 = "#GMÑc HP:chßa h÷c#r"
			end
		else
			str3 = "#GC¤p trß·ng thành 30 m·#r"
		end
		if tonumber(nLV) >= 50 then		
			if Dame1Lv > 0 then
				local nDecAttr = {2,4,7,10,13,16,19,21,25,30}
				str4 = "#G#{equip_attr_100816_0"..Dame1.."} ( C¤p "..Dame1Lv.." ) + "..nDecAttr[Dame1Lv].."#r"
			else
				str4 = "#GGiäm mÑc ch¯ng:chßa h÷c#r"
			end
		else
			str4 = "#GC¤p trß·ng thành 50 m·#r"
		end
		if tonumber(nLV) >= 80 then				
			if Dame2Lv > 0 then
				local nAttrAdd = {40,80,120,160,200,240,280,340,420,500}
				local nAttrName = {"#{equip_attr_attack_cold}","#{equip_attr_attack_fire}","#{equip_attr_attack_light}","#{equip_attr_attack_poison}"}
				str5 = "#G"..nAttrName[Dame2].." ( C¤p "..Dame2Lv.." ) + "..nAttrAdd[Dame2Lv].."#r"
			else
				str5 = "#GT¤n Công Thuµc Tính:chßa h÷c"
			end
		else
			str5 = "#GC¤p trß·ng thành 80 m·#r"	
		end
		Finaldata = str1..str2..str3..str4..str5
	else
		str3 = "#GC¤p trß·ng thành 30 m·#r"
		str4 = "#GC¤p trß·ng thành 50 m·#r"
		str5 = "#GC¤p trß·ng thành 80 m·#r"	
		Finaldata = str1..str2..str3..str4..str5
	end
	return Finaldata
end

function GetLongWenDataAttr(nAttrData,nQual,nGrowLevel)
	local nLWProtery = ""
	local nLwProAttrSign = {
		["A"] = {"equip_attr_maxhp",19594}, -- hp
		["B"] = {"equip_attr_attack_cold",303}, -- bang
		["C"] = {"equip_attr_attack_fire",303}, -- hoa
		["D"] = {"equip_attr_attack_light",303}, -- huyen
		["E"] = {"equip_attr_attack_poison",303}, -- doc
		["F"] = {"equip_attr_hit",1912}, -- chinh xac
		["G"] = {"equip_attr_2attack",25}, -- hoi cong
		["H"] = {"equip_attr_str",179}, -- cuong
		["I"] = {"equip_attr_spr",179}, -- noi
		["J"] = {"equip_attr_con",179}, -- the
		["K"] = {"equip_attr_int",179}, -- tri
		["L"] = {"equip_attr_dex",179}, -- than
		["M"] = {"equip_attr_attack_p",10594}, -- ngoai cong
		["N"] = {"equip_attr_attack_m",10594}, -- noi cong
		["P"] = {"equip_attr_defence_p",10594}, -- ngoai thu
		["W"] = {"equip_attr_defence_m",10594}, -- noi thu
		["Q"] = {"equip_attr_miss",1912}, -- ne tranh
		["X"] = {"equip_yuliu",25}, -- hoi thu
		["Z"] = {"equip_attr_all",25}, -- -- Tat ca thuoc tinh
		["V"] = {"equip_attr_maxmp",14594}, -- mana
	}
	if nAttrData ~= nil and nQual ~= nil and nGrowLevel ~= nil then
		local nData = {}
		for i = 1,7 do
			nData[i] = string.sub(nAttrData,i,i)
			if nData[i] ~= "0" then
				local nFinalAdd = math.ceil(math.ceil(nLwProAttrSign[nData[i]][2] * (nGrowLevel/380)) * (1 + ((nQual - 1)/30)))
				if nData[i] == "A" then
					nLWProtery = "#{"..nLwProAttrSign[nData[i]][1].."}".." + "..nFinalAdd.."\n"..nLWProtery
				else
					nLWProtery = nLWProtery.."#{"..nLwProAttrSign[nData[i]][1].."}".." + "..nFinalAdd.."\n"
				end
			end
		end
	end
	return "#cFFCC00"..nLWProtery
end

function LuaFunGetLWData(nEquipData)
	local nGrowLevel,nGrow,nAttrData,nHPLevel,nDecType,nDecLevel,nAttrType,nAttrLevel,Qual = 1,0,"0000000",0,0,0,0,0,0
	if nEquipData ~= nil then
		local nPos1,nPos2 = string.find(nEquipData,"&LW(%w%w%w)(%w%w)("..string.rep("%w",7)..")(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)")
		if nPos1 ~= nil and nPos2 ~= nil then
			_,_,nGrowLevel,nGrow,nAttrData,nHPLevel,nDecType,nDecLevel,nAttrType,nAttrLevel,Qual = string.find(nEquipData,"&LW(%w%w%w)(%w%w)("..string.rep("%w",7)..")(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)")
			nGrowLevel = tonumber(nGrowLevel)
			nGrow = tonumber(nGrow)
			nHPLevel = tonumber(nHPLevel)
			nDecType = tonumber(nDecType)
			nDecLevel = tonumber(nDecLevel)
			nAttrType = tonumber(nAttrType)
			nAttrLevel = tonumber(nAttrLevel)
			Qual = tonumber(Qual)
		end
	end
	return nGrowLevel,nGrow,nAttrData,nHPLevel,nDecType,nDecLevel,nAttrType,nAttrLevel,Qual
end

function LuaGetBagLWData(DataPool,type)
	local nGrowLevel,nGrow,nAttrData,nHPLevel,nDecType,nDecLevel,nAttrType,nAttrLevel,nQual = LuaFunGetLWData(DataPool)
    if type == 1 then
	    return tonumber(nHPLevel)
	elseif type == 2 then --¹¥
	    return tonumber(nAttrLevel)
	elseif type == 3 then --Giäm ¿¹
	    return tonumber(nDecLevel)
	end
end

function Lua_GetLWStarRate(nStar)
	local nStarRate = {
		{11,1,20310176,20,-1,0,10000},
		{15,1,20310176,60,-1,0,10000},
		{22,1,20310176,120,-1,0,10000},
		{27,1,20310176,240,-1,0,10000},
		{36,1,20310176,400,20310177,30,10000},
		{49,1,20310176,400,20310178,60,10000},
		{65,1,20310176,400,20310179,120,10000},
		{90,-1,20310176,600,20310196,300,10000},
		{118,-1,-1,0,-1,0,0},
	}
	local nItemNum_1,nItemNum_2,nMoney,nItem_1,nItem_2 = 0,0,0,0,0
	if nStarRate[nStar] ~= nil then
		nItem_1 = nStarRate[nStar][3]
		nItemNum_1 = nStarRate[nStar][4]
		nItem_2 = nStarRate[nStar][5]
		nItemNum_2 = nStarRate[nStar][6]
		nMoney = nStarRate[nStar][7]
	end
	return nItemNum_1,nItemNum_2,nMoney,nItem_1,nItem_2
end
-- lenh bai
function SuperTooltip_ShowStar(starNum)
	for i=1,starNum do
		if starNum <=4 then
			g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
		else
			g_Stars[i]:SetProperty("Animate", "Animate_Star");
		end
		g_Stars[i]:Show();
	end;
	for i=starNum+1, 9 do
		g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
		g_Stars[i]:Show();
	end
end
-- local QualLp,Bc1,Bc1Lv,Bc2,Bc2Lv,Bc3,Bc3Lv,Bc4,Bc4Lv,Mr1,Mr1Lv,Mr2,Mr2Lv,Mr3,Mr3Lv,SkillLp,QualLpFail,LpLv,TotalGem = GetLingPaiData(SuperTooltips:GetAuthorInfo();)
-- GetLingPaiDataPlus(SuperTooltips:GetAuthorInfo(),Start,End)
function GetLingPaiDataPlus(szAuthor,Start,End)
	local Data = "";
	if not szAuthor then
		szAuthor = "00000000&LP100000000000000000000001"
	end
	Data = string.sub(szAuthor, Start, End)
	return Data;
end

function GetLingPaiData(szAuthor)
	local Author = ""
	if szAuthor == nil then
		Author = "00000000&LP100000000000000000000001" -- new
	else
		Author = szAuthor
	end
	local QualLp,Bc1,Bc1Lv,Bc2,Bc2Lv,Bc3,Bc3Lv,Bc4,Bc4Lv,Mr1,Mr1Lv,Mr2,Mr2Lv,Mr3,Mr3Lv,SkillLp,QualLpFail,LpLv = 1,0,"00",0,"00",0,"00",0,"00",0,0,0,0,0,0,0,"000",0
	QualLp = tonumber(string.sub(Author,12,12))
	Bc1 = string.sub(Author,13,13)
	Bc1Lv = tonumber(string.sub(Author,14,15))	
	Bc2 = string.sub(Author,16,16)
	Bc2Lv = tonumber(string.sub(Author,17,18))	
	Bc3 = string.sub(Author,19,19)
	Bc3Lv = tonumber(string.sub(Author,20,21))	
	Bc4 = string.sub(Author,22,22)
	Bc4Lv = tonumber(string.sub(Author,23,24))
	Mr1 = string.sub(Author,25,25)
	Mr1Lv = tonumber(string.sub(Author,26,26))	
	Mr2 = string.sub(Author,27,27)
	Mr2Lv = tonumber(string.sub(Author,28,28))	
	Mr3 = string.sub(Author,29,29)
	Mr3Lv = tonumber(string.sub(Author,30,30))
	SkillLp = string.sub(Author,31,31)
	QualLpFail = tonumber(string.sub(Author,32,34))
	LpLv = tonumber(string.sub(Author,35,35))
	local TotalGem = 0
	if Bc1 ~= "0" then
		TotalGem = TotalGem+1
	end
	if Bc2 ~= "0" then
		TotalGem = TotalGem+1
	end
	if Bc3 ~= "0" then
		TotalGem = TotalGem+1
	end
	if Bc4 ~= "0" then
		TotalGem = TotalGem+1
	end
	return QualLp,Bc1,Bc1Lv,Bc2,Bc2Lv,Bc3,Bc3Lv,Bc4,Bc4Lv,Mr1,Mr1Lv,Mr2,Mr2Lv,Mr3,Mr3Lv,SkillLp,QualLpFail,LpLv,TotalGem
end

function GetLingPaiProperty(szAuthor) -- !!!reloadscript =SuperTooltip
	local nLPExAttr = {}
	nLPExAttr["A"]= {5070,5710,6350,6990,7630,8270,8910,9550,10190,"#c009933Gi¾i hÕn sinh lñc"}
	nLPExAttr["B"]= {4196,4846,5496,6146,6796,7446,8096,8746,9396,"#c009933Khí thßþng hÕn"}
	nLPExAttr["C"]= {18,22,26,20,24,28,32,36,40,"#c009933Bö qua kháng Bång"}
	nLPExAttr["D"]= {18,22,26,20,24,28,32,36,40,"#c009933Bö qua kháng Höa"}
	nLPExAttr["E"]= {18,22,26,20,24,28,32,36,40,"#c009933Bö qua kháng Huy«n"}
	nLPExAttr["F"]= {18,22,26,20,24,28,32,36,40,"#c009933Bö qua kháng Ðµc"}
	nLPExAttr["G"]= {10,14,18,22,26,30,34,38,42,"#c009933T¤t cä thuµc tính"}
	nLPExAttr["H"]= {2,3,4,5,6,8,10,11,12,"#c009933Hµi công"}
	nLPExAttr["I"]= {2,3,4,5,6,7,8,9,10,"#c009933Hµi thü"}
	nLPExAttr["J"]= {200,300,400,500,600,700,800,900,1000,"#c009933NgoÕi công"}
	nLPExAttr["K"]= {200,300,400,500,600,700,800,900,1000,"#c009933Nµi công"}
	local nLPGemMsg = {}
	nLPGemMsg["A"]={"#-39#cDA161AChu Tß¾c Bäo Châu - Gi¾i HÕn Sinh Lñc ","Gi¾i hÕn sinh lñc +",2069,2279,2489,2699,2909,3119,3329,3539,3749,3959,4169,4379,4589,4799,5009,5219,5429,5639,5849,6059,6269,6479,6689,6899,7109,7319,7529,7739,7949,8159,8369,8579,8789,8999,9209,9419,9629,9839,10049,10259,10469,10679,10889,11099,11309,11519,11729,11939,12149,12359,12569,12779,12989,13199,13409,13619,13829,14039,14249,14459,14669,14879,15089,15299,15509,15719,15929,16139,16349,16559,16769,16979,17189,17399,17609,17819,18029,18239,18449,18659,18869,19079,19289,19499,19709,19919,20129,20339,20549,20759,20969,21179,21389,21599,21809,22019,22229,22439,22649,22859}
	nLPGemMsg["B"]={"#-39#cDA161AChu Tß¾c Bäo Châu - Cß¶ng Lñc ","Cß¶ng Lñc +",20,22,24,26,28,30,32,34,36,38,40,42,44,46,48,50,52,54,56,58,60,62,64,66,68,70,72,74,76,78,80,82,84,86,88,90,92,94,96,98,100,102,104,106,108,110,112,114,116,118,120,122,124,126,128,130,132,134,136,138,140,142,144,146,148,150,152,154,156,158,160,162,164,166,168,170,172,174,176,178,180,182,184,186,188,190,192,194,196,198,200,202,204,206,208,210,212,214,216,218}
	nLPGemMsg["C"]={"#-39#cDA161AChu Tß¾c Bäo Châu - Nµi Lñc ","Nµi Lñc +",20,22,24,26,28,30,32,34,36,38,40,42,44,46,48,50,52,54,56,58,60,62,64,66,68,70,72,74,76,78,80,82,84,86,88,90,92,94,96,98,100,102,104,106,108,110,112,114,116,118,120,122,124,126,128,130,132,134,136,138,140,142,144,146,148,150,152,154,156,158,160,162,164,166,168,170,172,174,176,178,180,182,184,186,188,190,192,194,196,198,200,202,204,206,208,210,212,214,216,218}
	nLPGemMsg["D"]={"#-39#cDA161AChu Tß¾c Bäo Châu - Th¬ Lñc ","Th¬ Lñc +",20,22,24,26,28,30,32,34,36,38,40,42,44,46,48,50,52,54,56,58,60,62,64,66,68,70,72,74,76,78,80,82,84,86,88,90,92,94,96,98,100,102,104,106,108,110,112,114,116,118,120,122,124,126,128,130,132,134,136,138,140,142,144,146,148,150,152,154,156,158,160,162,164,166,168,170,172,174,176,178,180,182,184,186,188,190,192,194,196,198,200,202,204,206,208,210,212,214,216,218}
	nLPGemMsg["E"]={"#-39#cDA161AChu Tß¾c Bäo Châu - Trí Lñc ","Trí Lñc +",20,22,24,26,28,30,32,34,36,38,40,42,44,46,48,50,52,54,56,58,60,62,64,66,68,70,72,74,76,78,80,82,84,86,88,90,92,94,96,98,100,102,104,106,108,110,112,114,116,118,120,122,124,126,128,130,132,134,136,138,140,142,144,146,148,150,152,154,156,158,160,162,164,166,168,170,172,174,176,178,180,182,184,186,188,190,192,194,196,198,200,202,204,206,208,210,212,214,216,218}
	nLPGemMsg["F"]={"#-39#cDA161AChu Tß¾c Bäo Châu - Thân Pháp ","Thân Pháp +",20,22,24,26,28,30,32,34,36,38,40,42,44,46,48,50,52,54,56,58,60,62,64,66,68,70,72,74,76,78,80,82,84,86,88,90,92,94,96,98,100,102,104,106,108,110,112,114,116,118,120,122,124,126,128,130,132,134,136,138,140,142,144,146,148,150,152,154,156,158,160,162,164,166,168,170,172,174,176,178,180,182,184,186,188,190,192,194,196,198,200,202,204,206,208,210,212,214,216,218}
	nLPGemMsg["G"]={"#-41#GThanh Long Bäo Châu - Bång Công ","Bång Công +",25,28,31,34,37,40,43,46,49,52,55,58,61,64,67,70,73,76,79,82,85,88,91,94,97,100,103,106,109,112,115,118,121,124,127,130,133,136,139,142,145,148,151,154,157,160,163,166,169,172,175,178,181,184,187,190,193,196,199,202,205,208,211,214,217,220,223,226,229,232,235,238,241,244,247,250,253,256,259,262,265,268,271,274,277,280,283,286,289,292,295,298,301,304,307,310,313,316,319,322}
	nLPGemMsg["H"]={"#-41#GThanh Long Bäo Châu - Höa Công ","Höa Công +",25,28,31,34,37,40,43,46,49,52,55,58,61,64,67,70,73,76,79,82,85,88,91,94,97,100,103,106,109,112,115,118,121,124,127,130,133,136,139,142,145,148,151,154,157,160,163,166,169,172,175,178,181,184,187,190,193,196,199,202,205,208,211,214,217,220,223,226,229,232,235,238,241,244,247,250,253,256,259,262,265,268,271,274,277,280,283,286,289,292,295,298,301,304,307,310,313,316,319,322}
	nLPGemMsg["I"]={"#-41#GThanh Long Bäo Châu - Huy«n Công ","Huy«n Công +",25,28,31,34,37,40,43,46,49,52,55,58,61,64,67,70,73,76,79,82,85,88,91,94,97,100,103,106,109,112,115,118,121,124,127,130,133,136,139,142,145,148,151,154,157,160,163,166,169,172,175,178,181,184,187,190,193,196,199,202,205,208,211,214,217,220,223,226,229,232,235,238,241,244,247,250,253,256,259,262,265,268,271,274,277,280,283,286,289,292,295,298,301,304,307,310,313,316,319,322}
	nLPGemMsg["J"]={"#-41#GThanh Long Bäo Châu - Ðµc Công ","Ðµc Công +",25,28,31,34,37,40,43,46,49,52,55,58,61,64,67,70,73,76,79,82,85,88,91,94,97,100,103,106,109,112,115,118,121,124,127,130,133,136,139,142,145,148,151,154,157,160,163,166,169,172,175,178,181,184,187,190,193,196,199,202,205,208,211,214,217,220,223,226,229,232,235,238,241,244,247,250,253,256,259,262,265,268,271,274,277,280,283,286,289,292,295,298,301,304,307,310,313,316,319,322}
	nLPGemMsg["K"]={"#-40#BHuy«n Vû Bäo Châu - Kháng Bång ","Kháng Bång +",4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103}
	nLPGemMsg["L"]={"#-40#BHuy«n Vû Bäo Châu - Kháng Höa ","Kháng Höa +",4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103}
	nLPGemMsg["M"]={"#-40#BHuy«n Vû Bäo Châu - Kháng Huy«n ","Kháng Huy«n + ",4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103}
	nLPGemMsg["N"]={"#-40#BHuy«n Vû Bäo Châu - Kháng Ðµc ","Kháng Ðµc + ",4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103}
	nLPGemMsg["O"]={"#-42#YBÕch H± Bäo Châu - Nµi công ","Nµi công + ",148,172,196,220,244,268,292,316,340,364,388,412,436,460,484,508,532,556,580,604,628,652,676,700,724,748,772,796,820,844,868,892,916,940,964,988,1012,1036,1060,1084,1108,1132,1156,1180,1204,1228,1252,1276,1300,1324,1348,1372,1396,1420,1444,1468,1492,1516,1540,1564,1588,1612,1636,1660,1684,1708,1732,1756,1780,1804,1828,1852,1876,1900,1924,1948,1972,1996,2020,2044,2068,2092,2116,2140,2164,2188,2212,2236,2260,2284,2308,2332,2356,2380,2404,2428,2452,2476,2500,2524}
	nLPGemMsg["P"]={"#-42#YBÕch H± Bäo Châu - NgoÕi công ","NgoÕi công + ",148,172,196,220,244,268,292,316,340,364,388,412,436,460,484,508,532,556,580,604,628,652,676,700,724,748,772,796,820,844,868,892,916,940,964,988,1012,1036,1060,1084,1108,1132,1156,1180,1204,1228,1252,1276,1300,1324,1348,1372,1396,1420,1444,1468,1492,1516,1540,1564,1588,1612,1636,1660,1684,1708,1732,1756,1780,1804,1828,1852,1876,1900,1924,1948,1972,1996,2020,2044,2068,2092,2116,2140,2164,2188,2212,2236,2260,2284,2308,2332,2356,2380,2404,2428,2452,2476,2500,2524}
	nLPGemMsg["Q"]={"#-42#YBÕch H± Bäo Châu - Nµi Thü ","Nµi thü +",162,190,218,246,274,302,330,358,386,414,442,470,498,526,554,582,610,638,666,694,722,750,778,806,834,862,890,918,946,974,1002,1030,1058,1086,1114,1142,1170,1198,1226,1254,1282,1310,1338,1366,1394,1422,1450,1478,1506,1534,1562,1590,1618,1646,1674,1702,1730,1758,1786,1814,1842,1870,1898,1926,1954,1982,2010,2038,2066,2094,2122,2150,2178,2206,2234,2262,2290,2318,2346,2374,2402,2430,2458,2486,2514,2542,2570,2598,2626,2654,2682,2710,2738,2766,2794,2822,2850,2878,2906,2934}
	nLPGemMsg["R"]={"#-42#YBÕch H± Bäo Châu - NgoÕi Thü ","NgoÕi thü +",162,190,218,246,274,302,330,358,386,414,442,470,498,526,554,582,610,638,666,694,722,750,778,806,834,862,890,918,946,974,1002,1030,1058,1086,1114,1142,1170,1198,1226,1254,1282,1310,1338,1366,1394,1422,1450,1478,1506,1534,1562,1590,1618,1646,1674,1702,1730,1758,1786,1814,1842,1870,1898,1926,1954,1982,2010,2038,2066,2094,2122,2150,2178,2206,2234,2262,2290,2318,2346,2374,2402,2430,2458,2486,2514,2542,2570,2598,2626,2654,2682,2710,2738,2766,2794,2822,2850,2878,2906,2934}
	nLPGemMsg["S"]={"#-42#YBÕch H± Bäo Châu - Chính Xác ","Chính xác +",155,181,207,233,259,285,311,337,363,389,415,441,467,493,519,545,571,597,623,649,675,701,727,753,779,805,831,857,883,909,935,961,987,1013,1039,1065,1091,1117,1143,1169,1195,1221,1247,1273,1299,1325,1351,1377,1403,1429,1455,1481,1507,1533,1559,1585,1611,1637,1663,1689,1715,1741,1767,1793,1819,1845,1871,1897,1923,1949,1975,2001,2027,2053,2079,2105,2131,2157,2183,2209,2235,2261,2287,2313,2339,2365,2391,2417,2443,2469,2495,2521,2547,2573,2599,2625,2651,2677,2703,2729}
	nLPGemMsg["T"]={"#-42#YBÕch H± Bäo Châu - Né Tránh ","Né tránh +",42,52,62,72,82,92,102,112,122,132,142,152,162,172,182,192,202,212,222,232,242,252,262,272,282,292,302,312,322,332,342,352,362,372,382,392,402,412,422,432,442,452,462,472,482,492,502,512,522,532,542,552,562,572,582,592,602,612,622,632,642,652,662,672,682,692,702,712,722,732,742,752,762,772,782,792,802,812,822,832,842,852,862,872,882,892,902,912,922,932,942,952,962,972,982,992,1002,1012,1022,1032}		
	local QualLp,Bc1,Bc1Lv,Bc2,Bc2Lv,Bc3,Bc3Lv,Bc4,Bc4Lv,Mr1,Mr1Lv,Mr2,Mr2Lv,Mr3,Mr3Lv,Skill,QualFail,LpLv,TotalGem = GetLingPaiData(szAuthor)
	local FinalData = ""
	local str1 = "#-43 #c009933Chßa khäm Bäo Châu#r"
	local str2 = "#811 #c009933Chßa m· L®nh Bài c¤p 2 m·#r"
	local str3 = "#811 #c009933Chßa m· L®nh Bài c¤p 3 m·#r"
	local str4 = "#811 #c009933Chßa m· L®nh Bài c¤p 4 m·#r"
	local str5 = "#cff66ccThuµc tính m· rµng#r"
	local str6 = "#811 #c009933Khäm 2 Bäo Châu m·#r"
	local str7 = "#811 #c009933Khäm 3 Bäo Châu m·#r"
	local str8 = "#811 #c009933Khäm 4 Bäo Châu m·#r"
	local str9 = "#cff66ccKÛ nång b¸ ðµng#r"
	local str10 = "#811 #c009933Chßa m· L®nh Bài c¤p 5 m·"
	if LpLv >= 1 then
		if Bc1 ~= "0" then
			str1 = nLPGemMsg[Bc1][1].."( "..nLPGemMsg[Bc1][2]..nLPGemMsg[Bc1][Bc1Lv+2].." )#r"
		else
			str1 = "#-43 #c009933Chßa khäm Bäo Châu#r"
		end
	end	
	if LpLv >= 2 then
		if Bc2 ~= "0" then
			str2 = nLPGemMsg[Bc2][1].."( "..nLPGemMsg[Bc2][2]..nLPGemMsg[Bc2][Bc2Lv+2].." )#r"
		else
			str2 = "#-43 #c009933Chßa khäm Bäo Châu#r"
		end
	end	
	if LpLv >= 3 then
		if Bc3 ~= "0" then
			str3 = nLPGemMsg[Bc3][1].."( "..nLPGemMsg[Bc3][2]..nLPGemMsg[Bc3][Bc3Lv+2].." )#r"
		else
			str3 = "#-43 #c009933Chßa khäm Bäo Châu#r"
		end
	end	
	if LpLv >= 4 or LpLv >= 5 then
		if Bc4 ~= "0" then
			str4 = nLPGemMsg[Bc4][1].."( "..nLPGemMsg[Bc4][2]..nLPGemMsg[Bc4][Bc4Lv+2].." )#r"
		else
			str4 = "#-43 #c009933Chßa khäm Bäo Châu#r"
		end
	end	
	if TotalGem >= 2 then
		str5 = "#cff66ccThuµc tính m· rµng(1/3)#r"
		if Mr1 ~= "0" then
			str6 = ""..nLPExAttr[Mr1][10].." +"..nLPExAttr[Mr1][Mr1Lv].."#r"
		end
	end
	if TotalGem >= 3 then
		str5 = "#cff66ccThuµc tính m· rµng(2/3)#r"
		if Mr2 ~= "0" then
			str7 = ""..nLPExAttr[Mr2][10].." +"..nLPExAttr[Mr2][Mr2Lv].."#r"
		end
	end
	if TotalGem >= 4 then
		str5 = "#cff66ccThuµc tính m· rµng(3/3)#r"
		if Mr3 ~= "0" then
			str8 = ""..nLPExAttr[Mr3][10].." +"..nLPExAttr[Mr3][Mr3Lv].."#r"		
		end
	end
	if LpLv >= 5 then
		if Skill ~= "0" then
			local StrNameSkill,StrInfoSkill = GetLingPaiSkillData(Skill,QualLp)
			str10 = "#c009933"..StrInfoSkill
		else
			str10 = "#c009933Chßa h÷c kÛ nång b¸ ðµng"
		end
	end
	-- ThongBao(TotalGem)
	FinalData = str1..str2..str3..str4..str5..str6..str7..str8..str9..str10
	return FinalData,QualLp
end
function GetLingPaiSkillData(Skill,Stars)
	if Skill == "0" then
		return 0
	end
	local nSkillTable = {}
	nSkillTable["A"] = {"Hàn Bång Hóa Kình","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 200 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 280 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 400 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 560 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 800 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 1100 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 1500 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 2000 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 2600 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Hàn Bång Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Bång, bän thân 200-2000 Bång Công trong 2 giây, 30 giây kích hoÕt 1 l¥n"}
	nSkillTable["B"] = {"Viêm Khí Hóa Kình","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 200 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 280 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 400 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 560 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 800 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 1100 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 1500 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 2000 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 2600 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Viêm Khí Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Höa, bän thân 200-2000 Höa Công trong 2 giây, 30 giây kích hoÕt 1 l¥n"}
	nSkillTable["C"] = {"Huy«n Pháp Hóa Kình","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 200 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 280 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 400 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 560 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 800 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 1100 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 1500 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 2000 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 2600 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Huy«n Pháp Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Huy«n, bän thân 200-2000 Huy«n Công trong 2 giây, 30 giây kích hoÕt 1 l¥n"}
	nSkillTable["D"] = {"Bách Ðµc Hóa Kình","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 200 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 280 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 400 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 560 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 800 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 1100 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 1500 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 2000 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 2600 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n","Bách Ðµc Hóa Kình: T¤n công có xác su¤t kích hoÕt hóa kình h® Ðµc, bän thân 200-2000 Ðµc Công trong 2 giây, 30 giây kích hoÕt 1 l¥n"}
	if nSkillTable[Skill] then
		return nSkillTable[Skill][1],nSkillTable[Skill][Stars+1]
	end
	return 0
end

function GetGemGrade(Str)
	local Grade = 0 
	local DataFinal = ""
	if Str == nil then 
        Str = ""  
    end
	local pos1,pos2,Data = string.find(Str,"&BS(%d%d%d)") 
	if pos1 ~= nil and pos2 ~= nil then 
	    Grade = tonumber(Data)
		if Grade ==nil then 
			Grade = 0
        end
	end
	--PushDebugMessage("Grade "..Grade)
	if Grade ~= 0 then
	    DataFinal = "#GÐánh giá luy®n bäo thÕch +"..Grade.."\n#GÐánh giá tiªn c¤p bäo thÕch +"..Grade		
	end 
	return DataFinal 
end

function SuperTooltipSplit(szFullString, szSeparator)
	local nFindStartIndex = 1
	local nSplitIndex = 1
	local nSplitArray = {}
	while true do
		local nFindLastIndex = string.find(szFullString, szSeparator, nFindStartIndex)
		if not nFindLastIndex then
			nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, string.len(szFullString))
			break
		end
			nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, nFindLastIndex - 1)
			nFindStartIndex = nFindLastIndex + string.len(szSeparator)
			nSplitIndex = nSplitIndex + 1
	    end
	return nSplitArray
end

function LuaFnGetItemName(ItemID)
	return LifeAbility : GetPrescr_Material(ItemID)
end
function GetDieuVanData(szAuthor)
	local Author = ""
	if szAuthor == nil then
		Author = "00000000000000" -- new
	else
		Author = szAuthor
	end
	local DwType1,Type1Lv,DwType2,Type2Lv = "0","00","0","00"
	DwType1 = string.sub(Author,9,9)
	Type1Lv = tonumber(string.sub(Author,10,11))	
	Type1LvNow = 0
	DwType2 = string.sub(Author,12,12)
	Type2Lv = tonumber(string.sub(Author,13,14))
	Type2LvNow = 0
	return DwType1,Type1Lv,Type1LvNow,DwType2,Type2Lv,Type2LvNow
end
function GetDieuVanInfo(szAuthor)
	local DwType1,Type1Lv,Type1LvNow,DwType2,Type2Lv,Type2LvNow = GetDieuVanData(szAuthor)
	-- 17 Ttype
	local str1 = ""
	local str2 = ""
	local str3 = ""
	local nIcons = ""
	local FinalData = ""
	local Attr1 = {10,20,40,70,110,140,170,210,240,280}
	local Attr2 = {10,20,30,60,100,120,140,170,200,240}
	local Attr3 = {3,8,17,35,42,50,60,70,80,90}
	local Attr4 = {3,8,17,35,42,50,60,70,80,90}
	local KimTamTy = {2,9,50,87,165,284,811,2088,3570,-1}
	local TypeIcon1 = {"TattooShow_1","TattooShow_1","TattooShow_1","TattooShow_2","TattooShow_2","TattooShow_2","TattooShow_3","TattooShow_3","TattooShow_3","TattooShow_4"}
	local TypeIcon2 = {"TattooShow_9","TattooShow_9","TattooShow_9","TattooShow_10","TattooShow_10","TattooShow_10","TattooShow_11","TattooShow_11","TattooShow_11","TattooShow_12"}
	local TypeIcon3 = {"TattooShow_13","TattooShow_13","TattooShow_13","TattooShow_14","TattooShow_14","TattooShow_14","TattooShow_15","TattooShow_15","TattooShow_15","TattooShow_16"}
	local TypeIcon4 = {"TattooShow_17","TattooShow_17","TattooShow_17","TattooShow_18","TattooShow_18","TattooShow_18","TattooShow_19","TattooShow_19","TattooShow_19","TattooShow_20"}
	local DwData = {}
	DwData["A"] = {"Ðiêu vån cß¶ng lñc c¤p ","Cß¶ng lñc +"}
	DwData["B"] = {"Ðiêu vån nµi lñc c¤p ","Nµi lñc +"}
	DwData["C"] = {"Ðiêu vån th¬ lñc c¤p ","Th¬ lñc +"}
	DwData["D"] = {"Ðiêu vån trí lñc c¤p ","Trí lñc +"}
	DwData["E"] = {"Ðiêu vån thân pháp c¤p ","Thân pháp +"}
	DwData["F"] = {"Ðiêu vån bång công c¤p ","Bång công +"}
	DwData["G"] = {"Ðiêu vån höa công c¤p ","Höa công +"}
	DwData["H"] = {"Ðiêu vån huy«n công c¤p ","Huy«n công +"}
	DwData["Y"] = {"Ðiêu vån ðµc công c¤p ","Ðµc công +"}
	DwData["J"] = {"Ðiêu vån kháng bång c¤p ","Kháng bång +"}
	DwData["K"] = {"Ðiêu vån kháng höa c¤p ","Kháng höa +"}
	DwData["L"] = {"Ðiêu vån kháng huy«n c¤p ","Kháng huy«n +"}
	DwData["M"] = {"Ðiêu vån kháng ðµc c¤p ","Kháng ðµc +"}
	DwData["N"] = {"Ðiêu vån xuyên kháng bång c¤p ","Xuyên kháng bång +"}
	DwData["O"] = {"Ðiêu vån xuyên kháng höa c¤p ","Xuyên kháng höa +"}
	DwData["P"] = {"Ðiêu vån xuyên kháng huy«n c¤p ","Xuyên kháng huy«n +"}
	DwData["Q"] = {"Ðiêu vån xuyên kháng ðµc c¤p ","Xuyên kháng ðµc +"}
	if DwType1 ~= "0" then
		if DwType1 == "A" or DwType1 == "B" or DwType1 == "C" or DwType1 == "D" or DwType1 == "E" then
			str1 = "#cFF0000"..DwData[DwType1][1]..Type1Lv.."#r"
			if Type1Lv <= 9 then
				str2 = "#cFF0000".."S¯ nguyên li®u c¥n thång c¤p: "..Type1LvNow.."/"..KimTamTy[Type1Lv].."#r"
			else
				str2 = "Ðiêu vån ðÕt c¤p cao nh¤t!".."#r"
			end
			str3 = "#cFF0000"..DwData[DwType1][2]..Attr1[Type1Lv]
			nIcons = TypeIcon1[Type1Lv]
		end		
		if DwType1 == "F" or DwType1 == "G" or DwType1 == "H" or DwType1 == "Y" then
			str1 = "#cFF0000"..DwData[DwType1][1]..Type1Lv.."#r"
			if Type1Lv <= 9 then
				str2 = "#cFF0000".."S¯ nguyên li®u c¥n thång c¤p: "..Type1LvNow.."/"..KimTamTy[Type1Lv].."#r"
			else
				str2 = "Ðiêu vån ðÕt c¤p cao nh¤t!".."#r"
			end
			str3 = "#cFF0000"..DwData[DwType1][2]..Attr2[Type1Lv]
			nIcons = TypeIcon2[Type1Lv]
		end		
		if DwType1 == "J" or DwType1 == "K" or DwType1 == "L" or DwType1 == "M" then
			str1 = "#cFF0000"..DwData[DwType1][1]..Type1Lv.."#r"
			if Type1Lv <= 9 then
				str2 = "#cFF0000".."S¯ nguyên li®u c¥n thång c¤p: "..Type1LvNow.."/"..KimTamTy[Type1Lv].."#r"
			else
				str2 = "Ðiêu vån ðÕt c¤p cao nh¤t!".."#r"
			end
			str3 = "#cFF0000"..DwData[DwType1][2]..Attr3[Type1Lv]
			nIcons = TypeIcon3[Type1Lv]
		end		
		if DwType1 == "N" or DwType1 == "O" or DwType1 == "P" or DwType1 == "Q" then
			str1 = "#cFF0000"..DwData[DwType1][1]..Type1Lv.."#r"
			if Type1Lv <= 9 then
				str2 = "#cFF0000".."S¯ nguyên li®u c¥n thång c¤p: "..Type1LvNow.."/"..KimTamTy[Type1Lv].."#r"
			else
				str2 = "Ðiêu vån ðÕt c¤p cao nh¤t!".."#r"
			end
			str3 = "#cFF0000"..DwData[DwType1][2]..Attr4[Type1Lv]
			nIcons = TypeIcon4[Type1Lv]
		end		
	end
	-- if DwType2 ~= "0" then
		-- if DwData[DwType2] == "A" or DwData[DwType2] == "B" or DwData[DwType2] == "C" or DwData[DwType2] == "D" or DwData[DwType2] == "E" then
			-- str1 = "#cFF0000"..DwData[DwType2][1]..Type2Lv.."#r"
			-- str2 = "#cFF0000".."S¯ nguyên li®u c¥n thång c¤p: "..Type2LvNow.."/"..KimTamTy[Type2Lv].."#r"
			-- str3 = "#cFF0000"..DwData[DwType2][2]..Attr1[Type2Lv].."#r"
			-- nIcons = TypeIcon1[Type2Lv]
		-- end		
		-- if DwData[DwType2] == "F" or DwData[DwType2] == "G" or DwData[DwType2] == "H" or DwData[DwType2] == "Y" then
			-- str1 = "#cFF0000"..DwData[DwType2][1]..Type2Lv.."#r"
			-- str2 = "#cFF0000".."S¯ nguyên li®u c¥n thång c¤p: "..Type2LvNow.."/"..KimTamTy[Type2Lv].."#r"
			-- str3 = "#cFF0000"..DwData[DwType2][2]..Attr2[Type2Lv].."#r"
			-- nIcons = TypeIcon2[Type2Lv]
		-- end		
		-- if DwData[DwType2] == "J" or DwData[DwType2] == "K" or DwData[DwType2] == "L" or DwData[DwType2] == "M" then
			-- str1 = "#cFF0000"..DwData[DwType2][1]..Type2Lv.."#r"
			-- str2 = "#cFF0000".."S¯ nguyên li®u c¥n thång c¤p: "..Type2LvNow.."/"..KimTamTy[Type2Lv].."#r"
			-- str3 = "#cFF0000"..DwData[DwType2][2]..Attr3[Type2Lv].."#r"
			-- nIcons = TypeIcon3[Type2Lv]
		-- end		
		-- if DwData[DwType2] == "N" or DwData[DwType2] == "O" or DwData[DwType2] == "P" or DwData[DwType2] == "Q" then
			-- str1 = "#cFF0000"..DwData[DwType2][1]..Type2Lv.."#r"
			-- str2 = "#cFF0000".."S¯ nguyên li®u c¥n thång c¤p: "..Type2LvNow.."/"..KimTamTy[Type2Lv].."#r"
			-- str3 = "#cFF0000"..DwData[DwType2][2]..Attr4[Type2Lv].."#r"
			-- nIcons = TypeIcon4[Type2Lv]
		-- end		
	-- end	
	FinalData = str1..str2..str3
	return FinalData,nIcons
end
function GetDieuVanData(szAuthor)
	local Author = ""
	if szAuthor == nil then
		Author = "00000000000000" -- new
	else
		Author = szAuthor
	end
	local DwType1,Type1Lv,DwType2,Type2Lv = "0","00","0","00"
	DwType1 = string.sub(Author,9,9)
	Type1Lv = tonumber(string.sub(Author,10,11))	
	Type1LvNow = 0
	DwType2 = string.sub(Author,12,12)
	Type2Lv = tonumber(string.sub(Author,13,14))
	Type2LvNow = 0
	return DwType1,Type1Lv,Type1LvNow,DwType2,Type2Lv,Type2LvNow
end
--Author = "&LP10000000000000000000" -- old
-- Author = "&LP10000000000000000000000" -- new

-- function TBSearch_Index_EQU(Name,ID)
	-- if Name == "DBC_SECT_INFO" or  Name == "DBC_SECT_DESC" then
		-- local file = io.open("./SectInfo.dll", "r")
		-- local nChuanciData = {}
		-- local nData = {}
		-- if file ~= nil then
            -- for l in file:lines() do
			    -- if l == nil then
				    -- break
				-- end
				-- nData = Split(l, "\t")
			-- if tonumber(nData[1]) == ID  and  tonumber(nData[4]) == tonumber(Player:GetData("MEMPAI")) then	--m_levelinfo ??????????
				-- nChuanciData = {szLevelDesc = {nData[28],nData[29],nData[30],nData[31],nData[32]},szJingjie=nData[33],ItemID = tonumber(nData[27]),sectname=nData[26],m_levelinfo={{m_point = tonumber(nData[9])},{m_point = tonumber(nData[11])},{m_point = tonumber(nData[13])},{m_point = tonumber(nData[15])},{m_point = tonumber(nData[17])}},maxlevel=tonumber(nData[8]),limittype=tonumber(nData[19]),szName=nData[2],addskill=tonumber(nData[7]),lparam1=tonumber(nData[20]),lparam2=tonumber(nData[21])}							
				-- break
			-- end
			-- end
			-- file:close()
		-- end
	-- return nChuanciData
	-- end
	-- if Name == "SUPERTOOLTIP" then
		-- local file = io.open("./SectInfo.dll", "r")
		-- local nChuanciData = {}
		-- local nData = {}
		-- local k = 1
		-- if file ~= nil then
            -- for l in file:lines() do
			    -- if l == nil then
				    -- break
				-- end
				-- nData = Split(l, "\t")
				-- if tonumber(nData[7]) == ID and DataPool:GetPlayerMission_DataRound(480) == tonumber(nData[5]) then	--????????? ????
					-- Lua_SetNewExterior_DressBoxData("SUPERTOOLTIP,??1:"..nData[7]..",??2:"..nData[1].."")
					-- nChuanciData[k] = tonumber(nData[1])
					-- k = k + 1
				-- end
			-- end
			-- file:close()
		-- end
	-- return nChuanciData
-- end