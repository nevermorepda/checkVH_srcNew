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
local g_PurpleColor = "#c9107e1";
local g_BlueColor   = "#c00ccff";
local g_YellowColor = "#cfeff95";
local g_GreenColor	= "#c5bc257";
local g_NeedClickHide = 0;
local g_FirstShow = 1;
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

function SuperTooltip2_PreLoad()
	this:RegisterEvent("SHOW_SUPERTOOLTIP2");
	this:RegisterEvent("UNIT_MENPAI");
end

function SuperTooltip2_OnLoad()
	SuperTooltip2_StaticPart_Money:SetClippedByParent(0);
		g_Stars={
				SuperTooltip2_StaticPart_Star1,
				SuperTooltip2_StaticPart_Star2,
				SuperTooltip2_StaticPart_Star3,
				SuperTooltip2_StaticPart_Star4,
				SuperTooltip2_StaticPart_Star5,
				SuperTooltip2_StaticPart_Star6,
				SuperTooltip2_StaticPart_Star7,
				SuperTooltip2_StaticPart_Star8,
				SuperTooltip2_StaticPart_Star9,
		};
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	--AxTrace(0, 2, "LoadSuperTooltips");
end
local JianDingPos = -1
local g_StarsNum = 0;

function SuperTooltip2_OnEvent(event)

--	SuperTooltip2_StaticPart_Money:Hide();
	if(event == "SHOW_SUPERTOOLTIP2") then
		if( arg0 == "1" and SuperTooltips2:IsPresent()) then

			SuperTooltips2:SendAskItemInfoMsg();
			SuperTooltip2_Update();
			_SuperTooltip2_:PositionSelf(0, 0, 1, 1);
			local rH = _SuperTooltip2_:GetProperty("AbsoluteHeight");
			SuperTooltip2_Frame:SetProperty("AbsoluteHeight", tostring(rH+5.0));

			if(g_FirstShow == 1) then
				SuperTooltip2_Frame:CenterWindow();
				g_FirstShow = 0;
			end

			this:Show();
			return;
		else
			this:Hide();
			return;
		end
	end

	this:Hide();
end

function SuperTooltip2_Update()
		g_NeedClickHide = 0;
		-- ÏÈÇå¿ÕÒÔÇ°ÏÔÊ¾µÄÎÄ×Ö
		SuperTooltip2_ClearText();

		if(SuperTooltips2:IsTransferItem()) then
			g_NeedClickHide = 1;
		end
		local SuperTooltip2_Title = SuperTooltips2:GetTitle();
		if string.sub(SuperTooltip2_Title,1,8) == "#cff0000" then
			if string.sub(SuperTooltip2_Title,10,13) == "Th¥n" then
				local GodWP1 = string.sub(SuperTooltip2_Title, 1, 8)
				local GodWP2 = string.sub(SuperTooltip2_Title, 16, string.len(SuperTooltip2_Title))
				
				SuperTooltip2_Title = GodWP1..GodWP2;
			end
		end
		local nLPType = 0
		local nBCType = 0		
		local IconName = SuperTooltips2:GetIconName();
		local typeDesc = SuperTooltips2:GetTypeDesc();
		local nGemHoleCounts = SuperTooltips2:GetGemHoleCounts();
		local nMoney1, szMoneyDesc1 = SuperTooltips2:GetMoney1();
		local nMoney2, szMoneyDesc2 = SuperTooltips2:GetMoney2();
		local szPropertys = SuperTooltips2:GetPropertys();
		local szAuthor = SuperTooltips2:GetAuthorInfo();
		local szExplain = SuperTooltips2:GetExplain();
		local Gem_Fen = GetGemGrade(szAuthor)
		local ItemTitle = SuperTooltips2:GetTitle()
		if typeDesc == "#cffcc99TLBB_MONEY1" then
			local Point = 0
			if szAuthor ~= nil then
				local Num = string.sub(szAuthor,9,16)
				Point = tonumber(Num)
			end
			if Point <= 0 then
				SuperTooltip2_Title = "#GPhiªu Ði¬m T£ng Không Hþp L®"
				szPropertys = "#GPhiªu này không có giá tr¸ sØ døng"		
			else
				local nNumber = GetMoneyToNumberShow(Point)
				if nNumber ~= "no" then
					SuperTooltip2_Title = "#GPhiªu "..nNumber.." Ði¬m T£ng"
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
				SuperTooltip2_Title = "#YPhiªu Vàng Không Hþp L®"
				szPropertys = "#YPhiªu vàng này không có giá tr¸ sØ døng"			
			else
				local nNumber = GetMoneyToNumberShow(Point)
				if nNumber ~= "no" then
					SuperTooltip2_Title = "#YPhiªu "..nNumber.." Vàng"
					szPropertys = "#YPhiªu vàng này có "..nNumber.." vàng"
				end
			end
			typeDesc = "#YPhiªu Vàng"			
			szExplain = "#YPhiªu vàng có th¬ dùng ð¬ giao d¸ch#r(nh¤p chuµt phäi ð¬ dùng)"
			szAuthor = nil
		end		
		if typeDesc == "#cffcc99TRANTHUPLUS_1" then
			if szAuthor == nil then
				local Name,Level = GetPetNameInEg(ShopTime)
				if Name == -1 then
					Name = "POKEMON"
				end				
				SuperTooltip2_Title = SuperTooltip2_Title..Name
				szExplain = "Trân thú lung quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "Siêu C¤p Trân Thú Lung"
			else
				local IDPET = tonumber(string.sub(szAuthor,9,string.len(szAuthor)))
				local Name,Level = GetPetNameInEg(IDPET)
				if Name == -1 then
					Name = "POKEMON"
				end
				SuperTooltip2_Title = SuperTooltip2_Title..Name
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
				SuperTooltip2_Title = SuperTooltip2_Title..Name
				szExplain = "TrÑng Trân thú quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "TrÑng Trân Thú"
			else
				local IDPET = tonumber(string.sub(szAuthor,9,string.len(szAuthor)))
				local Name,Level = GetPetNameInEg(IDPET)
				if Name == -1 then
					Name = "POKEMON"
				end
				SuperTooltip2_Title = SuperTooltip2_Title..Name
				szExplain = "TrÑng Trân thú quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "TrÑng Trân Thú"
				szAuthor = nil				
			end
		end
		if typeDesc == "#cffcc99TRANTHUPLUS_3" then
			if szAuthor == nil then
				local Name,Level = GetPetNameInEg(ShopTime)
				if Name == -1 then
					Name = "POKEMON"
				end				
				SuperTooltip2_Title = "Thë Pet Boss: "..Name
				szExplain = "Thë quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "Thë Pet Boss"
			else
				local IDPET = tonumber(string.sub(szAuthor,9,string.len(szAuthor)))
				local Name,Level = GetPetNameInEg(IDPET)
				if Name == -1 then
					Name = "POKEMON"
				end
				SuperTooltip2_Title = "Thë Pet Boss: "..Name
				szExplain = "Thë quý hiªm sau khi sØ døng s¨ nh§n ðßþc Trân Thú "..Name..""
				typeDesc = "Thë Pet Boss"
				szAuthor = nil				
			end
		end		
		if typeDesc then
			--Vo Hon Process--
			if string.find(typeDesc, "Võ H°n") then
				local nDataWh = GetVoHonInfo2(szAuthor)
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
			end
			if typeDesc == "#cffcc99Th¶i Trang" or typeDesc == "#cffcc99Thú CßÞi" then -- !!!reloadscript =SuperTooltip2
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
						local Time,nTime = GetItemTime2()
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
					local showattr = GetShowLevelTuLuyen(SuperTooltips2:GetTitle())
					szPropertys = showattr;
					typeDesc = SuperTooltips2:GetTitle()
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
						SuperTooltip2_StaticPart_DW:SetProperty("Image", "set:TattooShow image:"..DwIcons);
						SuperTooltip2_StaticPart_DW:Show();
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
		local nYuanbaotrade = SuperTooltips2:GetYuanbaoTradeFlag();
		local nGoodsProtect = 0;--SuperTooltips2:GetGoodsProtect_Goods();
		----------------------------------------------------------------------
		--ÏÔÊ¾¾²Ì¬Í·
		local toDisplay = "SuperTooltip2_PageHeader";

		--¼ÓÉÏÀàÐÍÃèÊö
		if( typeDesc ~= nil ) then
			toDisplay = toDisplay .. ";SuperTooltip2_ShortDesc";
		end

		--±¦Ê¯²¿·Ö
		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0 ) then
			toDisplay = toDisplay .. ";SuperTooltip2_GemPart";
		end

		--Ôª±¦½»Ò×
		if (nYuanbaotrade == 1) then
			toDisplay = toDisplay .. ";SuperTooltip2_StaticPart_Yuanbaojiaoyi";
			SuperTooltip2_StaticPart_Yuanbaojiaoyi:SetText("#c00ff00 Giao d¸ch Nguyên Bäo");
		end

		--½ðÇ®1
		if( nMoney1 ~= nil) then
			toDisplay = toDisplay .. ";SuperTooltip2_MoneyPart";
		end

		--½ðÇ®2
		if(nMoney2 ~= nil) then
			toDisplay = toDisplay .. ";SuperTooltip2_MoneyPart2";
		end

		--¸ß¼¶±£»¤
		if nGoodsProtect == 1 then
			toDisplay = toDisplay .. ";SuperTooltip2_Protect_Text";
		end

		--ÊôÐÔ
		if(szPropertys ~= nil) then
			toDisplay = toDisplay .. ";SuperTooltip2_Property";
		end

		--×÷Õß
		if(szAuthor ~= nil and VoHon.Is ~= 1) then
			toDisplay = toDisplay .. ";SuperTooltip2_Manufacturer_Frame";
		end

		--ÏêÏ¸½âÊÍ
		toDisplay = toDisplay .. ";SuperTooltip2_Explain";

		--ÏÔÊ¾×é¼þÄÚÈÝ
		_SuperTooltip2_:SetProperty("PageElements", toDisplay);

		----------------------------------------------------------------------
		--ÏÔÊ¾ÐÂµÄÄÚÈÝ
		local IsVoHon,_,_,_,_,_ = GetThongTinVoHon2()				
		SuperTooltip2_StaticPart_Title:SetText(SuperTooltip2_Title);
		if string.find(SuperTooltip2_Title, "Thú CßÞi: ") then
			SuperTooltip2_StaticPart_Item1:SetText(string.gsub(SuperTooltips2:GetDesc1()," v§t ph¦m",""))
		elseif IsVoHon == 1 then
			SuperTooltip2_StaticPart_Item1:SetText(SuperTooltips2:GetDesc1());
			SuperTooltip2_StaticPart_Item2:SetText("#cC8B88EC¤p: 0");
			SuperTooltip2_StaticPart_Item3:SetText("#GKinh ngi®m: 0/0");
			SuperTooltip2_StaticPart_Item4:SetText("");
		elseif IsVoHon == 2 then 
			SuperTooltip2_StaticPart_Item1:SetText(SuperTooltips2:GetDesc1());
			local WhLv,Grow,Skill1,Skill2,Skill3,WhLvExp,WhExp,Whstr1,Whstr2,Whspr1,Whspr2,Whcon1,Wgcon2,Whint1,Whint2,Whdex1,Whdex2 = GetVoHonData2(szAuthor)
			if WhLvExp > Player:GetData("LEVEL") then
				SuperTooltip2_StaticPart_Item2:SetText("#cff0000C¤p: "..WhLvExp);
			else
				SuperTooltip2_StaticPart_Item2:SetText("#cC8B88EC¤p: "..WhLvExp);
			end
			local EXP_Table={325,422,548,712,925,1202,1562,2030,2639,3166,3799,4558,5469,6562,7874,9448,11337,13604,16324,17956,19751,21726,23898,26287,28915,31806,34986,38484,42332,44448,46670,49003,51453,54025,56726,59562,62540,65667,68950,71708,74576,77559,80661,83887,87242,90731,94360,98134,102059,107161,112519,118144,124051,130253,136765,143603,150783,158322,167821,177890,188563,199876,211868,224580,238054,252337,267477,283525,297701,312586,328215,344625,361856,379948,398945,418892,439836,461827,494154,528744,565756,605358,647733,693074,741589,793500,849045,908478,999325,1099257,1209182,1330100,1463110,1609421,1770363,1947399,2142138,2356351,2591986,2691986}			
			SuperTooltip2_StaticPart_Item3:SetText("#GKinh ngi®m: "..WhExp.."/"..EXP_Table[WhLvExp]);
			SuperTooltip2_StaticPart_Item4:SetText("");
		elseif nLPType == 1 then
			SuperTooltip2_StaticPart_Item1:SetText(SuperTooltips2:GetDesc1());
			SuperTooltip2_StaticPart_Item2:SetText("#cC8B88EÐµ B«n:200/200");				
			SuperTooltip2_StaticPart_Item3:SetText("#cC8B88ES¯ l¥n sØa chæa:3/3");			
		else
			SuperTooltip2_StaticPart_Item1:SetText(SuperTooltips2:GetDesc1());
			SuperTooltip2_StaticPart_Item2:SetText(SuperTooltips2:GetDesc2());			
			SuperTooltip2_StaticPart_Item3:SetText(SuperTooltips2:GetDesc3());
		end
		local StrongLevel	= SuperTooltips2:GetDesc4();
		if (StrongLevel~="" and tonumber(StrongLevel)>0) then
			SuperTooltip2_StaticPart_Item4:SetText("#c0FFFFFCß¶ng hóa: +"..SuperTooltips2:GetDesc4());
		end
		--SuperTooltip2_StaticPart_Item4:SetText(SuperTooltips2:GetDesc4());
		local IsProtectd	=SuperTooltips2:GetDesc5();

		--SuperTooltip_StaticPart_Item5:SetText(SuperTooltips:GetDesc5());
		SuperTooltip2_StaticPart_Icon:SetImage(IconName);
		if typeDesc then
			if string.find(typeDesc,"Long Vån") then
				local nQual = 0
				if szAuthor == nil then
					nQual = 1
				else
					_,_,_,_,_,_,_,_,nQual = LuaFunGetLWData(szAuthor) -- !!!reloadscript =SuperTooltip2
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
				local qual =SuperTooltips2:GetEquipQual();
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
		SuperTooltip2_ShortDesc_Text:SetText(typeDesc);

		if nGoodsProtect == 1 then
			SuperTooltip2_Protect_Text:SetText("#{GDWPBH_090507_4}")
		else
			SuperTooltip2_Protect_Text:SetText("")
		end
		if(szAuthor ~= nil ) then -- !!!reloadscript =SuperTooltip2
			if string.find(typeDesc,"Long Vån") or IsVoHon == 2 then
				szAuthor = nil
			end
		end		
		if(IsProtectd=="1") then
			SuperTooltip2_StaticPart_Icon_Protected:Show();
		end;
		--modify end

		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0) then
			if(nGemHoleCounts > 0) then
				SuperTooltip2_StaticPart_Gem1:Show();
			end

			if(nGemHoleCounts > 1) then
				SuperTooltip2_StaticPart_Gem2:Show();
			end

			if(nGemHoleCounts > 2) then
				SuperTooltip2_StaticPart_Gem3:Show();
			end

			if(nGemHoleCounts > 3) then
				SuperTooltip2_StaticPart_Gem4:Show();
			end

			local gemIcon = SuperTooltips2:GetGemIcon1();
			if(gemIcon ~= "") then
				SuperTooltip2_StaticPart_Gem1:SetImage(gemIcon);
			end
			
			gemIcon = SuperTooltips2:GetGemIcon2();
			if(gemIcon ~= "") then
				SuperTooltip2_StaticPart_Gem2:SetImage(gemIcon);
			end
			
			gemIcon = SuperTooltips2:GetGemIcon3();
			if(gemIcon ~= "") then
				SuperTooltip2_StaticPart_Gem3:SetImage(gemIcon);
			end
			
			gemIcon = SuperTooltips2:GetGemIcon4();
			if(gemIcon ~= "") then
				SuperTooltip2_StaticPart_Gem4:SetImage(gemIcon);
			end

		end

		if(nMoney1 ~= nil)  then
			SuperTooltip2_StaticPart_Money_Text:SetText(szMoneyDesc1);
			SuperTooltip2_StaticPart_Money:SetProperty("MoneyNumber", tostring(nMoney1));
		end

		if(nMoney2 ~= nil)  then
			SuperTooltip2_StaticPart_Money_Text_2:SetText(szMoneyDesc2);
			SuperTooltip2_StaticPart_Money_2:SetProperty("MoneyNumber", tostring(nMoney2));
		end

		if( szPropertys ~= nil) then
			szPropertys = string.gsub(szPropertys, "£¨", "(");
			szPropertys = string.gsub(szPropertys, "£©", ")");
			szPropertys = string.gsub(szPropertys, "£º", " +");
			
			SuperTooltip2_Property:SetText(szPropertys);
		end

		if(szAuthor ~= nil) then
			SuperTooltip2_Manufacturer:SetText(szAuthor);
		end

		SuperTooltip2_Explain:SetText(szExplain);

end

-------------------------------------------------------------------------------------------------------------------------------
--
-- Çå¿ÕÏÔÊ¾ÎÄ±¾
--
function SuperTooltip2_ClearText()
	SuperTooltip2_StaticPart_Title:SetText("");
	SuperTooltip2_StaticPart_Item1:SetText("");
	SuperTooltip2_StaticPart_Item2:SetText("");
	SuperTooltip2_StaticPart_Item3:SetText("");
	SuperTooltip2_StaticPart_Item4:SetText("");
	SuperTooltip2_StaticPart_DW:SetImage("")
	SuperTooltip2_StaticPart_DW:Hide()
	SuperTooltip2_Protect_Text:SetText("");
	SuperTooltip2_StaticPart_Gem1:SetImage("");
	SuperTooltip2_StaticPart_Gem2:SetImage("");
	SuperTooltip2_StaticPart_Gem3:SetImage("");
	SuperTooltip2_StaticPart_Gem4:SetImage("");
	SuperTooltip2_StaticPart_Gem1:Hide()
	SuperTooltip2_StaticPart_Gem2:Hide();
	SuperTooltip2_StaticPart_Gem3:Hide();
	SuperTooltip2_StaticPart_Gem4:Hide();

	SuperTooltip2_Explain:SetText("");
	SuperTooltip2_Property:SetText("");
	SuperTooltip2_Manufacturer:SetText("");
	SuperTooltip2_StaticPart_Icon_Protected:Hide();
	local starNum=9
	for i=1,starNum do
		g_Stars[i]:Hide();
	end;
	IsVoHon = 0
end

function SuperTooltip2_LClick()
	if( 1 == g_NeedClickHide and this:IsVisible()) then
		g_NeedClickHide = 0;
		this:Hide();
	end
end
function GetVoHonData2(szAuthor)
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
	local Wgcon2=tonumber(string.sub(Author,31+8,33+8))
	local Whint1=tonumber(string.sub(Author,34+8,36+8))
	local Whint2=tonumber(string.sub(Author,37+8,39+8))
	local Whdex1=tonumber(string.sub(Author,40+8,42+8))
	local Whdex2=tonumber(string.sub(Author,43+8,45+8))
	return WhLv,Grow,Skill1,Skill2,Skill3,WhLvExp,WhExp,Whstr1,Whstr2,Whspr1,Whspr2,Whcon1,Wgcon2,Whint1,Whint2,Whdex1,Whdex2
end
-- !!!reloadscript =SuperTooltip2
function GetThongTinVoHon2()
	local ItemName = SuperTooltips2:GetTitle()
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
		end
	end
	return IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4
end

function GetVoHonSkillData2(Skill,WhLv)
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
function GetVoHonInfo2(szAuthor)
	local IsVoHon,SkillPlus,Attr1,Attr2,Attr3,Attr4 = GetThongTinVoHon2()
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
	if IsVoHon == 1 then
		FinalData = str1..str2..str3..str4..str5..str6..str7..str8..str9..str10..str11..str12..str13..str14..str15..str16
	end
	if IsVoHon == 2 then
		local WhLv,Grow,Skill1,Skill2,Skill3,WhLvExp,WhExp,Whstr1,Whstr2,Whspr1,Whspr2,Whcon1,Wgcon2,Whint1,Whint2,Whdex1,Whdex2 = GetVoHonData2(szAuthor)
		local VoHonGrow = {"S½ c¤p", "Xu¤t s¡c", "Ki®t xu¤t", "Trác vi®t", "Toàn mÛ"}
		local GrowType = GetVoHonGrowData2(Grow)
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
		local nTheLuc = Wgcon2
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
				SkillName1,SkillLv1 = GetVoHonSkillData2(Skill1,WhLv)
				SkillName2,SkillLv2 = GetVoHonSkillData2(Skill2,WhLv)
				SkillName3,SkillLv3 = GetVoHonSkillData2(Skill3,WhLv)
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
		FinalData = str1..str2..str3..str4..str5..str6..str11..str7..str8..str9..str10..str12..str13..str14..str15..str16
	end
	return FinalData
end
function GetVoHonGrowData2(Grow)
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