# 🍳 Restaurant City — Comprehensive Source Code Review

## Tổng Quan / Overview

**Restaurant City** là một game xã hội nổi tiếng trên Facebook, phát triển bởi **Playfish** (sau thuộc **EA**). Bộ source này chứa game client (Flash/SWF) và toàn bộ dữ liệu cấu hình game dưới dạng XML nén zlib.

| Thông tin | Chi tiết |
|-----------|---------|
| **Platform** | Adobe Flash (SWF) |
| **Nhà phát triển** | Playfish / EA |
| **Thể loại** | Social Simulation / Restaurant Management |
| **Ngôn ngữ hỗ trợ** | English |
| **Thư mục gốc** | [RestaurantCity](file:///.) |

---

## Cấu Trúc Dự Án / Project Structure

```
RestaurantCity/
└── bin-xml/
    ├── ── SWF Files (Game Client) ──
    │   ├── Game[1].swf              (1.8 MB) — Game client chính
    │   ├── GameAssets[1].swf         (6.9 MB) — Asset đồ họa chính (sprites, UI)
    │   ├── GameAssetsStreet[1].swf   (1.1 MB) — Asset cho giao diện phố
    │   ├── GameExtra[1].swf          (4.1 MB) — Asset bổ sung
    │   ├── preloadAssets[1].swf      (131 KB) — Asset loading screen
    │   ├── GameAvatars[1].swf        (2.1 MB) — Avatar/nhân vật 3D
    │   ├── GameAvatarV1Textures[1].swf (726 KB) — Texture avatar V1
    │   ├── GameAvatarV2Textures[1].swf (1.3 MB) — Texture avatar V2
    │   ├── GameAvatarV3Textures[1].swf (1.1 MB) — Texture avatar V3
    │   └── GameAvatarV4Textures[1].swf (825 KB) — Texture avatar V4
    │
    ├── ── Data Files (Zlib-compressed XML) ──
    │   ├── recipe[1].bin       → XML công thức nấu ăn
    │   ├── ingredient[1].bin   → XML nguyên liệu
    │   ├── restaurant[1].bin   → XML vật phẩm trang trí
    │   ├── front[1].bin        → XML mặt tiền nhà hàng
    │   ├── avatar[1].bin       → XML tùy chỉnh nhân vật
    │   ├── model[1].bin        → XML animation 3D (COLLADA)
    │   ├── perk[1].bin         → XML buff/perk
    │   ├── quiz[1].bin         → XML câu đố ẩm thực
    │   ├── lang_en[1].bin      → XML chuỗi ngôn ngữ tiếng Anh
    │   ├── newsletter[1].xml   → XML tin tức (nhị phân/bị lỗi)
    │   └── resconfig[1].xml    → XML cấu hình tài nguyên
    │
    └── ── Config Files ──
        ├── challenge[1].bin    → Dữ liệu thử thách
        ├── appointment[1].bin  → Dữ liệu lịch hẹn
        └── front[1].bin        → Dữ liệu mặt tiền
```

---

## Phân Tích Chi Tiết Từng File Dữ Liệu

### 1. 🍲 Recipe (Công thức nấu ăn) — `recipe[1].bin`

> [!IMPORTANT]
> Đây là **core gameplay** — hệ thống nấu ăn quyết định tiến trình game.

**Tổng cộng: ~131 công thức** chia thành **4 loại (course)**:

| Course | Loại món | Ví dụ |
|--------|----------|-------|
| **Starter** | Khai vị | Garden Salad, Miso Soup, Spring Rolls |
| **Main** | Món chính | Roast Chicken, Fish & Chips, Steak |
| **Dessert** | Tráng miệng | Cheesecake, Crème Brûlée, Tiramisu |
| **Drink** | Đồ uống | Green Tea, Milkshake, Cappuccino |

**Mỗi recipe chứa:**
- `name` — Tên món
- `ingredients` — Danh sách nguyên liệu cần thiết (2-3 nguyên liệu)
- `level` — Cấp độ (level 1-10: Simple → Royal)
- `gp` — Gourmet Points nhận được

**Hệ thống level món ăn:**

| Level | Tên | GP |
|-------|-----|-----|
| 1 | Simple | 1.0 |
| 2 | Standard | 1.2 |
| 3 | Classic | 1.4 |
| ... | ... | ... |
| 10 | Royal | 2.8 |

---

### 2. 🥕 Ingredient (Nguyên liệu) — `ingredient[1].bin`

**Tổng cộng: ~62 nguyên liệu** với hệ thống độ hiếm:

| Rarity | Nghĩa | Ví dụ |
|--------|--------|-------|
| 0 | Phổ biến | Tomato, Rice, Flour, Egg |
| 1 | Thường | Chicken, Cheese, Potato |
| 2 | Không phổ biến | Salmon, Olive, Saffron |
| 3 | Hiếm | Truffle, Lobster |

**Thuộc tính mỗi nguyên liệu:**
- `name` / `iconName` — Tên và icon
- `rarity` — Độ hiếm (0-3)
- `locked` — Có bị khóa không (cần mở bằng cách đặc biệt)
- `cashIngredient` — Cần Playfish Cash để mua

---

### 3. 🏠 Restaurant Items (Vật phẩm nhà hàng) — `restaurant[1].bin`

> [!TIP]
> File lớn nhất — 722 dòng XML chứa **hàng trăm vật phẩm** chia **15+ nhóm**.

| Nhóm (Group) | Số lượng | Mô tả |
|--------------|----------|-------|
| **Wall Decoration** | ~40 items | Tranh, gương, đèn tường, giấy phép kinh doanh, đồng hồ |
| **Door** | ~25 items | Cửa ra vào các kiểu |
| **Decor** | ~200+ items | Cây cảnh, bể cá, lò sưởi, bình hoa, đèn, piano, v.v. |
| **Table** | ~50 items | Bàn gỗ, bàn kính, bàn Trung Hoa, bàn Valentine |
| **Chair** | ~46 items | Ghế gỗ, ghế sofa, ghế Gothic, ghế theme |
| **Functional** | ~40 items | Máy game, toilet, bồn rửa, jukebox, tượng đặc biệt |
| **Floor Tile** | ~55 tiles | Gạch lát sàn các kiểu |
| **Wallpaper** | ~49 wallpapers | Giấy dán tường |
| **Kitchen Appliance** | ~14 items | Bếp, tủ lạnh, máy pha đồ uống |
| **Outdoor** | ~22 items | Cây cối, hoa, bụi cây cho khu vực ngoài trời |
| **Wall** | 2 items | Tường cơ bản |
| **Award** | ~45 trophies | Giải thưởng thành tích (Bronze/Silver/Gold) |
| **Music** | 5 bài | Nhạc nền nhà hàng |
| **Visit** | 9 events | Sự kiện khi thăm bạn bè (cháy, rò nước, skunk) |
| **Outside Area** | 7 levels | Mở rộng khu vực ngoài nhà hàng |
| **Delivery Bike** | 6 loại | Xe giao hàng |

**Đặc điểm vật phẩm:**
- Một số yêu cầu **Playfish Cash** (tiền thật) thay vì coin
- Nhiều item có thuộc tính `invisible="true"` — ẩn khỏi shop (event/limited)
- Item chức năng có `operateTimePercentage` — giảm thời gian chế biến
- Có hệ thống **event items**: Halloween (Gothic, Pumpkin), Christmas (Festive, Gingerbread, Ice), Valentine (Hearts, Rose), Chinese New Year (Dragon, Tiger)

---

### 4. 🏗️ Front (Mặt tiền nhà hàng) — `front[1].bin`

**~376 dòng** chứa các vật phẩm trang trí mặt ngoài nhà hàng:

| Loại | Ví dụ |
|------|-------|
| Window | Simple Window, Round Window, French Window |
| Door | Wooden Door, Glass Door, Japanese Door |
| Roof Tile | Red Tiles, Blue Tiles, Snow Tiles |
| Wall/Exterior Tile | Brick, Stone, Bamboo, Egyptian |
| Banner/Sign | Neon Signs, Banners |
| Outdoor Street | Benches, Lamps, Mailboxes, Trees |
| Special | Halloween, Christmas, Valentine decorations |

---

### 5. 👤 Avatar (Tùy chỉnh nhân vật) — `avatar[1].bin`

**~288 dòng** với hệ thống tùy chỉnh chi tiết:

| Phần | Loại | Số lượng |
|------|------|----------|
| **Pants** | Quần | ~20 kiểu (Jeans, Shorts, Formal..) |
| **Skirt** | Váy | ~15 kiểu |
| **Shirt** | Áo | ~25 kiểu |
| **Hat** | Mũ/Phụ kiện đầu | ~20 kiểu |
| **Hair** | Kiểu tóc | ~15 kiểu cho cả nam/nữ |
| **Eyes** | Mắt | ~10 kiểu |
| **Mouth** | Miệng | ~8 kiểu |
| **Eyebrows** | Lông mày | ~8 kiểu |
| **Facial Feature** | Đặc điểm gương mặt | ~5 kiểu (nốt ruồi, tàn nhang) |
| **Beard** | Râu | ~5 kiểu |
| **Skin Color** | Màu da | ~10 tông |
| **Hair Color** | Màu tóc | ~10 tông |

---

### 6. 🎭 Model (Animation 3D) — `model[1].bin`

File **lớn nhất** (800+ dòng) — chứa dữ liệu animation ở định dạng **COLLADA XML**.

**Cấu trúc bone (xương):**
```
Bip01 (root)
├── Bip01_Pelvis
│   └── Bip01_Spine
│       ├── Bip01_L_Thigh → L_Calf → L_Foot → L_Toe
│       ├── Bip01_R_Thigh → R_Calf → R_Foot → R_Toe
│       └── Bip01_Spine1
│           ├── Bip01_L_UpperArm → L_Forearm → L_Hand
│           ├── Bip01_R_UpperArm → R_Forearm → R_Hand
│           └── Bip01_Head
```

Sử dụng **Bezier interpolation** cho mượt mà, mỗi bone có transformation matrix theo timeline.

---

### 7. ⚡ Perk (Buff/Perk) — `perk[1].bin`

**~83 dòng** định nghĩa các buff áp dụng cho nhân viên/nhà hàng:

| Loại Perk | Ảnh hưởng | Ví dụ |
|-----------|-----------|-------|
| **Employee** | Buff cho nhân viên | Tăng năng lượng, tốc độ dọn dẹp |
| **Restaurant** | Buff cho nhà hàng | Tăng khách, tăng popularity |
| **CoinReward** | Buff thu nhập | Tăng coin/phía khách |
| **DemandReward** | Buff nhu cầu | Mở thêm slot khách |

**Mỗi perk có:**
- `cost` — Giá (coin hoặc cash)
- `duration` — Thời gian hiệu lực
- `type` — Loại buff
- `text` — Mô tả

---

### 8. 🧠 Quiz (Câu đố ẩm thực) — `quiz[1].bin`

**~80 câu hỏi** trắc nghiệm về thực phẩm, mỗi câu 3 đáp án:

| Chủ đề | Ví dụ câu hỏi |
|--------|---------------|
| Nguồn gốc món ăn | "Dim Sum originated from which country?" → China |
| Nguyên liệu | "What is Houmous made from?" → Chick Peas |
| Kỹ thuật nấu | "To blanch a vegetable means to?" → Boil and cool off quickly |
| Kiến thức chung | "Which is the most expensive spice?" → Saffron |
| Nhận diện thực phẩm | "What is this?" (kèm hình) → Leek, Dragon Fruit |

**Reward:** Mỗi câu trả lời đúng → nhận nguyên liệu (hầu hết là "Banana")

---

### 9. 🌐 Language (Ngôn ngữ) — `lang_en[1].bin`

**2,457 dòng** chứa **toàn bộ text hiển thị trong game** bằng tiếng Anh:

| Phân loại | Nội dung |
|-----------|---------|
| **Level Up Messages** | 25 level, mỗi level một thông báo đặc biệt |
| **UI Labels** | Nút bấm, tooltip, tiêu đề dialog |
| **Tutorial** | Hướng dẫn chơi game (5–6 bước) |
| **Error Messages** | Lỗi kết nối, giao dịch thất bại, v.v. |
| **Social/Feed** | Tin tức Facebook (share, invite, gift) |
| **Event Text** | Halloween, Christmas, Valentine, Chinese New Year |
| **Descriptions** | Mô tả vật phẩm, perk, achievement |
| **Trading System** | Giao dịch nguyên liệu giữa bạn bè |
| **Photo System** | Chụp ảnh và đăng lên Facebook album |

**Đặc biệt:** Sử dụng biến template (`%PlayerName%`, `%Level%`, `%DishName%`) và hỗ trợ HTML formatting (`<FONT COLOR=...>`, `<a href=...>`).

---

## Cơ Chế Game Chính / Core Game Mechanics

```mermaid
graph TD
    A[Player] -->|Thuê bạn bè| B[Nhân viên]
    B -->|Cook/Serve| C[Phục vụ khách]
    C -->|Earn| D[Coins + Gourmet Points]
    D -->|Mua| E[Trang trí nhà hàng]
    D -->|Level Up| F[Mở khóa nội dung mới]
    
    G[Quiz hàng ngày] -->|Trả lời đúng| H[Nguyên liệu]
    H -->|Kết hợp| I[Học công thức mới]
    I -->|Nâng cấp| J[Tăng GP món ăn]
    
    K[Trading] -->|Đổi với bạn bè| H
    
    L[Playfish Cash] -->|Mua premium| M[Items đặc biệt]
    M -->|Buff| N[Tăng hiệu quả nhà hàng]
```

---

## Hệ Thống Tiền Tệ / Economy

| Loại tiền | Cách kiếm | Dùng để |
|-----------|-----------|---------|
| **Coins** | Phục vụ khách, giúp bạn bè | Mua vật phẩm, mở rộng nhà hàng |
| **Playfish Cash** | Mua bằng tiền thật | Mua item premium, buff đặc biệt |
| **Gourmet Points** | Nấu ăn, nâng cấp món | Tăng level nhà hàng |

**Bảng giá mở rộng:**

| Khu vực | Giá | Level yêu cầu |
|---------|-----|---------------|
| 7×6 | 2,500 coins | Level 10 |
| 9×8 | 7,500 coins | Level 15 |
| 11×10 | 16,000 coins | Level 20 |
| 13×12 | 35,000 coins | Level 25 |
| 15×14 | 75,000 coins | Level 30 |
| 17×16 | 155,000 coins | Level 40 |
| 19×18 | 275,000 coins | Level 50 |

---

## Hệ Thống Thành Tích / Awards

**15 hạng mục**, mỗi hạng mục 3 cấp (Bronze / Silver / Gold):

| Hạng mục | Bronze | Silver | Gold |
|----------|--------|--------|------|
| Visiting | Tourist | Familiar Face | Socialite |
| Rating | Estate Agent | Evaluation Expert | Restaurant Critic |
| Spending | Spending Spree | Shopaholic | Big Spender |
| Gifting | Charitable Chum | Generous Gifter | Santa Claus |
| Outdoor Deco | DIY Expert | Exterior Decorator | Grand Architect |
| Indoor Deco | Modernizer | Feng Shui Expert | Interior Designer |
| Fashion | Bling! | Trendsetter | Fashion Icon |
| Trash | Trash Talker | Rubbish Raider | Garbage Guru |
| Dishes | Classy Cook | Culinary Artist | Gourmet Chef |
| Trading | Barter Buddy | Sales Sage | Trading Expert |
| Gardening | Greenskeeper | First-Class Forester | Glorious Gardener |
| Plates | Head Waiter | Plate Prince | Washing Machine |
| Toilet | Plumb Role | Pipe Dreams | Drain Fame |
| Repair | Fixer | Repairman | Master Mechanic |
| Help | A Friend Indeed | Search And Rescue | Aide Of Honor |

---

## Sự Kiện Theo Mùa / Seasonal Events

| Event | Thời gian | Nội dung đặc biệt |
|-------|-----------|--------------------|
| 🎃 **Halloween** | Tháng 10 | Gothic Divider, Jar of Eyeballs, Evil Pumpkin, Gravestone, Zombie Customers |
| 🎄 **Christmas** | Tháng 12 | Festive Tree, Ice Sculpture, Snow Machine, Gingerbread items, Reindeer, Santa |
| 🎊 **New Year** | Tháng 1 | Golden Hat, Rockets, Glow Tubes |
| 🐉 **Chinese New Year** | Tháng 1-2 | Dragon Decor, Tiger/Tiger Cub, Fu Orange, Gold Ingot, Lucky items |
| 💕 **Valentine** | Tháng 2 | Heart Balloons, Rose items, Chocolate Fountain, Romantic decor |

---

## Nhận Xét Kỹ Thuật

> [!NOTE]
> **Định dạng dữ liệu:** Tất cả file [.bin](file:///bin-xml/quiz%5B1%5D.bin) là XML nén bằng **zlib deflate** (header `78 DA`). Để đọc, cần decompress bằng `zlib.decompress()`.

> [!TIP]
> **Kiến trúc client-server:**
> - **Client**: Flash SWF files xử lý rendering, UI, gameplay logic
> - **Data**: XML config files cho game content (được tải từ server)
> - **Server**: Không có trong source này (chạy trên server EA/Playfish)

> [!WARNING]
> **Thiếu trong bộ source:**
> - Server-side code (game logic phía server)
> - ActionScript source code (chỉ có SWF đã compile)
> - Database schema và API endpoints
> - Cấu hình server và deployment scripts

> [!CAUTION]
> **Hạn chế về Flash:**
> Bộ source sử dụng Adobe Flash (SWF), đã ngừng hỗ trợ vào **31/12/2020**. Để chạy game cần Flash Player emulator như **Ruffle** hoặc standalone Flash Player, nhưng khả năng tương thích có thể không hoàn toàn.

---

## Kết Luận

Bộ source này là **data package hoàn chỉnh** của Restaurant City, bao gồm:

- ✅ **Game client** (10 SWF files) — đã compile, không thể chỉnh sửa dễ dàng
- ✅ **Toàn bộ game content** (11 data files) — có thể mod/chỉnh sửa
- ✅ **Animation data** — skeletal animation 3D chi tiết
- ✅ **Localization** — hệ thống đa ngôn ngữ (hiện chỉ có English)
- ❌ **Không có source code** ActionScript gốc
- ❌ **Không có server** backend
- ❌ **Không có build system** hoặc development tools

Đây là bản snapshot từ client game, phù hợp để **nghiên cứu game design**, **mod dữ liệu**, hoặc **phát triển lại** game dựa trên cấu trúc dữ liệu đã phân tích.
