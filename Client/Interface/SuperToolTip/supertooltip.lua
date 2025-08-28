local CU_MONEY			= 1	-- Ç®
local CU_GOODBAD		= 2	-- ÉÆ¶ñÖµ
local CU_MORALPOINT	= 3	-- Ê¦µÂµã
local CU_TICKET			= 4 -- ¹ÙÆ±Ç®
local CU_YUANBAO		= 5	-- Ôª±¦
local CU_ZENGDIAN		= 6 -- Ôùµã
local CU_MENPAI_POINT	= 7 -- Ê¦ÃÅ¹±Ï×¶È
local CU_MONEYJZ		= 8 -- ½»×Ó
local CU_BIND_YUANBAO	= 9 -- °ó¶¨Ôª±¦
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
local DWINFO = {
"A01","B01","C01","D01","E01","F01","G01","H01","Y01","J01","K01","L01","M01","N01","O01","P01","Q01",
"A02","B02","C02","D02","E02","F02","G02","H02","Y02","J02","K02","L02","M02","N02","O02","P02","Q02",
"A03","B03","C03","D03","E03","F03","G03","H03","Y03","J03","K03","L03","M03","N03","O03","P03","Q03",
"A04","B04","C04","D04","E04","F04","G04","H04","Y04","J04","K04","L04","M04","N04","O04","P04","Q04",
"A05","B05","C05","D05","E05","F05","G05","H05","Y05","J05","K05","L05","M05","N05","O05","P05","Q05",
"A06","B06","C06","D06","E06","F06","G06","H06","Y06","J06","K06","L06","M06","N06","O06","P06","Q06",
"A07","B07","C07","D07","E07","F07","G07","H07","Y07","J07","K07","L07","M07","N07","O07","P07","Q07",
"A08","B08","C08","D08","E08","F08","G08","H08","Y08","J08","K08","L08","M08","N08","O08","P08","Q08",
"A09","B09","C09","D09","E09","F09","G09","H09","Y09","J09","K09","L09","M09","N09","O09","P09","Q09",
"A10","B10","C10","D10","E10","F10","G10","H10","Y10","J10","K10","L10","M10","N10","O10","P10","Q10",
}
local VoHon = {}
local VoHon_Base = {"S½ c¤p", "Xu¤t s¡c", "Ki®t xu¤t", "Trác vi®t", "Toàn mÛ"}
local VoHon_CamTinh = {"ÐÆng c¤p hþp thành 5 là có th¬ khai phong!","C¥m tinh: Phong, kh¡c chª ð¸a, b¸ höa kh¡c chª.","C¥m tinh: Th±, kh¡c chª thüy, b¸ phong kh¡c chª.","C¥m tinh: Thüy, kh¡c chª höa, b¸ ð¸a kh¡c chª.","C¥m tinh: Höa, kh¡c chª phong, b¸ thüy kh¡c chª."}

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
		-- ThongBao(table.getn(DWINFO))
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
		-- !!!reloadscript =SuperTooltip
		if typeDesc == "#cffcc99TRANTHUPLUS_1" then
			if szAuthor == nil then
				local Name,Level = GetPetNameInEg(ShopTime)
				if Name == -1 then
					Name = "POKEMON"
				end				
				SuperTooltip_Title = SuperTooltip_Title..Name
				szExplain = "Trân thú lung quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "Siêu C¤p Trân Thú Lung"
			else
				local IDPET = tonumber(string.sub(szAuthor,9,string.len(szAuthor)))
				local Name,Level = GetPetNameInEg(IDPET)
				if Name == -1 then
					Name = "POKEMON"
				end
				SuperTooltip_Title = SuperTooltip_Title..Name
				szExplain = "Trân thú lung quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "Siêu C¤p Trân Thú Lung"
				szAuthor = nil
			end
		end
		if typeDesc == "#cffcc99TRANTHUPLUS_2" then
			if szAuthor == nil then
				local Name,Level = GetPetNameInEg(ShopTime)
				if Name == -1 then
					Name = "POKEMON"
				end				
				SuperTooltip_Title = SuperTooltip_Title..Name
				szExplain = "TrÑng Trân thú quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "TrÑng Trân Thú"
			else
				local IDPET = tonumber(string.sub(szAuthor,9,string.len(szAuthor)))
				local Name,Level = GetPetNameInEg(IDPET)
				if Name == -1 then
					Name = "POKEMON"
				end
				SuperTooltip_Title = SuperTooltip_Title..Name
				szExplain = "TrÑng Trân thú quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "TrÑng Trân Thú"
				szAuthor = nil				
			end
		end
		if typeDesc == "#cffcc99TRANTHUPLUS_3" then
			if szAuthor == nil then
				local Name,Level = GetPetNameInEg(ShopTime)
				-- ThongBao(ShopTime)
				if Name == -1 then
					Name = "POKEMON"
				end				
				SuperTooltip_Title = "Thë Pet Boss: "..Name
				szExplain = "Thë quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "Thë Pet Boss"
			else
				local IDPET = tonumber(string.sub(szAuthor,9,string.len(szAuthor)))
				local Name,Level = GetPetNameInEg(IDPET)
				if Name == -1 then
					Name = "POKEMON"
				end
				SuperTooltip_Title = "Thë Pet Boss: "..Name
				szExplain = "Thë quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "Thë Pet Boss"
				szAuthor = nil				
			end
		end
		
		if typeDesc == "#cffcc99TLBB_MONEY1" then
			local Point = 0
			if szAuthor ~= nil then
				local Num = string.sub(szAuthor,9,16)
				Point = tonumber(Num)
			end
			if Point <= 0 then
				SuperTooltip_Title = "#GPhiªu Ði¬m T£ng Không Hþp L®"
				szPropertys = "#GPhiªu này không có giá tr¸ sØ døng"		
			else
				local nNumber = GetMoneyToNumberShow(Point)
				if nNumber ~= "no" then
					SuperTooltip_Title = "#GPhiªu "..nNumber.." Ði¬m T£ng"
					szPropertys = "#GPhiªu ði¬m t£ng này có "..nNumber.." ði¬m t£ng"
				end
			end
			typeDesc = "#GPhiªu Ði¬m T£ng"			
			szExplain = "#GPhiªu ði¬m t£ng có th¬ dùng ð¬ giao d¸ch#r(nh¤p chuµt phäi ð¬ dùng)"
			szAuthor = nil
		end
		if typeDesc == "#cffcc99TLBB_MONEY2" then
			local Point = 0
			if szAuthor ~= nil then
				local Num = string.sub(szAuthor,9,16)
				Point = tonumber(Num)
			end
			if Point <= 0 then
				SuperTooltip_Title = "#YPhiªu Vàng Không Hþp L®"
				szPropertys = "#YPhiªu vàng này không có giá tr¸ sØ døng"			
			else
				local nNumber = GetMoneyToNumberShow(Point)
				if nNumber ~= "no" then
					SuperTooltip_Title = "#YPhiªu "..nNumber.." Vàng"
					szPropertys = "#YPhiªu vàng này có "..nNumber.." vàng"
				end
			end
			typeDesc = "#YPhiªu Vàng"			
			szExplain = "#YPhiªu vàng có th¬ dùng ð¬ giao d¸ch#r(nh¤p chuµt phäi ð¬ dùng)"
			szAuthor = nil
		end
		-- !!!reloadscript =SuperTooltip
		if typeDesc == "#cffcc99TLBB_MONEY3" then
			local Point = 0
			local ticketNumber = "0"
			if szAuthor ~= nil then
				Point = tonumber(string.sub(szAuthor,19,26))
				ticketNumber = tonumber(string.sub(szAuthor,9,18))
			end
			if Point <= 0 then
				SuperTooltip_Title = "#YPhiªu Kim Nguyên Bäo Không Hþp L®"
				szPropertys = "#YPhiªu Kim Nguyên Bäo này không có giá tr¸ sØ døng"			
			else
				local nNumber = GetMoneyToNumberShow(Point)
				if nNumber ~= "no" then
					SuperTooltip_Title = "#YPhiªu Kim Nguyên Bäo"
					szPropertys = "#WPhiªu Kim Nguyên Bäo này có #G"..nNumber.."#W Kim Nguyên Bäo"
				end
			end
			typeDesc = "Seri:#b#H"..tostring(ticketNumber)			
			szExplain = "#YPhiªu Kim Nguyên Bäo có th¬ dùng ð¬ giao d¸ch#r(nh¤p chuµt phäi ð¬ dùng)"
			szAuthor = nil
		end
		-- local IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4 = GetThongTinVoHon()
		if typeDesc then
			-- vo hon new
			if typeDesc == "#cffcc99Võ H°n-NEW" then
				local nDataWh = GetVoHonInfo(szAuthor)
				if szPropertys == nil then
					szPropertys = nDataWh
				else
					if string.find(szPropertys,"#cccffffÐã ðßþc c¯ ð¸nh #r") then
						szPropertys = string.gsub(szPropertys,"#cccffffÐã ðßþc c¯ ð¸nh #r","#cccffffÐã ðßþc c¯ ð¸nh #r"..nDataWh);
					elseif string.find(szPropertys,"#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r") then
						szPropertys = string.gsub(szPropertys,"#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r","#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r"..nDataWh);
					else
						szPropertys = nDataWh..szPropertys;
					end
				end
				-- ThongBao("x1")
			end
			-- vo hon old
			if typeDesc == "#cffcc99Võ H°n-OLD" then			
				-- ThongBao("x2")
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
					VoHon.Exp = "#cC8B88EKinh nghi®m: "..tonumber(string.sub(VoHon.Author,4,8)).."/"..GetVoHonExpOldVersion(VoHon.Level);
					VoHon.Base = tonumber(string.sub(VoHon.Author,9,9)) - 5;

					local VoHon_rate = (tonumber(string.sub(VoHon.Author,9,11)) - 400)/1000;
					
					local pExtra = math.floor(VoHon.Level*VoHon_rate)
					
					VoHon.TrThanh = "#cff6633Ði¬m trß·ng thành: "..string.sub(VoHon.Author,9,11).." ("..VoHon_Base[VoHon.Base+1]..")";
					if VoHon.Type == 1 then
						VoHon.CuongLuc = "Cß¶ng lñc +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+1) + pExtra).." (Cß¶ng lñc ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,1)..")";
						VoHon.NoiLuc = "Nµi lñc +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+2) + pExtra).." (Nµi lñc ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,2)..")";
						VoHon.TheLuc = "Th¬ lñc +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+3) + pExtra).." (Th¬ lñc ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,3)..")";
						VoHon.TriLuc = "Trí lñc +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+4) + pExtra).." (Trí lñc ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,4)..")";
						VoHon.ThanPhap = "Thân pháp +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+5) + pExtra).." (Thân pháp ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,5)..")";
					end
					if VoHon.Type == 2 then
						VoHon.CuongLuc = "Cß¶ng lñc +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+2) + pExtra).." (Cß¶ng lñc ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,2)..")";
						VoHon.NoiLuc = "Nµi lñc +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+1) + pExtra).." (Nµi lñc ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,1)..")";
						VoHon.TheLuc = "Th¬ lñc +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+3) + pExtra).." (Th¬ lñc ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,3)..")";
						VoHon.TriLuc = "Trí lñc +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+4) + pExtra).." (Trí lñc ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,4)..")";
						VoHon.ThanPhap = "Thân pháp +"..(GetVoHonPropertyOldVersion(VoHon.Level,VoHon.Base*5+5) + pExtra).." (Thân pháp ban ð¥u: "..GetVoHonPropertyOldVersion(VoHon.Level,5)..")";
					end
					VoHon.BaseValue = "#r#cffcc00"..VoHon.CuongLuc.."#r"..VoHon.NoiLuc.."#r"..VoHon.TheLuc.."#r"..VoHon.TriLuc.."#r"..VoHon.ThanPhap;
					VoHon.HopThanh = "#r#cff6633ÐÆng c¤p hþp thành: "..string.sub(VoHon.Author,12,12);
					VoHon.SlotLevel = "#r#cff66ccS¯ khung thuµc tính m· rµng: "..string.sub(VoHon.Author,13,13);
					VoHon.OptionStr = "";
					VoHon.Option = string.sub(VoHon.Author,14,16);
					if VoHon.Option ~= "---" then
						local Option1,Option2 = GetVoHonOptionOldVersion(tonumber(VoHon.Option),VoHon.Base)  -- !!!reloadscript =SuperTooltip
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..Option1..Option2;
					end
					VoHon.Option = string.sub(VoHon.Author,17,19);
					if VoHon.Option ~= "---" then
						local Option1,Option2 = GetVoHonOptionOldVersion(tonumber(VoHon.Option),VoHon.Base)  
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..Option1..Option2;
					end
					VoHon.Option = string.sub(VoHon.Author,20,22);
					if VoHon.Option ~= "---" then
						local Option1,Option2 = GetVoHonOptionOldVersion(tonumber(VoHon.Option),VoHon.Base)  
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..Option1..Option2;
					end
					VoHon.Option = string.sub(VoHon.Author,23,25);
					if VoHon.Option ~= "---" then
						local Option1,Option2 = GetVoHonOptionOldVersion(tonumber(VoHon.Option),VoHon.Base)  
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..Option1..Option2;
					end
					VoHon.Option = string.sub(VoHon.Author,26,28);
					if VoHon.Option ~= "---" then
						local Option1,Option2 = GetVoHonOptionOldVersion(tonumber(VoHon.Option),VoHon.Base)  
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..Option1..Option2;
					end
					VoHon.Option = string.sub(VoHon.Author,29,31);
					if VoHon.Option ~= "---" then
						local Option1,Option2 = GetVoHonOptionOldVersion(tonumber(VoHon.Option),VoHon.Base)  
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..Option1..Option2;
					end
					VoHon.Option = string.sub(VoHon.Author,32,34);
					if VoHon.Option ~= "---" then
						local Option1,Option2 = GetVoHonOptionOldVersion(tonumber(VoHon.Option),VoHon.Base)  
						VoHon.OptionStr = VoHon.OptionStr.."#r#Y"..Option1..Option2;
					end
					VoHon.SkillStr = "";
					VoHon.Skill = string.sub(VoHon.Author,35,36);
					if VoHon.Skill ~= "--" then
						VoHon.SkillStr = "#r#cff6633KÛ nång võ h°n lînh ngµ: ";
						Skill = tonumber(VoHon.Skill);
						local Skill1A,Skill1B = GetVoHonSkillOldVerison(1,Skill)
						VoHon.SkillStr = VoHon.SkillStr.."#r#c009933"..Skill1A.."#r#ccccccc"..Skill1B;
					end
					VoHon.Skill = string.sub(VoHon.Author,37,39);
					if VoHon.Skill ~= "---" then
						Skill = tonumber(VoHon.Skill);
						local Skill2A,Skill2B = GetVoHonSkillOldVerison(2,Skill)						
						VoHon.SkillStr = VoHon.SkillStr.."#r#c009933"..Skill2A.."#r#ccccccc"..Skill2B;
					end
					VoHon.Skill = string.sub(VoHon.Author,40,41);
					if VoHon.Skill ~= "--" then
						Skill = tonumber(VoHon.Skill);
						local Skill3A,Skill3B = GetVoHonSkillOldVerison(3,Skill)												
						VoHon.SkillStr = VoHon.SkillStr.."#r#c009933"..Skill3A.."#r#ccccccc"..Skill3B;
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
				if szPropertys == nil then
					szPropertys = VoHon.Property
				else
					if string.find(szPropertys,"#cccffffÐã ðßþc c¯ ð¸nh #r") then
						szPropertys = string.gsub(szPropertys,"#cccffffÐã ðßþc c¯ ð¸nh #r","#cccffffÐã ðßþc c¯ ð¸nh #r"..VoHon.Property);
					elseif string.find(szPropertys,"#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r") then
						szPropertys = string.gsub(szPropertys,"#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r","#cccffffKhi trang b¸ s¨ ðßþc c¯ ð¸nh #r"..VoHon.Property);
					else
						szPropertys = VoHon.Property..szPropertys;
					end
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
					local AttrAll2 = string.sub(szAuthor,27,27)
					local nAttrHp = tonumber(string.sub(szAuthor,20,23))
					local nAttrAll = tonumber(string.sub(szAuthor,25,26))
					local nAttrAll2 = tonumber(string.sub(szAuthor,28,29))
					if ItemTime == 0 then
						if AttrHp == "A" then
							if nAttrHp > 0 then
								szPropertys = szPropertys.."#YMáu lên gi¾i hÕn + "..nAttrHp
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
						if AttrAll2 == "Q" then
							if nAttrAll2 > 0 then
								szPropertys = szPropertys.."#r#YT¤t cä thuµc tính +"..nAttrAll2
							end
						end		
						szPropertys = szPropertys.."#c33ffcc#rHÕn dùng vînh vi­n"
					else
						if AttrHp == "A" then
							if nAttrHp > 0 then
								szPropertys = szPropertys.."#YMáu lên gi¾i hÕn + "..nAttrHp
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
						if AttrAll2 == "Q" then
							if nAttrAll2 > 0 then
								szPropertys = szPropertys.."#r#YT¤t cä thuµc tính +"..nAttrAll2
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
			if typeDesc == "#cffcc99Mão" or typeDesc == "#cffcc99Hài" or typeDesc == "#cffcc99Hµ Kiên" or typeDesc == "#cffcc99Yêu Ðái" or typeDesc == "#cffcc99Hµ Thü" or typeDesc == "#cffcc99Hµ Phù" or typeDesc == "#cffcc99Gi¾i Chï" or typeDesc == "#cffcc99HÕng Liên"  or typeDesc == "#cffcc99Hµ Uy¬n" 
			or typeDesc == "#cffcc99Y Phøc" or typeDesc == "#cffcc99Ðao Búa" or typeDesc == "#cffcc99Thß½ng B±ng" or typeDesc == "#cffcc99Ð½n Ðoän" or typeDesc == "#cffcc99Song Ðoän"
			or typeDesc == "#cffcc99Phiªn" or typeDesc == "#cffcc99Khuyên" or typeDesc == "#cffcc99Nö" then
				local IsDw = 0
				local DwInfoNow = string.sub(szAuthor,9,11)
				for i, nIsDw in DWINFO do
					if nIsDw == DwInfoNow then
						IsDw = 1
					end
				end
				if IsDw == 0 then
					local Check = string.sub(szAuthor,9,9)
					if Check == "0" then
						szPropertys = szPropertys
						szAuthor = nil;
					else
						szPropertys = szPropertys
						szAuthor = szAuthor
					end
					-- szPropertys = szPropertys
					-- szAuthor = szAuthor
				end
				if IsDw == 1 then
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

		if( typeDesc ~= nil ) then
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
		
		if(szAuthor ~= nil) then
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
		local IsVoHon,_,_,_,_,_ = GetThongTinVoHon()
		if string.find(SuperTooltip_Title, "Thú CßÞi: ") then
			SuperTooltip_StaticPart_Item1:SetText(string.gsub(SuperTooltips:GetDesc1()," v§t ph¦m",""))
		elseif IsVoHon == 1 then
			SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
			SuperTooltip_StaticPart_Item2:SetText("#cC8B88EC¤p: 0");
			SuperTooltip_StaticPart_Item3:SetText("#GKinh ngi®m: 0/0");
			SuperTooltip_StaticPart_Item4:SetText("");
		elseif IsVoHon == 2 then 
			SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
			local _,_,_,_,_,WhLvExp,WhExp,_,_,_,_,_,_,_,_,_,_ = GetVoHonData(szAuthor)
			if WhLvExp > Player:GetData("LEVEL") then
				SuperTooltip_StaticPart_Item2:SetText("#cff0000C¤p: "..WhLvExp);
			else
				SuperTooltip_StaticPart_Item2:SetText("#cC8B88EC¤p: "..WhLvExp);
			end
			local EXP_Table={325,422,548,712,925,1202,1562,2030,2639,3166,3799,4558,5469,6562,7874,9448,11337,13604,16324,17956,19751,21726,23898,26287,28915,31806,34986,38484,42332,44448,46670,49003,51453,54025,56726,59562,62540,65667,68950,71708,74576,77559,80661,83887,87242,90731,94360,98134,102059,107161,112519,118144,124051,130253,136765,143603,150783,158322,167821,177890,188563,199876,211868,224580,238054,252337,267477,283525,297701,312586,328215,344625,361856,379948,398945,418892,439836,461827,494154,528744,565756,605358,647733,693074,741589,793500,849045,908478,999325,1099257,1209182,1330100,1463110,1609421,1770363,1947399,2142138,2356351,2591986,2691986}			
			SuperTooltip_StaticPart_Item3:SetText("#GKinh ngi®m: "..WhExp.."/"..EXP_Table[WhLvExp]);
			SuperTooltip_StaticPart_Item4:SetText("");
		elseif IsVoHon == 3 then
			if VoHon.Type == 1 then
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
			end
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
			-- SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
			-- SuperTooltip_StaticPart_Item2:SetText(SuperTooltips:GetDesc2());			
			-- SuperTooltip_StaticPart_Item3:SetText(SuperTooltips:GetDesc3());
		end
		
		local StrongLevel = SuperTooltips:GetDesc4();
		if (StrongLevel ~= "" and tonumber(StrongLevel)>0) then
			SuperTooltip_StaticPart_Item4:SetText("#c0FFFFFCß¶ng hóa: +"..SuperTooltips:GetDesc4());
		end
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
		if IsVoHon == 0 then
			SuperTooltip_ShortDesc_Text:SetText(typeDesc);		
		else
			SuperTooltip_ShortDesc_Text:SetText("#cFF0000Võ H°n");
		end
		if(szAuthor ~= nil ) then -- !!!reloadscript =SuperTooltip
			if string.find(typeDesc,"Long Vån") or IsVoHon == 2 or IsVoHon == 3 then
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
	IsVoHon = 0
	VoHon.Is = 0;
	VoHon.Type = 0;
	VoHon.IsSkill = 0;	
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
	ShopTime = tonumber(nTime)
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
-- function GetDieuVanData(szAuthor)
	-- local Author = ""
	-- if szAuthor == nil then
		-- Author = "00000000000000" -- new
	-- else
		-- Author = szAuthor
	-- end
	-- local DwType1 = string.sub(Author,9,9)
	-- local Type1Lv = tonumber(string.sub(Author,10,11))	
	-- local Type1LvNow = 0
	-- local DwType2 = string.sub(Author,12,12)
	-- local Type2Lv = tonumber(string.sub(Author,13,14))
	-- local Type2LvNow = 0
	-- return DwType1,Type1Lv,Type1LvNow,DwType2,Type2Lv,Type2LvNow
-- end

function GetVoHonData(szAuthor)
	local Author = ""
	if szAuthor == nil then
		Author = "00000000106000010000000001001001001001001001001001001000" -- new
	else
		Author = szAuthor
	end
	local WhLv = tonumber(string.sub(Author,1+8,1+8))
	local Grow = tonumber(string.sub(Author,2+8,5+8))	
	local Skill1 = string.sub(Author,46+8,46+8)
	local Skill2 = string.sub(Author,47+8,47+8)
	local Skill3 = string.sub(Author,48+8,48+8)
	local WhLvExp = tonumber(string.sub(Author,6+8,8+8))
	local WhExp = tonumber(string.sub(Author,9+8,15+8))
	local Whstr1=tonumber(string.sub(Author,16+8,18+8))
	local Whstr2=tonumber(string.sub(Author,19+8,21+8))
	local Whspr1=tonumber(string.sub(Author,22+8,24+8))
	local Whspr2=tonumber(string.sub(Author,25+8,27+8))
	local Whcon1=tonumber(string.sub(Author,28+8,30+8))
	local Whcon2=tonumber(string.sub(Author,31+8,33+8))
	local Whint1=tonumber(string.sub(Author,34+8,36+8))
	local Whint2=tonumber(string.sub(Author,37+8,39+8))
	local Whdex1=tonumber(string.sub(Author,40+8,42+8))
	local Whdex2=tonumber(string.sub(Author,43+8,45+8))
	return WhLv,Grow,Skill1,Skill2,Skill3,WhLvExp,WhExp,Whstr1,Whstr2,Whspr1,Whspr2,Whcon1,Whcon2,Whint1,Whint2,Whdex1,Whdex2
end
-- !!!reloadscript =SuperTooltip
function GetThongTinVoHon()
	local ItemName = SuperTooltips:GetTitle()
	local IsVoHon = 0
	local SkillPlus = "no"
	local Attr1 = "0"
	local Attr2 = "0"
	local Attr3 = "0"
	local Attr4 = "0"
	if ItemName then
		if ItemName == "#cff0000Võ H°n S½ C¤p" then
			IsVoHon = 1
			SkillPlus = "#ccc33ccThuµc tính: Chßa kích hoÕt"
		elseif ItemName == "#cff0000Hàn Bång Chi H°n" then
			IsVoHon = 2
			SkillPlus = "#HThuµc tính Hàn Bång, kh¡c chª Lôi Ðình"
			Attr1 = "#YBång công +"
			Attr2 = "#YKháng bång +"
			Attr3 = "#YKháng huy«n +"
			Attr4 = "#YGiäm kháng bång +"
		elseif ItemName == "#cff0000Li®t Höa Chi H°n" then
			IsVoHon = 2
			SkillPlus = "#cFF0000Thuµc tính Li®t Höa, kh¡c chª VÕn Ðµc"
			Attr1 = "#YHöa công +"
			Attr2 = "#YKháng höa +"
			Attr3 = "#YKháng ðµc +"
			Attr4 = "#YGiäm kháng höa +"
		elseif ItemName == "#cff0000Lôi Ðình Chi H°n" then
			IsVoHon = 2
			SkillPlus = "#YThuµc tính Lôi Ðình, kh¡c chª Hàn Bång"
			Attr1 = "#YHuy«n công +"
			Attr2 = "#YKháng huy«n +"
			Attr3 = "#YKháng bång +"
			Attr4 = "#YGiäm kháng huy«n +"
		elseif ItemName == "#cff0000VÕn Ðµc Chi H°n" then
			IsVoHon = 2
			SkillPlus = "#GThuµc tính VÕn Ðµc, kh¡c chª Li®t Höa"
			Attr1 = "#YÐµc công +"
			Attr2 = "#YKháng ðµc +"
			Attr3 = "#YKháng höa +"
			Attr4 = "#YGiäm kháng ðµc +"
		elseif ItemName == "#cff0000Lßu Ly Di­m" or ItemName == "#cff0000Ngñ Dao Bàn" then
			IsVoHon = 3
		end
	end
	return IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4
end
--local IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4 =GetThongTinVoHon()
function GetVoHonSkillData(Skill,WhLv)
	if Skill == nil then
		return 0,0
	end
	local SkillData = {}
	SkillData["Q"]={"Thanh D§t Chi H°n","Phiªn, Hoàn tång nµi ngoÕi công c½ bän 70%%","Phiªn, Hoàn tång nµi ngoÕi công c½ bän 80%%","Phiªn, Hoàn tång nµi ngoÕi công c½ bän 90%%","Phiªn, Hoàn tång nµi ngoÕi công c½ bän 100%%","Phiªn, Hoàn tång nµi ngoÕi công c½ bän 110%%","Phiªn, Hoàn tång nµi ngoÕi công c½ bän 120%%"}
	SkillData["W"]={"Hàn Phong Chi H°n","Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 70%%","Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 80%%","Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 90%%","Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 100%%","Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 110%%","Ð½n ðoän, Song ðoän tång nµi ngoÕi công c½ bän 120%%"}
	SkillData["E"]={"Võ Dûng Chi H°n","Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 70%%","Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 80%%","Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 90%%","Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 100%%","Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 110%%","Ðao búa, Thß½ng b±ng tång nµi ngoÕi công c½ bän 120%%"}
	SkillData["R"]={"Thanh Long Chi H°n","Nö, C¥m tång nµi công c½ bän 70%%","Nö, C¥m tång nµi công c½ bän 80%%","Nö, C¥m tång nµi công c½ bän 90%%","Nö, C¥m tång nµi công c½ bän 100%%","Nö, C¥m tång nµi công c½ bän 110%%","Nö, C¥m tång nµi công c½ bän 120%%"}
	SkillData["T"]={"Ngñ Th¬ Chi H°n","Phòng cø tång nµi ngoÕi thü c½ bän 70%%","Phòng cø tång nµi ngoÕi thü c½ bän 80%%","Phòng cø tång nµi ngoÕi thü c½ bän 90%%","Phòng cø tång nµi ngoÕi thü c½ bän 100%%","Phòng cø tång nµi ngoÕi thü c½ bän 110%%","Phòng cø tång nµi ngoÕi thü c½ bän 120%%"}

	SkillData["Y"]={"Du Thân Chi H°n","Khi t¤n công có tï l® gia tång Thân pháp 56 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Thân pháp 63 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Thân pháp 69 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Thân pháp 76 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Thân pháp 82 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Thân pháp 89 ði¬m, liên tøc 10 giây"}
	SkillData["U"]={"Thßþng Vû Chi H°n","Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 34 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 39 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 44 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 49 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 54 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® gia tång t¤t cä thuµc tính cüa bän thân 59 ði¬m, Thân pháp gia tång mµt nØa, duy trì 10 giây"}
	SkillData["I"]={"PhÕp Lñc Chi H°n","Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 113 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 126 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 139 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 152 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 165 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Cß¶ng Lñc cüa møc tiêu 178 ði¬m, liên tøc 10 giây"}
	SkillData["O"]={"Di®t Linh Chi H°n","Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 113 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 126 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 139 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 152 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 165 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi Lñc cüa møc tiêu 178 ði¬m, liên tøc 10 giây"}
	SkillData["P"]={"Phá Th¬ Chi H°n","Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 113 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 126 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 139 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 152 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 165 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Th¬ Lñc cüa møc tiêu 178 ði¬m, liên tøc 10 giây"}
	SkillData["A"]={"LoÕn Ð¸nh Chi H°n","Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 113 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 126 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 139 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 152 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 165 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Trí Lñc cüa møc tiêu 178 ði¬m, liên tøc 10 giây"}
	SkillData["S"]={"Tr÷ng Thân Chi H°n","Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 56 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 63 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 69 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 76 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 82 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Thân Pháp cüa møc tiêu 89 ði¬m, liên tøc 10 giây"}
	SkillData["D"]={"Tuy®t Tình Chi H°n","Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 34 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 39 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 44 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 49 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 54 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây","Khi t¤n công có tï l® giäm T¤t cä thuµc tính cüa møc tiêu 59 ði¬m, Thân pháp gïam mµt nØa, duy trì 10 giây"}
	SkillData["F"]={"L® Cß½ng Chi H°n","Khi t¤n công có tï l® gia tång NgoÕi công 1256 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi công 1396 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi công 1552 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi công 1724 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi công 1916 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi công 2131 ði¬m, liên tøc 10 giây"}
	SkillData["G"]={"Toàn Nhu Chi H°n","Khi t¤n công có tï l® gia tång Nµi công 1256 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi công 1396 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi công 1552 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi công 1724 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi công 1916 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi công 2131 ði¬m, liên tøc 10 giây"}
	SkillData["H"]={"Vû Nh§n Chi H°n","Khi t¤n công có tï l® gia tång NgoÕi thü 1249 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi thü 1388 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi thü 1544 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi thü 1716 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi thü 1908 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång NgoÕi thü 2121 ði¬m, liên tøc 10 giây"}
	SkillData["J"]={"Âm Miên Chi H°n","Khi t¤n công có tï l® gia tång Nµi thü 1249 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi thü 1388 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi thü 1544 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi thü 1716 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi thü 1908 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Nµi thü 2121 ði¬m, liên tøc 10 giây"}
	SkillData["K"]={"Tinh Chu¦n Chi H°n","Khi t¤n công có tï l® gia tång Chính xác 1398 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Chính xác 1555 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Chính xác 1728 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Chính xác 1920 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Chính xác 2134 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Chính xác 2372 ði¬m, liên tøc 10 giây"}
	SkillData["L"]={"Linh Sái Chi H°n","Khi t¤n công có tï l® gia tång Né tránh 464 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Né tránh 516 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Né tránh 574 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Né tránh 638 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Né tránh 710 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® gia tång Né tránh 790 ði¬m, liên tøc 10 giây"}
	SkillData["Z"]={"ÐoÕn Cß½ng Chi H°n","Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1256 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1396 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1552 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1724 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 1916 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi công cüa møc tiêu 2131 ði¬m, liên tøc 10 giây"}
	SkillData["X"]={"Li®t Nhu Chi H°n","Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1256 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1396 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1552 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1724 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 1916 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi công cüa møc tiêu 2131 ði¬m, liên tøc 10 giây"}
	SkillData["C"]={"Äm Nh§n Chi H°n","Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1249 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1388 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1544 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1716 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 1908 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm NgoÕi thü cüa møc tiêu 2121 ði¬m, liên tøc 10 giây"}
	SkillData["V"]={"ThÑ Miên Chi H°n","Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1249 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1388 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1544 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1716 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 1908 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Nµi thü cüa møc tiêu 2121 ði¬m, liên tøc 10 giây"}
	SkillData["B"]={"Nhi­u Chu¦n Chi H°n","Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 1398 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 1555 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 1728 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 1920 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 2134 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Chính xác cüa møc tiêu 2372 ði¬m, liên tøc 10 giây"}
	SkillData["N"]={"Tuy®t Sái Chi H°n","Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 464 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 516 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 574 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 638 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 710 ði¬m, liên tøc 10 giây","Khi t¤n công có tï l® giäm Né tránh cüa møc tiêu 790 ði¬m, liên tøc 10 giây"}
	SkillData["M"]={"Cß¶ng Kích Chi H°n","Khi t¤n công có tï l® gia tång Sát thß½ng 187 Ði¬m","Khi t¤n công có tï l® gia tång Sát thß½ng 208 Ði¬m","Khi t¤n công có tï l® gia tång Sát thß½ng 232 Ði¬m","Khi t¤n công có tï l® gia tång Sát thß½ng 259 Ði¬m","Khi t¤n công có tï l® gia tång Sát thß½ng 288 Ði¬m","Khi t¤n công có tï l® gia tång Sát thß½ng 320 Ði¬m"}
	SkillData["1"]={"Tuy®t Khí Chi H°n","Khi t¤n công có tï l® giäm Khí cüa møc tiêu 72 Ði¬m Khí","Khi t¤n công có tï l® giäm Khí cüa møc tiêu 81 Ði¬m Khí","Khi t¤n công có tï l® giäm Khí cüa møc tiêu 91 Ði¬m Khí","Khi t¤n công có tï l® giäm Khí cüa møc tiêu 102 Ði¬m Khí","Khi t¤n công có tï l® giäm Khí cüa møc tiêu 115 Ði¬m Khí","Khi t¤n công có tï l® giäm Khí cüa møc tiêu 128 Ði¬m Khí"}

	SkillData["2"]={"Di®t Thª Bát Phß½ng","NgoÕi công tång 21858 ði¬m. T¤n công t¯i ða 3 møc tiêu","NgoÕi công tång 24820 ði¬m. T¤n công t¯i ða 3 møc tiêu","NgoÕi công tång 27778 ði¬m. T¤n công t¯i ða 3 møc tiêu","NgoÕi công tång 30739 ði¬m. T¤n công t¯i ða 3 møc tiêu","NgoÕi công tång 33702 ði¬m. T¤n công t¯i ða 3 møc tiêu","NgoÕi công tång 36664 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	SkillData["3"]={"Tuy®t Cänh Tán Sát","Nµi công tång 21858 ði¬m. T¤n công t¯i ða 3 møc tiêu","Nµi công tång 24820 ði¬m. T¤n công t¯i ða 3 møc tiêu","Nµi công tång 27778 ði¬m. T¤n công t¯i ða 3 møc tiêu","Nµi công tång 30739 ði¬m. T¤n công t¯i ða 3 møc tiêu","Nµi công tång 33702 ði¬m. T¤n công t¯i ða 3 møc tiêu","Nµi công tång 36664 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	SkillData["4"]={"Bång Phong VÕn Lí","Bång công tång 2128 ði¬m. T¤n công t¯i ða 3 møc tiêu","Bång công tång 2415 ði¬m. T¤n công t¯i ða 3 møc tiêu","Bång công tång 2703 ði¬m. T¤n công t¯i ða 3 møc tiêu","Bång công tång 2992 ði¬m. T¤n công t¯i ða 3 møc tiêu","Bång công tång 3280 ði¬m. T¤n công t¯i ða 3 møc tiêu","Bång công tång 3567 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	SkillData["5"]={"Thiên Höa Li®u Nguyên","Höa công tång 2128 ði¬m. T¤n công t¯i ða 3 møc tiêu","Höa công tång 2415 ði¬m. T¤n công t¯i ða 3 møc tiêu","Höa công tång 2703 ði¬m. T¤n công t¯i ða 3 møc tiêu","Höa công tång 2992 ði¬m. T¤n công t¯i ða 3 møc tiêu","Höa công tång 3280 ði¬m. T¤n công t¯i ða 3 møc tiêu","Höa công tång 3567 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	SkillData["6"]={"Cu°ng Lôi Thiên Hàng","Huy«n công tång 2128 ði¬m. T¤n công t¯i ða 3 møc tiêu","Huy«n công tång 2415 ði¬m. T¤n công t¯i ða 3 møc tiêu","Huy«n công tång 2703 ði¬m. T¤n công t¯i ða 3 møc tiêu","Huy«n công tång 2992 ði¬m. T¤n công t¯i ða 3 møc tiêu","Huy«n công tång 3280 ði¬m. T¤n công t¯i ða 3 møc tiêu","Huy«n công tång 3567 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	SkillData["7"]={"K¸ch Ðµc Ôn D¸ch","Ðµc công tång 2128 ði¬m. T¤n công t¯i ða 3 møc tiêu","Ðµc công tång 2415 ði¬m. T¤n công t¯i ða 3 møc tiêu","Ðµc công tång 2703 ði¬m. T¤n công t¯i ða 3 møc tiêu","Ðµc công tång 2992 ði¬m. T¤n công t¯i ða 3 møc tiêu","Ðµc công tång 3280 ði¬m. T¤n công t¯i ða 3 møc tiêu","Ðµc công tång 3567 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	SkillData["8"]={"Nµ Ðào Liên Kích","Gia tång sát thß½ng lên 2746 ði¬m. T¤n công t¯i ða 3 møc tiêu","Gia tång sát thß½ng lên 3118 ði¬m. T¤n công t¯i ða 3 møc tiêu","Gia tång sát thß½ng lên 3490 ði¬m. T¤n công t¯i ða 3 møc tiêu","Gia tång sát thß½ng lên 3862 ði¬m. T¤n công t¯i ða 3 møc tiêu","Gia tång sát thß½ng lên 3931 ði¬m. T¤n công t¯i ða 3 møc tiêu","Gia tång sát thß½ng lên 4000 ði¬m. T¤n công t¯i ða 3 møc tiêu"}
	SkillData["9"]={"Cß½ng Mãnh Tr÷ng Kích","NgoÕi công tång 21858 Ði¬m","NgoÕi công tång 24820 Ði¬m","NgoÕi công tång 27778 Ði¬m","NgoÕi công tång 30739 Ði¬m","NgoÕi công tång 33702 Ði¬m","NgoÕi công tång 36664 Ði¬m"}
	SkillData["+"]={"Nhu Xà Ðµt T§p","Nµi công tång 21858 Ði¬m","Nµi công tång 24820 Ði¬m","Nµi công tång 27778 Ði¬m","Nµi công tång 30739 Ði¬m","Nµi công tång 33702 Ði¬m","Nµi công tång 36664 Ði¬m"}
	SkillData["-"]={"Hàn Bång Xuyên ThÑ","Bång công tång 2128 Ði¬m","Bång công tång 2415 Ði¬m","Bång công tång 2703 Ði¬m","Bång công tång 2992 Ði¬m","Bång công tång 3280 Ði¬m","Bång công tång 3567 Ði¬m"}
	SkillData["*"]={"Li®t Di­m Chß¾c","Höa công tång 2128 Ði¬m","Höa công tång 2415 Ði¬m","Höa công tång 2703 Ði¬m","Höa công tång 2992 Ði¬m","Höa công tång 3280 Ði¬m","Höa công tång 3567 Ði¬m"}
	SkillData["@"]={"Thiên Lôi Oanh Ðính","Huy«n công tång 2128 Ði¬m","Huy«n công tång 2415 Ði¬m","Huy«n công tång 2703 Ði¬m","Huy«n công tång 2992 Ði¬m","Huy«n công tång 3280 Ði¬m","Huy«n công tång 3567 Ði¬m"}
	SkillData["$"]={"Vø Hü Thñc Ðµc","Ðµc công tång 2128 Ði¬m","Ðµc công tång 2415 Ði¬m","Ðµc công tång 2703 Ði¬m","Ðµc công tång 2992 Ði¬m","Ðµc công tång 3280 Ði¬m","Ðµc công tång 3567 Ði¬m"}
	SkillData["#"]={"Lôi Ðình Mãnh Kích","Gia tång sát thß½ng lên 2746 Ði¬m","Gia tång sát thß½ng lên 3118 Ði¬m","Gia tång sát thß½ng lên 3490 Ði¬m","Gia tång sát thß½ng lên 3862 Ði¬m","Gia tång sát thß½ng lên 3931 Ði¬m","Gia tång sát thß½ng lên 4000 Ði¬m"}
	if SkillData[Skill] then
		return SkillData[Skill][1],SkillData[Skill][WhLv+1]
	end
	return 0,0
end
function GetVoHonInfo(szAuthor)
	local IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4 = GetThongTinVoHon()
	local FinalData = ""
	local str1 = "#cff6633TÖ l® trß·ng thành chßa kích hoÕt#r"
	local str2 = "#cfff263Cß¶ng lñc: chßa kích hoÕt#r"
	local str3 = "#cfff263Nµi lñc: chßa kích hoÕt#r"
	local str4 = "#cfff263Th¬ lñc: chßa kích hoÕt#r"
	local str5 = "#cfff263Trí lñc: chßa kích hoÕt#r"
	local str6 = "#cfff263Thân pháp: chßa kích hoÕt#r"
	local str7 = ""--1
	local str8 = "" --2
	local str9 = "" -- 3
	local str10 = "" --4
	local str11 = SkillPlus.."#r"
	local str12 = "#cff6633ÐÆng c¤p h½p thành: 0#r"
	local str13 = "#ccc33ccChßa lînh ngµ kÛ nång"
	local str14 = ""
	local str15 = ""
	local str16 = ""
	local str17 = ""
	if IsVoHon == 1 then
		FinalData = str1..str2..str3..str4..str5..str6..str7..str8..str9..str10..str11..str12..str13..str14..str15..str16..str17
	end
	if IsVoHon == 2 then
		local WhLv,Grow,Skill1,Skill2,Skill3,WhLvExp,WhExp,Whstr1,Whstr2,Whspr1,Whspr2,Whcon1,Whcon2,Whint1,Whint2,Whdex1,Whdex2 = GetVoHonData(szAuthor)
		local VoHonGrow = {"S½ c¤p", "Xu¤t s¡c", "Ki®t xu¤t", "Trác vi®t", "Toàn mÛ"}
		local GrowType = GetVoHonGrowData(Grow)
		str1 = "#cff6633TÖ l® trß·ng thành "..Grow.." ("..VoHonGrow[GrowType]..")#r"
		local nAttr1 ={71,96,141,173,420}
		local nAttr2 ={29,39,57,70,168}
		local nAttr3 ={29,39,57,70,168}
		local nAttr4 ={36,48,71,87,210}
		local CuongLuc = Whstr1
		local NoiLuc = Whspr1
		local TheLuc = Whcon1
		local TriLuc = Whint1
		local ThanPhap = Whdex1
		local nCuongLuc = Whstr2
		local nNoiLuc = Whspr2
		local nTheLuc = Whcon2
		local nTriLuc = Whint2
		local nThanPhap = Whdex2
		str2 = "#cfff263Cß¶ng lñc: +"..CuongLuc.." (Cß¶ng lñc ban ð¥u: +"..nCuongLuc..")#r";
		str3 = "#cfff263Nµi lñc: +"..NoiLuc.." (Nµi lñc ban ð¥u: +"..nNoiLuc..")#r";
		str4 = "#cfff263Th¬ lñc: +"..TheLuc.." (Th¬ lñc ban ð¥u: +"..nTheLuc..")#r";
		str5 = "#cfff263Trí lñc: +"..TriLuc.." (Trí lñc ban ð¥u: +"..nTriLuc..")#r";
		str6 = "#cfff263Thân pháp: +"..ThanPhap.." (Thân pháp ban ð¥u: +"..nThanPhap..")#r";
		if WhLv > 0 then
			str7 = Attr1..nAttr1[WhLv].."#r"
			str8 = Attr2..nAttr2[WhLv].."#r"
			str9 = Attr3..nAttr3[WhLv].."#r"
			str10 = Attr4..nAttr4[WhLv].."#r"
			str12 = "#cff6633ÐÆng c¤p h½p thành: "..WhLv.."#r"
			if Skill1 ~= "0" then
				SkillName1,SkillLv1 = GetVoHonSkillData(Skill1,WhLv)
				SkillName2,SkillLv2 = GetVoHonSkillData(Skill2,WhLv)
				SkillName3,SkillLv3 = GetVoHonSkillData(Skill3,WhLv)
				str13 = "#ccc33ccKÛ nång võ h°n#r"
				str14 = "#G"..SkillName1.."#r#cfff263"..SkillLv1.."#r"
				str15 = "#G"..SkillName2.."#r#cfff263"..SkillLv2.."#r"
				str16 = "#G"..SkillName3.."#r#cfff263"..SkillLv3.."#r"
			else
				str13 = "#ccc33ccChßa lînh ngµ kÛ nång"
				str14 = ""
				str15 = ""
				str16 = ""
			end
		end
		FinalData = str1..str2..str3..str4..str5..str6..str11..str7..str8..str9..str10..str12..str13..str14..str15..str16..str17
	end
	return FinalData
end

function GetVoHonGrowData(Grow)
	local GrowType = 0
	if Grow >= 600 and Grow <= 700 then
		GrowType = 1
	elseif Grow >= 601 and Grow <= 800 then
		GrowType = 2
	elseif Grow >= 801 and Grow <= 900 then
		GrowType = 3
	elseif Grow >= 901 and Grow <= 1000 then
		GrowType = 4
	elseif Grow >= 1001 and Grow <= 1100 then
		GrowType = 5
	end
	return GrowType
end

function GetMoneyToNumberShow(Point) -- !!!reloadscript =SuperTooltip
	if Point <= 0 then
		return "no"
	end
	local nPoint = "no"
	if Point >= 1 and Point <= 9999 then
		nPoint = Point
	elseif Point >= 10000 and Point <= 99999 then
		local str = string.sub(Point,1,2)
		local str2 = string.sub(Point,3,5)
		nPoint = str.."."..str2
	elseif Point >= 100000 and Point <= 999999 then
		local str = string.sub(Point,1,3)
		local str2 = string.sub(Point,4,6)
		nPoint = str.."."..str2
	elseif Point >= 1000000 and Point <= 9999999 then
		local str = string.sub(Point,1,1)
		local str2 = string.sub(Point,2,4)
		local str3 = string.sub(Point,5,7)
		nPoint = str.."."..str2.."."..str3
	end
	if nPoint ~= "no" then
		return nPoint
	end
	return "no"
end
