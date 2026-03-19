# 🍳 Restaurant City — Comprehensive Source Code Review

## Tổng Quan / Overview

**Game**: Restaurant City (Playfish / EA)  
**Version**: 0.9.143  
**Platform**: Adobe Flash (ActionScript 3 / SWF)  
**Stage**: 760×600 pixels  
**3D Engine**: Away3D (software renderer)  

Bộ source này chứa game client (Flash/SWF) và toàn bộ dữ liệu cấu hình game dưới dạng XML nén zlib. Game client được chia thành **10 module SWF** với tổng cộng **~1,500+ file ActionScript**.

---

## Cấu Trúc Dự Án / Project Structure

```
RestaurantCity/
└── bin-xml/
    ├── ── SWF Files (Game Client) ──
    │   ├── Game[1].swf              (1.8 MB) — Client cốt lõi (logic, Away3D, RPC, Facebook API)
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

**Hệ thống level món ăn:**
Từ Level 1 (Simple, 1.0 GP) đến Level 10 (Royal, 2.8 GP).

### 2. 🥕 Ingredient (Nguyên liệu) — `ingredient[1].bin`
**~62 nguyên liệu** với hệ thống độ hiếm (0-3: Phổ biến đến Hiếm). Hệ thống đánh dấu nguyên liệu cần thiết (truy thu hay khóa, `cashIngredient` mua bằng tiền Playfish).

### 3. 🏠 Restaurant Items (Vật phẩm nhà hàng) — `restaurant[1].bin`
> [!TIP]
> File dữ liệu lớn nhất — 722 dòng XML cấu hình hàng trăm vật phẩm chia hơn 15+ nhóm (Bàn, Ghế, Nhạc, Phông nền, Decoration, Arcade, v.v.). Mọi sự kiện giao dịch/thăm hỏi được mapping qua đây.

### 4. 🏗️ Front (Mặt tiền nhà hàng) — `front[1].bin`
**~376 dòng** chứa vật phẩm trang trí ngoại thất như Window, Door, Roof Tile, Billboard...

### 5. 👤 Avatar (Tùy chỉnh nhân vật) — `avatar[1].bin`
Hệ thống quần, áo, kiểu tóc, dáng mắt, màu da,... lên tới ~288 dòng cấu hình.

### 6. 🎭 Model (Animation 3D) — `model[1].bin`
File COLLADA XML cho xương và khung (root -> pelvis -> limbs) được thiết kế để Away3D render theo thời gian thực trước khi bake ra sprites 2D.

### 7. ⚡ Perk (Buff/Perk) — `perk[1].bin`
Định nghĩa buff: buff tăng tốc làm việc của employee, buff nhận xu thưởng, điểm thưởng.

### 8. 🧠 Quiz (Câu đố ẩm thực) — `quiz[1].bin`
Danh bạ 80+ câu đố hàng ngày về ẩm thực, thưởng item/chuối nếu giải đố thành công.

### 9. 🌐 Language (Ngôn ngữ) — `lang_en[1].bin`
Tất cả các text hiển thị trong game với HTML formatting và tham số truyền vào như `%PlayerName%`.

---

## Kiến Trúc Nền Tảng & Mã Nguồn (Architecture Deep Dive)

### Entry Point & Game Loop

```mermaid
graph TD
    A["Engine.as (extends PFEngine)"] -->|ADDED_TO_STAGE| B["init()"]
    B --> C["Initialize RPC, SocialNetwork, Billing"]
    B --> D["GameInitLoader"]
    D --> E["Load SWF assets + XML data"]
    D --> F["RPC: getServerTime, init, getUserProfile, getAllFriends"]
    E --> G["onGameInitComplete"]
    F --> G
    G --> H["GameWorld.start()"]
    H --> I["ENTER_FRAME → tick()"]
    I --> J["GameWorld.tick(dt)"]
    I --> K["worldContainer.tickBase(dt)"]
```

- **Engine.as**: File khởi chạy chính (entry point), kế thừa `PFEngine` (1 dạng singleton `MovieClip`). Quản lý stage, bàn phím và game loop chuẩn của frame.
- **GameInitLoader.as**: Hệ thống tải song song 7 module SWF, 13 file XML/Binary Data, kết nối Facebook API và RPC, báo `onGameInitComplete` khi xong.

### Core Game State — `GameWorld.as`

Đây là trái tim của game, quản lý toàn bộ các static entities:
- **Tải CSDL:** `ingredientItemDatabase`, `recipeItemDatabase`, `interiorItemDatabase`, v.v.
- **Biến Constants:** `MAX_DEMAND` (550), `COST_PER_DISH` (2), thẻ `MAX_OFFLINE_EARNING`.
- **Level thresholds:** Từ Level 1 (phòng 8x8, 2-3 nhân viên) lên Level 50+ (phòng 19x19, 9 nhân viên max).

### Player Data — `GameUser.as`
Quản lý profile của user (Coins, Playfish Cash, Gourmet Points, Employees array, Avatar settings, vườn cây). Nó sử dụng `ProtectedInt` để chống hack cho các mốc quan trọng.

---

## Game Subsystems (Các Phân Hệ Nguồn)

### Employee Subsystem (Hệ Thống Nhân Viên)
- Các file `GameUserEmployee.as`, `ChefActor.as`, `Waitor.as`.
- Nhân viên có hệ thống chịu mỏi (Fatigue); Max workload là 4 giờ thực.
- **Đầu Bếp (`ChefActor`)**: Nếu năng lượng >80%, thời gian nấu 1 món là 16s. Nếu năng lượng cạn kiệt (<20%), thời gian làm là 32s.
- **Phục Vụ (`Waitor`)**: Khi năng lượng tụt, hệ số `moveSpeedY` bị penalty tụt giảm dần và thời gian pha nước/chuyển món tốn nhiều delay frames hơn.
- Nhà hàng sẽ bị auto-close nếu thiếu 1 Chef hoặc thiếu 1 Waitor.

### Customer State Machine Lifecycle (Vòng Đời Khách Hàng)
File `Customer.as` lập trình 22 trạng thái FSM (Finite State Machine) chi tiết:
1. `STATE_WALKING_TO_ENTRANCE`
2. `STATE_WAITING_TO_SIT` -> Tìm bàn (Sinh cảm xúc `EMOTION_NO_SEAT` nếu kín)
3. `STATE_DECIDING` -> Check độ sạch của bàn
4. `STATE_WAITING` -> Đợi waiter (max 10s, nếu lâu sẽ `leaveUnhappy()`)
5. `STATE_WAITING_FOR_FOOD` -> Cần món (max 120s)
6. `STATE_EATING` -> Hardcode ăn 25 giây
7. `STATE_PAYING` -> Thanh toán
8. `STATE_ON_TOILET` / `STATE_USING_SINK` -> Đi vệ sinh (Roll random)
9. `STATE_LEAVING` & `STATE_LEFT`

### Garden System (Hệ thống vườn)
- File `GardenPlot.as`. Gieo hạt tốn 2.000 cash.
- Lớn hoàn toàn sau 48 giờ. Tuy nhiên mỗi khi mình hoặc bạn bè ghé tưới (`RpcWaterFriendsGarden`), cây sẽ được công thêm "3h wetness" (lên tối đa 9h wetness) nhằm rút ngắn thời gian. Thiết kế này thúc đẩy Social Viral đỉnh cao.

### Pathfinding & Geometry
- Thuật toán tìm đường dùng A* cơ bản qua hàm `PathFinder.as`.
- Tính điểm Manhattan metric (Di chuyển dọc tốn 10, di chuyển chéo xiên tốn 14 score).

### Utilities: Anti-Cheat (`ProtectedInt.as`)
Một trong những giải pháp chống cheat memory injection kinh điển của web game thời điểm đó:
- Wrap giá trị nguyên cần bảo vệ (tiền, điểm) bằng thuật toán 10 lần LFSR với đa thức `3172090281`.
- Sinh checksum ngầm khi giá trị thay đổi "hợp lệ". Nếu người dùng dùng phần mềm như Cheat Engine để ghi đè giá trị thô thay vì hàm nội bộ game, checksum sẽ không khớp, logic sẽ ném catch `checksum_mismatch` ép client kết thúc `GameWorld.error()`.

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

---

## Hệ Thống Thành Tích / Awards

**15 hạng mục**, mỗi hạng mục 3 cấp (Bronze / Silver / Gold):
*Visiting, Rating, Spending, Gifting, Outdoor Deco, Indoor Deco, Fashion, Trash, Dishes, Trading, Gardening, Plates, Toilet, Repair, Help.*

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
> - **Server**: Không có trong source này (chạy trên server EA/Playfish với mô hình API RPC)

> [!WARNING]
> **Thiếu trong bộ source:**
> - Server-side code (game logic phía server để handle RPC)
> - ActionScript source code ở dạng project (chỉ có SWF đã compile, có thể decompile)
> - Database schema và API endpoints cấu hình đầy đủ.

> [!CAUTION]
> **Hạn chế về Flash:**
> Bộ source sử dụng Adobe Flash (SWF), đã ngừng hỗ trợ vào **31/12/2020**. Để chạy game cần Flash Player emulator như **Ruffle** hoặc standalone Flash Player. Do file engine sử dụng thư viện Away3D cũ, hiệu năng có thể không mượt nếu không cấu hình giả lập đúng cách.

---

## Kết Luận

Bộ source này là **data package hoàn chỉnh** của Restaurant City, bao gồm:

- ✅ **Game client** (10 SWF files) — Đã decompile ra kiến trúc ActionScript 3.
- ✅ **Toàn bộ game content** (11 data files) — Dữ liệu nén có thể mod/chỉnh sửa.
- ✅ **Hệ thống AI, Network & Utilities** — FSM phức tạp, LFSR anti-cheat, isometric A* grid.
- ❌ **Không có server** backend
- ❌ **Không có build system** nguyên bản (cần tái cấu trúc qua Flex SDK nếu muốn compile lại).

Đây là kho lưu trữ lịch sử quý giá, một blueprint tuyệt vời để **nghiên cứu game design network**, **mod dữ liệu tái hiện tuổi thơ**, hoặc **viết lại bằng game engine hiện đại** mà không cần phải reverse-engineering gameplay logic từ đầu.
