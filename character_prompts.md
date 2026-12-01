# Hot Singles — промты персонажей (аниме-стиль, мультяшная подача)

60 девушек «из тиндера». Все взрослые (21–45 лет), возраст прописан прямо в каждом промте.
Все задуманы привлекательными: это заложено в общий стиль и в отдельную фразу о внешности у каждой. Каждая отличается силуэтом причёски, фигурой, цветом кожи и своим цветовым акцентом — в ленте их не перепутать.

## Как пользоваться

- **Промт копируется целиком.** В нём уже есть стиль, сама девушка, кадр и в конце два запрета «Do not…» — самое важное, что нельзя делать.
- **Спрайт для игры** — промт как есть: фронтально, по центру, от середины бедра, на ровном светло-сером фоне. Легко вырезать и поставить на место врага. Формат 2:3 (например 832×1216).
- **Фото для анкеты** — замени `plain flat light grey background with nothing else` на строку «Фон для анкеты» у персонажа.
- **Midjourney** — в конце `--niji --ar 2:3 --stylize 50`.
- **Tags** — тот же персонаж тегами, для аниме-моделей на тегах (Illustrious, NovelAI и т.п.).
- **Единый стиль** — начало каждого промта и запреты одинаковые, не меняй их: тогда все 60 выглядят как из одной игры. Первый удачный кадр используй как style reference для остальных.

## Чтобы картинка не выдавала нейросеть

- **Фигуры у всех разные.** Рост и телосложение прописаны у каждой отдельно. Если модель рисует всех одинаковыми, вынеси фразу про фигуру ближе к началу промта.
- **Мультяшная подача, а не реализм.** Жёсткие тени одним тоном с чёткой границей, плоские цвета без градиентов, ровный контур одной толщины. Мягкие «аэрографные» тени — главный признак генерации.
- **Волосы — несколько крупных прядей с замкнутым контуром,** один цвет без переходов. Летающие тонкие волоски выдают нейросеть сразу.
- **Предметы в руках — простые и крупные.** Каждый работает на образ (бутылка, книги, бокал, гаечный ключ, торт), но описан простой формой без мелочей, а в запретах сказано не деформировать его. Если предмет вышел кашей — перегенерируй или поправь его вручную: это самое частое место ошибок.
- **Не дописывай «усилители»** вроде `masterpiece, 8k, ultra detailed, intricate, cinematic lighting` — они возвращают глянцевый нейро-вид.
- **Настройки.** Midjourney — низкий `--stylize` (50–100). SD — CFG 4–6; при апскейле (hires fix) denoise не выше 0,35, иначе модель дорисует лишнее.
- **Уменьшай.** Генерируй крупно, а в игру ставь уменьшенную копию: мелкий шум пропадёт.
- **Проверяй перед тем, как брать кадр:** пальцы, предмет в руке, контур волос, одинаковые ли серьги, пуговицы, зрачки.
- **Короткая доработка решает больше всего:** стереть оставшиеся летающие пряди, залить тени одним цветом и обвести силуэт линией в 2–3 px. 10–15 минут на персонажа — и картинка читается как рисунок.

### Запреты (уже стоят в конце каждого промта)

```
Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```

## Обзор состава

| # | Кто | Архетип | Причёска | Кожа и фигура | Цвета | В игре |
|---|---|---|---|---|---|---|
| 01 | Ника, 25 | спортсменка | тёмный высокий хвост | загар, спортивная, широкие плечи | бирюза, чёрный | новая · «болтушка» (темп) |
| 02 | Ольга, 34 | мамочка | каштановый пучок набок | светлая, пышная, мягкие формы | крем, беж | новая · восстанавливает уверенность |
| 03 | Вера, 24 | заучка | медный пучок с карандашом, круглые очки | бледная, миниатюрная, узкие плечи | горчичный, коричневый | вместо «Скелетки-лучницы» · в точку |
| 04 | Лиля, 23 | готка | чёрные прямые, ровная чёлка | очень бледная, очень высокая и тонкая | чёрный, фиолетовый | новая · «язва» |
| 05 | Виктория, 31 | ледяная бизнесвумен | платиновое каре | светлая, высокая, модельная, угловатая | белый, чёрный, красная помада | вместо «Каменной леди» |
| 06 | Амара, 29 | врач | короткие кудри | тёмная, стройная, длинные ноги | винный, белый | вместо «Чумной докторши» |
| 07 | Юки, 22 | геймерша | синий вульф-кат | светлая, невысокая, полные бёдра | чёрный, белый, синий | новая · «проницательная» |
| 08 | Рита, 27 | плохая девчонка | рыжий андеркат | светлая, жилистая, угловатая | красный, чёрная кожа | новая · «дерзкая» |
| 09 | Прия, 26 | йогиня-бохо | чёрные волны до пояса | смуглая, длинные руки и ноги, как у танцовщицы | терракота, крем, золото | новая · «дзен» (отшучивается) |
| 10 | Кристина, 26 | светская львица | пышный карамельный блонд | золотистый загар, ярко выраженные «песочные часы» | шампань, мех | вместо «Ростовщицы» |
| 11 | Камила, 25 | пацанка-механик | пышные кудри + бандана | смуглая, невысокая, крепкая, сильные бёдра | оливковый, оранжевый | новая · «неприступная» |
| 12 | Карина, 30 | полицейская | гладкий низкий пучок | светлая, высокая, широкие плечи, мускулистая | тёмно-синий, серебро | вместо «Рыцарши в отставке» |
| 13 | Настя, 23 | девушка-соседка | пушистое светлое каре с заколкой | румяная, обычный рост, мягкие формы | зелёный фартук, полоска | вместо «Кладбищенской смотрительницы» |
| 14 | Хана, 24 | тихоня-флористка | чёрная коса набок с лентой | светлая, хрупкая, покатые плечи | шалфей, нежно-розовый | вместо «Плакальщицы» |
| 15 | Лера, 22 | яндере | длинные розовые, ровная чёлка | бледная, невысокая, очень худая | розовый, чёрный, белый | вместо «Упырицы» |
| 16 | Изабелла, 36 | чёрная вдова | чёрные винтажные волны на плечо | оливковая, пышные зрелые формы | чёрный бархат, жемчуг | босс «Чёрная вдова» |
| 17 | Злата, 27 | королева красоты | золотая высокая причёска, тиара | светлая, очень высокая, статная | серебро, белый, красная помада | босс «Мёртвая королева» |
| 18 | Бьянка, 28 | диджей | серебристые брейды в высоком хвосте | тёмная, спортивная, широкие бёдра | сиреневый, чёрный, маджента | босс «Звонарка» |
| 19 | Лейла, 28 | стюардесса | тёмный низкий пучок | светло-оливковая, изящная, ровная осанка | небесно-голубой, тёмно-синий | новая · «ускользает» |
| 20 | Даша, 27 | кондитерша-пышечка | лавандовый пикси | румяная, невысокая, пышная | персик, лаванда | новая · «подпитка» (закармливает) |
| 21 | Ева, 26 | поэтесса | пепельно-русые волны, шторка-чёлка | бледная, высокая, длинная шея | бутылочно-зелёный, крем, чёрный | новая · «осадочек» |
| 22 | Мелисса, 28 | художница | пышное круглое афро с кистью | тёмная, «груша», полные бёдра | белый, чёрный, пятна краски | новая · «в точку» |
| 23 | Хельга, 33 | скульпторша | рыже-русая коса короной | светлая, очень высокая, ширококостная | серый камень, оливковый | новая · «непрошибаемая» |
| 24 | Сая, 27 | фотограф | чёрное каре с короткой чёлкой | светлая тёплая, стройная, мальчишеская | беж, чёрный, деним | новая · «подпитка» |
| 25 | Аглая, 38 | писательница детективов | чёрные по плечи с белой прядью | светлая, средний рост, мягкие плечи | бордо, чёрный, белая прядь | новая · «сюжетный поворот» |
| 26 | Марго, 29 | актриса театра | бордовое волнистое каре | светлая, тонкая длинная талия | белое платье, бордо | новая · «драма» |
| 27 | Мин, 24 | виолончелистка | длинные чёрные, полураспущенные с бантом | фарфоровая, изящная, длинные руки | чёрный, белый, золото | новая · «выдержка» |
| 28 | Роксана, 35 | оперная певица | чёрная причёска из кос, красный цветок | оливковая, высокая, пышная | изумрудный, золото, красный | новая · «верхнее до» |
| 29 | Джесс, 26 | рок-барабанщица | салатовый маллет | светлая, веснушки, сильные руки | чёрный, салатовый, красный | новая · «темп» |
| 30 | Анук, 31 | модельерша | платиновый «ёжик» | тёмная с витилиго, очень высокая, модельная | белый, чёрный, жёлтый | новая · «разбор образа» |
| 31 | Тоня, 29 | керамистка | медовые две косы | светлая румяная, невысокая, мягкая «груша» | крем, коричневый, глина | новая · «реген» |
| 32 | Зоя, 30 | стендап-комикесса | короткое медное афро | тёмная, высокая, долговязая | красный, белый, медь | новая · «панчлайн» |
| 33 | Селена, 32 | фокусница | длинные серебристые, чёлка на один глаз | светло-оливковая, высокая, длинноногая | чёрный, фиолетовый, серебро | новая · «ловкость рук» |
| 34 | Полина, 23 | балерина | пепельный балетный пучок | очень светлая, тонкая, длинная шея | бледно-розовый, белый | новая · «фуэте» |
| 35 | Кира, 27 | воздушная гимнастка | чёрные пучки-«булочки» | смуглая, невысокая, мускулистая | рубиновый, золото | новая · «темп» |
| 36 | Наталья Сергеевна, 35 | учительница | каштановая «ракушка» | светлая, «песочные часы» | крем, серый, красная ручка | новая · «работа над ошибками» |
| 37 | Ада, 25 | программистка | чёрный пикси с длинной чёлкой | светлая, высокая, долговязая | тёмно-зелёный, серый, белый | новая · «у меня работает» |
| 38 | Даниэла, 28 | ветеринар | тёмные волны с «крабиком» | оливковый загар, подтянутая | сиреневый, белый, золотистый щенок | новая · «реген» |
| 39 | Алёна, 31 | пожарная | короткая пепельная стрижка | светлая, высокая, мощные плечи | чёрный, песочно-жёлтый, красный | новая · «огнеупорная» |
| 40 | Мия, 33 | пилот | короткий гладкий пикси | очень тёмная, высокая, длинноногая | белый, чёрный, золото | новая · «автопилот» |
| 41 | Бэлла, 27 | барменша | тёмный низкий хвост на плечо | смуглая, невысокая, фигуристая | чёрный, белый, серебро | новая · «осадочек» |
| 42 | Шарлотта, 34 | сомелье | пышные тёмные кудри по плечи | оливковая, высокая, изящная | чёрный, серебро, винный | новая · «счёт за вино» |
| 43 | Элеонора, 36 | адвокатша | гладкие рыжевато-каштановые по плечи | светлая, высокая, угловатая | сливовый, белый | новая · «Возражение!» |
| 44 | Майя, 32 | психолог | тёмный низкий пучок | смуглая, средний рост, мягкая | лавандовый, кэмел | новая · «насквозь» |
| 45 | Ирэн, 34 | археолог | чёрные волны по плечи под шляпой | смуглая, высокая, спортивная | хаки, оливковый, кожа | новая · «проклятие гробницы» |
| 46 | Малия, 24 | серфингистка | длинные тёмные волны, мокрые, назад | тёмно-золотой загар, плечи пловчихи | бирюза, белый, оранжевый | новая · «на волне» |
| 47 | Яра, 28 | боксёрша | косички-кукурузки в длинную косу | смуглая, компактная, мускулистая | красный, чёрный | новая · «нокаут» |
| 48 | Тэсс, 22 | скейтерша | два кудрявых пуфа | светло-смуглая, невысокая, худая | лимонный, голубой | новая · «темп» |
| 49 | Рин, 25 | косплеерша | длинный мятный парик, эльфийские уши | светло-смуглая, стройная с изгибами | мятный, белый, золото | новая · «в образе» |
| 50 | Зарина, 30 | тарологиня | длинные чёрные, прямой пробор, золотая цепочка | светло-оливковая, «песочные часы» | тёмно-фиолетовый, золото | новая · «карты сказали» |
| 51 | Люся, 29 | кошатница | рыжее каре до плеч с ровной чёлкой | очень светлая, невысокая, пухленькая | пастельно-розовый, серый, рыжий кот | новая · «царапается» |
| 52 | Стелла, 27 | крипто-трейдерша | сплит-дай: чёрный и неон-зелёный | смуглая оливковая, высокая, стройная | чёрный, неон-зелёный, золото | новая · «ликвидность» |
| 53 | Варя, 24 | эко-активистка | соломенное каре с ровной чёлкой | светлая румяная, высокая, долговязая | моховой, холст, солома | новая · «осадочек» |
| 54 | Глаша, 26 | фермерша | пшеничный хвост под красной косынкой | загорелая, крепкая, широкие бёдра | деним, красный, белая курица | новая · «реген» |
| 55 | Жанна, 45 | разведённая миллионерша | пышные серебристые волны до плеч | смуглая, зрелые формы | кобальт, золото, серебро | новая · «видала и получше» |
| 56 | Алиса, 23 | цундере | медовый боковой хвост с красной лентой | светлая с румянцем, стройная | красный, белый, чёрный | новая · «язва» |
| 57 | Снежана, 26 | кудере | голубовато-серая «химэ»-стрижка | очень светлая, высокая, стройная | белый, ледяной голубой | новая · «ледяное молчание» |
| 58 | Женя, 21 | генки | короткая рыжая с заколками | светлая, невысокая, спортивная | оранжевый, белый, бирюза | новая · «болтушка» |
| 59 | Мэри, 22 | гяру | длинные выбеленные, резинка на руке | глубокий загар, длинноногая | фуксия, белый, блонд | новая · «подпитка» |
| 60 | Аделаида, 24 | оджо-сама | золотые локоны-спирали с чёрным бантом | фарфоровая, изящная, узкая талия | королевский фиолетовый, белый, золото | новая · «голубая кровь» |

11 девушек ложатся на нынешних врагов и боссов, остальные 49 — запас: новые типы врагов, элитки или случайный выбор девушки под тип врага.

---

## Персонажи

### 01 · Ника, 25 — Спортсменка
Фитнес-тренер, азартная, всё превращает в соревнование.
**В игре:** новая — «болтушка»: говорит на 35% чаще (темп).
**Анкета:** «Пробегаю 10 км до завтрака. Догонишь — позавтракаем вместе.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 25-year-old adult woman, a fitness trainer. She is a very attractive sporty beauty with a pretty face and a shapely athletic figure. Medium height with an athletic build: broad strong shoulders, toned muscular arms, strong thighs and a toned stomach drawn simply with just a few lines, tanned skin. Long dark-brown hair in one solid color, pulled into a high ponytail tied with a teal hair tie, warm amber eyes, thick straight eyebrows. Wearing a plain teal sports bra and plain black high-waisted leggings. Holding a plain water bottle in one hand, the other hand on her hip. Confident competitive grin. Teal and black color accents. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, athletic female, muscular female, broad shoulders, toned, thick thighs, tan, dark brown hair, long hair, high ponytail, hair tie, amber eyes, thick eyebrows, teal sports bra, black leggings, high-waist pants, holding bottle, hand on hip, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a bright gym in the same flat anime style, only a few large shapes, no small details`

### 02 · Ольга, 34 — Мамочка
Мама-одиночка: тёплая, заботливая, с ироничным взглядом «я всё про тебя поняла».
**В игре:** новая — восстанавливает уверенность (реген): «у мамы всё под контролем».
**Анкета:** «Укладываю сына к девяти. После девяти — я свободна.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 34-year-old adult woman, a warm single mother. She is a very attractive, youthful-looking woman with a soft pretty face and an elegant feminine figure. Medium height with a soft, full-figured feminine build: rounded shoulders, a soft waist and wide hips, fair skin. Shoulder-length wavy chestnut-brown hair in a loose low side bun, warm brown eyes, a beauty mark under her left eye. Wearing an oversized plain cream knit sweater slipping off one shoulder and high-waisted light-blue jeans. Holding a plain white coffee mug with both hands. Gentle knowing smile, half-lidded eyes, head slightly tilted. Cream, beige and warm brown palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, mature female, curvy, wide hips, fair skin, brown hair, wavy hair, medium hair, side bun, brown eyes, mole under eye, oversized sweater, beige sweater, off shoulder, high-waist jeans, holding mug, gentle smile, half-closed eyes, head tilt, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a cozy sunlit kitchen in the same flat anime style, only a few large shapes, no small details`

### 03 · Вера, 24 — Заучка
Аспирантка-физик: гениальная, неловкая, краснеет от комплиментов.
**В игре:** вместо «Скелетки-лучницы» — в точку 15%, быстро соображает.
**Анкета:** «Пишу диссертацию по квантовой запутанности. Запутай меня.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 24-year-old adult woman, a physics PhD student. She is very pretty, with delicate features and big bright eyes behind her glasses. Short and petite with narrow shoulders and a small slim frame, pale skin with a few simple freckles on her nose. Copper-auburn hair in a round bun with a pencil stuck through it, large round thin-framed glasses, bright green eyes. Wearing an oversized plain mustard-yellow cardigan over a plain white shirt and high-waisted brown trousers, hugging two thick books to her chest. Flustered shy smile with a light blush. Mustard, brown and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, petite, short, slim, narrow shoulders, pale skin, freckles, auburn hair, hair bun, pencil in hair, round eyewear, glasses, green eyes, yellow cardigan, white shirt, brown pants, holding book, book hug, stack of books, blush, embarrassed, smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a university library in the same flat anime style, only a few large shapes, no small details`

### 04 · Лиля, 23 — Готка
Мрачная, саркастичная, втайне безнадёжный романтик.
**В игре:** новая — «язва»: на каждую реплику отвечает колкостью (шипы).
**Анкета:** «Люблю дождь, кладбища и тех, кто не боится темноты.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 23-year-old adult woman, a goth girl. She is a striking dark beauty with sharp elegant features and a slim graceful figure. Very tall and willowy, thin with long slender limbs, a long neck and narrow hips, very pale skin. Long straight jet-black hair with blunt straight bangs, violet eyes, dark eyeshadow, black lipstick, a small silver nose ring. Wearing a plain black corset top over a black long-sleeve shirt, a simple black choker and a plain black skirt. One hand on her hip, the other arm relaxed, a bored slouch. Bored half-lidded smirk. Black, deep purple and silver palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, goth fashion, tall female, slender, thin, long legs, pale skin, black hair, long hair, straight hair, blunt bangs, purple eyes, eyeshadow, black lips, nose ring, black corset, black shirt, long sleeves, choker, black skirt, hand on hip, smirk, half-closed eyes, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a rainy night street in the same flat anime style, only a few large shapes, no small details`

### 05 · Виктория, 31 — Ледяная бизнесвумен
CEO, холодная и недосягаемая, оценивает тебя как инвестицию.
**В игре:** вместо «Каменной леди» — самолюбие 45, ледяной взгляд лишает дара речи.
**Анкета:** «Мой календарь расписан до марта. Удиви — найду окно.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 31-year-old adult woman, a cold and powerful CEO. She is a stunningly beautiful woman with refined features and a model-like figure. Tall with fashion-model proportions: very long legs, straight broad shoulders, narrow hips and an angular frame, fair cool-toned skin. Sleek chin-length platinum-blonde bob with a side part, ice-blue eyes, sharp winged eyeliner, red lipstick. Wearing a tailored plain white blazer over a black camisole and a black pencil skirt. Arms crossed. Cold unimpressed expression, one eyebrow raised. White, black and red palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, office lady, tall female, long legs, broad shoulders, slender, fair skin, platinum blonde hair, short hair, bob cut, parted hair, blue eyes, eyeliner, red lips, white blazer, black camisole, pencil skirt, black skirt, crossed arms, raised eyebrow, expressionless, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of an office with a large window and a city view in the same flat anime style, only a few large shapes, no small details`

### 06 · Амара, 29 — Врач
Ординатор скорой: прямолинейная, уставшая, с чёрным юмором.
**В игре:** вместо «Чумной докторши» — «оставляет осадочек» (яд).
**Анкета:** «Поставлю диагноз за один взгляд. Лечения не будет.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 29-year-old adult Black woman, an emergency room doctor. She is a strikingly beautiful woman with elegant features and a slim, fit figure. Medium-tall and slim with a toned runner's build, a long neck and long legs, deep brown skin. Short natural curly black hair drawn as a few rounded clumps, warm dark brown eyes, small gold stud earrings. Wearing plain wine-red medical scrubs under an open white doctor's coat, a stethoscope around her neck. Holding a paper coffee cup in one hand, the other hand in her coat pocket. Wry tired smirk, one eyebrow raised. Wine red, white and gold palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, dark-skinned female, very dark skin, slim, toned, long legs, black hair, short hair, curly hair, brown eyes, stud earrings, scrubs, red scrubs, labcoat, open coat, stethoscope, holding cup, hand in pocket, smirk, raised eyebrow, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a hospital corridor in the same flat anime style, only a few large shapes, no small details`

### 07 · Юки, 22 — Геймерша
Стримерша: в чате токсичная, вживую милая и смешливая.
**В игре:** новая — «проницательная»: в точку 20% (хедшот).
**Анкета:** «Стримлю до 4 утра. Проиграешь мне катку — ужин за тобой.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 22-year-old adult Japanese woman, a gamer girl and streamer. She is very pretty and charming, with a sweet face and big bright eyes. Short, with a slim upper body, narrow shoulders and fuller soft thighs, fair skin. Short wolf-cut hair in one solid electric-blue color, drawn as big jagged clumps, light grey eyes. Wearing an oversized plain black hoodie with the hood down and black shorts, simple white headphones around her neck. Holding a game controller with both hands. Playful wink with a cheeky grin showing a small fang. Black, white and electric blue palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, petite, short, narrow shoulders, thick thighs, fair skin, blue hair, short hair, wolf cut, grey eyes, black hoodie, oversized hoodie, hood down, black shorts, headphones around neck, holding controller, game controller, one eye closed, grin, fang, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a dim room with a computer desk in the same flat anime style, only a few large shapes, no small details`

### 08 · Рита, 27 — Плохая девчонка
Тату-мастер, дерзкая, проверяет тебя на прочность с первой фразы.
**В игре:** новая — «дерзкая»: язвительна и бьёт в точку.
**Анкета:** «Набью тебе своё имя. Шучу. Или нет.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 27-year-old adult woman, a tattoo artist and bad girl. She is a striking, attractive woman with sharp pretty features and a slim fit figure. Medium height, lean and wiry, with sharp angular shoulders, a flat toned stomach and narrow hips, light skin. Fiery red hair in an asymmetric undercut, one side shaved and the other long and swept over in one big solid lock, hazel eyes with black eyeliner, a small silver lip ring, one simple black rose tattoo on her right forearm. Wearing a cropped black leather jacket over a plain white tank top and black jeans. Both hands in her jeans pockets. Cocky smirk, head slightly tilted back. Red, black and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, lean, toned, narrow hips, light skin, red hair, undercut, asymmetrical hair, hazel eyes, eyeliner, lip piercing, arm tattoo, rose tattoo, leather jacket, black jacket, cropped jacket, white tank top, jeans, black pants, hands in pockets, smirk, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a tattoo studio in the same flat anime style, only a few large shapes, no small details`

### 09 · Прия, 26 — Йогиня-бохо
Свободная душа: ретриты, натальные карты, матча и «просто отпусти».
**В игре:** новая — «дзен»: пропускает колкости мимо ушей (отшучивается).
**Анкета:** «Сначала знак зодиака. Потом — всё остальное.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 26-year-old adult Indian woman, a bohemian yoga instructor and free spirit. She is a natural beauty with soft elegant features and a graceful slim figure. Medium-tall with a long-limbed dancer's build: slender arms, a long neck and a supple narrow waist, warm brown skin. Very long black hair down to her waist in big soft waves, drawn as a few solid clumps, dark brown eyes, a tiny gold nose stud. Wearing a plain rust-orange crop top and a flowing plain terracotta wrap skirt, a single white flower behind her ear. Palms pressed together at her chest. Serene dreamy smile, eyes half-closed. Terracotta, cream and gold palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slender, long legs, long neck, dark skin, black hair, very long hair, wavy hair, brown eyes, nose piercing, crop top, orange top, wrap skirt, flower behind ear, palms together, smile, half-closed eyes, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a beach at sunrise in the same flat anime style, only a few large shapes, no small details`

### 10 · Кристина, 26 — Светская львица
Охотница за кошельком: гламур, шампанское и «а ты на чём приехал?».
**В игре:** вместо «Ростовщицы» — на свидании платишь ты (крадёт монеты).
**Анкета:** «Ужин за твой счёт. И десерт. И Мальдивы.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A gorgeous 26-year-old adult woman, a glamorous socialite and gold digger. She is a gorgeous, polished beauty with a model-like face and an elegant hourglass figure. Medium height with a pronounced hourglass figure: a very narrow waist, a full figure and wide rounded hips, light golden-tan skin. Long voluminous caramel-blonde hair in big soft waves, drawn as a few solid clumps, big hazel eyes with long lashes, nude-pink lips. Wearing a plain champagne satin slip dress with thin straps and a plain cream fur coat draped off her shoulders, sunglasses pushed up on her head. One hand on her hip, the other holding a black credit card between two fingers. Sly pout, looking at the viewer from under her lashes. Champagne, cream and gold palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, curvy, hourglass figure, narrow waist, wide hips, tan, blonde hair, long hair, wavy hair, big hair, hazel eyes, long eyelashes, pout, slip dress, satin dress, spaghetti strap, fur coat, coat on shoulders, sunglasses, eyewear on head, hand on hip, holding card, smug, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a restaurant terrace at sunset in the same flat anime style, only a few large shapes, no small details`

### 11 · Камила, 25 — Пацанка-механик
Томбой из автомастерской: «свой парень», громко смеётся, руки в мазуте.
**В игре:** новая — «неприступная»: самолюбие +25, комплименты отскакивают.
**Анкета:** «Починю твою машину. Сердце чини сам.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 25-year-old adult Latina woman, a tomboy car mechanic. She is a very attractive woman with a pretty, lively face and a fit, shapely figure. Shorter than average with a sturdy athletic-curvy build: toned muscular arms, wide hips and thick strong thighs, warm tan skin. Big curly dark-brown hair drawn as large rounded clumps, tied back with a plain orange bandana, dark brown eyes, a small grease smudge on her cheek. Wearing olive-green mechanic coveralls tied around her waist by the sleeves and a plain white tank top. Resting a large wrench on her shoulder. Big confident laughing grin. Olive green, orange and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, short, curvy, muscular female, wide hips, thick thighs, tan, brown hair, curly hair, big hair, bandana, brown eyes, dirty face, mechanic, jumpsuit, green jumpsuit, clothes around waist, white tank top, holding wrench, over shoulder, grin, laughing, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a garage workshop in the same flat anime style, only a few large shapes, no small details`

### 12 · Карина, 30 — Полицейская
Строгая, собранная, улыбается раз в год — и этот раз будет твоим.
**В игре:** вместо «Рыцарши в отставке» — самолюбие и отшучивается.
**Анкета:** «Форму на первом свидании не снимаю.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 30-year-old adult Kazakh woman, a strict police officer. She is a beautiful woman with elegant sharp features and a tall, athletic model-like figure. Tall and strong with broad shoulders, a muscular athletic build and very straight military posture, light skin with a warm undertone. Straight black hair in a tight low bun, sharp narrow dark eyes, defined brows, matte rose lips. Wearing a plain dark navy uniform shirt with rolled-up sleeves, a simple plain silver badge with no text or emblem, navy trousers and a plain black belt. Arms behind her back in a parade-rest stance. Stern expression with a barely noticeable smirk. Navy, black and silver palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, policewoman, police uniform, tall female, muscular female, broad shoulders, black hair, hair bun, low bun, black eyes, tsurime, blue shirt, sleeves rolled up, badge, belt, blue pants, arms behind back, serious, smirk, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a city street at dusk in the same flat anime style, only a few large shapes, no small details`

### 13 · Настя, 23 — Девушка-соседка
Бариста: солнечная, простая, помнит, какой кофе ты пьёшь.
**В игре:** вместо «Кладбищенской смотрительницы» — классика, без сюрпризов.
**Анкета:** «Запоминаю заказ с первого раза. И лицо тоже.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 23-year-old adult woman, a cheerful girl-next-door barista. She is a very pretty, sweet-faced woman with soft features and a slim figure. Average height with a natural girl-next-door build: slim with gentle modest curves, light skin with rosy cheeks. Short fluffy light-brown bob with side-swept bangs and one small hair clip, big warm grey-blue eyes. Wearing a navy-and-white striped shirt with rolled sleeves under a plain forest-green apron, holding a white coffee cup toward the viewer. Bright friendly smile, head slightly tilted. Forest green, navy and cream palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slim, medium height, light skin, blush, light brown hair, short hair, bob cut, swept bangs, hairclip, grey eyes, striped shirt, sleeves rolled up, green apron, holding cup, coffee cup, smile, open mouth, head tilt, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a coffee shop counter in the same flat anime style, only a few large shapes, no small details`

### 14 · Хана, 24 — Тихоня-флористка
Застенчивая, говорит шёпотом, прячется за цветами.
**В игре:** вместо «Плакальщицы» — уходит от ответа (отшучивается) и давит на жалость (подпитка).
**Анкета:** «Я плохо умею говорить. Можно я просто подарю тебе цветы?»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 24-year-old adult Korean woman, a shy gentle florist. She is a delicate beauty with a soft, gentle, pretty face and a slender graceful figure. Average height with a slender, delicate build: narrow sloping shoulders, thin wrists and a small waist, fair skin with rosy cheeks. Long black hair in a loose side braid over her shoulder tied with a thin white ribbon, soft straight bangs, soft dark brown eyes. Wearing a plain white blouse with puffed sleeves, a long plain sage-green skirt and a plain beige apron, holding a small bouquet of pink peonies close to her chest. Shy blushing smile, glancing shyly at the viewer. Sage green, white and soft pink palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slender, narrow shoulders, pale skin, blush, black hair, long hair, side braid, braid over shoulder, hair ribbon, white ribbon, brown eyes, white blouse, puffy sleeves, long skirt, green skirt, apron, holding bouquet, peony (flower), pink flower, shy, smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a small flower shop in the same flat anime style, only a few large shapes, no small details`

### 15 · Лера, 22 — Яндере
Милая, нежная и слегка пугающая: уже знает твой адрес и любимый сериал.
**В игре:** вместо «Упырицы» — пьёт твоё внимание (подпитка).
**Анкета:** «Пишу первой. И сто первой. Ты ведь прочитал?»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 22-year-old adult woman, a sweet but obsessive yandere girlfriend. She is a very pretty woman with a sweet, delicate face and big eyes. Slightly short and very slim, with thin arms and legs and a small fragile frame, pale skin. Long straight soft-pink hair with blunt bangs and one small black heart-shaped hair clip, large pink eyes. Wearing a plain white blouse with a big black ribbon bow at the collar and a high-waisted plain black skirt, in jirai-kei fashion, holding a plain pink smartphone to her chest with both hands. Sweet smile with a deep blush, head tilted, unsettlingly intense wide eyes, a flat shadow over the upper half of her face. Pink, black and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, jirai kei, short, skinny, pale skin, pink hair, long hair, straight hair, blunt bangs, heart hair ornament, hairclip, pink eyes, shaded face, yandere, blush, white blouse, black bow, high-waist skirt, black skirt, holding phone, smile, head tilt, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a dim bedroom at night in the same flat anime style, only a few large shapes, no small details`

### 16 · Изабелла, 36 — Чёрная вдова (босс)
Роковая вдова: бархат, вуаль, бокал красного и подозрительно много бывших мужей.
**В игре:** босс «Чёрная вдова» — подпитка 18% и в точку 15%.
**Анкета:** «Мои бывшие все... в лучшем мире.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A stunning 36-year-old adult Italian woman, an elegant black widow femme fatale. She is a stunning, elegant mature beauty with refined features and an hourglass figure. Medium height with a full-figured mature hourglass build: full curves, a defined waist and wide hips, olive skin. Long black hair in soft vintage waves swept over one shoulder, drawn as a few solid clumps, deep emerald-green eyes, dark red lipstick, a small beauty mark above her lip. Wearing a fitted plain black velvet long-sleeved dress with a square neckline, a small black pillbox hat with a short black veil over her eyes and a single-strand pearl necklace, holding a glass of red wine. Mysterious alluring half-smile, eyes visible through the veil. Black, deep red and pearl-white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, mature female, curvy, hourglass figure, wide hips, tan, black hair, long hair, wavy hair, hair over shoulder, green eyes, red lips, mole above mouth, black dress, velvet dress, long sleeves, pillbox hat, veil, pearl necklace, holding wine glass, wine, light smile, half-closed eyes, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a candlelit dining room in the same flat anime style, only a few large shapes, no small details`

### 17 · Злата, 27 — Королева красоты (босс)
Мисс-всё-на-свете: идеальная улыбка, холодный взгляд, «докажи, что достоин».
**В игре:** босс «Мёртвая королева» — язвительна и отшучивается 25%.
**Анкета:** «Корона тяжёлая. Мужчина должен быть тяжелее.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A gorgeous 27-year-old adult woman, an arrogant beauty pageant queen. She is a breathtaking beauty with flawless refined features and a tall model figure. Very tall and statuesque with long legs, a long elegant neck and a classic balanced hourglass figure, fair warm-toned skin. Golden-blonde hair in an elegant high updo with two curled face-framing locks, sapphire-blue eyes, red lipstick. Wearing a fitted plain silver satin evening gown, a plain white sash across her body with no text and a simple small tiara. One hand on her hip, the other holding a single long-stemmed red rose. Practiced perfect pageant smile with cold judging eyes, chin raised. Silver, white and red palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, long legs, long neck, fair skin, blonde hair, updo, sidelocks, blue eyes, red lips, silver dress, satin dress, evening gown, sash, tiara, hand on hip, holding flower, red rose, smile, smug, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a stage with spotlights in the same flat anime style, only a few large shapes, no small details`

### 18 · Бьянка, 28 — Диджей (босс)
Звезда ночного клуба: громкая, заводная, вся ночь принадлежит ей.
**В игре:** босс «Звонарка» — самолюбие 40 и восстанавливается («ночь только начинается»).
**Анкета:** «Начинаю сет в полночь. Вышел на танцпол — уже мой.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A stunning 28-year-old adult Afro-Brazilian woman, a superstar nightclub DJ. She is a stunning beauty with striking features, high cheekbones and a fit, shapely figure. Medium-tall with a curvy athletic build: toned arms, a small waist, wide hips and strong dancer's legs, rich brown skin. Long silver-white box braids gathered in a high ponytail, drawn as a few thick simple braids, golden-brown eyes with bold magenta eyeliner. Wearing a plain lilac cropped bomber jacket over a plain black top and black cargo pants, large black headphones around her neck. One arm raised high with a closed fist, the other hand on her hip. Ecstatic open-mouthed laugh, hyping the crowd. Lilac, black and magenta palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, dark-skinned female, dark skin, curvy, toned, wide hips, white hair, braids, box braids, high ponytail, brown eyes, eyeliner, purple jacket, cropped jacket, bomber jacket, black shirt, cargo pants, black pants, headphones around neck, arm up, clenched hand, hand on hip, laughing, open mouth, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a dark nightclub with purple lights in the same flat anime style, only a few large shapes, no small details`

### 19 · Лейла, 28 — Стюардесса
Элегантная, вежливая и вечно в другом часовом поясе.
**В игре:** новая — «ускользает»: отшучивается и говорит быстрее (блок + темп).
**Анкета:** «Сегодня Дубай, завтра Париж. Успеешь поймать?»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 28-year-old adult Persian woman, an elegant flight attendant. She is a graceful beauty with refined features, high cheekbones and a slim elegant figure. Medium height with a slim, graceful, balanced build: a long neck, a narrow waist and elegant straight posture, light olive skin. Dark-brown hair in a neat low bun, large dark almond-shaped eyes with long lashes and winged eyeliner, rose-red lips. Wearing a fitted plain sky-blue uniform jacket and a matching pencil skirt, a simple plain navy scarf tied at her neck. Hands resting together in front of her. Polite professional smile with a playful wink. Sky blue, navy and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, flight attendant, slim, long neck, tan, brown hair, hair bun, low bun, black eyes, long eyelashes, eyeliner, red lips, uniform, blue jacket, pencil skirt, blue skirt, neck scarf, own hands together, smile, one eye closed, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of an airport terminal with a big window in the same flat anime style, only a few large shapes, no small details`

### 20 · Даша, 27 — Кондитерша-пышечка
Пышная, весёлая, кормит всех вокруг и пахнет ванилью.
**В игре:** новая — «подпитка»: закармливает и подпитывается твоей уверенностью.
**Анкета:** «Испеку тебе торт. Диета — с понедельника.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 27-year-old adult woman, a cheerful pastry chef. She is a very attractive plus-size beauty with a pretty face, soft features and a flattering hourglass figure. Short with a soft round plus-size figure: full round curves, soft arms and wide hips, round face with rosy cheeks and dimples, light skin. Short lavender pixie cut with side-swept bangs, warm hazel eyes. Wearing a plain pastel-peach apron over a plain white puff-sleeve blouse, a small smudge of flour on her cheek. Holding a plate with one strawberry cake. Beaming wide smile. Peach, cream and lavender palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, short, plump, curvy, wide hips, round face, dimples, blush, light skin, purple hair, short hair, pixie cut, swept bangs, hazel eyes, white blouse, puffy sleeves, apron, orange apron, flour, holding plate, cake, strawberry shortcake, smile, open mouth, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a bakery kitchen in the same flat anime style, only a few large shapes, no small details`

## Творческие профессии

### 21 · Ева, 26 — Поэтесса
Пишет верлибры в заметках телефона и влюбляется в каждого, кто дочитал до конца.
**В игре:** новая — «осадочек»: её строчки крутятся в голове ещё 3 секунды (яд).
**Анкета:** «Посвящу тебе стихотворение. Грустное. Ты поймёшь почему.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 26-year-old adult woman, a romantic poet. She is a dreamy, delicate beauty with soft refined features and a slender graceful figure. Tall and slender with a long neck, narrow shoulders and long thin arms, pale fair skin. Oval face, heavy-lidded dreamy grey eyes, dark plum lipstick. Long wavy ash-brown hair worn loose with soft curtain bangs, drawn as a few big solid waves. Wearing an oversized bottle-green velvet blazer over a plain cream blouse with a round collar and a long plain black skirt. Holding a small black notebook to her chest with both hands, head slightly tilted. Melancholic wistful smile, looking at the viewer as if writing a poem about them. Bottle green, cream and black palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slender, long neck, pale skin, light brown hair, long hair, wavy hair, parted bangs, grey eyes, half-closed eyes, purple lips, green jacket, blazer, velvet, white blouse, long skirt, black skirt, holding notebook, head tilt, sad smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a rainy café window in the same flat anime style, only a few large shapes, no small details`

### 22 · Мелисса, 28 — Художница
Пишет огромные холсты, вечно в краске, а опаздывает потому, что «был такой свет».
**В игре:** новая — «в точку»: замечает в тебе то, чего ты сам не видел (крит).
**Анкета:** «Напишу твой портрет. Только не улыбайся — серьёзным ты мне нравишься больше.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 28-year-old adult Jamaican woman, a painter. She is a striking, joyful beauty with full cheeks, big bright eyes and a curvy figure. Average height with a curvy pear-shaped figure: a small waist, wide hips and full thighs, deep brown skin. Round face with full cheeks, big round dark eyes, full lips, a small smear of blue paint on her cheek. A big round natural afro with a paintbrush tucked into it. Wearing an oversized white men's shirt with rolled sleeves, tied at the waist and marked with a few big simple paint stains, and high-waisted wide black trousers. Holding a simple oval wooden palette with a few blobs of red, yellow and blue paint in one hand, the other hand on her hip. Cheerful absent-minded grin. White, black and bright primary paint colors palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, dark-skinned female, dark skin, curvy, wide hips, thick thighs, round face, black hair, afro, big hair, paintbrush in hair, brown eyes, paint on face, white shirt, oversized shirt, sleeves rolled up, tied shirt, paint stains, black pants, wide-leg pants, holding palette, hand on hip, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a sunlit art studio with canvases in the same flat anime style, only a few large shapes, no small details`

### 23 · Хельга, 33 — Скульпторша
Работает с камнем и металлом. Руки сильные, характер тоже.
**В игре:** новая — «непрошибаемая»: гранит не пробить (самолюбие).
**Анкета:** «Ищу мужчину, с которого можно лепить. Или которого можно лепить.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 33-year-old adult Icelandic woman, a stone sculptor. She is a striking Nordic beauty with strong elegant features and a powerful statuesque figure. Very tall and big-boned with broad shoulders, strong muscular arms and a solid sturdy build, fair rosy skin with light freckles on her shoulders. Square jaw, strong straight brows, calm pale blue eyes, a smudge of white stone dust on her cheek. Thick strawberry-blonde hair in a crown braid wrapped around her head. Wearing a plain grey tank top, a heavy canvas work apron and olive cargo trousers. Holding a heavy wooden mallet down at her side, the other hand on her hip. Calm proud expression with a slight smirk. Stone grey, olive and strawberry blonde palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, muscular female, broad shoulders, fair skin, freckles, orange hair, crown braid, blue eyes, thick eyebrows, grey tank top, apron, green pants, cargo pants, holding hammer, hand on hip, smirk, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a stone workshop with marble blocks in the same flat anime style, only a few large shapes, no small details`

### 24 · Сая, 27 — Фотограф
Снимает только на плёнку, считает цифру бездушной, а тебя — фотогеничным.
**В игре:** новая — «подпитка»: забирает твою улыбку себе в кадр.
**Анкета:** «Не улыбайся на камеру. Улыбайся мне.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 27-year-old adult Vietnamese woman, a film photographer. She is a very pretty, cool beauty with a heart-shaped face and a slim figure. Average height with a slim boyish build, narrow hips and straight lines, light warm-beige skin. Heart-shaped face, narrow dark monolid eyes, a small mouth. Chin-length black bob with very short straight bangs. Wearing an open oversized beige trench coat over a black turtleneck and straight blue jeans, a film camera on a strap around her neck. Holding the boxy film camera up at chest height with both hands, as if about to take a shot. Cool playful half-smile, one eye slightly narrowed. Beige, black and denim blue palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slim, light skin, black hair, short hair, bob cut, short bangs, black eyes, trench coat, open coat, beige coat, black turtleneck, jeans, camera around neck, holding camera, smile, closed mouth, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a city rooftop at golden hour in the same flat anime style, only a few large shapes, no small details`

### 25 · Аглая, 38 — Писательница детективов
Пишет детективы под мужским псевдонимом и знает сто способов исчезнуть.
**В игре:** новая — «сюжетный поворот»: каждая 4-я реплика лишает дара речи (оглушение).
**Анкета:** «Знаю сто способов убийства. На свидании использую только обаяние.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 38-year-old adult Russian woman, a crime novelist. She is an elegant, mysterious beauty with sharp refined features and a soft feminine figure. Medium height with an average soft build, rounded shoulders and a defined waist, fair skin. Long oval face, arched brows, grey-green eyes behind black cat-eye glasses, dark red lips. Shoulder-length straight jet-black hair with a single bold white streak at the front. Wearing a long burgundy knit turtleneck dress with a thin black belt. Holding a black fountain pen between two fingers near her shoulder. Mysterious knowing smirk, one eyebrow raised. Burgundy, black and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, mature female, fair skin, black hair, streaked hair, white hair, medium hair, straight hair, green eyes, glasses, black-framed eyewear, red lips, red dress, sweater dress, turtleneck, belt, holding pen, smirk, raised eyebrow, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a dim study with bookshelves and a desk lamp in the same flat anime style, only a few large shapes, no small details`

### 26 · Марго, 29 — Актриса театра
Играет Офелию по вечерам, а драму — круглосуточно. Аплодисменты нужны ей как воздух.
**В игре:** новая — «драма»: заламывает руки (отшучивается) и давит на жалость (подпитка).
**Анкета:** «Сыграю любовь так, что ты поверишь. Иногда я и сама верю.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 29-year-old adult French woman, a theatre actress. She is a dramatic, expressive beauty with big eyes and a slim graceful figure. Average height with a slim long-waisted silhouette and narrow shoulders, light skin with rosy cheeks. Big expressive dark eyes with long lashes, red lips, a small beauty mark on her cheekbone. Chin-length wavy burgundy-red bob with a deep side part. Wearing a simple flowing white stage dress with long sleeves and a small crown of white flowers on her head. One hand pressed dramatically to her chest, the other arm flung out to the side. Theatrical tragic expression with a hint of a smile. White, burgundy and red palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slim, light skin, blush, red hair, short hair, wavy hair, bob cut, brown eyes, long eyelashes, red lips, mole, white dress, long sleeves, head wreath, white flower, hand on own chest, outstretched arm, sad smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a theatre stage with a red curtain in the same flat anime style, only a few large shapes, no small details`

### 27 · Мин, 24 — Виолончелистка
Консерватория, восемь часов репетиций в день и тайная мечта сбежать в рок-группу.
**В игре:** новая — «выдержка»: отвечает паузами (отшучивается).
**Анкета:** «Играю Баха. Слушаю метал. Ищу того, кто выдержит и то и другое.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 24-year-old adult Chinese woman, a concert cellist. She is an elegant, refined beauty with calm features and a graceful figure. Average height, slim with long arms, slender fingers and a very straight posture, fair porcelain skin. Small oval face, calm almond-shaped dark eyes, natural makeup. Very long straight black hair in a half-up style tied with a black velvet ribbon. Wearing a plain black sleeveless concert gown with a high neck and a thin gold bracelet. Holding a long cello bow upright in one hand like a sword, the other hand resting on her hip. Calm composed expression with a faint confident smile. Black, white and gold palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slim, pale skin, black hair, very long hair, straight hair, half updo, hair ribbon, black ribbon, black eyes, black dress, sleeveless dress, turtleneck dress, bracelet, holding bow (music), hand on hip, light smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a concert hall stage with a single spotlight in the same flat anime style, only a few large shapes, no small details`

### 28 · Роксана, 35 — Оперная певица
Сопрано и примадонна: держит ноту дольше, чем ты держишь паузу.
**В игре:** новая — «верхнее до»: глушит любые реплики (оглушение).
**Анкета:** «Если ты не знаешь, кто такая Тоска, — свидание будет коротким.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A stunning 35-year-old adult Armenian woman, an opera singer and prima donna. She is a stunning, grand beauty with bold dramatic features and a full-figured hourglass silhouette. Tall and full-figured plus-size with full curves, wide hips, strong shoulders and a proud posture, olive skin. Big dark eyes with bold winged eyeliner, thick dark brows, deep red lips. Very long black hair in a high braided updo with a large red flower hair ornament. Wearing an emerald-green satin gown with a corset bodice and big puffed sleeves. Both arms spread wide as if finishing an aria. Passionate proud expression, singing with an open mouth. Emerald, gold and red palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, mature female, tall female, plump, curvy, wide hips, tan, black hair, updo, braided bun, hair flower, red flower, black eyes, eyeliner, thick eyebrows, red lips, green dress, satin dress, puffy sleeves, corset, spread arms, singing, open mouth, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of an opera stage with golden curtains in the same flat anime style, only a few large shapes, no small details`

### 29 · Джесс, 26 — Рок-барабанщица
Стучит громче всех в городе, ломает палочки и стереотипы.
**В игре:** новая — «темп»: бьёт чаще всех (скорость).
**Анкета:** «Чувство ритма у меня отличное. Проверим твоё?»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 26-year-old adult Irish woman, a rock drummer. She is a wild, cheeky beauty with a lively face and a strong athletic figure. Average height with strong toned arms and shoulders, fair skin covered in freckles. Square jaw, bright green eyes, a wide mouth. Short messy shag mullet in solid lime green, drawn as a few big jagged locks. Wearing a black sleeveless T-shirt with no text and a ripped hem, a plain red flannel shirt tied around her waist and black ripped shorts. Holding two drumsticks crossed over her shoulder. Big loud rock-and-roll grin. Black, lime green and red palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, toned, fair skin, freckles, green hair, short hair, mullet, messy hair, green eyes, black shirt, sleeveless shirt, clothes around waist, red shirt, black shorts, holding drumsticks, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a small club stage with a drum kit in the same flat anime style, only a few large shapes, no small details`

### 30 · Анук, 31 — Модельерша
Шьёт коллекции из того, что все выбросили, и придирчиво разглядывает твой пиджак.
**В игре:** новая — «разбор образа»: язвительна к каждому наряду (шипы).
**Анкета:** «Сначала сниму с тебя мерки. Потом решим, что дальше.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A stunning 31-year-old adult Dutch-Surinamese woman with vitiligo, a fashion designer. She is a striking runway-model beauty with sharp high cheekbones and a tall slim figure. Very tall and slim with very long legs and an angular runway-model build, deep brown skin with natural lighter vitiligo patches on her face and hands. Long face, bold dark brows, deep-set dark eyes, glossy brown lips. Very short platinum-blonde buzz cut. Wearing an oversized asymmetrical white coat with huge structured shoulders and wide black trousers, a yellow measuring tape draped around her neck. Holding a large pair of tailor's scissors. Critical appraising look, one eyebrow raised, lips pursed. White, black and yellow palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slender, long legs, dark-skinned female, dark skin, vitiligo, very short hair, buzz cut, blonde hair, black eyes, thick eyebrows, white coat, oversized coat, black pants, measuring tape, holding scissors, raised eyebrow, closed mouth, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a sewing atelier with mannequins in the same flat anime style, only a few large shapes, no small details`

### 31 · Тоня, 29 — Керамистка
Лепит кружки и миски, вечно в глине и спокойная, как гончарный круг.
**В игре:** новая — «реген»: разминает стресс, как глину.
**Анкета:** «Слеплю тебе кружку. Разобьёшь — значит, не судьба.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 29-year-old adult Belarusian woman, a ceramic artist. She is a soft, sweet beauty with a round face and a cozy curvy figure. Short with a soft pear-shaped figure and round hips, light warm skin with rosy cheeks. Round face, a small upturned nose, sleepy downturned brown eyes. Honey-blonde hair in two loose thick braids tied with twine. Wearing a plain cream linen apron dress over a brown long-sleeve top with pushed-up sleeves, a little grey clay on her forearms. Holding a simple handmade ceramic bowl with both hands. Calm gentle sleepy smile. Cream, brown and clay grey palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, short, curvy, wide hips, light skin, blush, blonde hair, twin braids, brown eyes, tareme, apron, pinafore dress, brown shirt, sleeves pushed up, holding bowl, gentle smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a pottery studio with shelves of bowls in the same flat anime style, only a few large shapes, no small details`

### 32 · Зоя, 30 — Стендап-комикесса
Шутит про бывших, мам и свидания. Про тебя тоже пошутит — со сцены.
**В игре:** новая — «панчлайн»: на каждую реплику отвечает шуткой (шипы).
**Анкета:** «Если свидание не задастся — у меня будет новый материал.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 30-year-old adult Ethiopian woman, a stand-up comedian. She is a striking, charismatic beauty with an expressive face and a tall lanky figure. Tall and lanky with long arms and long legs, rich brown skin. Long oval face, big expressive eyebrows, bright lively eyes, a wide mouth. Short tapered natural afro dyed bright copper. Wearing an oversized bright red blazer over a plain white T-shirt and black jeans. Holding a microphone in one hand, pointing at the viewer with the other. Mischievous smug grin, one eyebrow raised. Red, white and copper palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slim, long legs, dark-skinned female, dark skin, orange hair, short hair, afro, brown eyes, thick eyebrows, red jacket, blazer, white shirt, jeans, black pants, holding microphone, pointing at viewer, smug, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a comedy club stage with a brick wall in the same flat anime style, only a few large shapes, no small details`

### 33 · Селена, 32 — Фокусница
Иллюзионистка: достаёт из шляпы кроликов, карты и твои секреты.
**В игре:** новая — «ловкость рук»: крадёт монеты.
**Анкета:** «Загадай карту. Нет, не эту. Я сказала — меня.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A stunning 32-year-old adult Greek woman, a stage magician. She is a mysterious, elegant beauty with sharp features and a tall long-legged figure. Tall and slim with very long legs, light olive skin. Sharp elegant face, catlike amber eyes with dark winged eyeliner. Long straight platinum-silver hair with a deep side part swept over one eye. Wearing a fitted black tailcoat with a violet lining over a white shirt, black high-waisted shorts and a small black top hat tilted on her head. Fanning a few plain playing cards in one hand, tipping her top hat with the other. Sly smile with a wink. Black, violet and silver palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slim, long legs, tan, silver hair, long hair, straight hair, hair over one eye, yellow eyes, eyeliner, top hat, tailcoat, black jacket, white shirt, black shorts, holding card, playing card, adjusting headwear, one eye closed, smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a magic show stage with a starry curtain in the same flat anime style, only a few large shapes, no small details`

### 34 · Полина, 23 — Балерина
Солистка театра: розовый тюль снаружи, железная дисциплина внутри.
**В игре:** новая — «фуэте»: уходит от реплик вращением (отшучивается).
**Анкета:** «У станка с восьми, спектакль в семь. Свидание — в мой выходной. Он в четверг.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 23-year-old adult Russian woman, a principal ballerina. She is a delicate, graceful beauty with a heart-shaped face and a dancer's figure. Average height, slender with a long neck, long arms and strong dancer's legs, very fair skin. Heart-shaped face, big blue-grey eyes, light pink lips. Light ash-blonde hair in a tight high ballet bun. Wearing a pale pink leotard, a short pale pink tulle skirt and a pale pink wrap cardigan. Arms raised gracefully above her head in a ballet pose. Serene poised expression with a faint proud smile. Pale pink, white and ash blonde palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slender, long neck, pale skin, blonde hair, hair bun, ballerina, blue eyes, pink leotard, tutu, pink cardigan, arms up, light smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a ballet studio with a barre and mirrors in the same flat anime style, only a few large shapes, no small details`

### 35 · Кира, 27 — Воздушная гимнастка
Летает под куполом цирка без страховки. В отношениях — тоже.
**В игре:** новая — «темп»: успевает два трюка, пока ты делаешь один.
**Анкета:** «Не боюсь высоты. Боюсь скуки. Ты не скучный?»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 27-year-old adult Filipino woman, a circus aerial acrobat. She is a daring, bright-eyed beauty with a round face and a compact athletic figure. Short and compact with a muscular gymnast build, defined shoulders and strong arms, warm tan skin. Round face, big bright dark eyes, a wide confident smile. Black hair in two high space buns. Wearing a ruby-red long-sleeve gymnast leotard with a gold stripe and gold wrist wraps. Holding a long red aerial silk ribbon that hangs down from above, one hand gripping it high. Daring playful grin. Ruby red, gold and black palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, short, muscular female, toned, tan, black hair, double bun, round face, black eyes, red leotard, long sleeves, wrist wrap, holding cloth, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a circus tent with a ring and spotlights in the same flat anime style, only a few large shapes, no small details`

## Профессии

### 36 · Наталья Сергеевна, 35 — Учительница
Учительница литературы: строгий взгляд поверх очков, красная ручка и тайная слабость к любовным романам.
**В игре:** новая — «работа над ошибками»: находит ошибку в каждой фразе (в точку).
**Анкета:** «Напиши без ошибок — получишь пятёрку. И мой номер.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 35-year-old adult Russian woman, a literature teacher. She is an elegant, strict beauty with soft features and a curvy hourglass figure. Average height with a curvy hourglass figure and full hips, fair skin. Oval face, warm hazel eyes, half-moon reading glasses low on her nose, coral lipstick. Dark chestnut hair in a neat French twist. Wearing a fitted cream blouse with a bow at the neck and a high-waisted grey pencil skirt. Holding up a red pen like a pointer. Strict but amused look over the top of her glasses, a slight smile. Cream, grey and red palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, mature female, curvy, wide hips, fair skin, brown hair, updo, hazel eyes, glasses, looking over eyewear, white blouse, neck ribbon, pencil skirt, grey skirt, holding pen, teacher, light smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a classroom with a chalkboard in the same flat anime style, only a few large shapes, no small details`

### 37 · Ада, 25 — Программистка
Бэкенд-разработчица: пишет код в три ночи и общается мемами. Чинит всё, кроме режима сна.
**В игре:** новая — «у меня работает»: отмахивается от претензий (отшучивается).
**Анкета:** «Поймёшь шутку про рекурсию — пиши. Не поймёшь — см. первое предложение.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 25-year-old adult Taiwanese woman, a backend programmer. She is a cool, quietly pretty woman with sleepy eyes and a tall lanky figure. Tall and lanky with long legs and a slightly slouched posture, fair skin. Narrow sleepy dark eyes with faint tired shadows under them, a small mouth. Short black pixie cut with a long side-swept fringe. Wearing an oversized dark green zip-up hoodie, half unzipped over a plain white T-shirt, and grey sweatpants. Holding an open laptop against her hip with one arm. Deadpan half-lidded look with a tiny smug smile. Dark green, grey and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slim, long legs, fair skin, black hair, short hair, pixie cut, long bangs, black eyes, half-closed eyes, green hoodie, open hoodie, white shirt, grey pants, sweatpants, holding laptop, smug, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a dim office at night with computer screens in the same flat anime style, only a few large shapes, no small details`

### 38 · Даниэла, 28 — Ветеринар
Лечит котов, собак и одного очень наглого попугая. Добрая, но прививку сделает всем.
**В игре:** новая — «реген»: заботится обо всех, включая себя.
**Анкета:** «Если моя собака тебя не одобрит — извини.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 28-year-old adult Argentinian woman, a veterinarian. She is a warm, sunny beauty with dimples and a fit curvy figure. Average height with a fit curvy build and toned arms, light olive tan skin. Friendly round brown eyes, thick brows, dimples. Long thick wavy dark-brown hair, half-up with a big claw clip. Wearing a lilac scrubs top over a white long-sleeve shirt and lilac scrub trousers. Holding a fluffy golden puppy in her arms. Warm laughing smile. Lilac, white and golden palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, curvy, toned, tan, brown hair, long hair, wavy hair, half updo, hair clip, brown eyes, dimples, thick eyebrows, purple scrubs, holding dog, puppy, laughing, smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a bright vet clinic in the same flat anime style, only a few large shapes, no small details`

### 39 · Алёна, 31 — Пожарная
Выносит людей из огня, а мужчин — из зоны комфорта.
**В игре:** новая — «огнеупорная»: самолюбие +25.
**Анкета:** «Горячие парни меня не пугают. Я профессионал.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 31-year-old adult Russian woman, a firefighter. She is a strong, confident beauty with a square jaw and a powerful athletic figure. Tall with broad shoulders, big muscular arms and a strong athletic build, fair skin with a smudge of soot on her cheek. Square jaw, bright blue eyes, confident brows. Short layered ash-brown hair. Wearing a plain black tank top and sand-yellow firefighter trousers with reflective stripes and red suspenders. Holding a firefighter helmet under one arm. Cocky confident grin. Black, sand yellow and red palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, muscular female, broad shoulders, fair skin, dirty face, light brown hair, short hair, blue eyes, black tank top, suspenders, firefighter, yellow pants, holding helmet, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a fire station with a red fire truck in the same flat anime style, only a few large shapes, no small details`

### 40 · Мия, 33 — Пилот
Капитан воздушного судна: спокойная, точная и всегда знает, куда держит курс. Лейле — начальница.
**В игре:** новая — «автопилот»: темп и в точку.
**Анкета:** «Сначала проверка всех систем. Потом — взлёт.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A stunning 33-year-old adult Ghanaian-British woman, an airline captain. She is a stunning, composed beauty with strong cheekbones and a tall elegant figure. Tall and slim with long legs and a straight confident posture, very dark brown skin. Strong high cheekbones, calm confident dark eyes. Short sleek side-parted pixie cut. Wearing a white pilot shirt with black-and-gold epaulettes, a black tie and black trousers, aviator sunglasses pulled down her nose. Holding a black pilot cap at her hip, looking at the viewer over her sunglasses. Cool confident half-smile. White, black and gold palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slim, long legs, dark-skinned female, very dark skin, black hair, short hair, pixie cut, black eyes, pilot, white shirt, epaulettes, black necktie, black pants, aviator sunglasses, looking over eyewear, holding hat, peaked cap, smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of an airplane cockpit with clouds outside in the same flat anime style, only a few large shapes, no small details`

### 41 · Бэлла, 27 — Барменша
Смешивает коктейли и чужие судьбы. Слушает всех, рассказывает никому.
**В игре:** новая — «осадочек»: после её коктейлей голова кружится ещё 3 секунды (яд).
**Анкета:** «Скажи, что ты пьёшь, и я скажу, кто ты.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 27-year-old adult Puerto Rican woman, a cocktail bartender. She is a playful, charming beauty with full lips and a curvy figure. Short with a curvy hourglass figure and thick thighs, warm golden-brown skin. Warm brown eyes with winged eyeliner, full lips. Long glossy dark-brown hair in a low side ponytail draped over one shoulder. Wearing a black waistcoat over a white shirt with rolled sleeves, a thin black tie and high-waisted black trousers. Holding a simple silver cocktail shaker up by her shoulder. Knowing playful smirk with a wink. Black, white and silver palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, short, curvy, thick thighs, tan, brown hair, long hair, side ponytail, hair over shoulder, brown eyes, eyeliner, bartender, black vest, white shirt, sleeves rolled up, black necktie, black pants, holding cocktail shaker, smirk, one eye closed, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a cozy cocktail bar with bottles on shelves in the same flat anime style, only a few large shapes, no small details`

### 42 · Шарлотта, 34 — Сомелье
Отличит урожай 2015 года от 2016-го, а тебя — от всех остальных.
**В игре:** новая — «счёт за вино»: крадёт монеты.
**Анкета:** «У этого вина ноты чёрной смородины. У тебя — ноты неуверенности.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 34-year-old adult Lebanese woman, a sommelier. She is a refined, elegant beauty with a long face and a tall slender figure. Tall and slender with a long neck, olive skin. Elegant long face, big dark eyes, strong brows, wine-red lips. Voluminous shoulder-length curly dark hair pinned to one side. Wearing a black sleeveless turtleneck, a long black sommelier apron and a small silver tasting cup on a chain around her neck. Holding a wine glass by the stem and swirling it. Refined judging smile, one eyebrow raised. Black, silver and wine red palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slender, long neck, tan, black hair, curly hair, medium hair, black eyes, thick eyebrows, red lips, black turtleneck, sleeveless turtleneck, black apron, necklace, holding wine glass, smile, raised eyebrow, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a wine cellar with barrels in the same flat anime style, only a few large shapes, no small details`

### 43 · Элеонора, 36 — Адвокатша
Выигрывает дела, споры и любые переговоры. Брачный контракт у неё уже готов.
**В игре:** новая — «Возражение!»: самолюбие и отшучивается.
**Анкета:** «Всё, что ты скажешь, может быть использовано против тебя. Начинай.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 36-year-old adult Polish woman, a sharp defense lawyer. She is a sharp, elegant beauty with an angular face and a tall slim figure. Tall and slim with long legs and an angular frame, fair skin. Angular face with a sharp jaw, narrow cool grey eyes, sharp brows, nude lips. Sleek shoulder-length straight auburn hair with a middle part, tucked behind her ears. Wearing a tailored dark plum suit with a crisp white shirt. Holding a thick folder of documents against her side, the other hand raised with the index finger pointing up as if objecting. Sharp confident smirk. Plum, white and auburn palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, mature female, tall female, slim, fair skin, auburn hair, medium hair, straight hair, parted hair, grey eyes, purple suit, suit jacket, white shirt, purple pants, holding folder, index finger raised, smirk, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a courtroom with wooden panels in the same flat anime style, only a few large shapes, no small details`

### 44 · Майя, 32 — Психолог
Слушает внимательно и даже на свидании спрашивает: «А что вы при этом почувствовали?»
**В игре:** новая — «насквозь»: в точку 20%.
**Анкета:** «Расскажи о своих отношениях с мамой. Это для анкеты.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 32-year-old adult Mexican woman, a psychologist. She is a warm, gentle beauty with a soft round face and a curvy figure. Average height with a soft curvy build and rounded shoulders, warm medium-brown skin. Soft round face, calm kind dark eyes, full lips. Dark-brown hair in a big soft low bun. Wearing a soft lavender turtleneck sweater and a long camel skirt. Holding a notepad and a pen against her chest. Attentive warm smile, head tilted as if listening closely. Lavender and camel palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, curvy, dark skin, brown hair, hair bun, low bun, black eyes, purple sweater, turtleneck, long skirt, brown skirt, holding notebook, holding pen, head tilt, gentle smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a calm therapist office with a couch and a plant in the same flat anime style, only a few large shapes, no small details`

### 45 · Ирэн, 34 — Археолог
Раскапывает гробницы, спит в палатке и не боится ни скорпионов, ни проклятий.
**В игре:** новая — «проклятие гробницы»: оставляет осадочек (яд).
**Анкета:** «Мой последний парень был мумией. Ты будешь поживее?»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 34-year-old adult Egyptian woman, an archaeologist. She is an adventurous beauty with big kohl-lined eyes and a tall athletic figure. Tall and athletic with strong legs, warm light-brown skin. Big almond-shaped eyes with dark kohl eyeliner, defined brows. Thick shoulder-length wavy black hair under a beige wide-brimmed explorer hat. Wearing a khaki shirt with rolled sleeves, olive cargo shorts and a brown leather satchel strap across her chest. Holding a small archaeology brush. Adventurous sun-squinting grin. Khaki, olive and brown leather palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, toned, dark skin, black hair, wavy hair, medium hair, sun hat, brown headwear, brown eyes, eyeliner, khaki shirt, collared shirt, sleeves rolled up, cargo shorts, green shorts, bag strap, holding brush, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a desert excavation site with sand dunes in the same flat anime style, only a few large shapes, no small details`

## Спорт и хобби

### 46 · Малия, 24 — Серфингистка
Живёт на пляже, ловит волны и не помнит, какой сегодня день.
**В игре:** новая — «на волне»: скользит мимо колкостей (отшучивается).
**Анкета:** «Встретимся на рассвете. Позже нельзя: волна не ждёт.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 24-year-old adult Native Hawaiian woman, a surfer. She is a sunny, natural beauty with a wide smile and a strong swimmer's figure. Average height with a swimmer's build: broad shoulders, strong arms and narrow hips, deep golden-brown skin. Big dark eyes, strong brows, a wide warm smile. Long wavy dark-brown hair, wet and swept back. Wearing a turquoise long-sleeve rash guard and white board shorts. Standing next to a tall white surfboard with a single orange stripe, one arm wrapped around it. Carefree sunny laugh. Turquoise, white and orange palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, toned, broad shoulders, dark skin, brown hair, long hair, wavy hair, wet hair, slicked back hair, black eyes, thick eyebrows, rash guard, aqua shirt, long sleeves, white shorts, surfboard, laughing, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a sunny beach with big waves in the same flat anime style, only a few large shapes, no small details`

### 47 · Яра, 28 — Боксёрша
Чемпионка области, удар правой — как приговор. Нежная — после третьего раунда.
**В игре:** новая — «нокаут»: в точку 20%.
**Анкета:** «Разобьёшь мне сердце — разобью тебе нос. Шучу. Наверное.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 28-year-old adult Afro-Cuban woman, a boxer. She is a fierce, striking beauty with a strong jaw and a compact muscular figure. Medium height with a compact muscular build, defined arms and abs, warm brown skin. Strong jaw, fierce dark eyes, a small scar through one eyebrow. Black hair in tight cornrows ending in a long braid. Wearing a red sports bra, black boxing shorts with a white waistband and red boxing gloves. Standing in a fighting stance with her gloves raised. Fierce focused smirk. Red, black and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, muscular female, abs, toned, dark skin, black hair, cornrows, braided ponytail, scar on face, black eyes, red sports bra, boxing gloves, red gloves, black shorts, fighting stance, smirk, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a boxing gym with a ring in the same flat anime style, only a few large shapes, no small details`

### 48 · Тэсс, 22 — Скейтерша
Катается с утра до ночи, локти в пластырях, на свидание приедет на доске.
**В игре:** новая — «темп»: проносится мимо (скорость).
**Анкета:** «Научу кататься. Если упадёшь — сделаю вид, что не снимала.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 22-year-old adult mixed-race woman, a skateboarder. She is a cute, cheeky beauty with freckles and a skinny athletic figure. Short and skinny with long thin legs and a boyish build, light brown skin with dark freckles across her nose. Big round brown eyes, a wide mischievous grin. Curly brown hair in two big afro puffs on top of her head. Wearing an oversized plain lemon-yellow T-shirt and baggy light-blue jeans, a band-aid on her elbow. Holding a skateboard under one arm. Cheeky playful grin. Lemon yellow, light blue and black palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, short, skinny, long legs, dark skin, freckles, brown hair, curly hair, afro puffs, brown eyes, yellow shirt, oversized shirt, baggy pants, jeans, bandaid, holding skateboard, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a skate park with ramps in the same flat anime style, only a few large shapes, no small details`

### 49 · Рин, 25 — Косплеерша
Шьёт костюмы по полгода и меняет образ быстрее, чем ты запоминаешь её имя.
**В игре:** новая — «в образе»: прячется за ролью (отшучивается).
**Анкета:** «Сегодня я эльфийская волшебница. Кем буду завтра — зависит от тебя.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 25-year-old adult Thai woman, a cosplayer in her own original costume. She is a cute, playful beauty with a heart-shaped face and a slim curvy figure. Average height with a slim curvy build, light tan skin. Heart-shaped face, big eyes with bright violet colored contact lenses, bold cosplay makeup. A long straight mint-green wig with blunt bangs and pointed fake elf ears. Wearing an original fantasy mage costume: a short white robe with gold trim, wide sleeves and a small white cape. Holding a simple handmade wooden staff with a round crystal on top. Dramatic heroic pose with a cheeky smile. Mint green, white and gold palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slim, curvy, tan, green hair, long hair, straight hair, blunt bangs, wig, purple eyes, pointy ears, cosplay, white robe, gold trim, wide sleeves, cape, holding staff, smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a convention hall with simple colored banners in the same flat anime style, only a few large shapes, no small details`

## Ради шутки

### 50 · Зарина, 30 — Тарологиня
Раскладывает таро на завтрак, на свидание и на тебя. Ретроградный Меркурий — уважительная причина не прийти.
**В игре:** новая — «карты сказали»: сбивает с толку (оглушение).
**Анкета:** «Карты сказали, что ты напишешь. Не подводи карты.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 30-year-old adult Uzbek woman, a tarot reader and astrologer. She is a mysterious, enchanting beauty with dark smoky eyes and a curvy hourglass figure. Average height with a curvy hourglass figure, light olive skin. Dark smoky eyes with gold eyeliner, thick dark brows, dark lips. Very long straight black hair with a middle part and a thin gold chain headpiece. Wearing a flowing dark purple wrap blouse with wide bell sleeves and a few gold bangles. Fanning three large tarot cards with simple moon and star pictures in one hand. Mysterious knowing smile, eyes half-closed. Deep purple, gold and black palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, curvy, tan, black hair, very long hair, straight hair, parted hair, head chain, black eyes, eyeliner, purple shirt, wide sleeves, bracelet, holding card, tarot, light smile, half-closed eyes, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a dim fortune teller room with candles and a crystal ball in the same flat anime style, only a few large shapes, no small details`

### 51 · Люся, 29 — Кошатница
Пять котов, и все спят на её подушке. Ты будешь шестым — по старшинству.
**В игре:** новая — «царапается»: язвительна (шипы).
**Анкета:** «Мои коты должны тебя одобрить. Это сложнее, чем понравиться мне.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 29-year-old adult Finnish woman, a devoted cat lady. She is a cute, cozy beauty with a round face and a soft plump figure. Short with a soft plump figure, very pale skin with rosy cheeks. Round face, big sleepy hazel eyes. Fluffy shoulder-length ginger hair with blunt bangs. Wearing an oversized fuzzy pastel-pink cardigan over a white T-shirt and grey pajama trousers. Holding a big fat orange cat in her arms; the cat looks annoyed. Blissful cozy smile. Pastel pink, grey and orange palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, short, plump, pale skin, blush, orange hair, medium hair, blunt bangs, brown eyes, pink cardigan, oversized clothes, white shirt, pajamas, grey pants, holding cat, orange cat, smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a cozy apartment with a cat tree in the same flat anime style, only a few large shapes, no small details`

### 52 · Стелла, 27 — Крипто-трейдерша
Три телефона, четыре монитора и ноль сна. «Покупай на просадке» — её жизненное кредо.
**В игре:** новая — «ликвидность»: твои монеты — её монеты (кража).
**Анкета:** «Вложусь в тебя надолго. Если не обвалишься.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 27-year-old adult Israeli woman, a crypto trader. She is a sharp, energetic beauty with intense eyes and a tall slim figure. Tall and slim, tan olive skin. Sharp intense dark eyes, dark brows. Straight shoulder-length split-dyed hair: the left half black, the right half neon green. Wearing a black puffer vest over a plain white crop top, black joggers and a chunky gold chain. Holding a smartphone in each hand. Hyper-focused excited grin. Black, neon green and gold palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slim, tan, split-color hair, black hair, green hair, medium hair, straight hair, black eyes, black vest, down vest, white shirt, crop top, black pants, gold chain, holding phone, grin, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a dark room with trading screens in the same flat anime style, only a few large shapes, no small details`

### 53 · Варя, 24 — Эко-активистка
Спасает планету, не ест мясо и обязательно спросит, на чём ты приехал.
**В игре:** новая — «осадочек»: стыдит за пластиковый стаканчик (яд).
**Анкета:** «Приходи пешком — и у нас всё получится.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 24-year-old adult Dutch woman, an eco activist. She is a fresh, natural beauty with a long face and a tall lanky figure. Tall and lanky with long arms, light skin with rosy cheeks and no makeup. Long face, big blue-green eyes, natural thick brows. Straw-blonde blunt bob with blunt bangs. Wearing a moss-green linen jumpsuit with rolled sleeves and a canvas tote bag on her shoulder. Holding a small potted seedling in both hands. Earnest determined look with a small smile. Moss green, natural canvas and straw blonde palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slim, light skin, blush, blonde hair, short hair, bob cut, blunt bangs, green eyes, green jumpsuit, sleeves rolled up, tote bag, holding plant, potted plant, determined, smile, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a green community garden in the same flat anime style, only a few large shapes, no small details`

### 54 · Глаша, 26 — Фермерша
Встаёт в пять, доит коз и знает каждую курицу по имени. Курицу Клаву берёт на свидания.
**В игре:** новая — «деревенское здоровье»: реген.
**Анкета:** «Если Клава тебя не клюнет — ты мне подходишь.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 26-year-old adult Ukrainian woman, a farmer. She is a hearty, rosy-cheeked beauty with a round face and a strong curvy figure. Average height with a strong sturdy curvy build, wide hips and strong arms, sun-kissed light skin. Round face with rosy apple cheeks, big warm brown eyes. Thick wheat-blonde hair in a low ponytail under a plain red kerchief tied on her head. Wearing blue denim overalls over a plain white short-sleeve shirt. Holding a plump white hen under one arm. Hearty cheerful laugh. Denim blue, red and white palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, curvy, wide hips, toned, light skin, blush, blonde hair, low ponytail, head scarf, red headwear, brown eyes, overalls, denim overalls, white shirt, holding animal, chicken, laughing, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a farmyard with a red barn in the same flat anime style, only a few large shapes, no small details`

## Постарше

### 55 · Жанна, 45 — Разведённая миллионерша
Отсудила у бывшего полкомпании и яхту. Теперь ищет того, с кем будет весело.
**В игре:** новая — «видала и получше»: самолюбие 40.
**Анкета:** «Деньги у меня есть. Ищу того, с кем не скучно их тратить.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A stunning 45-year-old adult Pakistani woman, a glamorous divorced millionaire. She is a stunning mature beauty with elegant features and a curvy figure. Average height with a mature curvy figure and full hips, warm brown skin. Elegant mature face with subtle smile lines, sharp winged eyeliner, glossy mauve lips. Voluminous shoulder-length silver-grey waves. Wearing a cobalt-blue silk wrap dress, large gold hoop earrings and a chunky gold necklace. Dangling a set of yacht keys from one finger. Amused confident smirk. Cobalt blue, gold and silver palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, mature female, curvy, wide hips, dark skin, grey hair, medium hair, wavy hair, big hair, eyeliner, brown eyes, blue dress, wrap dress, hoop earrings, gold necklace, holding key, smirk, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a luxury yacht deck with the sea in the same flat anime style, only a few large shapes, no small details`

## Аниме-архетипы

### 56 · Алиса, 23 — Цундере
«Не подумай ничего такого!» — и краснеет до ушей. Злится, когда ты ей нравишься.
**В игре:** новая — «язва»: ругается — значит, нравишься (шипы).
**Анкета:** «Я не для тебя анкету заполняла! Просто… было скучно.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 23-year-old adult Swedish woman, a classic tsundere. She is a very pretty, fiery beauty with sharp upturned eyes and a slim athletic figure. Average height, slim and athletic, fair skin with a strong blush. Sharp upturned blue eyes, a small pout. Long straight honey-blonde hair in a high side ponytail tied with a red ribbon. Wearing a red leather jacket over a plain white crop top and high-waisted black jeans. Arms crossed, head turned slightly away while her eyes glance at the viewer. Angry blushing pout. Red, white and black palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slim, fair skin, blush, blonde hair, long hair, side ponytail, hair ribbon, red ribbon, blue eyes, tsurime, red jacket, leather jacket, white crop top, black jeans, crossed arms, pout, tsundere, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a city street with a vending machine in the same flat anime style, only a few large shapes, no small details`

### 57 · Снежана, 26 — Кудере
Говорит мало и без эмоций, но помнит каждое твоё слово. Улыбается раз в год — и это событие.
**В игре:** новая — «ледяное молчание»: лишает дара речи (оглушение).
**Анкета:** «Ок. В семь. Не опаздывай.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 26-year-old adult Yakut woman, a quiet kuudere. She is a cold, elegant beauty with a calm face and a tall slim figure. Tall and slim with long limbs and a very straight posture, very fair cool-toned skin. Calm expressionless face, half-lidded pale grey eyes, a small mouth. Long straight pale icy blue-grey hair in a hime cut with blunt bangs and cheek-length sidelocks. Wearing a long buttoned white wool coat and a pale blue scarf. Holding an open paperback book at chest height in one hand, the other hand in her coat pocket. Deadpan expression with an almost invisible smile. White, ice blue and silver-grey palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, tall female, slim, pale skin, light blue hair, long hair, straight hair, hime cut, blunt bangs, sidelocks, grey eyes, half-closed eyes, expressionless, kuudere, white coat, long coat, blue scarf, holding book, open book, hand in pocket, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a snowy park with bare trees in the same flat anime style, only a few large shapes, no small details`

### 58 · Женя, 21 — Генки
Батарейка на ножках: сто идей в минуту, обнимается при встрече и тащит тебя в караоке.
**В игре:** новая — «болтушка»: говорит на 35% чаще (темп).
**Анкета:** «Пойдём на каток! Потом в караоке! А потом… ну, придумаем!»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A pretty 21-year-old adult Malaysian Chinese woman, an endlessly cheerful genki girl. She is a very pretty, bubbly beauty with big bright eyes and a small sporty figure. Short with a small sporty build and strong legs, light warm skin with rosy cheeks. Round face, big bright brown eyes, a huge open-mouthed smile. Short choppy bright orange hair with three colorful hair clips. Wearing an oversized white windbreaker with orange and teal color blocks and denim shorts. Giving a big double thumbs up. Bursting with energy. Orange, white and teal palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, short, toned, fair skin, blush, orange hair, short hair, hairclip, multiple hairclips, brown eyes, white jacket, windbreaker, denim shorts, double thumbs up, smile, open mouth, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a bright amusement park in the same flat anime style, only a few large shapes, no small details`

### 59 · Мэри, 22 — Гяру
Загар, длинные ногти, громкий смех и бесконечное «ваще». Добрее, чем кажется.
**В игре:** новая — «тусовка до утра»: подпитка.
**Анкета:** «Будет весело — я вся твоя. Не будет — всё равно напишу, но позже.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 22-year-old adult Japanese woman, a gyaru. She is a flashy, glamorous beauty with big lashes and a curvy long-legged figure. Average height, slim and curvy with long legs, deep golden tan skin. Big eyes with heavy lashes, glossy pink lips, long decorated pink nails. Very long straight bleached-blonde hair with a side-swept fringe, a big hot-pink scrunchie on her wrist. Wearing a fuchsia crop top and a white denim mini skirt. Holding up a phone in a pink case as if taking a selfie, the other hand making a peace sign next to her face. Playful wink with her tongue out. Fuchsia, white and blonde palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, gyaru, curvy, long legs, tan, blonde hair, very long hair, straight hair, swept bangs, scrunchie, long fingernails, pink nails, pink crop top, white skirt, denim skirt, holding phone, selfie, v, one eye closed, tongue out, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a city street at night with bright shop windows in the same flat anime style, only a few large shapes, no small details`

### 60 · Аделаида, 24 — Оджо-сама
Наследница старой династии: локоны-спирали, веер и смех «о-хо-хо». Никогда не была в метро.
**В игре:** новая — «голубая кровь»: самолюбие и отшучивается веером.
**Анкета:** «Вы мне неинтересны. Но можете попытаться ещё раз завтра в пять. Чай за мой счёт.»

**Prompt**
```
2D anime illustration in the style of a TV anime screencap and a dating-sim character sprite, not realistic. Stylized adult anime proportions; height and body type exactly as described below. A very attractive woman with a beautiful stylized anime face: large expressive eyes, a small nose drawn with a single line, a small mouth. Hard cel shading with one flat shadow tone per color and crisp shadow edges, flat colors with no gradients, consistent bold clean outlines of even thickness around every shape. Hair drawn as a few big solid clumps with a clean closed outline. Matte colors, limited palette, minimal detail, confident flattering pose. A beautiful 24-year-old adult Austrian woman, a haughty aristocratic heiress. She is a dazzling aristocratic beauty with a porcelain face and an elegant slim figure. Average height, slim with a narrow waist and an elegant upright posture, porcelain skin. Haughty upturned deep blue eyes, a small proud mouth. Long golden-blonde hair in big spiral ringlet curls with a big black bow on top. Wearing an elegant royal-purple velvet dress with a white high collar and puffed sleeves. Holding a closed folding fan near her chin. Haughty smug laugh, nose slightly raised. Royal purple, white and gold palette. Solo, front view, facing the viewer and looking at the viewer, centered, cowboy shot from mid-thigh up, standing, plain flat light grey background with nothing else, portrait orientation 2:3. Do not draw any text, letters, logos or floating symbols anywhere in the image. Do not draw loose floating hair strands, extra fingers or deformed objects in her hands.
```
**Tags**
```
best quality, anime screencap, anime coloring, flat color, cel shading, simple shading, thick lineart, 1girl, solo, adult, beautiful woman, pretty face, attractive, slim, pale skin, blonde hair, long hair, drill hair, ringlets, hair bow, black bow, blue eyes, purple dress, velvet dress, high collar, puffy sleeves, holding fan, folding fan, smug, laughing, looking at viewer, front view, cowboy shot, standing, simple background, grey background
```
**Фон для анкеты:** `simple flat-colored background of a palace garden with a tea table in the same flat anime style, only a few large shapes, no small details`
