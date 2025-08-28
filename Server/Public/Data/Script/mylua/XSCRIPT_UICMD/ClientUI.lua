x045002_g_scriptId = 045002

x045002_g_String_Char_Table=
{
	["Q"] = "100",
	["W"] = "101",
	["E"] = "102",
	["»"] = "103",
	["…"] = "104",
	["â"] = "105",
	["À"] = "106",
	["à"] = "107",
	[" "] = "108",
	["ã"] = "109",
	["ä"] = "110",
	["é"] = "111",
	["å"] = "112",
	["ç"] = "113",
	["R"] = "114",
	["T"] = "115",
	["Y"] = "116",
	["ü"] = "117",
	["›"] = "118",
	["‹"] = "119",
	["÷"] = "120",
	["€"] = "121",
	["U"] = "122",
	["Ÿ"] = "123",
	["⁄"] = "124",
	["û"] = "125",
	["ú"] = "126",
	["ù"] = "127",
	["ø"] = "128",
	["ª"] = "129",
	["∫"] = "130",
	["π"] = "131",
	["º"] = "132",
	["ˇ"] = "133",
	["I"] = "134",
	["Ã"] = "135",
	["Õ"] = "136",
	["ò"] = "137",
	["õ"] = "138",
	["Œ"] = "139",
	["O"] = "140",
	["“"] = "141",
	["”"] = "142",
	["ö"] = "143",
	["ô"] = "144",
	["ı"] = "145",
	["‘"] = "146",
	["ê"] = "147",
	["è"] = "148",
	["ì"] = "149",
	["ë"] = "150",
	["í"] = "151",
	["¥"] = "152",
	["ñ"] = "153",
	["ï"] = "154",
	["î"] = "155",
	["ó"] = "156",
	["≥"] = "157",
	["P"] = "158",
	["A"] = "159",
	["¿"] = "160",
	["¡"] = "161",
	["Ä"] = "162",
	["ƒ"] = "163",
	["√"] = "164",
	["≈"] = "164",
	["Ç"] = "166",
	["Å"] = "167",
	["É"] = "168",
	["∆"] = "169",
	["«"] = "170",
	["¬"] = "171",
	["Ö"] = "172",
	["Ñ"] = "173",
	["á"] = "174",
	["Ü"] = "175",
	["Á"] = "176",
	["S"] = "177",
	["D"] = "178",
	["–"] = "179",
	["G"] = "180",
	["H"] = "181",
	["J"] = "182",
	["K"] = "183",
	["L"] = "184",
	["Z"] = "185",
	["X"] = "186",
	["C"] = "187",
	["V"] = "188",
	["B"] = "189",
	["N"] = "190",
	["M"] = "191",
	["q"] = "192",
	["w"] = "193",
	["e"] = "194",
	["Ë"] = "195",
	["È"] = "196",
	["©"] = "197",
	["Î"] = "198",
	["®"] = "199",
	["Í"] = "200",
	["´"] = "201",
	["™"] = "202",
	["Æ"] = "203",
	["¨"] = "204",
	["≠"] = "205",
	["r"] = "206",
	["t"] = "207",
	["y"] = "208",
	["œ"] = "209",
	["˝"] = "210",
	["‹"] = "211",
	["÷"] = "212",
	["€"] = "213",
	["u"] = "214",
	["˘"] = "215",
	["˙"] = "216",
	["¯"] = "217",
	["¸"] = "218",
	["˚"] = "219",
	["ﬂ"] = "220",
	["◊"] = "221",
	["—"] = "222",
	["Ò"] = "223",
	["ÿ"] = "224",
	["Ê"] = "225",
	["i"] = "226",
	["Ï"] = "227",
	["Ì"] = "228",
	["∏"] = "229",
	["Ô"] = "230",
	["Ó"] = "231",
	["o"] = "232",
	["Ú"] = "233",
	["Û"] = "234",
	["˜"] = "235",
	["ˆ"] = "236",
	["ı"] = "237",
	["Ù"] = "238",
	["∞"] = "239",
	["Ø"] = "240",
	["µ"] = "241",
	["±"] = "242",
	["≤"] = "243",
	["Ω"] = "244",
	["∂"] = "245",
	["æ"] = "246",
	["˛"] = "247",
	["∑"] = "248",
	["ﬁ"] = "249",
	["p"] = "250",
	["a"] = "251",
	["‡"] = "252",
	["·"] = "253",
	["’"] = "254",
	["‰"] = "255",
	["„"] = "256",
	["Â"] = "257",
	["¢"] = "258",
	["°"] = "259",
	["£"] = "260",
	["∆"] = "261",
	["«"] = "262",
	["‚"] = "263",
	["•"] = "264",
	["§"] = "265",
	["ß"] = "266",
	["¶"] = "267",
	["Á"] = "268",
	["s"] = "269",
	["d"] = "270",
	[""] = "271",
	["g"] = "272",
	["h"] = "273",
	["j"] = "274",
	["k"] = "275",
	["l"] = "276",
	["z"] = "277",
	["x"] = "278",
	["c"] = "279",
	["v"] = "280",
	["b"] = "281",
	["n"] = "282",
	["m"] = "283",
	["0"] = "284",
	["1"] = "285",
	["2"] = "286",
	["3"] = "287",
	["4"] = "288",
	["5"] = "289",
	["6"] = "290",
	["7"] = "291",
	["8"] = "292",
	["9"] = "293",
	["f"] = "294",
	["F"] = "295",
}

function x045002_XSCRIPT( sceneId, selfId, type, param1, param2, param3,param4)
	if type == 0 then --TargetGUID
		local TargetGUID = LuaFnGuid2ObjId(sceneId, param1)
		SetMissionData(sceneId,selfId,CLIENT_UI_TARGETGUID,TargetGUID)
		x045002_ShowMsg( sceneId, selfId, "–ang ki¨m tra thÙng tin ["..GetName(sceneId,TargetGUID).."]!" )
	end
	
	if type == 1 then
		  
		local VoHon_Author = "";
		--********************--
		local str1,str2,str3,str4=tostring(param1),tostring(param2),tostring(param3),tostring(param4)
		--********************--
		local str=str1..str2..str3..str4
		--********************--
		while strlen(str)<36 do
			str=str.."0"
		end
		--********************--
		local nHuman=LuaFnGetCopyScene_HumanCount(sceneId)
		local targetId=-1
		for i=0,nHuman-1 do
			local HumanId=LuaFnGetCopyScene_HumanObjId(sceneId,i)
			local Player_Name=GetName(sceneId,HumanId)
			local st=""
			for i=1,strlen(Player_Name) do
				if x045002_g_String_Char_Table[strsub(Player_Name,i,i)] then
					st=st..x045002_g_String_Char_Table[strsub(Player_Name,i,i)]
				else
					st=st.."300"
				end
			end
			while strlen(st)<36 do
				st=st.."0"
			end
			if st==str then
				targetId=HumanId
				break
			end
		end
		--********************--
		if targetId<0 or LuaFnIsObjValid(sceneId,targetId)~=1 or LuaFnIsCanDoScriptLogic(sceneId,targetId)~=1 or LuaFnIsCharacterLiving(sceneId,targetId)~=1 then
			BeginEvent(sceneId)
				AddText(sceneId,"KhÙng tÏm th§y dÊ liÆu c¸a ngﬂ∂i chΩi, xin h„y thÿ l’i sau!"..param1)
			EndEvent(sceneId)
			DispatchMissionTips(sceneId,selfId)
			return
		end  
		  
		  
		local ItemID = LuaFnGetItemTableIndexByIndex( sceneId, targetId, 118 );
		if ItemID >= 10308001 and ItemID <= 10308099 then
			local Author, szAuthor = LuaFnGetItemCreator(sceneId, targetId, 118);
			if szAuthor then				
				VoHon_Author = szAuthor;
			else
				if WuhunVersion == 1 then
					VoHon_Author = "0010000050010----------------------------00";
				else
					VoHon_Author = "106000010000000001001001001001001001001001001000"
				end			
				-- VoHon_Author = "106000010000000001001001001001001001001001001000";
			end
		end
		BeginUICommand(sceneId)
			UICommand_AddString(sceneId,VoHon_Author)
			UICommand_AddInt(sceneId,WG)
			UICommand_AddInt(sceneId,WGATTR)
		EndUICommand(sceneId)
		DispatchUICommand(sceneId,selfId,20111213)
	end
	if type == 2 then
		BankBegin(sceneId, selfId, selfId)
	end
	if type == 99 then --Log Chat GM by Thang647
		-- x045002_ShowMsg( sceneId, selfId, param1)
	
		local k1=param1
		local k2=param2
		local k3=param3
		local k4=param4
		local nText = k1..k2..k3..k4
		local DecodeText = gsub(Decode_String(nText),"?","")
			
		--x045002_ShowMsg( sceneId, selfId, DecodeText)
		
		x045002_LogChat(sceneId, selfId,DecodeText)
	end
end
function x045002_ShowMsg( sceneId, selfId, strMsg)
	BeginEvent( sceneId )
		AddText( sceneId, strMsg )
	EndEvent( sceneId )
	DispatchMissionTips( sceneId, selfId )    
end

function Decode_String(encoded_str)

	-- local Reverse_String_Table = {}
	-- for k, v in pairs(String_Table) do
		-- Reverse_String_Table[v] = k
	-- end
 
 local decoded_text = ""

    -- Duy?t qua t?ng nhÛm 3 s? trong chu?i
    for i = 1, strlen(encoded_str), 3 do
        local num = strsub(encoded_str, i, i + 2) -- L?y 3 k˝ t?
        if x045002_g_String_Char_Table_RV[num] then
            decoded_text = decoded_text .. x045002_g_String_Char_Table_RV[num]
        else
            decoded_text = decoded_text .. "?" -- K˝ t? khÙng x·c d?nh
        end
    end
	
    return decoded_text
end
function x045002_LogChat(sceneId, selfId,str)
	
	local mybname = LuaFnGetGuildName(sceneId, selfId)
	local nowYear = GetTodayYear();
	local nowMonth = GetTodayMonth();
	nowMonth=nowMonth+1;
	local nowDate = GetTodayDate();
	local nHour	= GetHour()
	local nMinute = GetMinute()
	local nName = LuaFnGetName(sceneId, selfId)
	local nGuid = LuaFnGetGUID(sceneId, selfId)
	local handle = openfile("/home/tlbb/logbak/ChatGM.txt","a+")
	
	if nil ~= handle then
		write(handle,"Th∂i gian ["..nowYear.."-"..nowMonth.."-"..nowDate.." "..nHour..":"..nMinute.."] ,Nh‚n vßt ["..nName.."] ,Nh‚n vßt ID ["..nGuid.."] ,Chat:"..str)
		write(handle,tostring("\n"))
		closefile(handle)
	end
end

x045002_g_String_Char_Table_RV=
{
	["100"] = "Q",
	["101"] = "W",
	["102"] = "E",
	["103"] = "»",
	["104"] = "…",
	["105"] = "â",
	["106"] = "À",
	["107"] = "à",
	["108"] = " ",
	["109"] = "ã",
	["110"] = "ä",
	["111"] = "é",
	["112"] = "å",
	["113"] = "ç",
	["114"] = "R",
	["115"] = "T",
	["116"] = "Y",
	["117"] = "ü",
	["118"] = "›",
	["119"] = "‹",
	["120"] = "÷",
	["121"] = "€",
	["122"] = "U",
	["123"] = "Ÿ",
	["124"] = "⁄",
	["125"] = "û",
	["126"] = "ú",
	["127"] = "ù",
	["128"] = "ø",
	["129"] = "ª",
	["130"] = "∫",
	["131"] = "π",
	["132"] = "º",
	["133"] = "ˇ",
	["134"] = "I",
	["135"] = "Ã",
	["136"] = "Õ",
	["137"] = "ò",
	["138"] = "õ",
	["139"] = "Œ",
	["140"] = "O",
	["141"] = "“",
	["142"] = "”",
	["143"] = "ö",
	["144"] = "ô",
	["145"] = "ı",
	["146"] = "‘",
	["147"] = "ê",
	["148"] = "è",
	["149"] = "ì",
	["150"] = "ë",
	["151"] = "í",
	["152"] = "¥",
	["153"] = "ñ",
	["154"] = "ï",
	["155"] = "î",
	["156"] = "ó",
	["157"] = "≥",
	["158"] = "P",
	["159"] = "A",
	["160"] = "¿",
	["161"] = "¡",
	["162"] = "Ä",
	["163"] = "ƒ",
	["164"] = "√",
	["164"] = "≈",
	["166"] = "Ç",
	["167"] = "Å",
	["168"] = "É",
	["169"] = "∆",
	["170"] = "«",
	["171"] = "¬",
	["172"] = "Ö",
	["173"] = "Ñ",
	["174"] = "á",
	["175"] = "Ü",
	["176"] = "Á",
	["177"] = "S",
	["178"] = "D",
	["179"] = "–",
	["180"] = "G",
	["181"] = "H",
	["182"] = "J",
	["183"] = "K",
	["184"] = "L",
	["185"] = "Z",
	["186"] = "X",
	["187"] = "C",
	["188"] = "V",
	["189"] = "B",
	["190"] = "N",
	["191"] = "M",
	["192"] = "q",
	["193"] = "w",
	["194"] = "e",
	["195"] = "Ë",
	["196"] = "È",
	["197"] = "©",
	["198"] = "Î",
	["199"] = "®",
	["200"] = "Í",
	["201"] = "´",
	["202"] = "™",
	["203"] = "Æ",
	["204"] = "¨",
	["205"] = "≠", 
	["206"] = "r",
	["207"] = "t",
	["208"] = "y",
	["209"] = "œ",
	["210"] = "˝",
	["211"] = "‹",
	["212"] = "÷",
	["213"] = "€",
	["214"] = "u",
	["215"] = "˘",
	["216"] = "˙",
	["217"] = "¯",
	["218"] = "¸",
	["219"] = "˚",
	["220"] = "ﬂ",
	["221"] = "◊",
	["222"] = "—",
	["223"] = "Ò",
	["224"] = "ÿ",
	["225"] = "Ê",
	["226"] = "i",
	["227"] = "Ï",
	["228"] = "Ì",
	["229"] = "∏",
	["230"] = "Ô",
	["231"] = "Ó",
	["232"] = "o",
	["233"] = "Ú",
	["234"] = "Û",
	["235"] = "˜",
	["236"] = "ˆ",
	["237"] = "ı",
	["238"] = "Ù",
	["239"] = "∞",
	["240"] = "Ø",
	["241"] = "µ",
	["242"] = "±",
	["243"] = "≤",
	["244"] = "Ω",
	["245"] = "∂",
	["246"] = "æ",
	["247"] = "˛",
	["248"] = "∑",
	["249"] = "ﬁ",
	["250"] = "p",
	["251"] = "a",
	["252"] = "‡",
	["253"] = "·",
	["254"] = "’",
	["255"] = "‰",
	["256"] = "„",
	["257"] = "Â",
	["258"] = "¢",
	["259"] = "°",
	["260"] = "£",
	["261"] = "∆",
	["262"] = "«",
	["263"] = "‚",
	["264"] = "•",
	["265"] = "§",
	["266"] = "ß",
	["267"] = "¶",
	["268"] = "Á",
	["269"] = "s",
	["270"] = "d",
	["271"] = "",
	["272"] = "g",
	["273"] = "h",
	["274"] = "j",
	["275"] = "k",
	["276"] = "l",
	["277"] = "z",
	["278"] = "x",
	["279"] = "c",
	["280"] = "v",
	["281"] = "b",
	["282"] = "n",
	["283"] = "m",
	["284"] = "0",
	["285"] = "1",
	["286"] = "2",
	["287"] = "3",
	["288"] = "4",
	["289"] = "5",
	["290"] = "6",
	["291"] = "7",
	["292"] = "8",
	["293"] = "9",
	["294"] = "f",
	["295"] = "F",
}
