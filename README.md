# udx710-NeoGlass-UI

**UDX710 5G 通信壳 WebUI 美化前端**，亚克力风格。

<p align="center">
  <img src="./1.jpg" alt="NeoGlass-UI 桌面端效果" width="72%">
</p>

<p align="center">
  <img src="./2.jpg" alt="NeoGlass-UI 移动端效果" width="30%">
</p>

---

## 备注

- 脚本支持有线/无线adb
- 更改外观：直接替换bg.png即可
- 微调透明度：更改css即可，已标注释
- 需要将将 `adb.exe`、`AdbWinApi.dll`、`AdbWinUsbApi.dll`放到项目目录，或者 `adb` 已在系统 `PATH` 中

## 微调外观

修改 `newui/9527/www/index.css`

```css
:root {
    --acrylic-bg: rgba(255, 255, 255, 0.15); /* 卡片底色透明度 */
    --acrylic-blur: blur(1px);               /* 背景图模糊度 */
    --acrylic-border: 1px solid rgba(255, 255, 255, 0.2);
    --primary-color: #2c3e50;
    --secondary-color: #2ecc71;
    --dark-color: #3498db;
    --border-radius-xl: 24px;                /* 圆角 */
    --transition: all 0.4s ease;             /* 过渡动画 */
}
```

- **换背景图**：直接替换 `9527/www/bg.png`（保持同名）后推送。
- **调玻璃感**：增大 `--acrylic-blur` 与 `--acrylic-bg` 的不透明度，卡片会更「磨砂」。
- **改主色**：调整 `--dark-color` / `--secondary-color` 会影响标题、图标底色与数值强调色。

## 免责声明

- 本项目与 SOYEALINK、紫光展锐（UNISOC）及任何设备厂商均无关联。
- 通信壳已出售很久，无法测试/维护/改进
- 仓库中的图片、字体、第三方库版权归各自权利人所有。

---

## 致谢

- 界面组件基于 [layui](https://layui.dev/) 与 [Element Plus](https://element-plus.org/)。