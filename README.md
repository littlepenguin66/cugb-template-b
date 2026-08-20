# 中国地质大学（北京）本科毕设模板

> 《本科毕业设计（论文）格式模板（2022 版）》的 Typst 模板

本仓库使用Typst对《本科毕业设计（论文）格式模板（2022 版）》进行了排版，不敢说一模一样，但是能过格式检测（对于某些要求比较严格的学院，可能需要自行调整间距），这排版并不是绝对正确，针对每个人的信息不同，可能会有某些位置的宽度超出范围，需要自行调整，并且我相信有能力使用这个模板的人一定会自行排查

## 使用说明

> AI时代，相信你的Agent一定写得比你更好

相较于Word，这类排版工具的优点就在于与AI的交互方便，AI直接编写代码就可以替你完成排版，省去了在Word里拖来拖去的烦恼和WPS经常出错的毛病。使用起来也非常简单，可以选择安装[Typst](https://github.com/typst/typst)或者直接到[typst.app](https://typst.app/play/)无需安装直接体验

```bash
# Clone the repo
git clone https://github.com/littlepenguin66/cugb-template-b.git
cd cugb-template-b
# Start build with your Agent
```

在这里推荐[VSCode](https://code.visualstudio.com/)作为编写环境，因为Typst在VSCode的插件制作的较为完善，比较方便预览和编译

由于Typst受众不如LaTeX广泛，所以AI对它的知识并不完善，在使用时最好遇到问题就让它去查文档，在此推荐：

- [Typst 官方文档](https://typst.app/docs/)
- [Context7](https://context7.com/)
- [typst-skills](https://www.skills.sh/lucifer1004/claude-skill-typst/typst)

这些工具能很好地帮助你的Agent不出错。

## 目录

```
cugb-template-b/
├── main.typ            # 入口：题目、摘要、致谢等全部元数据
├── lib.typ             # 排版核心
├── examples/           # 各组件（标题、公式、图、表、引用）用法示例
├── figures/            # 图片
├── references.bib      # 参考文献
├── gb7714-bilingual/   # GB/T 7714-2015 文献著录实现
└── docs/               # 学校官方格式规范文档
```

## 注意事项

1. 本人不鼓励一切形式的使用`Agent YOLO`来撰写自己的毕业设计/论文，并认为所有人应该重视并认真完成自己的毕业设计
2. 在毕业设计/论文中，AI应作为辅佐而不是主要角色

## 贡献

如遇到问题可以提Issue

## 许可

[MIT](LICENSE)
