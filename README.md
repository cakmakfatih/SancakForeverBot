# SancakForeverBot

Updated **ForeverBotsPanel** (`v2.11.0`) client add-on for **PlayerbotV2** on WoW Forever (`1.60`).

- [Features & Updates](#features--updates)
- [Installation](#installation)
- [Türkçe Bot Komutları Rehberi](#türkçe-bot-komutları-rehberi)
- [Credits & Upstream](#credits--upstream)
- [License](#license)

## Features & Updates

- Full **PlayerbotV2** control panel and movable mini bar (`/fbp`): group orders, formations & spacing, tank/raid markers, per-bot controls, macros & keybinds, group quests, inventory/equipment, professions, and a live **Spells** tab.
- **Spells** tab inside `/fbp bots`: displays all active bot spells and active pet spells with exact Spell IDs, real tooltips, search/filter (`All` / `Bot` / `Pet`), one-click cast, right-click pet autocast toggle, and Shift-click ID printing.
- Full two-word character name (`FirstName LastName`) unit and roster matching (`UnitOf`, `UnitOfName`) for 3D models and group lookups.
- Removed the **Alts** tab and header counter so player characters are never summoned as bots.
- Completely standalone — no companion add-on required.

## Installation

1. Download **`ForeverBotsPanel-2.11.0.zip`** from the [Releases](https://github.com/cakmakfatih/SancakForeverBot/releases/latest) page.
2. Extract the `ForeverBotsPanel` folder directly into:
   ```text
   <WoW Client>\_forever_\Interface\AddOns\
   ```
   Verify the final path looks like:
   ```text
   <WoW Client>\_forever_\Interface\AddOns\ForeverBotsPanel\ForeverBotsPanel.toc
   ```
3. Launch the game or run `/reload`. If the AddOns list marks it out of date, enable **Load out of date AddOns**.
4. Type `/fbp` in-game (or click the minimap button) to open the panel.

---

## Türkçe Bot Komutları Rehberi

Bu rehber, eklenti paneline (`/fbp`) ek olarak doğrudan sohbetten fısıltı, parti/raid sohbeti veya `.bot` komutlarıyla verebileceğiniz tüm yoldaş (companion) bot komutlarını kapsar.

> **Önemli Not (Ad Soyad):** İki kelimelik karakter adlarında fısıltı gönderirken botun tam adını yazın (ör. `/w Ignatius Dreadmore follow`).

### 1. Emir Vermenin 4 Yolu

| Yöntem | Kullanım Örneği | Açıklama |
|---|---|---|
| **Tek bota fısıltı** | `/w Ignatius Dreadmore stay` | Yalnızca adı yazılan bota emir gider. |
| **Parti / Raid sohbeti (herkese)** | `/p ;follow` veya `/p ;all: follow` | Partideki tüm botlara gider. |
| **Parti / Raid sohbeti (hedefli)** | `/p ;warlock: cast 5782` | Yalnızca belirli rol, sınıf, spec veya bota gider. |
| **Eklenti paneli** | `/fbp` · `/fbp bots` | Ana emir paneli ve detaylı Bot Penceresi (`Overview`, `Quests`, `Spec`, `Class`, `Spells`, çanta/ekipman). |

**Hedefleme önekleri (fısıltı veya `/p ;...` başında):**
`all:` · `squad:` · `here:` · `tank:` · `healer:` · `dps:` · `<sınıf>:` (`warlock:`, `priest:`, `warrior:` vb.) · `<spec>:` · `<Bot Adı Soyadı>:`

---

### 2. Yoldaş Çağırma ve Yönetim (`.bot`)

| Komut | Açıklama |
|---|---|
| `.bot list` | Sahip olduğunuz tüm yoldaşları (çevrimiçi / çevrimdışı) listeler. |
| `.bot call [ad]` | Kayıtlı yoldaşınızı oyuna sokar ve partinize çağırır. |
| `.bot summon [ad]` | Çevrimiçi yoldaşı yanınıza getirir. |
| `.bot dismiss [ad]` | Yoldaşı oyundan çıkarır (tercihleri, ekipmanı ve altını saklanır). |
| `.bot save` / `.bot unsave` | Yoldaşı kalıcı kadronuza kaydeder veya kaydı kaldırır. |
| `.bot rename <bot> <yeni ad>` | Çevrimdışı yoldaşınızın adını değiştirir. |
| `.bot surname <bot> <yeni soyad>` | Çevrimdışı yoldaşınızın soyadını değiştirir. |
| `.bot appearance <bot>` / `.bot randomize <bot>` | Çevrimdışı yoldaşın görünümünü değiştirir. |
| `.bot delete <bot>` | Kiralık yoldaşı kalıcı olarak siler. |

> Yoldaşlarınızı hanlardaki **Sellsword Captain** NPC'lerinden kiralayabilirsiniz. Oyundan çıktığınızda yoldaşlarınız da sizinle birlikte çıkış yapar ve tekrar giriş yaptığınızda partinize otomatik olarak geri döner.

---

### 3. Hareket, Takip ve Formasyon

| Komut | Açıklama |
|---|---|
| `follow` / `follow <isim>` | Sizi (veya belirtilen oyuncuyu) takip eder. |
| `unfollow` / `nofollow` | Takibi bırakır. |
| `stay` / `halt` | Bulunduğu yerde sabit durur. |
| `hold` / `resume` | Yerini tutar / normal davranışına geri döner. |
| `come` / `summon` | Yanınıza gelir. |
| `formation <tür>` | Dizilim seçer: `circle`, `arrow`, `line`, `wedge`, `column`, `none`. |
| `spread` / `tight` / `regroup` | Dağılır / sıkışır / yeniden toplanır. |
| `follow_distance <yd>` (veya `fd <yd>`) | Takip mesafesini ayarlar (ör. `fd 8`). |
| `mount` / `dismount` | Bineğe biner / iner. |
| `hearth` | Hearthstone kullanır. |
| `release` / `revive` | Ölü ise ruh bırakır / dirilir. |
| `unstuck` | Takılan botu kurtarır. |

---

### 4. Savaş, Büyü (`cast` / `spell`) ve Interrupt Kontrolü

| Komut | Açıklama |
|---|---|
| `attack` | Sizin seçili hedefinize saldırır. |
| `passive` / `stop` | Saldırıyı bırakıp pasif moda geçer. |
| `defensive` / `aggressive` | Savunma veya agresif savaş duruşuna geçer. |
| `flee` | Savaştan çekilir. |
| `pull [sn]` | Tank botun hedefi çekmesini sağlar. |
| `assist` / `focus <isim\|clear>` | Hedef yardımı veya focus hedef belirler. |
| `aoe on` / `aoe off` | Alan hasarı (AoE) büyülerinin kullanımını açar/kapatır. |
| `cast <büyü adı veya ID> [me\|target]` | Bota doğrudan büyü attırır (ör. `cast 5782`, `cast Fear`, `cast 17 me`). |
| `cast_all <büyü adı veya ID>` | Gruptaki o büyüyü bilen tüm botlara aynı anda attırır. |
| `spell <büyü adı veya ID>` | Botun o büyüyü bilip bilmediğini ve tam Spell ID'sini söyler. |
| `cdwait <büyü ID>` | Büyünün bekleme süresini (cooldown) gösterir. |
| `interrupt` | Hedefe anında manuel interrupt atar (mevcut sınıf/pet yeteneğiyle). |
| `interrupt off` / `interrupt on` / `interrupt status` | Botun **kendi kendine otomatik interrupt** atmasını kapatır/açar (tüm sınıflar + Felhunter dahil). |
| `interrupt_all off` / `interrupt_all on` (veya `/p ;no interrupt`) | Gruptaki tüm botların otomatik interrupt'ını kapatır/açar. |
| `heal` / `dispel` / `buff` | Acil şifa, dispel veya buff ister. |
| `cancelaura <büyü ID>` | Botun üzerindeki belirli bir buff/aurayı kaldırır. |

---

### 5. Pet ve Demon Kontrolü

| Komut | Açıklama |
|---|---|
| `pet` | Aktif pet durumunu raporlar. |
| `pet on` / `pet off` | Petin çağrılı kalmasını sağlar veya gönderip kapalı tutar *(kalıcıdır)*. |
| `petattack` | Peti hedefinize saldırtır. |
| `petcast <büyü adı veya ID> [hedef]` | Pete doğrudan yetenek attırır (ör. `petcast Spell Lock`, `petcast 19244`). |
| `petauto <büyü> [on\|off]` | Pet yeteneğinin otomatik kullanımını (autocast) açar/kapatır *(ör. `petauto Spell Lock off`)*. |
| `petstance <durum>` | Pet duruşu: `passive`, `defensive`, `aggressive`, `stay`, `follow`. |
| `petdismiss` | Aktif peti gönderir. |
| `petname <yeni ad>` | Hunter petinin adını değiştirir. |
| `prefer demon <tür>` | Warlock'un tercih edeceği demon'ı kalıcı olarak sabitler: `imp`, `voidwalker`, `succubus`, `felhunter`, `auto`. |
| `stable [list\|swap\|summon\|abandon]` | Hunter ahır (stable) yönetimi. |
| `feed <item_id>` | Hunter petini besler. |

> **İpucu:** `/fbp bots` → botu seç → **`Class`** sekmesinden Demon / Pet seçimlerini tek tıkla; **`Spells`** sekmesinden de hem botun hem aktif petinin tüm büyülerini ID'leriyle görüp sağ tıkla pet autocast'ini değiştirebilirsiniz.

---

### 6. Sınıf Tercihleri (`prefer`), Rol, Spec ve CC Kısıtlama

Tercihler (`prefer`, `pet on/off`, `stealth on/off`) çıkış/giriş, `.bot dismiss` → `.bot call` ve sunucu yeniden başlatmalarında kalıcı olarak saklanır.

| Komut | Açıklama |
|---|---|
| `prefer` | Bota verilmiş mevcut kalıcı tercihleri listeler. |
| `prefer clear` | Tüm tercihleri temizleyip varsayılan plana döner. |
| `prefer blessing <might\|wisdom\|kings\|salvation\|light\|sanctuary\|auto>` | Paladin Blessing tercihi. |
| `prefer aura <devotion\|retribution\|concentration\|shadow\|frost\|fire\|sanctity\|auto>` | Paladin Aura tercihi. |
| `prefer earth\|fire\|water\|air <totem\|auto>` | Shaman totem tercihleri (ör. `prefer air windfury`). |
| `prefer aspect <monkey\|hawk\|cheetah\|pack\|wild\|auto>` | Hunter Aspect tercihi. |
| `prefer demon <imp\|voidwalker\|succubus\|felhunter\|auto>` | Warlock Demon tercihi. |
| `stealth on` / `stealth off` | Rogue Stealth (ve Sap) kullanımını açar/kapatır *(kalıcı)*. |
| `ritual <isim>` | Warlock Ritual of Summoning başlatır. |
| `soulstone [isim]` | Warlock Soulstone basar. |
| `portal <şehir>` | Mage portal açar (`stormwind`, `ironforge`, `darnassus`, `orgrimmar`, `undercity`, `thunder bluff`). |
| `setrole <tank\|healer\|dps\|clear>` | Botun grup rolünü belirler. |
| `setspec <id>` | Botun yetenek ağacını (spec) değiştirir. |
| `assign <işaret> [kill\|cc\|tank]` | Raid işareti atar (`skull`, `cross`, `moon`, `square`, `star`, `circle`, `diamond`, `triangle`). |
| `@<sınıf> no <cc>` | Belirli sınıfın tehlikeli CC büyüsünü kapatır (ör. `@warlock no fear`, `@mage no sheep`). |
| `@<sınıf> off cc` / `@<sınıf> on cc` | O sınıfın tüm CC büyülerini kapatır/açar. |

---

### 7. Çanta, Eşya Satma, Tamir, Takas ve Altın

| Komut | Açıklama |
|---|---|
| `inv` / `gear` | Çanta içeriğini veya giyili ekipmanları listeler. |
| `upgrades` / `upgrades apply` | Çantadaki daha iyi ekipmanları gösterir / giydirir. |
| `equip <item_id>` / `use <eşya>` | Belirtilen eşyayı giyer veya kullanır. |
| `loot` / `loot all` | Normal Need/Greed kurallarına döner veya gri dahil her şeyi lootlamasını ister. |
| `sell grey` (veya `sell junk`) | Seçili satıcıya (veya 60 yd içindeki en yakın satıcıya) gri/çöp eşyaları satar. |
| `sell [Eşya Linki]` / `sell <eşya adı>` | **Gri olmayan** belirli bir eşyanın çantadaki tüm stack'lerini satıcıya satar *(üzerindeki giyili eşyaları satmaz)*. |
| `sell <bag> <slot> [adet]` | Seçili satıcıya belirli çanta/slottan istenen adette satar. |
| `repair` | Yakındaki tamircide ekipmanını tamir ettirir. |
| `buyfood` / `buypot` / `buybandage` / `buy <id> [adet]` | Seçili satıcıdan yiyecek, iksir, bandaj veya belirtilen eşyayı alır. |
| `money` / `gold` | Botun toplam parasını, **çekilebilir kazancını** ve **korunan başlangıç rezervini** gösterir. |
| `trade me [Eşya Linki veya ad]` | Bot sizinle ticaret penceresi açar ve istediğiniz eşyayı koyar. |
| `trade me gold` / `trade me <miktar>g` | Botun başlangıç operasyon rezervinin **üstünde kazandığı** altını ticaret ile size verir *(botun kendi başlangıç rezervi korunur, çekilemez)*. |
| `auction sell <item_id> <fiyat>` | Seçili Auctioneer üzerinden açık artırmaya koyar (ör. `auction sell 2589 1g50s`). |
| `gbank deposit\|withdraw <miktar>` | Yakındaki Guild Bank'a para yatırır veya çeker. |

---

### 8. Meslekler (`train`, `unlearn`, `craft`)

| Komut | Açıklama |
|---|---|
| `skills` / `recipes` | Botun mevcut meslek seviyelerini ve bildiği tarifleri listeler. |
| `train` | Seçili sınıf veya meslek eğitmeninden yeni meslek / yetenek / tarif öğrenir *(birincil meslek sınırı: 2)*. |
| `unlearn <meslek>` (veya `forget <meslek>`) | Mevcut birincil mesleği bırakır, böylece eğitmenden yeni meslek öğrenebilirsiniz *(ör. `unlearn herbalism`, `unlearn mining`)*. |
| `craft <tarif veya eşya> [xAdet]` | Bildiği tarifi üretir (ör. `craft water x20`, `craft Heavy Runecloth Bandage x5`). |

---

### 9. Görevler (`quests`)

| Komut | Açıklama |
|---|---|
| `quests` (veya `ql`) | Botun aktif görevlerini ve ilerlemesini listeler. |
| `accept` / `accept all` | Seçili NPC'den görev alır. |
| `turn in` | Seçili NPC'ye tamamlanmış görevleri teslim eder. |
| `share` / `qshare <quest_id>` | Botun görevlerini partiyle paylaşır. |
| `drop <görev>` / `abandon <quest_id>` | Belirtilen görevi iptal eder. |
| `bind` | Seçili han sahibine (Innkeeper) Hearthstone bağlar. |

---

### 10. Toplu Parti/Raid Komutları (`_all`)

Parti/raid sohbetinde veya tek bir bota fısıltıyla tüm gruba uygulanabilir:

- **Hareket:** `come_all` · `stay_all` · `follow_all` · `unfollow_all` · `resume_all` · `mount_all` · `dismount_all` · `hearth_all` · `release_all` · `revive_all` · `dismiss_all` · `fd_all <yd>`
- **Savaş:** `stop_all` · `cast_all <id>` · `aoe_all on|off` · `interrupt_all on|off` · `setrole_all <rol>` · `cancelaura_all <id>`
- **Şehir & Bakım:** `repair_all` · `sell_all` · `train_all` · `buyfood_all` · `buypot_all` · `buybandage_all` · `buyall_all` · `upgrades_all apply`
- **Durum Özeti:** `where_all` · `state_all` · `gold_all` · `dur_all` · `dashboard`

---

### 11. Hızlı Bilgi Komutları

`who` (seviye/sınıf/rol/aktivite) · `stats` (can/mana/ilvl/istatistik) · `xp` · `dur` (dayanıklılık) · `where` (konum) · `cooldowns` · `auras` · `rep` · `help` · `commands`

---

## Credits & Upstream

This repository builds directly on upstream PlayerbotV2 add-ons:

- **Tempritscher (Oxide)** — `ForeverBotsPanel v2.11.0` ([Discord](https://discord.gg/QJBM6tR3E4))
- **Karrz** — original `ForeverBots` components and [ForeverCore](https://github.com/Karrz1/ForeverCore)

## License

Released under **GPL-2.0**, matching upstream `ForeverBots` and `ForeverCore`. See [LICENSE](LICENSE).
