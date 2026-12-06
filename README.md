# Unique Hub — Modern Roblox UI Library (V3 EVO)

UI Library สไตล์ **Modern Cyber Dark + Hot Pink Magenta** ที่ออกแบบตามเอกลักษณ์ของ **Unique Hub V3** โดยใช้ชุดสีจริงจากต้นแบบและโลโก้ `Untitled-4.png` (`#0E0E0F` / `#FE0A62` / `#3A1F51`)

## ไฟล์ในโฟลเดอร์

- `UniqueHubUI.lua` — ตัว UI Library แบบไฟล์เดียวครบในตัว (ฝังโลโก้ `UniqueHubLogo_256.png` ไว้ด้านใน โหลดอัตโนมัติผ่าน `getcustomasset` โดยไม่ต้องอัปโหลดแยก และมี Procedural fallback สำหรับ Roblox Studio)
- `Example.lua` — ตัวอย่างการใช้งานภาษาอังกฤษครบ 6 แท็บ (`GENERAL`, `AUTOMATIC`, `WEAPON`, `RACE`, `VISUAL`, `COMBAT`) และทุกคอมโพเนนต์
- `Untitled-4.png` — ไฟล์โลโก้ต้นฉบับ (3000×3000)
- `assets/UniqueHubLogo_512.png` — โลโก้ความละเอียด 512×512 พร้อมสำหรับอัปโหลดขึ้น Roblox Creator Hub เป็น `rbxassetid://`
- `assets/UniqueHubLogo_256.png` — โลโก้ 256×256 ที่ฝังอยู่ใน `UniqueHubUI.lua`
- `assets/UniqueHubLogo_192.png` — โลโก้ 192×192 แบบประหยัดพื้นที่
- `assets/fonts/Outfit/` — ฟอนต์ภาษาอังกฤษแท้ **Outfit** (6 น้ำหนัก: Regular, Medium, SemiBold, Bold, ExtraBold, Black — SIL OFL)
- `assets/fonts/Ethnocentric/Ethnocentric.otf` — ฟอนต์หัวข้อหลัก (`WELCOME TO / UNIQUE HUB`)
- `assets/fonts/LINESeedSansTH/` — ฟอนต์ภาษาไทยแท้ **LINE Seed Sans TH** (เวอร์ชัน App + Desktop — SIL OFL 1.1)

## ระบบฟอนต์คู่ (Auto Bilingual Typography)

- **ภาษาอังกฤษ / ตัวเลข / UI Labels** ใช้ฟอนต์ **Outfit** อัตโนมัติครบทุกน้ำหนัก (`Regular` / `Medium` / `SemiBold` / `Bold` / `ExtraBold` / `Black`)
- **ภาษาไทย** ใช้ฟอนต์ **LINE Seed Sans TH (App)** อัตโนมัติแม้จะพิมพ์ผสมไทย-อังกฤษในบรรทัดเดียวกัน (เช่น `สามารถแจ้งปัญหาตลอด 24 ชั่วโมง` → ภาษาไทยใช้ LINE Seed Sans TH และเลข `24` ใช้ Outfit ผ่าน RichText `<font family="...">`)
- คัดลอกไฟล์ `.ttf` จาก `assets/fonts/Outfit/` และ `assets/fonts/LINESeedSansTH/App/` ไปวางใน `<Executor>/workspace/UniqueHub/fonts/` หรืออัปโหลดขึ้น GitHub แล้วกำหนด `Fonts = { BaseUrl = "https://raw.githubusercontent.com/.../assets/fonts/" }` ใน `CreateWindow` เพื่อให้โหลดและแคชอัตโนมัติ (ส่วนตัว **Outfit** สามารถ Auto-Download จาก Repo ทางการของ Outfitio ได้อัตโนมัติหากยังไม่มีในเครื่อง)

## จุดเด่นของดีไซน์

- **Home Dashboard (`Home`)**:
  - Top Bar: โลโก้ Unique Hub, ชื่อ Hub, สวิตช์สลับหน้า `Home` / `Pages`, และ Breadcrumb แท็บที่เปิดอยู่ (ลากแถบบนเพื่อย้ายตำแหน่งหน้าต่างได้)
  - Hero Left: ดีไซน์ Modern Editorial ชิดซ้าย พร้อม Status Pill (`● UNIQUE HUB | V3.0`), หัวข้อฟอนต์ **Ethnocentric** สีขาว-ชมพู, เส้น Accent คั่นหัวข้อ, คำอธิบาย, ปุ่มคู่ `Join Discord →` + `Browse Pages`, และบรรทัดสถานะ Executor / คีย์ลัดด้านล่าง
  - Hero Right (Hero Banner Image Slot): พื้นที่ใส่รูปแบนเนอร์แบบเต็มกรอบสะอาด (`336 × 256 px`, แนะนำทำภาพขนาด **`1008 × 768 px`** หรือ **`672 × 512 px`** PNG พื้นโปร่ง) รองรับ `rbxassetid://`, วางไฟล์ `UniqueHub/banner.png` (โหลดให้อัตโนมัติ), ลิงก์รูป `https://...`, หรือใส่เป็นอาเรย์หลายรูป `{ img1, img2, img3 }` เพื่อเปิดปุ่มสไลด์ `■ ● ◆` และสามารถเปลี่ยนรูปสดได้ด้วย `Window:SetHomeBanner(...)`
  - Lower Cyber-Folder Deck: การ์ดหมวดหมู่ด้านล่างหน้า `Home` (`212 × 112 px`, แนะนำทำรูปขนาด **`636 × 336 px`** (3×) หรือ **`848 × 448 px`** (4×) PNG พื้นโปร่ง) รองรับใส่รูปเองผ่าน `HomeImage` หรือวางไฟล์อัตโนมัติที่ `UniqueHub/cards/<tab>.png` (หากไม่ใส่รูปจะใช้การ์ดโฟลเดอร์เวกเตอร์อัตโนมัติ)
- **Pages Directory (`Pages`)**:
  - ตารางการ์ดหมวดหมู่ 2 คอลัมน์ (`318 × 108 px` ต่อใบ, อัตราส่วน `53:18`, มุมโค้ง `10px`) รองรับ **รูปการ์ดเองเต็มใบ (`PageImage`)** — แนะนำทำภาพขนาด **`954 × 324 px`** (3× คมสุดโดยไม่เกินเพดาน 1024px ของ Roblox) หรือ **`636 × 216 px`** (2×) เป็นไฟล์ `.png`
  - ใส่รูปได้ 3 วิธี: กำหนด `PageImage = "https://..."` / `"rbxassetid://..."` ใน `AddTab`, วางไฟล์ใน `UniqueHub/pages/<tab>.png` (เช่น `general.png`, `automatic.png`, `weapon.png`, `race.png`, `visual.png`, `combat.png`) เพื่อให้โหลดอัตโนมัติ, หรือเปลี่ยนสดด้วย `Tab:SetPageImage(src)` โดย UI จะซ่อนข้อความ/ไอคอนเดิมอัตโนมัติและคงเอฟเฟกต์ Hover มืด + ขอบสีชมพูไว้ให้
  - รองรับ `ShowOnHome = true | false` เพื่อเลือกแท็บที่จะโชว์บนการ์ดด้านล่างหน้า `Home` (ค่าเริ่มต้นโชว์ 3 แท็บแรก) ขณะที่หน้า `Pages` แสดงทุกแท็บครบ
- **Tab Detail Workspace**:
  - กดการ์ดหมวดหมู่ใดก็ได้ (ทั้งจากหน้า `Home` และหน้า `Pages`) เพื่อเปิดหน้าควบคุมเต็มความกว้าง 2 คอลัมน์ (`Left` / `Right`) พร้อมปุ่มย้อนกลับ `← PAGES` และช่อง `Search...` ค้นหาฟีเจอร์ทั้งไทยและอังกฤษแบบเรียลไทม์
- **ปุ่มลอย + คีย์ลัด**: กด `RightControl` หรือแตะปุ่มโลโก้ลอย (ลากย้ายตำแหน่งได้) เพื่อซ่อน/แสดง UI ตลอดเวลา

## วิธีใช้งานเบื้องต้น

### 1. รันผ่าน Executor (Potassium / อื่นๆ)
วาง `UniqueHubUI.lua` ในโฟลเดอร์ `workspace` ของ Executor หรืออัปโหลดขึ้น GitHub แล้วโหลดด้วย `loadstring`:

```lua
-- แบบไฟล์ใน workspace
local UniqueHub = loadfile("UniqueHubUI.lua")()

-- หรือแบบออนไลน์
-- local UniqueHub = loadstring(game:HttpGet("https://raw.githubusercontent.com/.../UniqueHubUI.lua"))()

local Window = UniqueHub:CreateWindow({
    Title = "Unique Hub",
    Tag = "UNIQUE HUB",
    Version = "V3.0",
    Description = "Fast updates, clean architecture, and reliable performance.\nBuilt for everyday use with 24/7 Discord support.",
    Discord = {
        Label = "Join Discord",
        Invite = "https://discord.gg/uniquehub",
    },
    Logo = nil, -- nil = ใช้โลโก้ที่ฝังไว้ใน Library อัตโนมัติ, หรือใส่ "rbxassetid://YOUR_ASSET_ID"
    HomeBanner = "https://th01.web2u.xyz/pic/uploads/20261206_045307_1a657326.png", -- หรือวางไฟล์ที่ UniqueHub/banner.png
    Theme = "UniquePink", -- "UniquePink" | "CyberCrimson" | "NeonViolet" | "IceCyan"
    ToggleKey = Enum.KeyCode.RightControl,
    Folder = "UniqueHub",
    ShowFloatingToggle = true,
})
```

### 2. การสร้าง Tab, Section และคอมโพเนนต์

```lua
local VisualTab = Window:AddTab({
    Name = "VISUAL",
    Icon = "visual", -- Built-in: "visual", "general", "misc", "combat", "player", "settings", "shield", "teleport" หรือ "rbxassetid://..."
    Subtitle = "ESP & Camera",
    ShowOnHome = true,
    -- PageImage = "https://.../visual.png", -- Optional: 954x324 PNG (or drop at UniqueHub/pages/visual.png)
    -- HomeImage = "https://.../visual_card.png", -- Optional: 636x336 PNG (or drop at UniqueHub/cards/visual.png)
})

local Left = VisualTab:AddSection({ Title = "Player ESP", Side = "Left" })

-- Toggle + Inline Colorpicker + Inline Keybind
local Box = Left:AddToggle({
    Title = "Box ESP",
    Description = "Draw 2D boxes on players",
    Default = false,
    Flag = "Visual_Box",
    Callback = function(state) end,
})
Box:AddColorpicker({ Title = "Box Color", Default = Color3.fromRGB(254, 10, 98), Flag = "Visual_Color" })
Box:AddKeybind({ Default = Enum.KeyCode.F, Mode = "Toggle", Flag = "Visual_Key" })

-- Slider (ลากหรือคลิกพิมพ์ตัวเลขได้)
Left:AddSlider({
    Title = "Max Distance",
    Min = 100, Max = 3000, Default = 1000, Rounding = 0, Suffix = " studs",
    Flag = "Visual_Dist",
    Callback = function(v) end,
})

-- Dropdown (Single / Multi + Search)
Left:AddDropdown({
    Title = "ESP Elements",
    Values = { "Box", "Tracer", "Name Tag", "Health Bar", "Skeleton" },
    Default = { "Box", "Name Tag" },
    Multi = true,
    Searchable = true,
    Flag = "Visual_Elements",
    Callback = function(selected) end,
})

-- Input, Button, Paragraph, Keybind, Colorpicker, Divider
Left:AddInput({ Title = "Filter", Placeholder = "Player name...", Finished = true, Flag = "Filter" })
Left:AddButton({ Title = "Primary Action", Style = "Primary", DoubleClick = true, Callback = function() end })
Left:AddParagraph({ Title = "Note", Content = "Supports <b>RichText</b> formatting." })
```

### 3. Notifications, Dialog, Themes & Config Manager

```lua
Window:Notify({
    Title = "Unique Hub",
    Description = "Saved successfully!",
    Type = "Success", -- "Accent" | "Info" | "Success" | "Warning" | "Error"
    Duration = 3.5,
})

Window:SetTheme("NeonViolet") -- เปลี่ยนธีมทันที
Window:SetScale(1.0)          -- ปรับขนาด UI (0.65 - 1.35)
Window:SaveConfig("default")  -- บันทึกค่า Flags ทั้งหมดเป็น JSON
Window:LoadConfig("default")  -- โหลดค่า Flags กลับมา
Window:DeleteConfig("default")
Window:Destroy()              -- ปิดและยกเลิก Connection ทั้งหมดอย่างสะอาด
```
