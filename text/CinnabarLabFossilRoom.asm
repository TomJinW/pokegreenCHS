_CinnabarLabFossilRoomScientist1Text::
	text "是啰～！"
	para "我是熊厉害博士的啰！"
	para "我致力于研究"
	line "罕见的#的啰！"
	para "你啰！"
	line "有没有了不得的化石的啰？"
	prompt

_CinnabarLabFossilRoomScientist1NoFossilsText::
	text "你没有的啰……"
	done

_CinnabarLabFossilRoomScientist1GoForAWalkText::
	text "需要花一点时间哦！"
	para "你就在这附近稍微"
	line "溜达溜达吧——！"
	done

_CinnabarLabFossilRoomScientist1FossilIsBackToLifeText::
	text "你来得好晚啊～！"
	para "你的化石已经"
	line "恢复生气了哦——！"
	para "果然化石就是"
	line "@"
	text_ram wStringBuffer
	text "的啰！"
	prompt

_CinnabarLabFossilRoomScientist1SeesFossilText::
	text "哇喔！那个是"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "！"
	para "它是很久很久以前的#"
	line "@"
	text_ram wStringBuffer
	text "的化石啰！"
	para "让我用我研发的化石再生器"
	line "把它复活给你看的啰！"
	done

_CinnabarLabFossilRoomScientist1TakesFossilText::
	text "好——！那就"
	line "快把它交给我吧！"
	para "<PLAYER>把@"
	text_ram wBattleMenuCurrentPP
	text_start
	line "交给了奇怪的博士！"
	prompt

_CinnabarLabFossilRoomScientist1GoForAWalkText2::
	text "需要花一点时间哦！"
	para "你就在这附近稍微"
	line "溜达溜达吧——！"
	done

_CinnabarLabFossilRoomScientist1ComeAgainText::
	text "再见啰！"
	line "等你再来的啰！"
	done
