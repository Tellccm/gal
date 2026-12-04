# gal-stage

《房间》角色卡的 gal 舞台前端资源。

## 文件

- `gal-block.html` —— 舞台页面，被酒馆里的 iframe 加载
- `gal-tachie/` —— 立绘差分，`shen_*.png`（沈念 22 张）、`zhi_*.png`（林知夏 22 张）

## 立绘命名

表情名与卡内《正文格式》第七条对应：

平静 calm / 微笑 smile / 羞怯 blush / 慌乱 panic / 隐忍 thinking /
失神 sleepy / 哭 cry / 怒 angry / 空洞 despair / 开心 laugh /
微笑2 shysmile / 脸红 deepblush / 困惑 confused / 惊讶 surprised /
害怕 fearful / 难过 sad / 生气 rage / 嫌弃 disgust / 震惊 shocked /
嫉妒 jealous / 打哈欠 yawn / 眨眼 wink

## 引用方式

酒馆里通过 `$('body').load('<URL>/gal-block.html')` 或 iframe src 加载。
图片路径在 `gal-block.html` 里是 `BASE` 变量，部署后改成 CDN 路径即可。

## 访问

jsDelivr：
`https://testingcf.jsdelivr.net/gh/<USER>/<REPO>@main/gal-block.html`
