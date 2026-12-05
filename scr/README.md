# Sora x Hikaru — mã nguồn

`UI.lua` là file người dùng tải về (một file duy nhất). Nó được **ghép** từ các file nhỏ trong thư mục `src/`.
Sửa trong `src/`, rồi build lại:

```
python build.py             # ghi ra UI.lua
python build.py --check     # so sánh UI.lua với các phần, thoát mã 1 nếu khác
```

## Quan trọng

- Mỗi file trong `src/` là **một đoạn liền nhau của UI.lua**, không phải module độc lập. Ví dụ `controls/slider.lua`
  là một hàm nằm bên trong `create_module`, nên nó dùng các biến của hàm đó (`Options`, `LayoutOrderModule`,
  `registerControl`, `trackKey`...). Vì vậy nó không chạy riêng được.
- Thứ tự ghép nằm trong `manifest.txt`. Đổi thứ tự là đổi nghĩa của code.
- Dòng đầu mỗi file (`--@part ...`) chỉ để đọc cho dễ và bị bỏ khi build.
- Build kiểm tra `manifest.txt` khớp với các file thật: thiếu hoặc thừa file sẽ báo lỗi.

## Cấu trúc

```
src/
  core/
    options.lua            GG mặc định, ngôn ngữ
    themes.lua             bảng theme, theme tự lưu, tô lại màu, đổi theme
    services.lua           services, thư mục, hàm mk
    icons.lua              Lucide, ảnh, applyIcon
    connections.lua        Connections, Util
    acrylic.lua            nền mờ
    config.lua             lưu / tải config
    library.lua            bảng Library, API theme, API config
    constructor.lua        Library.new
    return.lua             return Library
  features/
    profiles.lua           profile config (lưu / tải / xóa / chia sẻ, auto save)
    themes.lua             lưu / xóa / chia sẻ theme
    watermark.lua          watermark
    floating-cards.lua     thẻ nổi (nút "Show Button" của module)
  notifications/
    core.lua               khung chứa thông báo
    style-old.lua          kiểu old
    style-new.lua          kiểu new
    style-dynamic.lua      kiểu dynamic (Dynamic Island, chọn theo theme)
    dispatcher.lua         chọn kiểu, Notify.Send, Library:Notify
  window/
    library-methods.lua    hàm phụ của Library
    frame.lua              khung cửa sổ, sidebar, tab list
    sidebar-info.lua       thẻ thông tin và gợi ý phím
    watermark-pill.lua     nút "Show watermark"
    scale-and-drag.lua     co giãn và kéo cửa sổ
    image-background.lua   ảnh nền
    search.lua             tìm kiếm
    window-api.lua         Update1Run, load, update_tabs, change_visiblity...
    toggle-key.lua         phím mở / thu nhỏ UI
  dialogs/
    dialog.lua             Window:Dialog
    progress-bar.lua       Window:ProgressBar
  tabs/
    tab.lua                create_tab
    profile-module.lua     Tab:create_profile_module
    theme-editor.lua       Tab:create_theme_editor
  modules/
    settings-panels.lua    bảng Setting / Notification dùng chung
    module-frame.lua       create_module: khung, header, toggle
    module-size.lua        reveal, refresh_size
    module-core.lua        registerControl, record, change_state, keybind
    module-settings.lua    bánh răng, chuông, nút nổi, startup state
    module-end.lua         đóng create_module và create_tab
  controls/
    paragraph.lua  text.lua  textbox.lua  checkbox.lua  mini-toggle.lua  divider.lua
    slider.lua  range-slider.lua  dropdown.lua  feature.lua  button.lua
    color-picker.lua  section.lua  player-list.lua  tooltip.lua
```

## Thêm một control mới

1. Tạo `src/controls/ten-control.lua`, dòng đầu `--@part controls/ten-control`, rồi viết `function ModuleManager:create_ten_control(settings)`.
2. Thêm `controls/ten-control` vào `manifest.txt`, **trước** `modules/module-end`.
3. Nếu control có giá trị lưu theo `flag`, gọi `registerControl(flag, function() ... end, false)` để profile áp dụng được.
4. `python build.py`.
