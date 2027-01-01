local function ChooseTranslationTable(tbl)
	return tbl[locale] or tbl[1]
end

local STRINGS =
{
	NAME =
	{
		"Heap of Foods",
		zh  = "更多料理 (Heap of Foods)",
		zht = "食物堆積 (Heap of Foods)",
		pt  = "Amontoado de Comidas (Heap of Foods)",
		pl  = "Stos jedzenia (Heap of Foods)",
		es  = "Montón de Alimentos (Heap of Foods)",
		vi  = "Vua Đầu Bếp (Heap of Foods)",
		kr  = "풍족한 요리 (Heap of Foods)",
		ua  = "Купа Їжі (Heap of Foods)",
	},

	NAME_BETA =
	{
		"Heap of Foods - Beta Branch",
		zh  = "更多料理 - 测试版分支 (Heap of Foods - Beta Branch)",
		zht = "食物堆積 - 測試版分支 (Heap of Foods - Beta Branch)",
		pt  = "Amontoado de Comidas - Versão Beta (Heap of Foods - Beta Branch)",
		pl  = "Stos jedzenia - Gałąź Beta (Heap of Foods - Beta Branch)",
		es  = "Montón de Alimentos - Rama Beta (Heap of Foods - Beta Branch)",
		vi  = "Vua Đầu Bếp - Nhánh Beta (Heap of Foods - Beta Branch)",
		kr  = "풍족한 요리 - 베타(Heap of Foods - Beta Branch)",
		ua  = "Купа Їжі (Бета Гілка)",
	},

	DESCRIPTION =
	{
[[
󰀄 Adds over 200 brand-new Crock Pot dishes alongside new ingredients to use. Happy Cooking!

󰀠 Also features brand-new Biomes somewhere in the Ocean!
󰀦 Learn how to cook every recipe at: https://heap-of-foods.com

󰀏 Featuring the Heat Waves Update:
The survivors have had enough of the boring seas of the Constant. It's time for a change of pace. Let's travel somewhere more tropical! Pack your luggage and set sail to the islands.

Sail and discover familiar places and faces, experiment with the local catch and ingredients. Cook using sizzling and blazing hot cookware, just don't get caught inside a hurricane!

󰀌 Beta Version: 2.2-B
󰀧 Update: Heat Waves
]],
		zh  =
[[
󰀄 新增 200+ 道全新烹饪锅料理，以及一些新的食材。烹饪愉快！

󰀠 还新增了海洋中的全新生物群系！
󰀦 学习如何制作所有食谱：https://heap-of-foods.com

󰀏 介绍「热浪」更新：
幸存者们已经受够了永恒领域那乏味的海洋。是时候换换节奏了。让我们去更有热带风情的地方吧！

带上你的锅铲，与 Island Adventures（岛屿冒险）模组一起扬帆起航！在海难的海域中探索我们的岛屿，用当地的渔获烹饪美食，打造黑曜石厨具。只是别让虎鲨抢走你的午餐！

󰀌 测试版本： 2.2-B
󰀧 更新内容： 热浪
]],
		zht =
[[
󰀄 新增超過 +200 道全新慢燉鍋菜餚，以及可使用的新食材。快樂烹飪！

󰀠 還新增了海洋中的全新生物群系！
󰀦 學習如何製作所有食譜：https://heap-of-foods.com

󰀏 介紹「熱浪」更新：
倖存者們已經受夠了永恆領域那乏味的海洋。是時候換換步調了。讓我們去更有熱帶風情的地方吧！

帶上你的鍋鏟，與 Island Adventures（島嶼冒險）模組一起揚帆啟航！在海難的海域中探索我們的島嶼，用當地的漁獲烹飪美食，打造黑曜石廚具。只是別讓虎鯊搶走你的午餐！

󰀌 測試版本： 2.2-B
󰀧 更新內容： 熱浪
]],
		pt  =
[[
󰀄 Adiciona mais de 200 novas comidas para a Panela, além de ingredientes novos para cozinhar!

󰀠 Também acrescenta novos biomas em algum lugar do alto mar!
󰀦 Aprenda a cozinhar todas as receitas em: https://heap-of-foods.com

󰀏 Apresentando a Atualização Ondas de Calor:
Os sobreviventes já se cansaram dos mares sem graça da Constante. É hora de mudar de ares. Vamos viajar para um lugar mais tropical!

Pegue sua espátula e zarpe com o mod Island Adventures! Descubra nossas ilhas nos mares de Shipwrecked, cozinhe com a pesca local e forje utensílios de obsidiana. Só não deixe o Tubarão-Tigre roubar o seu almoço!

󰀌 Versão Beta: 2.2-B
󰀧 Atualização: Ondas de Calor
]],
		pl  =
[[
󰀄 Dodaje ponad +200 zupełnie nowych potraw do Crock Pota wraz z nowymi składnikami do wykorzystania. Smacznego gotowania!

󰀠 Zawiera również zupełnie nowe biomasy gdzieś na Oceanie!
󰀦 Naucz się gotować wszystkie przepisy na: https://heap-of-foods.com

󰀏 Przedstawiamy Aktualizację Fale Upałów:
Ocaleni mają już dość nudnych mórz Stałej. Czas na zmianę klimatu. Wyruszmy w jakieś bardziej tropikalne miejsce!

Spakuj łopatkę i postaw żagle z modem Island Adventures! Odkryj nasze wyspy na morzach Shipwrecked, gotuj z lokalnych połowów i wykuwaj obsydianowe przybory kuchenne. Tylko nie pozwól, by Rekin Tygrysi ukradł ci obiad!

󰀌 Wersja Beta: 2.2-B
󰀧 Aktualizacja: Fale Upałów
]],
		es  =
[[
󰀄 ¡Agrega más de +200 nuevos platos para la Olla, junto con nuevos ingredientes para cocinar!

󰀠 ¡También incluye nuevos biomas en algún lugar del mar abierto!
󰀦 Aprende a cocinar todas las recetas en: https://heap-of-foods.com

󰀏 Presentando la Actualización Olas de Calor:
Los supervivientes ya se han hartado de los aburridos mares de la Constante. Es hora de cambiar de aires. ¡Viajemos a un lugar más tropical!

¡Prepara tu espátula y zarpa con el mod Island Adventures! Descubre nuestras islas en los mares de Shipwrecked, cocina con la pesca local y forja utensilios de obsidiana. ¡Pero no dejes que el Tiburón Tigre te robe el almuerzo!

󰀌 Versión Beta: 2.2-B
󰀧 Actualización: Olas de Calor
]],
		vi  =
[[
󰀄 Thêm hơn 200 món ăn mới toanh cùng hàng loạt nguyên liệu tươi sống. Chúc bạn nấu ăn vui vẻ!

󰀠 Bổ sung thêm các Quần Xã sinh vật mới nằm ẩn mình đâu đó giữa Đại Dương!
󰀦 Tham khảo công thức nấu ăn tại: https://heap-of-foods.com

󰀏 Giới thiệu bản cập nhật Sóng Nhiệt:
Những người sống sót đã chán ngấy vùng biển tẻ nhạt của Constant. Đã đến lúc đổi gió rồi. Hãy cùng đến một nơi nhiệt đới hơn nào!

Mang theo chiếc xẻng nấu ăn và giương buồm cùng mod Island Adventures! Khám phá các hòn đảo của chúng tôi giữa vùng biển Shipwrecked, nấu ăn bằng hải sản địa phương và rèn dụng cụ bếp bằng đá vỏ chai. Chỉ cần đừng để Cá Mập Hổ cướp mất bữa trưa của bạn!

󰀌 Phiên bản Beta: 2.2-B
󰀧 Cập nhật: Sóng Nhiệt
]],
		kr =
[[
󰀄 새로운 재료들과 함께 200가지가 넘는 신개념 요리 레시피가 추가됩니다. 즐거운 요리 되세요!

󰀠 바다 어딘가에 생성되는 완전히 새로운 바이옴도 만나볼 수 있습니다!
󰀦 모든 레시피 요리법 알아보기: https://heap-of-foods.com

󰀏 「폭염」 업데이트를 소개합니다:
생존자들은 이제 콘스탄트의 지루한 바다에 질렸습니다. 분위기를 바꿀 때입니다. 더 열대적인 곳으로 떠나 봅시다!

뒤집개를 챙기고 Island Adventures 모드와 함께 돛을 올리세요! Shipwrecked의 바다에서 우리의 섬을 발견하고, 현지에서 잡은 해산물로 요리하고, 흑요석 주방 도구를 만들어 보세요. 타이거 샤크에게 점심을 빼앗기지만 마세요!

󰀌 베타 버전: 2.2-B
󰀧 업데이트: 폭염
]],
		ua =
[[
󰀄 Додає понад 200 абсолютно нових страв для приготування в горщику , а також нові інгредієнти. Приємного приготування!

󰀠 Також додає нові біоми десь посеред океану!
󰀦 Дізнайтеся, як приготувати кожну страву, тут: https://heap-of-foods.com

󰀏 Оновлення Хвилі Спеки:
Ті, хто вижив, уже втомилися від нудних морів Константи. Час змінити обстановку. Вирушаймо кудись у тропіки!

Беріть лопатку та піднімайте вітрила разом із модом Island Adventures! Відкривайте наші острови в морях Shipwrecked, готуйте страви з місцевого улову та куйте обсидіанове кухонне приладдя. Тільки не дайте Тигровій Акулі вкрасти ваш обід!

󰀌 Бета-версія: 2.2-B
󰀧 Оновлення: Хвилі Спеки
]],
	},

	SETTINGS =
	{
		DISABLED =
		{
			"Disabled",
			zh  = "已禁用",
			zht = "停用",
			pt  = "Desativado",
			pl  = "Wyłączony",
			es  = "Desactivada",
			vi  = "Tắt",
			kr  = "비활성화",
			ua  = "Вимкнено",
		},

		ENABLED =
		{
			"Enabled",
			zh  = "已启用",
			zht = "啟用",
			pt  = "Ativado",
			pl  = "Włączony",
			es  = "Activada",
			vi  = "Bật",
			kr  = "활성화",
			ua  = "Увімкнено",
		},

		GENERAL =
		{
			NAME =
			{
				"General Options",
				zh  = "常规选项",
				zht = "一般選項",
				pt  = "Opções Gerais",
				pl  = "Opcje ogólne",
				es  = "Opciones generales",
				vi  = "Tùy Chọn Cơ Bản",
				kr  = "일반 설정",
				ua  = "Головні опції",
			},

			HOVER =
			{
				"General options for the entire mod.",
				zh  = "Mod的常规选项。",
				zht = "整個模組的常規選項。",
				pt  = "Opções gerais para o Mod inteiro.",
				pl  = "Ogólne opcje dla całego moda.",
				es  = "Opciones generales para todo el mod.",
				vi  = "Các tùy chọn cơ bản cho toàn bộ mod.",
				kr  = "모드 전체에 적용되는 일반 설정입니다.",
				ua  = "Головні опції для усього моду",
			},
		},

		EXTRAS =
		{
			NAME =
			{
				"Miscellaneous Options",
				zh  = "其他选项",
				zht = "其他選項",
				pt  = "Opções de Miscelânea",
				pl  = "Różne opcje",
				es  = "Opciones varias",
				vi  = "Tùy Chọn Khác",
				kr  = "기타 설정",
				ua  = "Другорядні опції",
			},

			HOVER =
			{
				"Miscellaneous options for the mod.",
				zh  = "Mod的其他选项。",
				zht = "該模組的其他選項。",
				pt  = "Opções de miscelânea para o mod.",
				pl  = "Różne opcje dla moda.",
				es  = "Opciones varias para el mod.",
				vi  = "Các tùy chọn linh tinh cho mod.",
				kr  = "이 모드의 기타 설정입니다.",
				ua  = "Другорядні опції для усього моду",
			},
		},

		EXPERIMENTAL =
		{
			NAME =
			{
				"Experimental Options",
				zh  = "实验性选项",
				zht = "實驗性選項",
				pt  = "Opções Experimentais",
				pl  = "Opcje Eksperymentalne",
				es  = "Opciones Experimentales",
				vi  = "Tùy Chọn Thử Nghiệm",
				kr  = "실험적 설정",
				ua  = "Експериментальні опції",
			},

			HOVER =
			{
				"Experimental options for the Mod. Under testing!",
				zh  = "Mod的实验性选项，正在测试中！",
				zht = "模組的實驗性選項，正在測試中！",
				pt  = "Opções experimentais do Mod. Em fase de testes!",
				pl  = "Eksperymentalne opcje moda. W fazie testów!",
				es  = "Opciones experimentales del mod. ¡En fase de prueba!",
				vi  = "Các tùy chọn thử nghiệm cho Mod. Vẫn đang trong quá trình phát triển và kiểm tra!",
				kr  = "모드 실험적 설정. 테스트 중!",
				ua  = "Експериментальні опції. Ще у розробці!",
			},
		},

		RETROCOMPAT =
		{
			NAME =
			{
				"Retrofit Options",
				zh  = "改造选项",
				zht = "改造選項",
				pt  = "Opções de Retrofit",
				pl  = "Opcje modernizacji",
				es  = "Opciones de Retrofit",
				vi  = "Tùy Chọn Cải Tạo",
				kr  = "기존 맵 적용 설정",
				ua  = "Варіанти модернізації",
			},

			HOVER =
			{
				"Retrofitting options for old worlds.",
				zh  = "旧世界的改造。",
				zht = "為舊世界提供改造選擇。",
				pt  = "Opções de retrofitting para mundos antigos.",
				pl  = "Opcje modernizacji starych światów.",
				es  = "Opciones de retrofitting para mundos antiguos.",
				vi  = "Các tùy chọn cải tạo dành cho thế giới cũ.",
				kr  = "오래된 세계에 모드 콘텐츠를 추가하는 설정입니다.",
				ua  = "Варіанти модернізації для старих серверів",
			},
		},

		LANGUAGE =
		{
			NAME =
			{
				"Language",
				zh  = "语言",
				zht = "話",
				pt  = "Idioma",
				pl  = "Język",
				es  = "Idioma",
				vi  = "Ngôn Ngữ",
				kr  = "언어",
				ua  = "Мова",
			},

			HOVER =
			{
				"Choose the language for the mod.\nYou can submit your translation in our Discord.",
				zh  = "选择Mod的语言。 \n您可以在我们的 Discord 中提交您的翻译。",
				zht = "選擇模組的語言。 \n您可以在我們的 Discord 中提交您的翻譯。",
				pt  = "Escolha o idioma do Mod.\nVocê pode enviar sua tradução em nosso Discord.",
				pl  = "Wybierz język moda.\nMożesz przesłać swoje tłumaczenie na naszym Discordzie.",
				es  = "Elige el idioma para el mod.\nPuedes enviar tu traducción en nuestro Discord.",
				vi  = "Chọn ngôn ngữ cho mod.\nBạn có thể đóng góp bản dịch tại Discord của chúng tôi.",
				kr  = "모드에 적용할 언어를 선택하세요.\n작성하신 번역은 저희 디스코드(Discord)를 통해 제출하실 수 있습니다.",
				ua  = "Виберіть мову для цього моду. Ви можете надіслати свій переклад у наш Discord.",
			},

			HOVER_OPTIONS =
			{
				en  = "English",
				zh  = "简体中文",
				zht = "繁體中文",
				pt  = "Português",
				pl  = "Polski",
				es  = "Español",
				vi  = "Tiếng Việt",
				kr  = "한국어",
				ua  = "Українська",

				DESCRIPTION =
				{
					en  = "Default Localization",
					zh  = "作者: 糖豆罐里好多颜色",
					zht = "作者： 匿名作者",
					pt  = "Autor: Eventide",
					pl  = "Autor: Dr_Brzeszczot",
					es  = "Autor: Desconocido",
					vi  = "Người dịch: Saikuno",
					kr  = "번역: 김헤모",
					ua  = "Автор: Vovanguard",
				},
			},
		},

		SEASONALFOOD =
		{
			NAME =
			{
				"Seasonal Recipes",
				zh  = "季节性食谱",
				zht = "季節性食譜",
				pt  = "Receitas Sazonais",
				pl  = "Przepisy sezonowe",
				es  = "Recetas de temporada",
				vi  = "Công Thức Theo Mùa",
				kr  = "시즌 레시피",
				ua  = "Сезонні страви",
			},

			HOVER =
			{
				"Should Seasonal Recipes only be cooked during Special Events?",
				zh  = "季节性的料理是否在特殊活动下才能烹饪？",
				zht = "季節性食譜是否只能在特別活動期間烹飪？",
				pt  = "Permitir que as Receitas Sazonais sejam cozinhadas somente em Eventos Especiais?",
				pl  = "Czy sezonowe przepisy mogą być gotowane tylko podczas specjalnych wydarzeń?",
				es  = "¿Las recetas de temporada solo pueden cocinarse durante eventos especiales?",
				vi  = "Công thức theo mùa có nên chỉ nấu được trong các Sự Kiện Đặc Biệt?",
				kr  = "시즌 레시피를 특별 이벤트 기간에만 허용할까요?",
				ua  = "Чи варто сезонним стравам з'являтися лише під час спеціальних подій?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					NAME =
					{
						"No Restrictions",
						zh  = "无限制",
            			zht = "無限制",
            			pt  = "Sem Restrições",
            			pl  = "Bez ograniczeń",
            			es  = "Sin restricciones",
            			vi  = "Không hạn chế",
            			kr  = "제한 없음",
            			ua  = "Ніяких обмежень",
					},

					HOVER =
					{
						"Seasonal Recipes can be cooked without restrictions.",
						zh  = "季节性料理烹饪不受任何限制",
						zht = "季節性食譜可在任何時間無限制地烹飪。",
						pt  = "Receitas Sazonais podem ser cozinhadas sem nenhuma restrição.",
						pl  = "Sezonowe przepisy można gotować bez żadnych ograniczeń.",
						es  = "Las recetas de temporada se pueden cocinar sin restricciones.",
						vi  = "Có thể nấu các món ăn theo mùa mà không có bất kỳ giới hạn nào.",
						kr  = "언제나 시즌 레시피를 요리할 수 있습니다.",
						ua  = "Ніяких обмежень для приготування сезонних страв.",
					},
				},

				ENABLED =
				{
					NAME =
					{
						"Restricted",
						zh  = "受限制",
            			zht = "受限制",
            			pt  = "Restrito",
            			pl  = "Ograniczone",
            			es  = "Restringido",
            			vi  = "Có giới hạn",
            			kr  = "제한됨",
            			ua  = "Обмеження",
					},

					HOVER =
					{
						"Seasonal Recipes can only be cooked when Special Events are active.",
						zh  = "季节性料理只能在特殊活动开启时烹制。",
						zht = "季節性食譜只能在特別活動進行時烹飪。",
						pt  = "Receitas Sazonais só podem ser cozinhadas durante Eventos Especiais.",
						pl  = "Sezonowe przepisy można gotować tylko wtedy, gdy aktywne są specjalne wydarzenia.",
						es  = "Las recetas de temporada solo se pueden cocinar cuando los eventos especiales están activos.",
						vi  = "Chỉ có thể nấu các món ăn theo mùa khi các Sự Kiện Đặc Biệt đang diễn ra.",
						kr  = "특별 이벤트 기간에만 시즌 레시피를 요리할 수 있습니다.",
						ua  = "Сезонні страви можна готувати тільки якщо спеціальні події активовані",
					},
				},
			},
		},

		HUMANMEAT =
		{
			NAME =
			{
				"Long Pig Recipes",
				zh  = "人肉食谱",
				zht = "長豬食譜",
				pt  = "Receitas de Carne Humana",
				pl  = "Przepisy z długiego wieprza",
				es  = "Recetas de Cerdo Largo",
				vi  = "Công Thức Thịt Người",
				kr  = "인육 레시피",
				ua  = "Рецепти страв із людського м’яса",
			},

			HOVER =
			{
				"Should players drop Long Pigs upon death?\nNote: If disabled, this will cause some Recipes to be uncookable.",
				zh  = "玩家死亡时是否掉落人肉？\n注意：如果禁用，可能会导致无法制作某些料理。",
				zht = "玩家死亡時是否應該掉落長豬？\n注意：如果停用，此設定將導致某些食譜無法烹飪。",
				pt  = "Permitir que Jogadores deixem cair Carne Humana quando morrem?\nNota: Se desabilitado, pode impedir certas comidas de serem feitas.",
				pl  = "Czy gracze powinni upuszczać długiego wieprza po śmierci?\nUwaga: Jeśli ta opcja jest wyłączona, niektóre przepisy staną się niemożliwe do ugotowania.",
				es  = "¿Deberían los jugadores soltar cerdo largo al morir?\nNota: Si se desactiva, algunas recetas no podrán cocinarse.",
				vi  = "Người chơi có rơi ra Thịt Người khi tử trận không?\nLưu ý: Nếu tắt, một số Công Thức sẽ không thể nấu được.",
				kr  = "사망한 플레이어가 인육을 드롭하도록 설정합니다.\n주의: 이 옵션을 끄면 일부 요리법을 사용할 수 없습니다.",
				ua  = "Чи повинні гравці після смерті залишати по собі м'ясо?\nПримітка: якщо цю опцію вимкнути, деякі рецепти стане неможливо приготувати.",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Players will not drop Long Pigs upon death.",
					zh  = "玩家死亡后不会掉落人肉。",
					zht = "玩家死亡時不會掉落長豬。",
					pt  = "Jogadores não deixarão cair Carne Humana quando morrem.",
					pl  = "Gracze nie upuszczą długiego wieprza po śmierci.",
					es  = "Los jugadores no soltarán cerdo largo al morir.",
					vi  = "Người chơi sẽ không rơi ra Thịt Người khi tử trận.",
					kr  = "플레이어가 사망해도 인육이 생성되지 않습니다.",
					ua  = "Гравці не залишають після себе м'ясо",
				},

				ENABLED =
				{
					"Players may have a chance to drop Long Pigs upon death.",
					zh  = "玩家死亡后小概率会掉落人肉。",
					zht = "玩家死亡時有機會掉落長豬。",
					pt  = "Jogadores podem ter a chance de deixar cair Carne Humana quando morrem.",
					pl  = "Gracze mogą mieć szansę upuścić długiego wieprza po śmierci.",
					es  = "Los jugadores pueden tener la posibilidad de soltar cerdo largo al morir.",
					vi  = "Người chơi sẽ có tỷ lệ rơi ra Thịt Người khi tử trận.",
					kr  = "플레이어가 사망하면 가끔 인육이 생성됩니다.",
					ua  = "Гравці можуть залишити м'ясо після себе.",
				},
			},
		},

		COFFEEDROP =
		{
			NAME =
			{
				"Coffee Plant Drop Rate",
				zh  = "咖啡丛掉落数量",
				zht = "咖啡植物掉落率",
				pt  = "Taxa de Drop da Planta de Café",
				pl  = "Wskaźnik wypadania roślin kawy",
				es  = "Tasa de caída de plantas de café",
				vi  = "Tỷ Lệ Rơi Cây Cà Phê",
				kr  = "커피나무 드롭 확률",
				ua  = "Кількість випадаючих рослин кави",
			},

			HOVER =
			{
				"How many Coffee Plants should Dragonfly drop?",
				zh  = "龙蝇掉落多少数量的咖啡丛？",
				zht = "龍蠅應掉落多少咖啡植物？",
				pt  = "Quantas Plantas de Café a Libélula deve deixar cair?",
				pl  = "Ile roślin kawy powinna upuścić Smocza Mucha?",
				es  = "¿Cuántas plantas de café debería soltar la Libélula?",
				vi  = "Dragonfly sẽ rơi ra bao nhiêu Cây Cà Phê?",
				kr  = "용파리가 얼마나 많은 커피나무를 드롭하나요?",
				ua  = "Скільки кущів кави випаде з Дракономухи?",
			},

			HOVER_OPTIONS =
			{
				AMOUNT0 =
				{
					"Dragonfly will not drop Coffee Plants.",
					zh  = "龙蝇不会掉落咖啡丛。",
					zht = "龍蠅不會掉落咖啡植物。",
					pt  = "A Libélula não deixará cair nenhuma Planta de Café.",
					pl  = "Smocza Mucha nie upuści roślin kawy.",
					es  = "La Libélula no soltará plantas de café.",
					vi  = "Dragonfly sẽ không đánh rơi Cây Cà Phê.",
					kr  = "용파리가 커피나무를 드롭하지 않습니다.",
					ua  = "З дракономухи не випадатимуть кущі кави.",
				},

				AMOUNT4 =
				{
					"Dragonfly will drop 4 Coffee Plants.",
					zh  = "龙蝇会掉4株落咖啡丛。",
					zht = "龍蠅會掉落 4 株咖啡植物。",
					pt  = "A Libélula deixará cair 4 Plantas de Café.",
					pl  = "Smocza Mucha upuści 4 roślin kawy.",
					es  = "La Libélula soltará 4 plantas de café.",
					vi  = "Dragonfly sẽ đánh rơi 4 Cây Cà Phê.",
					kr  = "용파리가 커피나무를 4개 드롭합니다.",
					ua  = "4 кущі.",
				},

				AMOUNT8 =
				{
					"Dragonfly will drop 8 Coffee Plants.",
					zh  = "龙蝇会掉8株落咖啡丛。",
					zht = "龍蠅會掉落 8 株咖啡植物。",
					pt  = "A Libélula deixará cair 8 Plantas de Café.",
					pl  = "Smocza Mucha upuści 8 roślin kawy.",
					es  = "La Libélula soltará 8 plantas de café.",
					vi  = "Dragonfly sẽ đánh rơi 8 Cây Cà Phê.",
					kr  = "용파리가 커피나무를 8개 드롭합니다.",
					ua  = "8 кущів.",
				},

				AMOUNT12 =
				{
					"Dragonfly will drop 12 Coffee Plants.",
					zh  = "龙蝇会掉12株落咖啡丛。",
					zht = "龍蠅會掉落 12 株咖啡植物。",
					pt  = "A Libélula deixará cair 12 Plantas de Café.",
					pl  = "Smocza Mucha upuści 12 roślin kawy.",
					es  = "La Libélula soltará 12 plantas de café.",
					vi  = "Dragonfly sẽ đánh rơi 12 Cây Cà Phê.",
					kr  = "용파리가 커피나무를 12개 드롭합니다.",
					ua  = "12 кущів.",
				},

				AMOUNT16 =
				{
					"Dragonfly will drop 16 Coffee Plants.",
					zh  = "龙蝇会掉16株落咖啡丛。",
					zht = "龍蠅會掉落 16 株咖啡植物。",
					pt  = "A Libélula deixará cair 16 Plantas de Café.",
					pl  = "Smocza Mucha upuści 16 roślin kawy.",
					es  = "La Libélula soltará 16 plantas de café.",
					vi  = "Dragonfly sẽ đánh rơi 16 Cây Cà Phê.",
					kr  = "용파리가 커피나무를 16개 드롭합니다.",
					ua  = "16 кущів.",
				},
			},
		},

		ALCOHOLICDRINKS =
		{
			NAME =
			{
				"Alcoholic Restriction",
				zh  = "酒精限制",
				zht = "酒精限制",
				pt  = "Restrição Alcoólica",
				pl  = "Ograniczenie alkoholu",
				es  = "Restricción alcohólica",
				vi  = "Giới Hạn Đồ Uống Có Cồn",
				kr  = "알코올 제한",
				ua  = "Алкогольні обмеження",
			},

			HOVER =
			{
				"Should some characters be unable to drink Alcoholic-like drinks?",
				zh  = "是否应该禁止某些角色饮酒？",
				zht = "是否應該禁止某些角色飲酒？",
				pt  = "Permitir que alguns personagens sejam impedidos de beber bebidas alcoólicas?",
				pl  = "Czy niektórzy bohaterowie powinni być niezdolni do picia napojów alkoholowych?",
				es  = "¿Deberían algunos personajes no poder beber bebidas alcohólicas?",
				vi  = "Một số nhân vật có nên bị cấm uống các loại đồ uống có cồn không?",
				kr  = "일부 캐릭터가 알코올성 음료를 마실 수 없도록 제한할까요?",
				ua  = "Чи повинні деякі гравці мати алкогольні обмеження?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"All characters can drink Alcoholic-like drinks.",
					zh  = "所有角色都能饮酒。",
					zht = "所有角色都能飲酒。",
					pt  = "Todos os personagens podem beber bebidas alcoólicas.",
					pl  = "Wszyscy bohaterowie mogą pić napoje alkoholowe.",
					es  = "Todos los personajes pueden beber bebidas alcohólicas.",
					vi  = "Tất cả nhân vật đều có thể uống các loại đồ uống có cồn.",
					kr  = "모든 캐릭터가 알코올성 음료를 마실 수 있습니다.",
					ua  = "Всі персонажі можуть вживати алкоголь.",
				},

				ENABLED =
				{
					"Some characters like Webber, Wendy, etc. can't drink Alcoholic-like drinks.",
					zh  = "一些角色，比如韦伯，温蒂等。不能饮酒。",
					zht = "一些角色，比如韋伯、溫蒂等，不能飲酒。",
					pt  = "Alguns personagens como Webber, Wendy, etc. Não poderão beber bebidas alcoólicas.",
					pl  = "Niektórzy bohaterowie, tacy jak Webber, Wendy itp. nie mogą pić napojów alkoholowych.",
					es  = "Algunos personajes como Webber, Wendy, etc. no podrán beber bebidas alcohólicas.",
					vi  = "Một số nhân vật như Webber, Wendy, v.v. sẽ không thể uống các loại đồ uống có cồn.",
					kr  = "웨버, 웬디를 포함한 몇 캐릭터가 알코올성 음료를 마실 수 없습니다.",
					ua  = "Деякі персонажі, накшталт Уеббера, Уенді та інш. не можуть вживати алкоголь",
				},
			},
		},

		GIANTSPAWNING =
		{
			NAME =
			{
				"Giants From Foods",
				zh  = "特殊Boss料理",
				zht = "特殊Boss料理",
				pt  = "Spawn de Gigantes das Comidas",
				pl  = "Giganci z jedzenia",
				es  = "Gigantes de la comida",
				vi  = "Triệu Hồi Giants Từ Thức Ăn",
				kr  = "거대 보스 소환 설정",
				ua  = "Гіганти від їжі",
			},

			HOVER =
			{
				"Should Players spawn Giants when eating their special food?",
				zh  = "如果玩家吃了含boss掉落物的特殊料理，boss是否应该出现？",
				zht = "如果玩家吃了含Boss掉落物的特殊料理，Boss是否應該出現？",
				pt  = "Permitir que Gigantes apareçam se Jogadores comerem suas comidas especiais?",
				pl  = "Czy giganci powinni się pojawiać, gdy gracze jedzą swoje specjalne potrawy?",
				es  = "¿Deberían aparecer gigantes cuando los jugadores coman sus comidas especiales?",
				vi  = "Người chơi có triệu hồi Giants khi ăn thức ăn đặc biệt không?",
				kr  = "플레이어가 전용 음식을 먹었을 때 거대 보스를 소환하게 할까요?",
				ua  = "Чи повинні з'являтись Гіганти, коли гравець вживає особливу страву?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Players will not spawn Giants when eating their special foods.",
					zh  = "玩家在食用某些料理时不会产生Boss。",
					zht = "玩家在食用某些料理時不會產生Boss。",
					pt  = "Jogadores não irão spawnar Gigantes quando comerem suas comidas especiais.",
					pl  = "Gracze nie przywołają gigantów po zjedzeniu swoich specjalnych potraw.",
					es  = "Los jugadores no invocarán gigantes al comer sus comidas especiales.",
					vi  = "Người chơi sẽ không triệu hồi Giants khi ăn thức ăn đặc biệt.",
					kr  = "전용 음식을 먹어도 거대 보스가 소환되지 않습니다.",
					ua  = "Гігант не з'явиться після вживання особливої страви.",
				},

				ENABLED =
				{
					"Players will spawn Giants when eating their special foods.",
					zh  = "玩家在食用某些料理时会产生Boss。",
					zht = "玩家在食用某些料理時會產生Boss。",
					pt  = "Jogadores irão spawnar Gigantes quando comerem suas comidas especiais.",
					pl  = "Gracze przywołają gigantów po zjedzeniu swoich specjalnych potraw.",
					es  = "Los jugadores invocarán gigantes al comer sus comidas especiales.",
					vi  = "Người chơi sẽ triệu hồi Giants khi ăn thức ăn đặc biệt.",
					kr  = "전용 음식을 먹으면 거대 보스가 소환됩니다.",
					ua  = "З'явиться Гігант після вживання особливої страви.",
				},
			},
		},

		ICEBOXSTACKSIZE =
		{
			NAME =
			{
				"Elastispacer for Fridges",
				zh  = "冰箱的弹性空间",
				zht = "冰箱的彈性空間",
				pt  = "Elastipaçador para Geladeiras",
				pl  = "Elastispacer do lodówek",
				es  = "Elastiespaciador para refrigeradores",
				vi  = "Bộ Mở Rộng Không Gian Cho Tủ Lạnh",
				kr  = "공간신축기 냉장고 설정",
				ua  = "Еласторозпірка для холодильників",
			},

			HOVER =
			{
				"Should Elastispacer be able to upgrade Ice Box and Salt Box?\nNote: If disabled afterwards, may cause visual glitches.",
				zh  = "弹性空间制造器是否可以升级冰箱和盐盒？\n注意: 若升级后禁用可能会导致视觉上的问题。",
				zht = "彈性空間製造器是否可以升級冰箱和鹽盒？\n注意： 若升級後停用，可能會導致視覺問題。",
				pt  = "Permitir que o Elastipaçador funcione para Geladeiras?\nNota:Pode causar erros visuais se for desabilitado posteriormente.",
				pl  = "Czy Elastispacer powinien móc ulepszać lodówki i solne skrzynie?\nUwaga: Wyłączenie później może powodować błędy wizualne.",
				es  = "¿Debería el Elastiespaciador poder mejorar las neveras y las cajas de sal?\nNota: Si se desactiva posteriormente, puede causar errores visuales.",
				vi  = "Bộ Mở Rộng Không Gian có thể nâng cấp Tủ Lạnh và Hộp Muối không?\nLưu ý: Nếu sau này tắt đi, có thể gây ra lỗi hiển thị.",
				kr  = "공간신축기로 냉장고와 소금항아리를 업그레이드할 수 있게 할까요?\n주의: 기능 적용 후 이 옵션을 다시 비활성화하면 그래픽 오류가 발생할 수 있습니다.",
				ua  = "Чи повинна еласторозпірка працювати з холодильниками та сольовими контейнерами?\nПримітка: якщо вимкнути згодом, це може спричинити візуальні дефекти.",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Elastispacer will not upgrade Ice Box and Salt Box.",
					zh  = "弹性空间制造器不可以升级冰箱和盐盒。",
					zht = "彈性空間製造器不可以升級冰箱和鹽盒。",
					pt  = "O Elastipaçador não irá funcionar para Geladeiras.",
					pl  = "Elastispacer nie będzie ulepszał lodówek ani solnych skrzyń.",
					es  = "El Elastiespaciador no mejorará las neveras ni las cajas de sal.",
					vi  = "Bộ Mở Rộng Không Gian sẽ không thể nâng cấp Tủ Lạnh và Hộp Muối.",
					kr  = "공간신축기는 냉장고와 소금항아리에 적용되지 않습니다.",
					ua  = "Еласторозпірка не працює з холодильниками та сольовими контейнерами.",
				},

				ENABLED =
				{
					"Elastispacer will upgrade Ice Box and Salt Box for infinite item stacks.",
					zh  = "弹性空间制造器可以升级冰箱和盐盒，食物堆叠无上限。",
					zht = "彈性空間製造器可以升級冰箱和鹽盒，食物堆疊無上限。",
					pt  = "O Elastipaçador irá funcionar para Geladeiras, permitindo pilhas infinitas de itens.",
					pl  = "Elastispacer ulepszy lodówki i solne skrzynie, umożliwiając nieskończone stosy przedmiotów.",
					es  = "El Elastiespaciador mejorará las neveras y las cajas de sal, permitiendo pilas infinitas de objetos.",
					vi  = "Bộ Mở Rộng Không Gian sẽ nâng cấp Tủ Lạnh và Hộp Muối, cho phép xếp chồng vật phẩm vô hạn.",
					kr  = "공간신축기로 냉장고와 소금항아리를 업그레이드 할 수 있습니다.",
					ua  = "Працює з холодильниками та сольовими контейнерами.",
				},
			},
		},

		SPICEPACK =
		{
			NAME =
			{
				"Chef Pouch Rework",
				zh = "厨师袋重制版",
				zht = "廚師袋重製版",
				pt = "Rework da Bolsa do Chef",
				pl = "Przeróbka Sakiewki Szefa Kuchni",
				es = "Rework de la Bolsa del Chef",
				vi = "Cải tiến Túi Đầu Bếp",
				kr = "요리사의 주머니 개편",
				ua = "Переробка набору шеф-кухаря",
			},

			HOVER =
			{
				"Should the Chef Pouch be reworked? Modifies and adds new features to it. It can no longer be equipped and instead becomes a Portable Storage.",
				zh  = "是否重制厨师袋？将对其进行全面修改并添加新功能。",
				zht = "是否重製廚師袋？將對其進行全面修改並添加新功能。",
				pt  = "Permitir que a Bolsa do Chef seja reworkada? Modifica completamente e adiciona novos recursos para ela.",
				pl  = "Czy Sakiewka Szefa Kuchni powinna zostać przerobiona? Całkowicie ją modyfikuje i dodaje nowe funkcje.",
				es  = "¿Debería rehacerse la Bolsa del Chef? La modifica por completo y añade nuevas funciones.",
				vi  = "Có nên cải tiến Túi Đầu Bếp không? Thay đổi hoàn toàn và thêm các tính năng mới cho nó.",
				kr  = "요리사의 주머니를 개편할까요? 주머니를 전면적으로 변경하고 새로운 기능을 추가합니다.",
				ua  = "Чи варто переробити «Сумку кухаря»? Вона зазнає змін, а також отримує нові функції. Її більше не можна екіпірувати — натомість вона стає портативним сховищем.",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Default Chef Pouch.",
					zh = "默认厨师袋。",
					zht = "預設廚師袋。",
					pt = "Bolsa do Chef padrão.",
					pl = "Domyślna Sakiewka Szefa Kuchni.",
					es = "Bolsa del Chef predeterminada.",
					vi = "Túi Đầu Bếp mặc định.",
					kr = "기본 요리사의 주머니.",
					ua = "Звичайна сумка кухаря",
				},

				ENABLED =
				{
					"Chef Pouch will be reworked and have new features added to it.",
					zh = "厨师袋将被重制并添加新功能。",
					zht = "廚師袋將被重製並添加新功能。",
					pt = "A Bolsa do Chef será reworkada e terá novos recursos adicionados a ela.",
					pl = "Sakiewka Szefa Kuchni zostanie przerobiona i otrzyma nowe funkcje.",
					es = "La Bolsa del Chef será rediseñada y recibirá nuevas funciones.",
					vi = "Túi Đầu Bếp sẽ được cải tiến và bổ sung các tính năng mới.",
					kr = "요리사의 주머니가 개편되고 새로운 기능이 추가됩니다.",
					ua = "Сумка кухаря зазнає змін, а також отримує нові функції.",
				},
			},
		},

		COFFEESPEED =
		{
			NAME =
			{
				"Speed Effect From Foods",
				zh  = "移速Buff",
				zht = "移速Buff",
				pt  = "Efeito de Velocidade",
				pl  = "Efekt prędkości",
				es  = "Efecto de velocidad",
				vi  = "Hiệu Ứng Tăng Tốc Từ Thức Ăn",
				kr  = "음식의 속도 효과",
				ua  = "Ефект прикорення від їжі",
			},

			HOVER =
			{
				"Should the foods give the Speed Effect when eaten?\n\This option only applies to certain foods.",
				zh  = "料理是否提供移速Buff？\n该项仅作用于特定料理",
				zht = "料理是否提供移速Buff？\n該項僅作用於特定料理",
				pt  = "Permitir que as comidas proporcionem Efeito de Velocidade?\n\Isto só se aplica à certas comidas.",
				pl  = "Czy jedzenie powinno dawać efekt prędkości po spożyciu?\nTa opcja dotyczy tylko niektórych potraw.",
				es  = "¿Deberían los alimentos otorgar el efecto de velocidad al consumirse?\nEsta opción solo se aplica a ciertos alimentos.",
				vi  = "Món ăn có nên gia tăng tốc độ di chuyển khi ăn không?\nTùy chọn này chỉ áp dụng cho một số món ăn nhất định.",
				kr  = "음식의 속도 효과를 유지할까요?\n이 설정은 일부 특정 음식에만 적용됩니다.",
				ua  = "Чи повинні продукти надавати ефект швидкості при вживанні?\nЦя опція стосується лише певних продуктів.",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Foods will not give the Speed Effect when eaten.",
					zh  = "料理食用后不会提高移速Buff。",
					zht = "料理食用後不會提高移速Buff。",
					pt  = "As comidas não irão proporcionar o Efeito de Velocidade quando ingeridas.",
					pl  = "Jedzenie nie będzie dawało efektu prędkości po spożyciu.",
					es  = "Los alimentos no otorgarán el efecto de velocidad al consumirse.",
					vi  = "Món ăn sẽ không cho hiệu ứng Tăng Tốc khi ăn.",
					kr  = "특정 요리를 먹어도 속도 효과가 적용되지 않습니다.",
					ua  = "Їжа не надає ефекту прискорення при вживанні.",
				},

				ENABLED =
				{
					"Foods will give the Speed Effect when eaten.",
					zh  = "料理食用后会提高移速Buff。",
					zht = "料理食用後會提高移速Buff。",
					pt  = "As comidas irão proporcionar o Efeito de Velocidade quando ingeridas.",
					pl  = "Jedzenie będzie dawało efekt prędkości po spożyciu.",
					es  = "Los alimentos otorgarán el efecto de velocidad al consumirse.",
					vi  = "Món ăn sẽ ban cho hiệu ứng Tăng Tốc khi ăn.",
					kr  = "특정 요리를 먹으면 속도 효과가 적용됩니다.",
					ua  = "Надається ефект прискорення при вживанні їжі.",
				},
			},
		},

		COFFEEDURATION =
		{
			NAME =
			{
				"Speed Effect Duration",
				zh  = "移速Buff持续时间",
				zht = "移速Buff持續時間",
				pt  = "Duração do Efeito de Velocidade",
				pl  = "Czas trwania efektu prędkości",
				es  = "Duración del efecto de velocidad",
				vi  = "Thời Gian Hiệu Ứng Tăng Tốc",
				kr  = "속도 효과 지속시간",
				ua  = "Тривалість ефекту прискорення",
			},

			HOVER =
			{
				"How long should the Speed Effect from foods last?",
				zh  = "料理提供的移速Buff可以持续多久？",
				zht = "料理提供的移速Buff可以持續多久？",
				pt  = "O quão longo deve ser o Efeito de Velocidade das comidas?",
				pl  = "Jak długo powinien trwać efekt prędkości z jedzenia?",
				es  = "¿Cuánto debería durar el efecto de velocidad otorgado por los alimentos?",
				vi  = "Hiệu ứng Tăng Tốc từ món ăn sẽ kéo dài bao lâu?",
				kr  = "속도 효과를 얼마나 오래 지속할까요?",
				ua  = "Як довго має тривати ефект прискорення від їжі?",
			},

			HOVER_OPTIONS =
			{
				SUPERSHORT =
				{
					NAME =
					{
						"Very Short",
						zh  = "超级短",
						zht = "超級短",
						pt  = "Super Curto",
						pl  = "Bardzo krótki",
						es  = "Muy corto",
						vi  = "Cực Ngắn",
						kr  = "매우 짧음",
						ua  = "Дуже короткий",
					},

					HOVER =
					{
						"Speed Effect will last for 2 Minutes.",
						zh  = "移速Buff会持续2分钟。",
						zht = "移速Buff會持續2分鐘。",
						pt  = "O Efeito de Velocidade irá durar por 2 minutos.",
						pl  = "Efekt prędkości będzie trwał 2 minuty.",
						es  = "El efecto de velocidad durará 2 minutos.",
						vi  = "Hiệu ứng Tăng Tốc sẽ kéo dài trong 2 Phút.",
						kr  = "속도 효과가 2분 지속됩니다.",
						ua  = "Ефект прискорення діє 2 хвилини.",
					},
				},

				SHORT =
				{
					NAME =
					{
						"Short",
						zh  = "短",
						zht = "短",
						pt  = "Curto",
						pl  = "Krótki",
						es  = "Corto",
						vi  = "Ngắn",
						kr  = "짧음",
						ua  = "Короткий",
					},

					HOVER =
					{
						"Speed Effect will last for a Half Day.",
						zh  = "移速Buff会持续半天。",
						zht = "移速Buff會持續半天。",
						pt  = "O Efeito de Velocidade irá durar por meio dia.",
						pl  = "Efekt prędkości będzie trwał przez pół dnia.",
						es  = "El efecto de velocidad durará medio día.",
						vi  = "Hiệu ứng Tăng Tốc sẽ kéo dài trong Nửa Ngày.",
						kr  = "속도 효과가 4분 지속됩니다.",
						ua  = "Ефект прискорення діє 12 годин.",
					},
				},

				NORMAL =
				{
					NAME =
					{
						"Default",
						zh  = "默认",
						zht = "默認",
						pt  = "Padrão",
						pl  = "Domyślny",
						es  = "Predeterminado",
						vi  = "Mặc Định",
						kr  = "기본",
						ua  = "За замовчуванням",
					},

					HOVER =
					{
						"Speed Effect will last for 1 Day.",
						zh  = "移速Buff会持续一天。",
						zht = "移速Buff會持續一天。",
						pt  = "O Efeito de Velocidade irá durar 1 dia.",
						pl  = "Efekt prędkości będzie trwał 1 dzień.",
						es  = "El efecto de velocidad durará 1 día.",
						vi  = "Hiệu ứng Tăng Tốc sẽ kéo dài trong 1 Ngày.",
						kr  = "속도 효과가 하루동안 지속됩니다.",
						ua  = "Ефект прискорення діє 1 добу.",
					},
				},

				AVERAGE =
				{
					NAME =
					{
						"Average",
						zh  = "平均",
						zht = "平均",
						pt  = "Mediano",
						pl  = "Średni",
						es  = "Promedio",
						vi  = "Trung Bình",
						kr  = "약간 길어짐",
						ua  = "Середній",
					},

					HOVER =
					{
						"Speed Effect will last for 1.5 Days.",
						zh  = "移速Buff会持续1.5天。",
						zht = "移速Buff會持續1.5天。",
						pt  = "O Efeito de Velocidade irá durar 1 dia e meio.",
						pl  = "Efekt prędkości będzie trwał 1.5 dnia.",
						es  = "El efecto de velocidad durará 1.5 días.",
						vi  = "Hiệu ứng Tăng Tốc sẽ kéo dài trong 1.5 Ngày.",
						kr  = "속도 효과가 하루 반동안 지속됩니다.",
						ua  = "Ефект прискорення діє 1.5 доби.",
					},
				},

				LONG =
				{
					NAME =
					{
						"Long",
						zh  = "长",
						zht = "長",
						pt  = "Longo",
						pl  = "Długi",
						es  = "Largo",
						vi  = "Dài",
						kr  = "길어짐",
						ua  = "Довгий",
					},

					HOVER =
					{
						"Speed Effect will last for 2 Days.",
						zh  = "移速Buff会持续2天。",
						zht = "移速Buff會持續2天。",
						pt  = "O Efeito de Velocidade irá durar 2 dias.",
						pl  = "Efekt prędkości będzie trwał 2 dni.",
						es  = "El efecto de velocidad durará 2 días.",
						vi  = "Hiệu ứng Tăng Tốc sẽ kéo dài trong 2 Ngày.",
						kr  = "속도 효과가 2일동안 지속됩니다.",
						ua  = "Ефект прискорення діє 2 доби.",
					},
				},

				SUPERLONG =
				{
					NAME =
					{
						"Very Long",
						zh  = "非常长",
						zht = "非常長",
						pt  = "Super Longo",
						pl  = "Bardzo długi",
						es  = "Muy largo",
						vi  = "Cực Dài",
						kr  = "매우 길어짐", 
						ua  = "Дуже довгий", 
					},

					HOVER =
					{
						"Speed Effect will last for 4 Days.",
						zh  = "移速Buff会持续4天",
						zht = "移速Buff會持續4天",
						pt  = "O Efeito de Velocidade irá durar 4 dias.",
						pl  = "Efekt prędkości będzie trwał 4 dni.",
						es  = "El efecto de velocidad durará 4 días.",
						vi  = "Hiệu ứng Tăng Tốc sẽ kéo dài trong 4 Ngày.",
						kr  = "속도 효과가 4일동안 지속됩니다.", 
						ua  = "Ефект прискорення діє 4 доби.", 
					},
				},
			},
		},

		LEGACYSPEED =
		{
			NAME =
			{
				"Speed Effect Mode",
				zh  = "速度效果模式",
				zht = "速度效果模式",
				pt  = "Modo do Efeito de Velocidade",
				pl  = "Tryb Efektu Prędkości",
				es  = "Modo del Efecto de Velocidad",
				vi  = "Chế Độ Hiệu Ứng Tốc Độ",
				kr  = "속도 효과 모드",
				ua  = "Режим прискорення швидкості",
			},

			HOVER =
			{
				"Which values should the Speed Effect use?",
				zh  = "速度效果应使用哪种数值？",
				zht = "速度效果應使用哪種數值？",
				pt  = "Quais valores o Efeito de Velocidade deve usar?",
				pl  = "Jakich wartości powinien używać Efekt Prędkości?",
				es  = "¿Qué valores debe usar el Efecto de Velocidad?",
				vi  = "Hiệu Ứng Tốc Độ nên sử dụng các giá trị nào?",
				kr  = "속도 효과에 어떤 값을 사용할까요?",
				ua  = "Які значення має використовувати ефект швидкості?",
			},

			HOVER_OPTIONS =
			{
				LEGACY =
				{
					NAME =
					{
						"Classic",
						zh  = "旧版",
						zht = "舊版",
						pt  = "Clássico",
						pl  = "Starszy",
						es  = "Clásico",
						vi  = "Cũ",
						kr  = "레거시",
						ua  = "Класичні",
					},

					HOVER =
					{
						"Speed Effect will use the Classic value of 80%.",
						zh  = "速度效果将使用旧版的 80% 数值。",
						zht = "速度效果將使用舊版的 80% 數值。",
						pt  = "O Efeito de Velocidade irá usar o valor Clássico de 80%.",
						pl  = "Efekt Prędkości będzie korzystać ze starszej wartości 80%.",
						es  = "El Efecto de Velocidad usará el valor clásico del 80%.",
						vi  = "Hiệu Ứng Tốc Độ sẽ sử dụng giá trị cũ là 80%.",
						kr  = "속도 효과가 기존 값인 80%를 사용합니다.",
						ua  = "Класичні значення у 80% прискорення.",
					},
				},

				DEFAULT =
				{
					NAME =
					{
						"Default",
						zh  = "默认",
						zht = "預設",
						pt  = "Padrão",
						pl  = "Domyślny",
						es  = "Predeterminado",
						vi  = "Mặc Định",
						kr  = "기본값",
						ua  = "За замовчуванням",
					},

					HOVER =
					{
						"Speed Effect will use the Default value of 50%.",
						zh  = "速度效果将使用默认的 50% 数值。",
						zht = "速度效果將使用預設的 50% 數值。",
						pt  = "O Efeito de Velocidade irá usar o valor Padrão de 50%.",
						pl  = "Efekt Prędkości będzie korzystać z domyślnej wartości 50%.",
						es  = "El Efecto de Velocidad usará el valor predeterminado del 50%.",
						vi  = "Hiệu Ứng Tốc Độ sẽ sử dụng giá trị mặc định là 50%.",
						kr  = "속도 효과가 기본값인 50%를 사용합니다.",
						ua  = "Значення за замовчуванням - 50% ефекту прискорення.",
					},
				},
			},
		},

		SCRAPBOOK =
		{
			NAME =
			{
				"Mod Scrapbook",
				zh  = "Mod图鉴",
				zht = "Mod圖鑑",
				pt  = "Scrapbook do Mod",
				pl  = "Księga modyfikacji",
				es  = "Scrapbook del Mod",
				vi  = "Sổ Tay Mod",
				kr  = "모드 스크랩북",
				ua  = "Альбом модифікації",
			},

			HOVER =
			{
				"Should the Mod's contents be added to the Scrapbook?",
				zh  = "Mod的内容是否添加到图鉴？",
				zht = "是否應將Mod的內容添加到圖鑑？",
				pt  = "Permitir que os conteúdos do Mod sejam adicionados ao Scrapbook?",
				pl  = "Czy zawartość moda powinna być dodana do księgi?",
				es  = "¿Deberían añadirse los contenidos del mod al Scrapbook?",
				vi  = "Có nên thêm nội dung của Mod vào Sổ Tay không?",
				kr  = "모드 컨텐츠를 스크랩북에 추가할까요?",
				ua  = "Чи варто додати вміст мода до альбому?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Default Scrapbook.",
					zh  = "默认图鉴。",
					zht = "預設圖鑑。",
					pt  = "Scrapbook Padrão.",
					pl  = "Domyślna księga.",
					es  = "Scrapbook predeterminado.",
					vi  = "Sổ Tay mặc định.",
					kr  = "원본 스크랩북을 유지합니다.",
					ua  = "Альбом за замовчуванням.",
				},

				ENABLED =
				{
					"Mod's contents will be added to the Scrapbook.",
					zh  = "Mod的内容将添加到图鉴",
					zht = "Mod的内容将添加到图鉴",
					pt  = "Os conteúdos do Mod serão adicionados ao Scrapbook.",
					pl  = "Zawartość moda zostanie dodana do księgi.",
					es  = "Los contenidos del mod se añadirán al Scrapbook.",
					vi  = "Nội dung của Mod sẽ được thêm vào Sổ Tay.",
					kr  = "모드 컨텐츠를 스크랩북에 추가합니다.",
					ua  = "Вміст моду буде додаватись до альбому.",
				},
			},
		},

		WARLYRECIPES =
		{
			NAME =
			{
				"Chef's Specials Cookbook Page",
				zh  = "沃利的特色食谱页面",
				zht = "沃利的特色食譜頁面",
				pt  = "Página Especiais do Chef",
				pl  = "Strona Kuchnia Specjalności Warly'ego",
				es  = "Página de Especialidades del Chef",
				vi  = "Trang Món Đặc Biệt Của Đầu Bếp",
				kr  = "셰프의 스페셜 요리책 페이지",
				ua  = "Сторінка спеціальних рецептів від Шефа",
			},

			HOVER =
			{
				"Should Warly's Recipes appear on \"Chef's Specials\" instead of \"Mod Recipes\" in the Cookbook?",
				zh  = "在烹饪指南中，沃利的Mod特色料理是否应该出现在\"大厨特色菜\"分页，而不是\"模组食谱\"分页？",
				zht = "在烹飪指南中，沃利的Mod特色料理是否應該出現在\"大廚特色菜\"分頁，而不是\"模組食譜\"分頁？",
				pt  = "Permitir que as Receitas do Warly apareçam na página \"Especiais do Chefe\" ao invés de \"Receitas do Mod\" no Livro de Receitas?",
				pl  = "Czy przepisy Warly'ego powinny pojawiać się na stronie \"Specjalności Szefa\" zamiast w \"Przepisach Moda\" w książce kucharskiej?",
				es  = "¿Deberían las recetas de Warly aparecer en la página \"Especialidades del Chef\" en lugar de en \"Recetas del Mod\" en el libro de cocina?",
				vi  = "Công thức của Warly có nên xuất hiện ở trang \"Món Đặc Biệt\" thay vì \"Công Thức Mod\" trong Sách Nấu Ăn không?",
				kr  = "요리책에서 왈리의 레시피를 \"모드 레시피\" 대신 \"셰프의 스페셜 요리\" 탭에 표시할까요?",
				ua  = "Чи варто перемістити рецепти Уорлі до \"Спеціальних рецептів від Шефа\" замість \"Рецептів модифікацій\" у Книзі рецептів?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Warly's Recipes will appear on \"Mod Recipes\" page of the Cookbook.",
					zh  = "在烹饪指南中，沃利的Mod特色料理会出现在\"模组食谱\"分页。",
					zht = "在烹飪指南中，沃利的Mod特色料理會出現在\"模組食譜\"分頁。",
					pt  = "As Receitas do Warly irão aparecer na página \"Receitas do Mod\" no Livro de Receitas.",
					pl  = "Przepisy Warly'ego pojawią się na stronie \"Przepisy Moda\" w książce kucharskiej.",
					es  = "Las recetas de Warly aparecerán en la página \"Recetas del Mod\" del libro de cocina.",
					vi  = "Công thức của Warly không xuất hiện ở trang \"Công Thức Mod\" trong Sách Nấu Ăn.",
					kr  = "왈리의 레시피를 \"모드 레시피\" 에 표시합니다.",
					ua  = "Рецепти Уорлі будуть відображені у \"Рецептах модифікацій\" Книги рецептів.",
				},

				ENABLED =
				{
					"Warly's Recipes will appear on \"Chef's Specials\" page of the Cookbook.",
					zh  = "在烹饪指南中，沃利的Mod特色料理会出现在\"大厨特色菜\"分页。",
					zht = "在烹飪指南中，沃利的Mod特色料理會出現在\"大廚特色菜\"分頁。",
					pt  = "As Receitas do Warly irão aparecer na página \"Especiais do Chefe\" no Livro de Receitas.",
					pl  = "Przepisy Warly'ego pojawią się na stronie \"Specjalności Szefa\" w książce kucharskiej.",
					es  = "Las recetas de Warly aparecerán en la página \"Especialidades del Chef\" del libro de cocina.",
					vi  = "Công thức của Warly có xuất hiện ở trang \"Món Đặc Biệt\" trong Sách Nấu Ăn.",
					kr  = "왈리의 레시피를 \"셰프의 스페셜 요리\"에 표시합니다.",
					ua  = "Рецепти Уорлі будуть відображені у \"Спеціальних рецептів від Шефа\" у Книзі рецептів.",
				},
			},
		},

		WARLYSPICES =
		{
			NAME =
			{
				"Chef's Complementary Spices",
				zh  = "厨师的辅助香料",
				zht = "廚師的輔助香料",
				pt  = "Temperos Complementares do Chef",
				pl  = "Zonunkhira Zowonjezera za Chef",
				es  = "Especias Complementarias del Chef",
				vi  = "Gia Vị Đặc Biệt Của Đầu Bếp",
				kr  = "셰프의 완벽한 향신료",
				ua  = "Комплементарні спеції від Шефа",
			},

			HOVER =
			{
				"Should Warly be able to craft and use an array of new Mod Spices?\nNot recommended to be disabled afterwards.",
				zh  = "Warly 是否应该能够制作并使用一系列新的模组香料？\n不建议之后将其禁用。",
				zht = "Warly 是否應該能夠製作並使用一系列新的模組香料？\n不建議之後將其停用。",
				pt  = "Permitir que Warly fabrique e use uma variedade de novos Temperos do Mod?\nNão é recomendado desativar depois.",
				pl  = "Czy Warly powinien mieć możliwość tworzenia i używania nowych przypraw z modów?\nNie zaleca się wyłączania tej opcji później.",
				es  = "¿Debería Warly poder fabricar y usar una variedad de nuevas Especias de Mods?\nNo se recomienda desactivarlo posteriormente.",
				vi  = "Warly có thể chế biến và sử dụng thêm các loại Gia Vị mới từ Mod không?\nKhông khuyến khích tắt tính năng này sau khi đã bật.",
				kr  = "왈리가 새로운 모드 향신료를 만들고 사용하게 할까요?\n활성화 후 다시 비활성화 하는 것은 추천하지 않습니다.",
				ua  = "Чи повинен Уорлі мати можливість створення нових спецій з моду?\nНе рекомендується відключати після начала гри.",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Warly will only be able to craft and use Vanilla Spices.",
					zh  = "Warly 只能制作并使用原版香料。",
					zht = "Warly 只能製作並使用原版香料。",
					pt  = "Warly só poderá fabricar e usar Temperos padrões.",
					pl  = "Warly będzie mógł tworzyć i używać wyłącznie domyślnych przypraw.",
					es  = "Warly solo podrá fabricar y usar Especias Vanilla.",
					vi  = "Warly sẽ chỉ có thể chế biến và sử dụng Gia Vị mặc định.",
					kr  = "왈리가 기존의 향신료만 만들고 사용하게 합니다.",
					ua  = "Уорлі не матиме можливість створення нових спецій.",
				},

				ENABLED =
				{
					"Warly will be able to craft and use Vanilla and Mod Spices.",
					zh  = "Warly 可以制作并使用原版和模组香料。",
					zht = "Warly 可以製作並使用原版與模組香料。",
					pt  = "Warly poderá fabricar e usar Temperos padrões e do Mod.",
					pl  = "Warly będzie mógł tworzyć i używać zarówno domyślnych, jak i modowanych przypraw.",
					es  = "Warly podrá fabricar y usar Especias Vanilla y del Mod.",
					vi  = "Warly có thể chế biến và sử dụng cả Gia Vị mặc định lẫn Gia Vị từ Mod.",
					kr  = "왈리가 기존의 향신료와 모드 향신료를 사용하게 합니다.",
					ua  = "Уорлі може робити нові спеції",
				},
			},
		},

		WARLYGRINDER =
		{
			NAME =
			{
				"Portable Grinding Mill Recipes",
				zh  = "便携式研磨器食谱",
				zht = "便攜式研磨器食譜",
				pt  = "Receitas do Moinho de Moagem",
				pl  = "Przepisy przenośnego młyna Warly'ego",
				es  = "Recetas del Molino Portátil",
				vi  = "Công Thức Máy Nghiền Di Động",
				kr  = "휴대용 제분기 레시피",
				ua  = "Рецепти для портативного млина",
			},

			HOVER =
			{
				"Should Warly's Portable Grinding Mill have the recipes from Mealing Stone?",
				zh  = "沃利的便携式研磨器是否可以拥有碾磨石的功能？",
				zht = "沃利的便攜式研磨器是否可以擁有碾磨石的功能？",
				pt  = "Permitir que o Moinho de Moagem do Warly tenha as receitas da Pedra de Preparação?",
				pl  = "Czy przenośny młyn Warly'ego powinien mieć przepisy z Kamienia Mielenia?",
				es  = "¿Debería el Molino Portátil de Warly tener las recetas de la Piedra de Molienda?",
				vi  = "Máy Nghiền Di Động của Warly có nên sở hữu các công thức của Cối Nghiền không?",
				kr  = "왈리의 휴대용 제분기에서 갈림돌 레시피를 사용할 수 있게 할까요?",
				ua  = "Чи має портативний млин Уорлі містити рецепти з Жорна?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Warly's Portable Grinding Mill will not have the recipes from Mealing Stone.",
					zh  = "沃利的便携式研磨器不会拥有碾磨石的功能。",
					zht = "沃利的便攜式研磨器不會擁有碾磨石的功能。",
					pt  = "O Moinho de Moagem do Warly não terá as receitas da Pedra de Preparação.",
					pl  = "Przenośny młyn Warly'ego nie będzie miał przepisów z Kamienia Mielenia.",
					es  = "El Molino Portátil de Warly no tendrá las recetas de la Piedra de Molienda.",
					vi  = "Máy Nghiền Di Động của Warly không có các công thức của Cối Nghiền.",
					kr  = "왈리의 휴대용 제분기에서 갈림돌 레시피를 사용할 수 없습니다.",
					ua  = "Портативний млин не матиме рецептів з Жорна",
				},

				ENABLED =
				{
					"Warly's Portable Grinding Mill will have the recipes from Mealing Stone.",
					zh  = "沃利的便携式研磨器会拥有碾磨石的功能。",
					zht = "沃利的便攜式研磨器會擁有碾磨石的功能。",
					pt  = "O Moinho de Moagem do Warly terá as receitas da Pedra de Preparação.",
					pl  = "Przenośny młyn Warly'ego będzie miał przepisy z Kamienia Mielenia.",
					es  = "El Molino Portátil de Warly tendrá las recetas de la Piedra de Molienda.",
					vi  = "Máy Nghiền Di Động của Warly có toàn bộ công thức của Cối Nghiền.",
					kr  = "왈리의 휴대용 제분기에서 갈림돌 레시피를 사용할 수 있습니다.",
					ua  = "У портативного млина Уорлі будуть рецепти з Жорна",
				},
			},
		},

		KEEPFOOD =
		{
			NAME =
			{
				"Halt Food Spoilage",
				zh  = "防止食物腐败",
				zht = "防止食物腐敗",
				pt  = "Parar Deteorização da Comida",
				pl  = "Zatrzymaj psucie się jedzenia",
				es  = "Detener la descomposición de alimentos",
				vi  = "Ngăn Chặn Thực Phẩm Hỏng",
				kr  = "요리 신선도 유지",
				ua  = "Затримати швидкість псування їжі",
			},

			HOVER =
			{
				"Should food spoil if it's inside the Crock Pot?",
				zh  = "料理在烹饪锅中是否变质？",
				zht = "料理在烹飪鍋中是否變質？",
				pt  = "Permitir que as comidas estraguem se estiverem na Panela?",
				pl  = "Czy jedzenie powinno się psuć, jeśli jest w garnku Crock Pot?",
				es  = "¿Debería la comida echarse a perder si está dentro de la Olla?",
				vi  = "Món ăn có bị hỏng khi đang nằm trong Nồi Hầm không?",
				kr  = "요리솥에 있는 요리를 상하지 않게 할까요?",
				ua  = "Чи повинна їжа псуватись у казані?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Food will spoil inside Crock Pot, Portable Crock Pot, etc.",
					zh  = "料理在烹饪锅、便携式烹饪锅等锅中会变质。",
					zht = "料理在烹飪鍋、便攜式烹飪鍋等鍋中會變質。",
					pt  = "As comidas estragarão na Panela, Panela Portátil, etc.",
					pl  = "Jedzenie będzie się psuć w garnku Crock Pot, przenośnym Crock Pot itp.",
					es  = "La comida se echará a perder dentro de la Olla, Olla portátil, etc.",
					vi  = "Món ăn sẽ bị thiu hỏng khi nằm trong Nồi Hầm, Nồi Hầm Di Động, v.v.",
					kr  = "요리솥에 있어도 요리가 상합니다. 휴대용 요리솥 포함.",
					ua  = "Їжа псується у казані, портативному казані та інших його версіях.",
				},

				ENABLED =
				{
					"Food will not spoil inside Crock Pot, Portable Crock Pot, etc.",
					zh  = "料理在烹饪锅、便携式烹饪锅等锅中不会变质。",
					zht = "料理在烹飪鍋、便攜式烹飪鍋等鍋中不會變質。",
					pt  = "As comidas não estragarão na Panela, Panela Portátil, etc.",
					pl  = "Jedzenie nie będzie się psuć w garnku Crock Pot, przenośnym Crock Pot itp.",
					es  = "La comida no se echará a perder dentro de la Olla, Olla portátil, etc.",
					vi  = "Món ăn sẽ giữ được độ tươi ngon vĩnh viễn khi nằm trong Nồi Hầm, Nồi Hầm Di Động, v.v.",
					kr  = "요리솥에 있으면 요리가 상하지 않습니다. 휴대용 요리솥 포함.",
					ua  = "Відключене псування їжі у казані.",
				},
			},
		},

		FERTILIZERTWEAK =
		{
			NAME =
			{
				"Bucket-o-Poop Recipe",
				zh  = "便便桶配方",
				zht = "便便桶配方",
				pt  = "Receita do Balde de Cocô",
				pl  = "Przepis na Wiadro Kupu",
				es  = "Receta del Cubo de Caca",
				vi  = "Công Thức Thùng Phân",
				kr  = "거름통 레시피",
				ua  = "Рецепт Відр-а-лайна",
			},

			HOVER =
			{
				"Should Bucket-o-Poop use the Bucket instead of its default recipe?",
				zh  = "便便桶是否用于挤奶而不是默认功能？",
				zht = "便便桶是否用於擠奶而不是預設功能？",
				pt  = "Permitir que o Balde de Cocô use o Balde ao invés de seus ingredientes padrões?",
				pl  = "Czy Wiadro Kupu powinno używać Wiadra zamiast swojej domyślnej receptury?",
				es  = "¿Debería el Cubo de Caca usar el Cubo en lugar de su receta predeterminada?",
				vi  = "Thùng Phân có nên yêu cầu sử dụng Xô (Bucket) để chế tạo thay vì công thức mặc định không?",
				kr  = "거름통을 만들 때 양동이를 사용할까요?",
				ua  = "Чи має рецепт Відр-о-лайна використовувати пусте відро замість свого стандартного рецепта?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Bucket-o-Poop will not use the Bucket. (Default crafting recipe).",
					zh  = "便便桶使用默认功能。",
					zht = "便便桶使用預設功能。",
					pt  = "O Balde de Cocô não irá usar o Balde. (Ingredientes padrão).",
					pl  = "Wiadro Kupu nie będzie używać Wiadra. (Domyślna receptura).",
					es  = "El Cubo de Caca no usará el Cubo. (Receta predeterminada).",
					vi  = "Thùng Phân không cần Xô (Bucket) để chế tạo. (Công thức mặc định).",
					kr  = "거름통을 만들 때 양동이를 사용하지 않습니다. (기존 레시피)",
					ua  = "Відр-о-лайна не використовуватиме відро (Рецепт за замовчуванням)",
				},

				ENABLED =
				{
					"Bucket-o-Poop will use the Bucket as its crafting ingredient.",
					zh  = "便便桶不使用默认功能，可用于挤奶。",
					zht = "便便桶不使用預設功能，可用於擠奶。",
					pt  = "O Balde de Cocô irá usar o Balde como parte de seus ingredientes.",
					pl  = "Wiadro Kupu będzie używać Wiadra jako składnika w przepisie.",
					es  = "El Cubo de Caca usará el Cubo como ingrediente de su receta.",
					vi  = "Thùng Phân có dùng Xô (Bucket) làm nguyên liệu chế tạo chính.",
					kr  = "거름통을 만들 때 양동이를 사용합니다.",
					ua  = "Відр-о-лайна використовуватиме відро як інгредієнт для створення.",
				},
			},
		},

		SCRAPBOOK2 =
		{
			NAME =
			{
				"Extra Mod Scrapbook Information",
				zh  = "额外模组剪贴簿信息",
				zht = "額外模組剪貼簿信息",
				pt  = "Informações Extras Scrapbook do Mod",
				pl  = "Scrapbook Mod Extras",
				es  = "Extras para Scrapbook del Mod",
				vi  = "Thông Tin Bổ Sung Sổ Tay Mod",
				kr  = "추가 모드 도감 정보",
				ua  = "Додаткова інформація про мод у Альбомі",
			},

			HOVER =
			{
				"Should additional information about Mod Contents be shown in the Scrapbook? Requires Mod Scrapbook to be enabled.",
				zh  = "是否应在剪贴簿中显示模组内容的附加信息？需要启用 Mod Scrapbook。",
				zht = "是否應在剪貼簿中顯示模組內容的附加資訊？需要啟用 Mod Scrapbook。",
				pt  = "Permitir que informações adicionais sobre conteúdos do Mod sejam mostradas no Scrapbook? Requer que o Scrapbook do Mod esteja ativado.",
				pl  = "Czy w albumie powinny być wyświetlane dodatkowe informacje dotyczące zawartości modyfikacji? Wymagana jest włączona funkcja Mod Scrapbook.",
				es  = "¿Debería mostrarse información adicional sobre el contenido del Mod en el Scrapbook? Requiere que Scrapbook del Mod esté habilitado.",
				vi  = "Có nên hiển thị thêm thông tin chi tiết về các vật phẩm của Mod trong Sổ Tay không? Yêu cầu phải Bật tính năng Sổ Tay Mod trước.",
				kr  = "도감에 모드 콘텐츠에 대한 추가 정보를 표시할까요? 모드 도감(Mod Scrapbook) 설정이 활성화되어 있어야 합니다.",
				ua  = "Чи має додаткова інформація з моду з'явитись у Альбомі? Альбом моду має бути увімкненим",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Original Mod Scrapbook without additional information.",
					zh  = "原版Mod剪贴簿，不含其他信息。",
					zht = "原版Mod剪貼簿，不含其他資訊。",
					pt  = "Scrapbook do Mod original sem informações adicionais.",
					pl  = "Oryginalny Mod Scrapbook bez dodatkowych informacji.",
					es  = "Original Scrapbook del Mod sin información adicional.",
					vi  = "Sổ Tay Mod nguyên bản, không có thông tin bổ sung.",
					kr  = "원본 스크랩북의 정보만 표시합니다.",
					ua  = "Оригінальний Альбом моду без додаткової інформації.",
				},

				ENABLED =
				{
					"Mod Scrapbook with additional information.",
					zh  = "Mod Scrapbook，包含更多信息。",
					zht = "Mod Scrapbook，包含更多資訊。",
					pt  = "Scrapbook do Mod com informações adicionais.",
					pl  = "Mod Scrapbook z dodatkowymi informacjami.",
					es  = "Scrapbook del Mod con información adicional.",
					vi  = "Sổ Tay Mod kèm theo thông tin chi tiết bổ sung.",
					kr  = "모드 스크랩북의 정보도 표시합니다.",
					ua  = "Альбом моду з додатковою інформацією.",
				},
			},
		},

		SERENITY_CC =
		{
			NAME =
			{
				"Serenity Archipelago CC",
				zh  = "宁静群岛 CC",
				zht = "寧靜群島 CC",
				pt  = "CC do Arquipélago da Serenidade",
				pl  = "CC Archipelagu Spokoju",
				es  = "CC del Archipiélago de la Serenidad",
				vi  = "Bộ Lọc Màu Quần Đảo Thanh Bình",
				kr  = "세레니티 군도 CC",
				ua  = "Кольорові Куби Архіпелагу Спокою",
			},

			HOVER =
			{
				"This option is experimental and it's under testing.\nShould the Serenity Archipelago have special Colour Cubes?",
				zh  = "此选项为实验性功能，正在测试中。\n是否应为宁静群岛启用特殊 色块？",
				zht = "此選項為實驗性功能，正在測試中。\n是否應為寧靜群島啟用特殊 色塊？",
				pt  = "Esta opção é experimental e está em teste.\nO Arquipélago da Serenidade deve ter Colour Cubes especiais?",
				pl  = "Ta opcja jest eksperymentalna i w fazie testów.\nCzy Archipelag Spokoju powinien mieć specjalne Colour Cubes?",
				es  = "Esta opción es experimental y está en pruebas.\n¿Debería el Archipiélago de la Serenidad tener Colour Cubes especiales?",
				vi  = "Đây là tính năng thử nghiệm.\nQuần Đảo Thanh Bình có nên sở hữu Bộ lọc màu sắc riêng biệt không?",
				kr  = "이 옵션은 현재 테스트 중인 실험적 기능입니다.\n세레니티 군도에 전용 화면 색감 필터를 적용할까요?",
				ua  = "Цей параметр є експериментальним і перебуває на стадії тестування.\n\nЧи повинен архіпелаг Спокою мати особливі кольорові куби (забарвлення атмосфери)?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Default Colour Cubes for the Serenity Archipelago.",
					zh  = "宁静群岛使用默认 色块。",
					zht = "寧靜群島使用預設 色塊。",
					pt  = "Colour Cubes padrão para o Arquipélago da Serenidade.",
					pl  = "Domyślny Colour Cubes dla Archipelagu Spokoju.",
					es  = "Colour Cubes predeterminados para el Archipiélago de la Serenidad.",
					vi  = "Sử dụng Bộ lọc màu sắc mặc định cho Quần Đảo Thanh Bình.",
					kr  = "세레니티 군도에 기존 색감 필터를 적용합니다.",
					ua  = "Кольорові куби за замовчуванням.",
				},

				MARKER =
				{
					NAME =
					{
						"Marker Mode",
						zh  = "标记模式",
						zht = "標記模式",
						pt  = "Modo Marcador",
						pl  = "Tryb Marker",
						es  = "Modo Marcador",
						vi  = "Chế Độ Đánh Dấu",
						kr  = "마커 모드",
						ua  = "Режим маркеру",
					},

					HOVER =
					{
						"Marker Mode only works for New/Retrofitted Worlds.",
						zh  = "标记模式仅适用于新世界或已改造的世界。",
						zht = "標記模式僅適用於新世界或已改造的世界。",
						pt  = "Modo Marcador funciona somente em Mundos Novos/Retrofitados.",
						pl  = "Tryb Marker działa tylko w nowych lub poddanych retrofitowi światach.",
						es  = "El Modo Marcador solo funciona en Mundos Nuevos o Retroadaptados.",
						vi  = "Chế độ Đánh Dấu chỉ hoạt động với Thế Giới Mới hoặc Thế Giới Đã Cải Tạo.",
						kr  = "마커 모드는 새로 만든 월드나 콘텐츠가 추가된 월드에서만 작동합니다.",
						ua  = "Режим маркерів працює лише для нових або адаптованих світів.",
					},
				},

				STATIC =
				{
					NAME =
					{
						"Static Mode",
						zh  = "静态模式",
						zht = "靜態模式",
						pt  = "Modo Estático",
						pl  = "Tryb Statyczny",
						es  = "Modo Estático",
						vi  = "Chế Độ Tĩnh",
						kr  = "스태틱 모드",
						ua  = "Статичний режим",
					},

					HOVER =
					{
						"Static Mode should work for both scenarios. Requires Server Restart.",
						zh  = "静态模式适用于所有场景。需要重启服务器。",
						zht = "靜態模式適用於所有場景。需要重新啟動伺服器。",
						pt  = "Modo Estático funciona para ambos cenários. Requer Restart do Servidor.",
						pl  = "Tryb Statyczny powinien działać w obu scenariuszach. Wymaga ponownego uruchomienia serwera.",
						es  = "El Modo Estático debería funcionar en ambos escenarios. Requiere reiniciar el servidor.",
						vi  = "Chế độ Tĩnh hoạt động trong mọi trường hợp. Yêu cầu khởi động lại Server.",
						kr  = "스태틱 모드는 신규 및 콘텐츠 추가 월드 모두에서 작동합니다.\n적용하려면 서버를 재시작해야 합니다.",
						ua  = "Статичний режим має працювати для обох сценаріїв.\nПотребує рестарта сервера.",
					},
				},
			},
		},

		MEADOW_CC =
		{
			NAME =
			{
				"Seaside Island CC",
				zh  = "海滨岛 CC",
				zht = "海濱島 CC",
				pt  = "CC da Ilha Beira-mar",
				pl  = "CC Wyspy Nadmorskiej",
				es  = "CC de la Isla Costera",
				vi  = "Bộ Lọc Màu Đảo Ven Biển",
				kr  = "해안 섬 CC",
				ua  = "Колірний куб Узбережного Острова",
			},

			HOVER =
			{
				"This option is experimental and it's under testing.\nShould the Seaside Island have special Colour Cubes?",
				zh  = "此选项为实验性功能，正在测试中。\n是否应为海滨岛启用特殊 色块？",
				zht = "此選項為實驗性功能，正在測試中。\n是否應為海濱島啟用特殊 色塊？",
				pt  = "Esta opção é experimental e está em teste.\nA Ilha Beira-mar deve ter Colour Cubes especiais?",
				pl  = "Ta opcja jest eksperymentalna i w fazie testów.\nCzy Wyspa Nadmorska powinna mieć specjalny Colour Cubes?",
				es  = "Esta opción es experimental y está en pruebas.\n¿Debería la Isla Costera tener Colour Cubes especiales?",
				vi  = "Đây là tính năng thử nghiệm.\nĐảo Ven Biển có nên sở hữu Bộ lọc màu sắc riêng biệt không?",
				kr  = "이 옵션은 현재 테스트 중인 실험적 기능입니다.\n해안 섬에 전용 화면 색감 필터를 적용할까요?",
				ua  = "Цей параметр є експериментальним і перебуває на стадії тестування.\nЧи повинен Узбережний Острів мати свій особливий Колірний куб?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Default Colour Cubes for the Seaside Island.",
					zh  = "海滨岛使用默认 色块。",
					zht = "海濱島使用預設 色塊。",
					pt  = "Colour Cubes padrão para a Ilha Beira-mar.",
					pl  = "Domyślny Colour Cubes dla Wyspy Nadmorskiej.",
					es  = "Colour Cubes predeterminados para la Isla Costera.",
					vi  = "Sử dụng Bộ lọc màu sắc mặc định cho Đảo Ven Biển.",
					kr  = "해안 섬에 기존 색감 필터를 적용합니다.",
					ua  = "Колірний куб за замовчуванням.",
				},

				MARKER =
				{
					NAME =
					{
						"Marker Mode",
						zh  = "标记模式",
						zht = "標記模式",
						pt  = "Modo Marcador",
						pl  = "Tryb Marker",
						es  = "Modo Marcador",
						vi  = "Chế Độ Đánh Dấu",
						kr  = "마커 모드",
						ua  = "Режим маркеру",
					},

					HOVER =
					{
						"Marker Mode only works for New/Retrofitted Worlds.",
						zh  = "标记模式仅适用于新世界或已改造的世界。",
						zht = "標記模式僅適用於新世界或已改造的世界。",
						pt  = "Modo Marcador funciona somente em Mundos Novos/Retrofitados.",
						pl  = "Tryb Marker działa tylko w nowych lub poddanych retrofitowi światach.",
						es  = "El Modo Marcador solo funciona en Mundos Nuevos o Retroadaptados.",
						vi  = "Chế độ Đánh Dấu chỉ hoạt động với Thế Giới Mới hoặc Thế Giới Đã Cải Tạo.",
						kr  = "마커 모드는 새로 만든 월드나 콘텐츠가 추가된 월드에서만 작동합니다.",
						ua  = "Режим маркерів працює лише для нових або адаптованих світів.",
					},
				},

				STATIC =
				{
					NAME =
					{
						"Static Mode",
						zh  = "静态模式",
						zht = "靜態模式",
						pt  = "Modo Estático",
						pl  = "Tryb Statyczny",
						es  = "Modo Estático",
						vi  = "Chế Độ Tĩnh",
						kr  = "스태틱 모드",
						ua  = "Статичний режим",
					},

					HOVER =
					{
						"Static Mode should work for both scenarios. Requires Server Restart.",
						zh  = "静态模式适用于所有场景。需要重启服务器。",
						zht = "靜態模式適用於所有場景。需要重新啟動伺服器。",
						pt  = "Modo Estático funciona para ambos cenários. Requer Restart do Servidor.",
						pl  = "Tryb Statyczny powinien działać w obu scenariuszach. Wymaga ponownego uruchomienia serwera.",
						es  = "El Modo Estático debería funcionar en ambos escenarios. Requiere reiniciar el servidor.",
						vi  = "Chế độ Tĩnh hoạt động trong mọi trường hợp. Yêu cầu khởi động lại Server.",
						kr  = "스태틱 모드는 신규 및 콘텐츠 추가 월드 모두에서 작동합니다.\n적용하려면 서버를 재시작해야 합니다.",
						ua  = "Статичний режим має працювати для обох сценаріїв.\nПотребує рестарта сервера.",
					},
				},
			},
		},

		FULLMOON =
		{
			NAME =
			{
				"Full Moon Transformations",
				zh  = "满月变身",
				zht = "滿月變身",
				pt  = "Transformações da Lua Cheia",
				pl  = "Transformacje Pełni Księżyca",
				es  = "Transformaciones de la Luna Llena",
				vi  = "Biến Đổi Trăng Tròn",
				kr  = "보름달 변화",
				ua  = "Перетворення в повний місяць",
			},

			HOVER =
			{
				"Should some things transform during Full Moon Nights?\nCurrently it affects: Mushrooms.",
				zh  = "满月之夜，有些东西会发生变化吗？\n目前受影响的是：蘑菇。",
				zht = "滿月之夜，有些東西會改變嗎？\n目前受影響的是：蘑菇。",
				pt  = "Permitir que algumas coisas se transformem na Lua Cheia?\nAtualmente afeta: Cogumelos.",
				pl  = "Czy niektóre rzeczy powinny ulegać przemianie podczas nocy pełni księżyca?\nAktualnie dotyczy to: Grzybów.",
				es  = "¿Deberían transformarse algunas cosas durante las noches de luna llena?\nActualmente afecta a: los hongos.",
				vi  = "Một số vật thể có nên biến đổi vào Đêm Trăng Tròn không?\nHiện tại chỉ ảnh hưởng đến: Nấm.",
				kr  = "보름달 밤 동안 일부 오브젝트의 변화 여부를 결정합니다.\n현재 적용 대상: 버섯",
				ua  = "Чи повинні деякі речі змінюватися у Повню?\nНаразі це впливає на: гриби.",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Some things will not transform during Full Moon Nights.",
					zh  = "有些事物在满月之夜不会发生变化。",
					zht = "有些事物在滿月之夜不會改變。",
					pt  = "Algumas coisas não se transformam durante as noites de lua cheia.",
					pl  = "Niektóre rzeczy nie ulegną zmianie podczas nocy pełni księżyca.",
					es  = "Algunas cosas no se transformarán durante las noches de luna llena.",
					vi  = "Một số vật thể không biến đổi vào Đêm Trăng Tròn.",
					kr  = "보름달 밤이 되어도 일부 오브젝트가 변화하지 않습니다.",
					ua  = "Деякі речі не будуть змінюватися під час ночей у Повню.",
				},

				ENABLED =
				{
					"Some things will transform during Full Moon Nights.",
					zh  = "满月之夜，有些事物会发生变化。",
					zht = "滿月之夜，有些事物會改變。",
					pt  = "Algumas coisas se transformarão durante as noites de lua cheia.",
					pl  = "Podczas nocy pełni księżyca pewne rzeczy ulegają zmianie.",
					es  = "Algunas cosas se transformarán durante las noches de luna llena.",
					vi  = "Một số vật thể có biến đổi vào Đêm Trăng Tròn.",
					kr  = "보름달 밤이 되면 일부 오브젝트가 변화합니다.",
					ua  = "Деякі речі змінюються під час ночей у Повню.",
				},
			},
		},

		AUTORETROFIT =
		{
			NAME =
			{
				"Auto Retrofit",
				zh  = "自动改造",
				zht = "自動改造",
				pt  = "Retrofit Automático",
				pl  = "Automatyczna Modernizacja",
				es  = "Retrofit Automático",
				vi  = "Tự Động Cải Tạo",
				kr  = "자동 컨텐츠 추가",
				ua  = "Автоматичне адаптування",
			},

			HOVER =
			{
				"Should the server check during initialization whether the world needs any retrofits? This option does not auto-disable afterwards.",
				zh  = "服务器是否应在初始化期间每次检查世界是否需要改造？ 此选项之后不会自动禁用。",
				zht = "伺服器是否應在初始化期間每次檢查世界是否需要改造？ 此選項之後不會自動禁用。",
				pt  = "Permitir que o Servidor cheque toda vez se o Mundo precisa de algum Retrofit durante a inicialização? Esta opção não é desativada automaticamente depois.",
				pl  = "Czy serwer powinien sprawdzać za każdym razem, czy świat wymaga modernizacji podczas inicjalizacji? Ta opcja nie zostanie automatycznie wyłączona później.",
				es  = "¿Debe el Servidor comprobar cada vez si el Mundo necesita algún Retrofit durante la inicialización? Esta opción no se desactivará automáticamente después.",
				vi  = "Server có nên tự động kiểm tra xem thế giới có cần cải tạo mỗi khi khởi động không? Tùy chọn này sẽ không tự động tắt sau đó.",
				kr  = "서버가 켜질 때 월드에 콘텐츠 추가가 필요한지 검사하도록 설정할까요?\n이 옵션은 검사가 끝난 후에도 자동으로 비활성화되지 않습니다.",
				ua  = "Чи повинен сервер під час ініціалізації перевіряти, чи потребує цей світ адаптації?\nЦя опція не вимикається автоматично після завершення перевірки.",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Server will not check for Retrofits during initialization.",
					zh  = "服务器在初始化期间不会检查改造。",
					zht = "伺服器在初始化期間不會檢查改造。",
					pt  = "O Servidor não irá checar por Retrofits durante a inicialização.",
					pl  = "Serwer nie będzie sprawdzał modernizacji podczas inicjalizacji.",
					es  = "El Servidor no comprobará los Retrofits durante la inicialización.",
					vi  = "Server không tự kiểm tra Cải Tạo khi khởi động.",
					kr  = "서버가 켜질 때 월드에 콘텐츠 추가가 필요한지 검사하지 않습니다.",
					ua  = "Не перевіряти сервер на адаптацію під час ініціалізації.",
				},

				ENABLED =
				{
					"Server will check for Retrofits during initialization.",
					zh  = "服务器将在初始化期间检查改造。",
					zht = "伺服器將在初始化期間檢查改造。",
					pt  = "O Servidor irá checar por Retrofits durante a inicialização.",
					pl  = "Serwer będzie sprawdzał modernizacje podczas inicjalizacji.",
					es  = "El Servidor comprobará los Retrofits durante la inicialización.",
					vi  = "Server có tự động kiểm tra Cải Tạo mỗi khi khởi động.",
					kr  = "서버가 켜질 때 월드에 콘텐츠 추가가 필요한지 검사합니다.",
					ua  = "Перевірка сервера на адаптацію.",
				},
			},
		},

		MODTRADES =
		{
			NAME =
			{
				"Retrofit Trades",
				zh  = "贸易转型",
				zht = "貿易轉型",
				pt  = "Retro. de Trocas",
				pl  = "Handel Retrofitowany",
				es  = "Intercambios Retrofitados",
				vi  = "Cải Tạo Giao Dịch",
				kr  = "거래 컨텐츠 추가",
				ua  = "Адаптація торгівлі",
			},

			HOVER =
			{
				"Should Pig King be able to trade items in exchange for Mod items?\nThis also applies to Pig Elder in Lights Out worlds.",
				zh  = "猪王是否应该能够用某些物品来交换 Mod 物品？\n这也适用于熄灯世界中的猪长老。",
				zht = "豬王是否應該能夠用某些物品來交換 Mod 物品？\n這也適用於熄燈世界中的豬長老。",
				pt  = "Permitir que o Rei Porco aceite certos itens em troca de itens do Mod?\nIsso também se aplica ao Porco Ancião em mundos Lights Out.",
				pl  = "Czy Król Świń powinien móc wymieniać przedmioty na przedmioty z moda?\nDotyczy to również Starszego Świni w światach Lights Out.",
				es  = "¿Debería el Rey Cerdo poder intercambiar objetos por objetos del mod?\nEsto también se aplica al Anciano Cerdo en mundos Lights Out.",
				vi  = "Vua Heo có thể trao đổi vật phẩm lấy vật phẩm từ Mod không?\nĐiều này cũng áp dụng cho Trưởng Lão Heo trong thế giới Lights Out.",
				kr  = "돼지왕과 거래할 때 모드 전용 아이템을 보상으로 받을 수 있게 할까요?\n이 설정은 라이트 아웃 세계의 장로 돼지에게도 적용됩니다.",
				ua  = "Чи повинен Король Свиней мати змогу обмінювати речі на предмети з модифікації?\nЦе також стосується Короля Свиней у світах без світла",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Certain items can't be traded in exchange for Mod items.",
					zh  = "某些物品无法兑换为Mod物品。",
					zht = "某些物品無法用來兌換模組物品。",
					pt  = "Não será possível fazer trocas por itens do Mod.",
					pl  = "Niektóre przedmioty nie mogą być wymienione na przedmioty z moda.",
					es  = "Ciertos objetos no se pueden intercambiar por objetos del mod.",
					vi  = "Không thể trao đổi vật phẩm lấy vật phẩm từ Mod.",
					kr  = "특정 품목은 모드 아이템 교환 거래 대상에서 제외됩니다.",
					ua  = "Не можна обмінюватись на предмети з моду.",
				},

				ENABLED =
				{
					"Certain items can be traded in exchange for Mod items.",
					zh  = "某些物品可兑换为Mod物品。",
					zht = "某些物品可用來兌換模組物品。",
					pt  = "Será possível fazer trocas por itens do Mod.",
					pl  = "Niektóre przedmioty można wymienić na przedmioty z moda.",
					es  = "Ciertos objetos se pueden intercambiar por objetos del mod.",
					vi  = "Có thể trao đổi vật phẩm lấy vật phẩm từ Mod.",
					kr  = "일부 특정 품목에 한해 모드 아이템 교환 거래가 가능합니다.",
					ua  = "Деякі речі можна обміняти на предмети з моду.",
				},
			},
		},

		CLIENT =
		{
			NAME =
			{
				"Client Options",
				zh  = "客户端选项",
				zht = "客戶端選項",
				pt  = "Opções Cliente",
				pl  = "Opcje klienta",
				es  = "Opciones del cliente",
				vi  = "Tùy Chọn Của Khách Hàng",
				kr  = "클라이언트 옵션",
				ua  = "Налаштування клієнту",
			},

			HOVER =
			{
				"Client options for the entire mod.",
				zh  = "针对整个模组的客户端选项。",
				zht = "針對整個模組的客戶端選項。",
				pt  = "Opções de cliente para o Mod inteiro.",
				pl  = "Opcje klienta dla całego moda.",
				es  = "Opciones de cliente para todo el mod.",
				vi  = "Các tùy chọn phía người dùng cho toàn bộ bản mod.",
				kr  = "전체 모드에 대한 클라이언트 옵션입니다.",
				ua  = "Налаштування клієнту для усього моду.",
			},
		},

		PIGCOINVALUES =
		{
			NAME =
			{
				"Show Koin Values",
				zh  = "显示硬币价值",
				zht = "顯示硬幣價值",
				pt  = "Mostrar Valores das Moedas",
				pl  = "Pokaż Wartości Monet",
				es  = "Mostras Valores de las Monedas",
				vi  = "Hiển Thị Giá Trị Tiền Xu",
				kr  = "동전 가치 표시",
				ua  = "Показати значення монет",
			},

			HOVER =
			{
				"Should the Cookbook and the Brewbook show the Koin values for the selected recipe?",
				zh  = "烹饪书和发酵书是否应显示所选配方的硬币价值？",
				zht = "烹飪書和發酵書是否應顯示所選配方的硬幣價值？",
				pt  = "O Livro de Receitas e o Livro de Fermentação devem mostrar os valores das moedas da receita selecionada?",
				pl  = "Czy Książka Kucharska i Książka Fermentacji powinny wyświetlać wartości monet dla wybranego przepisu?",
				es  = "¿El Libro de Cocina y el Libro de Fermentación deberían mostrar los valores de las monedas de la receta seleccionada?",
				vi  = "Sổ Nấu Ăn và Sổ Lên Men có nên hiển thị giá trị đồng xu của công thức đã chọn không?",
				kr  = "요리책과 발효책에 선택한 레시피의 동전 가치를 표시하시겠습니까?",
				ua  = "Чи мають Книга рецептів та Книга броварства показувати цінність у коїнах для вибраного рецепта?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Default Cookbook and Brewbook.",
					zh  = "默认的烹饪书和发酵书。",
					zht = "預設的烹飪書和發酵書。",
					pt  = "Livro de Receitas e Livro de Fermentação padrão.",
					pl  = "Domyślna Książka Kucharska i Książka Fermentacji.",
					es  = "Libro de Cocina y Libro de Fermentación predeterminados.",
					vi  = "Sổ Nấu Ăn và Sổ Lên Men mặc định.",
					kr  = "기본 요리책과 발효책.",
					ua  = "Книга рецептів та Книга броварства за замовчуванням.",
				},

				ENABLED =
				{
					"Both books will have show the Koin values for the selected recipe.",
					zh  = "两本书都会显示所选配方的硬币价值。",
					zht = "兩本書都會顯示所選配方的硬幣價值。",
					pt  = "Ambos os livros mostrarão os valores das moedas da receita selecionada.",
					pl  = "Obie książki będą wyświetlać wartości monet dla wybranego przepisu.",
					es  = "Ambos libros mostrarán los valores de las monedas de la receta seleccionada.",
					vi  = "Cả hai cuốn sách sẽ hiển thị giá trị đồng xu của công thức đã chọn.",
					kr  = "두 책 모두 선택한 레시피의 동전 가치를 표시합니다.",
					ua  = "Обидві книги будуть показувати цінність рецептів у коїнах.",
				},
			},
		},

		VIEWRECIPE =
		{
			NAME =
			{
				"Show Website Button",
				zh  = "显示网站按钮",
				zht = "顯示網站按鈕",
				pt  = "Mostrar Botão do Website",
				pl  = "Pokaż Przycisk Witryny",
				es  = "Mostrar Botón del sitio web",
				vi  = "Nút Hiển Thị Trang Web",
				kr  = "웹사이트 표시 버튼",
				ua  = "Показувати кнопку Веб-сайту",
			},

			HOVER =
			{
				"Should the Cookbook and the Brewbook have a button that opens the selected recipe on the Mod's Website?",
				zh  = "烹饪书和发酵书是否应添加一个按钮，用于在模组网站上打开选中的配方？",
				zht = "烹飪書和發酵書是否應該新增一個按鈕，用於在模組網站上開啟選擇的配方？",
				pt  = "O Livro de Receitas e o Livro de Fermentação devem ter um botão para abrir a receita selecionada no Website do Mod?",
				pl  = "Czy Książka Kucharska i Książka Fermentacji powinny mieć przycisk otwierający wybrany przepis na stronie internetowej moda?",
				es  = "¿El Libro de Cocina y el Libro de Fermentación deberían tener un botón para abrir la receta seleccionada en el sitio web del mod?",
				vi  = "Sổ Nấu Ăn và Sổ Lên Men có nên có nút mở công thức đã chọn trên trang web của mod không?",
				kr  = "요리책과 발효책에 선택한 레시피를 모드 웹사이트에서 열 수 있는 버튼을 추가하시겠습니까?",
				ua  = "Чи мають Книга рецептів та Книга броварства показувати кнопку Веб-сторінки?",
			},

			HOVER_OPTIONS =
			{
				DISABLED =
				{
					"Default Cookbook and Brewbook.",
					zh  = "默认的烹饪书和发酵书。",
					zht = "預設的烹飪書和發酵書。",
					pt  = "Livro de Receitas e Livro de Fermentação padrão.",
					pl  = "Domyślna Książka Kucharska i Książka Fermentacji.",
					es  = "Libro de Cocina y Libro de Fermentación predeterminados.",
					vi  = "Sổ Nấu Ăn và Sổ Lên Men mặc định.",
					kr  = "기본 요리책과 발효책.",
					ua  = "Книга рецептів та Книга броварства за замовчуванням.",
				},

				ENABLED =
				{
					"Both books will have the button to open the selected recipe.",
					zh  = "两本书都会有一个按钮，用于打开选中的配方。",
					zht = "兩本書都會有一個按鈕，用於開啟選擇的配方。",
					pt  = "Ambos os livros terão o botão para abrir a receita selecionada.",
					pl  = "Obie książki będą miały przycisk otwierający wybrany przepis.",
					es  = "Ambos libros tendrán el botón para abrir la receta seleccionada.",
					vi  = "Cả hai cuốn sách sẽ có nút để mở công thức đã chọn.",
					kr  = "두 책 모두 선택한 레시피를 열 수 있는 버튼이 추가됩니다.",
					ua  = "Обидві книги будуть мати кнопку рецептів яка веде на Веб-сторінку.",
				},
			},
		},
	},
}

name                         = ChooseTranslationTable(STRINGS.NAME_BETA)
version                      = "2.2-B"

description                  = ChooseTranslationTable(STRINGS.DESCRIPTION)

author                       = "Kyno 󰀃"
api_version                  = 10
priority                     = -15 -- Above 0 = Override other mods. | Below 0 = Overriden by other mods.

dst_compatible               = true
all_clients_require_mod      = true
client_only_mod              = false

server_filter_tags           = {"Heap of Foods", "HoF", "Cooking", "Entertainment", "Kyno"}

icon                         = "ModiconHOFB.tex"
icon_atlas                   = "ModiconHOFB.xml"

local NONE_LABEL             = ""
local NONE_OPTIONS           =
{
	{
		description          = "",
		data                 = false
	}
}

local TOGGLE_OPTIONS         =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		data                 = true
	},
}

local GENERAL_LABEL          = ChooseTranslationTable(STRINGS.SETTINGS.GENERAL.NAME)
local GENERAL_HOVER          = ChooseTranslationTable(STRINGS.SETTINGS.GENERAL.HOVER)

local EXTRAS_LABEL           = ChooseTranslationTable(STRINGS.SETTINGS.EXTRAS.NAME)
local EXTRAS_HOVER           = ChooseTranslationTable(STRINGS.SETTINGS.EXTRAS.HOVER)

local EXPERIMENTAL_LABEL     = ChooseTranslationTable(STRINGS.SETTINGS.EXPERIMENTAL.NAME)
local EXPERIMENTAL_HOVER     = ChooseTranslationTable(STRINGS.SETTINGS.EXPERIMENTAL.HOVER)

local RETROCOMPAT_LABEL      = ChooseTranslationTable(STRINGS.SETTINGS.RETROCOMPAT.NAME)
local RETROCOMPAT_HOVER      = ChooseTranslationTable(STRINGS.SETTINGS.RETROCOMPAT.HOVER)

local LANGUAGE_LABEL         = ChooseTranslationTable(STRINGS.SETTINGS.LANGUAGE.NAME)
local LANGUAGE_HOVER         = ChooseTranslationTable(STRINGS.SETTINGS.LANGUAGE.HOVER)
local LANGUAGE_OPTIONS       =
{
	{
		description          = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.en,
		hover                = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.DESCRIPTION.en,
		data                 = false
	},
	{
		description          = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.zh,
		hover                = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.DESCRIPTION.zh,
		data                 = "zh"
	},
	{
		description          = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.pt,
		hover                = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.DESCRIPTION.pt,
		data                 = "pt"
	},
	{
		description          = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.pl,
		hover                = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.DESCRIPTION.pl,
		data                 = "pl"
	},
	{
		description          = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.vi,
		hover                = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.DESCRIPTION.vi,
		data                 = "vi"
	},
	{
		description          = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.kr,
		hover                = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.DESCRIPTION.kr,
		data                 = "kr"
	},
	{
		description          = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.ua,
		hover                = STRINGS.SETTINGS.LANGUAGE.HOVER_OPTIONS.DESCRIPTION.ua,
		data                 = "ua"
	}
}

local SEASONALFOOD_LABEL     = ChooseTranslationTable(STRINGS.SETTINGS.SEASONALFOOD.NAME)
local SEASONALFOOD_HOVER     = ChooseTranslationTable(STRINGS.SETTINGS.SEASONALFOOD.HOVER)
local SEASONALFOOD_OPTIONS   =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.SEASONALFOOD.HOVER_OPTIONS.ENABLED.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SEASONALFOOD.HOVER_OPTIONS.ENABLED.HOVER),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.SEASONALFOOD.HOVER_OPTIONS.DISABLED.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SEASONALFOOD.HOVER_OPTIONS.DISABLED.HOVER),
		data                 = true
	}
}

local HUMANMEAT_LABEL        = ChooseTranslationTable(STRINGS.SETTINGS.HUMANMEAT.NAME)
local HUMANMEAT_HOVER        = ChooseTranslationTable(STRINGS.SETTINGS.HUMANMEAT.HOVER)
local HUMANMEAT_OPTIONS      =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.HUMANMEAT.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.HUMANMEAT.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local COFFEEDROP_LABEL       = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDROP.NAME)
local COFFEEDROP_HOVER       = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDROP.HOVER)
local COFFEEDROP_OPTIONS     =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDROP.HOVER_OPTIONS.AMOUNT0),
		data                 = 0
	},
	{
		description          = "4",
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDROP.HOVER_OPTIONS.AMOUNT4),
		data                 = 4
	},
	{
		description          = "8",
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDROP.HOVER_OPTIONS.AMOUNT8),
		data                 = 8
	},
	{
		description          = "12",
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDROP.HOVER_OPTIONS.AMOUNT12),
		data                 = 12
	},
	{
		description          = "16",
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDROP.HOVER_OPTIONS.AMOUNT16),
		data                 = 16
	}
}

local ALCOHOL_LABEL          = ChooseTranslationTable(STRINGS.SETTINGS.ALCOHOLICDRINKS.NAME)
local ALCOHOL_HOVER          = ChooseTranslationTable(STRINGS.SETTINGS.ALCOHOLICDRINKS.HOVER)
local ALCOHOL_OPTIONS        =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.ALCOHOLICDRINKS.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.ALCOHOLICDRINKS.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local GIANTSPAWN_LABEL       = ChooseTranslationTable(STRINGS.SETTINGS.GIANTSPAWNING.NAME)
local GIANTSPAWN_HOVER       = ChooseTranslationTable(STRINGS.SETTINGS.GIANTSPAWNING.HOVER)
local GIANTSPAWN_OPTIONS     =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.GIANTSPAWNING.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.GIANTSPAWNING.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local ICEBOX_LABEL           = ChooseTranslationTable(STRINGS.SETTINGS.ICEBOXSTACKSIZE.NAME)
local ICEBOX_HOVER           = ChooseTranslationTable(STRINGS.SETTINGS.ICEBOXSTACKSIZE.HOVER)
local ICEBOX_OPTIONS         =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.ICEBOXSTACKSIZE.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.ICEBOXSTACKSIZE.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local SPICEPACK_LABEL        = ChooseTranslationTable(STRINGS.SETTINGS.SPICEPACK.NAME)
local SPICEPACK_HOVER        = ChooseTranslationTable(STRINGS.SETTINGS.SPICEPACK.HOVER)
local SPICEPACK_OPTIONS      =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SPICEPACK.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SPICEPACK.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local COFFEESPEED_LABEL      = ChooseTranslationTable(STRINGS.SETTINGS.COFFEESPEED.NAME)
local COFFEESPEED_HOVER      = ChooseTranslationTable(STRINGS.SETTINGS.COFFEESPEED.HOVER)
local COFFEESPEED_OPTIONS    =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEESPEED.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEESPEED.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local COFFEETIMER_LABEL      = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.NAME)
local COFFEETIMER_HOVER      = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER)
local COFFEETIMER_OPTIONS    =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.SUPERSHORT.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.SUPERSHORT.HOVER),
		data                 = 120
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.SHORT.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.SHORT.HOVER),
		data                 = 240
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.NORMAL.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.NORMAL.HOVER),
		data                 = 480
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.AVERAGE.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.AVERAGE.HOVER),
		data                 = 640
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.LONG.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.LONG.HOVER),
		data                 = 960
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.SUPERLONG.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.COFFEEDURATION.HOVER_OPTIONS.SUPERLONG.HOVER),
		data                 = 1920
	}
}

local LEGACYSPEED_LABEL      = ChooseTranslationTable(STRINGS.SETTINGS.LEGACYSPEED.NAME)
local LEGACYSPEED_HOVER      = ChooseTranslationTable(STRINGS.SETTINGS.LEGACYSPEED.HOVER)
local LEGACYSPEED_OPTIONS    =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.LEGACYSPEED.HOVER_OPTIONS.DEFAULT.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.LEGACYSPEED.HOVER_OPTIONS.DEFAULT.HOVER),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.LEGACYSPEED.HOVER_OPTIONS.LEGACY.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.LEGACYSPEED.HOVER_OPTIONS.LEGACY.HOVER),
		data                 = true
	}
}

local SCRAPBOOK_LABEL        = ChooseTranslationTable(STRINGS.SETTINGS.SCRAPBOOK.NAME)
local SCRAPBOOK_HOVER        = ChooseTranslationTable(STRINGS.SETTINGS.SCRAPBOOK.HOVER)
local SCRAPBOOK_OPTIONS      =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SCRAPBOOK.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SCRAPBOOK.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local WARLYRECIPES_LABEL     = ChooseTranslationTable(STRINGS.SETTINGS.WARLYRECIPES.NAME)
local WARLYRECIPES_HOVER     = ChooseTranslationTable(STRINGS.SETTINGS.WARLYRECIPES.HOVER)
local WARLYRECIPES_OPTIONS   =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.WARLYRECIPES.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.WARLYRECIPES.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local WARLYSPICES_LABEL      = ChooseTranslationTable(STRINGS.SETTINGS.WARLYSPICES.NAME)
local WARLYSPICES_HOVER      = ChooseTranslationTable(STRINGS.SETTINGS.WARLYSPICES.HOVER)
local WARLYSPICES_OPTIONS    =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.WARLYSPICES.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.WARLYSPICES.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local WARLYGRINDER_LABEL     = ChooseTranslationTable(STRINGS.SETTINGS.WARLYGRINDER.NAME)
local WARLYGRINDER_HOVER     = ChooseTranslationTable(STRINGS.SETTINGS.WARLYGRINDER.HOVER)
local WARLYGRINDER_OPTIONS   =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.WARLYGRINDER.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.WARLYGRINDER.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local KEEPFOOD_LABEL         = ChooseTranslationTable(STRINGS.SETTINGS.KEEPFOOD.NAME)
local KEEPFOOD_HOVER         = ChooseTranslationTable(STRINGS.SETTINGS.KEEPFOOD.HOVER)
local KEEPFOOD_OPTIONS       =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.KEEPFOOD.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.KEEPFOOD.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local FERTILIZER_LABEL       = ChooseTranslationTable(STRINGS.SETTINGS.FERTILIZERTWEAK.NAME)
local FERTILIZER_HOVER       = ChooseTranslationTable(STRINGS.SETTINGS.FERTILIZERTWEAK.HOVER)
local FERTILIZER_OPTIONS     =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.FERTILIZERTWEAK.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.FERTILIZERTWEAK.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local SCRAPBOOK2_LABEL       = ChooseTranslationTable(STRINGS.SETTINGS.SCRAPBOOK2.NAME)
local SCRAPBOOK2_HOVER       = ChooseTranslationTable(STRINGS.SETTINGS.SCRAPBOOK2.HOVER)
local SCRAPBOOK2_OPTIONS     =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SCRAPBOOK2.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SCRAPBOOK2.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local SERENITY_CC_LABEL      = ChooseTranslationTable(STRINGS.SETTINGS.SERENITY_CC.NAME)
local SERENITY_CC_HOVER      = ChooseTranslationTable(STRINGS.SETTINGS.SERENITY_CC.HOVER)
local SERENITY_CC_OPTIONS    =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SERENITY_CC.HOVER_OPTIONS.DISABLED),
		data                 = 0
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.SERENITY_CC.HOVER_OPTIONS.MARKER.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SERENITY_CC.HOVER_OPTIONS.MARKER.HOVER),
		data                 = 1
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.SERENITY_CC.HOVER_OPTIONS.STATIC.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.SERENITY_CC.HOVER_OPTIONS.STATIC.HOVER),
		data                 = 2
	}
}

local MEADOW_CC_LABEL        = ChooseTranslationTable(STRINGS.SETTINGS.MEADOW_CC.NAME)
local MEADOW_CC_HOVER        = ChooseTranslationTable(STRINGS.SETTINGS.MEADOW_CC.HOVER)
local MEADOW_CC_OPTIONS      =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.MEADOW_CC.HOVER_OPTIONS.DISABLED),
		data                 = 0
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.MEADOW_CC.HOVER_OPTIONS.MARKER.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.MEADOW_CC.HOVER_OPTIONS.MARKER.HOVER),
		data                 = 1
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.MEADOW_CC.HOVER_OPTIONS.STATIC.NAME),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.MEADOW_CC.HOVER_OPTIONS.STATIC.HOVER),
		data                 = 2
	}
}

local FULLMOON_LABEL         = ChooseTranslationTable(STRINGS.SETTINGS.FULLMOON.NAME)
local FULLMOON_HOVER         = ChooseTranslationTable(STRINGS.SETTINGS.FULLMOON.HOVER)
local FULLMOON_OPTIONS       =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.FULLMOON.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.FULLMOON.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local AUTORETROFIT_LABEL     = ChooseTranslationTable(STRINGS.SETTINGS.AUTORETROFIT.NAME)
local AUTORETROFIT_HOVER     = ChooseTranslationTable(STRINGS.SETTINGS.AUTORETROFIT.HOVER)
local AUTORETROFIT_OPTIONS   =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.AUTORETROFIT.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.AUTORETROFIT.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local MODTRADES_LABEL        = ChooseTranslationTable(STRINGS.SETTINGS.MODTRADES.NAME)
local MODTRADES_HOVER        = ChooseTranslationTable(STRINGS.SETTINGS.MODTRADES.HOVER)
local MODTRADES_OPTIONS      =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.MODTRADES.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.MODTRADES.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local CLIENT_LABEL           = ChooseTranslationTable(STRINGS.SETTINGS.CLIENT.NAME)
local CLIENT_HOVER           = ChooseTranslationTable(STRINGS.SETTINGS.CLIENT.HOVER)

local PIGCOINVALUES_LABEL    = ChooseTranslationTable(STRINGS.SETTINGS.PIGCOINVALUES.NAME)
local PIGCOINVALUES_HOVER    = ChooseTranslationTable(STRINGS.SETTINGS.PIGCOINVALUES.HOVER)
local PIGCOINVALUES_OPTIONS  =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.PIGCOINVALUES.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.PIGCOINVALUES.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

local VIEWRECIPE_LABEL       = ChooseTranslationTable(STRINGS.SETTINGS.VIEWRECIPE.NAME)
local VIEWRECIPE_HOVER       = ChooseTranslationTable(STRINGS.SETTINGS.VIEWRECIPE.HOVER)
local VIEWRECIPE_OPTIONS     =
{
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.DISABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.VIEWRECIPE.HOVER_OPTIONS.DISABLED),
		data                 = false
	},
	{
		description          = ChooseTranslationTable(STRINGS.SETTINGS.ENABLED),
		hover                = ChooseTranslationTable(STRINGS.SETTINGS.VIEWRECIPE.HOVER_OPTIONS.ENABLED),
		data                 = true
	}
}

configuration_options        =
{
	{ name                   = "LANGUAGE",         label = LANGUAGE_LABEL,      hover = LANGUAGE_HOVER,      options = LANGUAGE_OPTIONS,      default = false, client = false },
	-- General Options.
	{ name                   = "GENERAL",          label = GENERAL_LABEL,       hover = GENERAL_HOVER,       options = NONE_OPTIONS,          default = false, client = false },
	{ name                   = "SEASONALFOOD",     label = SEASONALFOOD_LABEL,  hover = SEASONALFOOD_HOVER,  options = SEASONALFOOD_OPTIONS,  default = false, client = false },
	{ name                   = "HUMANMEAT",        label = HUMANMEAT_LABEL,     hover = HUMANMEAT_HOVER,     options = HUMANMEAT_OPTIONS,     default = true,  client = false },
	{ name                   = "GIANTSPAWNING",    label = GIANTSPAWN_LABEL,    hover = GIANTSPAWN_HOVER,    options = GIANTSPAWN_OPTIONS,    default = true,  client = false },
	{ name                   = "ALCOHOLICDRINKS",  label = ALCOHOL_LABEL,       hover = ALCOHOL_HOVER,       options = ALCOHOL_OPTIONS,       default = true,  client = false },
	{ name                   = "ICEBOXSTACKSIZE",  label = ICEBOX_LABEL,        hover = ICEBOX_HOVER,        options = ICEBOX_OPTIONS,        default = false, client = false },
	{ name                   = "SPICEPACK",        label = SPICEPACK_LABEL,     hover = SPICEPACK_HOVER,     options = SPICEPACK_OPTIONS,     default = false, client = false },
	{ name                   = "COFFEESPEED",      label = COFFEESPEED_LABEL,   hover = COFFEESPEED_HOVER,   options = COFFEESPEED_OPTIONS,   default = true,  client = false },
	{ name                   = "COFFEEDURATION",   label = COFFEETIMER_LABEL,   hover = COFFEETIMER_HOVER,   options = COFFEETIMER_OPTIONS,   default = 480,   client = false },
	{ name                   = "LEGACYSPEED",      label = LEGACYSPEED_LABEL,   hover = LEGACYSPEED_HOVER,   options = LEGACYSPEED_OPTIONS,   default = false, cleint = false },
	{ name                   = "COFFEEDROPRATE",   label = COFFEEDROP_LABEL,    hover = COFFEEDROP_HOVER,    options = COFFEEDROP_OPTIONS,    default = 4,     client = false },
	-- Miscellaneous Options.
	{ name                   = "EXTRAS",           label = EXTRAS_LABEL,        hover = EXTRAS_HOVER,        options = NONE_OPTIONS,          default = false, client = false },
	{ name                   = "SCRAPBOOK",        label = SCRAPBOOK_LABEL,     hover = SCRAPBOOK_HOVER,     options = SCRAPBOOK_OPTIONS,     default = true,  client = false },
	{ name                   = "WARLYRECIPES",     label = WARLYRECIPES_LABEL,  hover = WARLYRECIPES_HOVER,  options = WARLYRECIPES_OPTIONS,  default = true,  client = false },
	{ name                   = "WARLYSPICES",      label = WARLYSPICES_LABEL,   hover = WARLYSPICES_HOVER,   options = WARLYSPICES_OPTIONS,   default = false, client = false },
	{ name                   = "WARLYMEALGRINDER", label = WARLYGRINDER_LABEL,  hover = WARLYGRINDER_HOVER,  options = WARLYGRINDER_OPTIONS,  default = false, client = false },
	{ name                   = "KEEPFOOD",         label = KEEPFOOD_LABEL,      hover = KEEPFOOD_HOVER,      options = KEEPFOOD_OPTIONS,      default = false, client = false },
	{ name                   = "FERTILIZERTWEAK",  label = FERTILIZER_LABEL,    hover = FERTILIZER_HOVER,    options = FERTILIZER_OPTIONS,    default = false, client = false },
	-- Experimental Options.
	{ name                   = "EXPERIMENTAL",     label = EXPERIMENTAL_LABEL,  hover = EXPERIMENTAL_HOVER,  options = NONE_OPTIONS,          default = false, client = false },
	{ name                   = "SCRAPBOOK2",       label = SCRAPBOOK2_LABEL,    hover = SCRAPBOOK2_HOVER,    options = SCRAPBOOK2_OPTIONS,    default = false, client = false },
	{ name                   = "SERENITY_CC",      label = SERENITY_CC_LABEL,   hover = SERENITY_CC_HOVER,   options = SERENITY_CC_OPTIONS,   default = 0,     client = false },
	{ name                   = "MEADOW_CC",        label = MEADOW_CC_LABEL,     hover = MEADOW_CC_HOVER,     options = MEADOW_CC_OPTIONS,     default = 0,     client = false },
	{ name                   = "FULLMOONTRANS",    label = FULLMOON_LABEL,      hover = FULLMOON_HOVER,      options = FULLMOON_OPTIONS,      default = false, client = false },

	-- Retrofitting Options.
	{ name                   = "RETROCOMPAT",      label = RETROCOMPAT_LABEL,   hover = RETROCOMPAT_HOVER,   options = NONE_OPTIONS,          default = false, client = false },
	{ name                   = "AUTORETROFIT",     label = AUTORETROFIT_LABEL,  hover = AUTORETROFIT_HOVER,  options = AUTORETROFIT_OPTIONS,  default = false, client = false },
	{ name                   = "MODTRADES",        label = MODTRADES_LABEL,     hover = MODTRADES_HOVER,     options = MODTRADES_OPTIONS,     default = true,  client = false },

	-- Client Options.
	{ name                   = "CLIENT",           label = CLIENT_LABEL,        hover = CLIENT_HOVER,        options = NONE_OPTIONS,          default = false, client = true  },
	{ name                   = "PIGCOINVALUES",    label = PIGCOINVALUES_LABEL, hover = PIGCOINVALUES_HOVER, options = PIGCOINVALUES_OPTIONS, default = true,  client = true  },
	{ name                   = "VIEWRECIPE",       label = VIEWRECIPE_LABEL,    hover = VIEWRECIPE_HOVER,    options = VIEWRECIPE_OPTIONS,    default = false, client = true  },
}