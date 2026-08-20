#import "@preview/cuti:0.4.0": show-cn-fakebold
#import "gb7714-bilingual/lib.typ": gb7714-bibliography, init-gb7714, multicite

// 取消首行缩进的辅助函数：用于公式后的解释文字等不需要缩进的段落。
// 在正文中通过 `#qizhong[...]` 使用。
#let qizhong(body) = {
  set par(first-line-indent: 0pt)
  body
}

#let thesis(
  kind: "论文",
  school-name: "中国地质大学（北京）",
  school-name-short: "中国地质大学",
  title: "",
  title-raw: "",
  title-en: "",
  author: "",
  student-id: "",
  college: "",
  major: "",
  class-name: "",
  advisor: "",
  advisor-title: "",
  classification: "",
  security-level: "",
  date: (2026, 4),
  task-source: "自拟课题",
  task-issue-date: none,
  task-advisor-date: none,
  task-dept-date: none,
  declaration-date: none,
  secret-level: "公开",
  secret-year: "",
  task-content: [],
  task-references: [],
  task-work: [],
  task-schedule: (),
  abstract-zh: [],
  keywords-zh: (),
  abstract-en: [],
  keywords-en: (),
  acknowledgements: none,
  appendix: none,
  body,
) = {
  show: show-cn-fakebold

  let body-font = ("Times New Roman", "SimSun")
  let heading-font = ("Times New Roman", "Heiti SC")

  let small-font-size = 10.5pt
  let roman-footer = context {
    align(center)[#text(font: "Times New Roman", size: 9pt)[#counter(page).display()]]
  }
  let arabic-footer = context {
    align(center)[#text(font: "Times New Roman", size: 9pt)[#counter(page).display()]]
  }
  let kind-name = if kind == "设计" { "本科毕业设计" } else { "本科毕业论文" }
  let kind-short = if kind == "设计" { "毕业设计" } else { "毕业论文" }
  let body-header = block(width: 100%)[
    #align(center)[#text(font: body-font, size: small-font-size)[#school-name#kind-name]]
    #v(-9pt)
    #line(length: 100%, stroke: 0.4pt)
  ]
  let cover-line(content, font: body-font, size: 16pt, width: 8.6cm, height: 0.86cm) = block(
    width: width,
    height: height,
    stroke: (bottom: 0.8pt),
    inset: (bottom: 0.06cm),
  )[
    #set align(center + horizon)
    #set text(font: font, size: size)
    #content
  ]
  let info-cell(label, value) = grid(
    columns: (2.4cm, 3.9cm),
    column-gutter: 0.12cm,
    align: bottom,
    text(font: ("Kaiti SC", "STKaiti"), size: 14pt)[#label],
    block(
      width: 3.9cm,
      height: 0.46cm,
      stroke: (bottom: 0.8pt),
      inset: (bottom: 0.04cm),
    )[
      #set align(center + horizon)
      #set text(font: ("Kaiti SC", "STKaiti"), size: 14pt)
      #value
    ],
  )
  let form-table(title-cell) = table(
    columns: (1.5cm, 3.2cm, 1.5cm, 3.2cm, 1.5cm, 3.2cm),
    inset: 4pt,
    stroke: 0.5pt,
    align: center + horizon,
    [学院], [#college], [专业], [#major], [班级], [#class-name],
    [学号], [#student-id], [姓名], [#author], [指导教师], [#advisor],
    [设计（论文）题目], table.cell(colspan: 5)[#title-cell],
  )
  let full-page-box(body) = block(width: 100%, height: 22.5cm)[#body]
  let sign-row(left-label, right-label, date) = {
    let date-content = if date != none {
      align(center)[#date.at(0)年#date.at(1)月#date.at(2)日]
    } else {
      align(center)[年 #h(1.5em) 月 #h(1.5em) 日]
    }
    pad(x: 0.5cm)[
      #grid(
        columns: (2cm, 4cm, 3em, auto, 4cm),
        column-gutter: 0.1cm,
        row-gutter: 0.8cm,
        align: bottom,
        [#left-label], line(length: 100%, stroke: 0.6pt), [], [#right-label], line(length: 100%, stroke: 0.6pt),
        [], date-content, [], [], date-content,
      )
    ]
  }

  set page(
    paper: "a4",
    margin: (top: 2.5cm, bottom: 2cm, left: 2.5cm, right: 2cm),
    header: none,
    footer: none,
    header-ascent: 1cm,
    footer-descent: 0.25cm,
  )

  set text(
    font: body-font,
    size: 12pt,
    lang: "zh",
    region: "cn",
  )

  set par(
    justify: true,
    leading: 0.95em,
    spacing: 0pt,
    first-line-indent: (amount: 2em, all: true),
  )

  show: init-gb7714.with(read("references.bib"), style: "numeric", version: "2015")

  set heading(numbering: "1.1.1.1", supplement: [节])
  show strong: set text(font: body-font, weight: "bold")

  show heading.where(level: 1): set align(center)
  show heading.where(level: 1): set text(font: heading-font, size: 22pt, weight: "regular")
  show heading.where(level: 1): set block(above: 1.2em, below: 35pt)

  show heading.where(level: 2): set align(left)
  show heading.where(level: 2): set text(font: heading-font, size: 16pt, weight: "regular")
  show heading.where(level: 2): set block(above: 1.2em, below: 1.2em)

  show heading.where(level: 3): set align(left)
  show heading.where(level: 3): set text(font: heading-font, size: 14pt, weight: "regular")
  show heading.where(level: 3): set block(above: 1.2em, below: 1.2em)

  show heading.where(level: 4): set align(left)
  show heading.where(level: 4): set text(font: heading-font, size: 12pt, weight: "regular")
  show heading.where(level: 4): set block(above: 1.2em, below: 1.2em)

  // 正文有编号的章标题用 below: 35pt，无编号的前端/后端标题不受影响
  show heading.where(level: 1, numbering: none): set block(below: 0.8em)

  show figure.caption: set align(center)
  show figure.caption: set text(font: body-font, size: small-font-size)
  show footnote.entry: set text(font: body-font, size: small-font-size)
  show footnote.entry: set par(justify: true, leading: 0.95em, spacing: 0pt, first-line-indent: 0pt)

  show bibliography: it => it

  show math.equation: set block(above: 1.5em, below: 1.5em)
  show figure: set block(above: 1.5em, below: 1.5em)

  show heading.where(level: 1): it => {
    counter(math.equation).update(0)
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    pagebreak(weak: true)
    it
  }

  set math.equation(
    numbering: n => context {
      let chapter = counter(heading.where(level: 1)).get().first()
      "(" + str(chapter) + "-" + str(n) + ")"
    },
    number-align: right,
    supplement: [公式],
  )

  show figure.where(kind: table): set figure(
    supplement: [表],
    numbering: n => context {
      let chapter = counter(heading.where(level: 1)).get().first()
      [#(str(chapter) + "-" + str(n))]
    },
    gap: 1em,
  )

  show figure.where(kind: image): set figure(
    supplement: [图],
    numbering: n => context {
      let chapter = counter(heading.where(level: 1)).get().first()
      [#(str(chapter) + "-" + str(n))]
    },
    gap: 1em,
  )

  show figure.where(kind: table): set figure.caption(position: top, separator: [ ])
  show figure.where(kind: image): set figure.caption(position: bottom, separator: [ ])

  // 三线表：正文中的表格默认无边框，用 table.hline() 手动画顶线(1.5pt)、表头下线(0.75pt)、底线(1.5pt)
  show figure.where(kind: table): set table(stroke: none)

  {
    set page(header: none, footer: none)
    set par(first-line-indent: 0pt)

    [
      #text(font: ("SimSun", "Songti SC", "STSong"), size: 16pt, weight: "bold")[分类号]#if classification != "" {
        [#h(1em) #classification]
      }
      #h(27em)
      #text(font: ("SimSun", "Songti SC", "STSong"), size: 16pt, weight: "bold")[密级]#if security-level != "" {
        [#h(1em) #security-level]
      }
    ]

    v(2.5cm)
    align(center)[
      #text(font: "STXingKai", size: 26pt)[#school-name]
    ]

    v(5em)
    align(center)[
      #text(font: "Heiti SC", size: 42pt, weight: "semibold", tracking: 0.4em)[#kind-name]
    ]

    v(1.8cm)
    align(center)[
      #grid(
        columns: (2.5cm, 10.5cm),
        column-gutter: 0cm,
        row-gutter: 0.5cm,
        align: (center + top, left + top),
        block(height: 1.68cm)[
          #pad(top: 0.1cm)[
            #align(center + top)[#text(font: ("STFangsong", "Songti SC"), size: 16pt, weight: "bold")[题#h(2em)目]]
          ]
        ],
        block(width: 10cm, height: 1.5cm)[
          #set text(font: ("STFangsong", "Songti SC"), size: 16pt)
          #set par(leading: 0.4cm)
          #align(center + top)[#title]
          #place(top + left, dy: 0.6cm, line(length: 100%, stroke: 0.8pt))
          #place(bottom + left, line(length: 100%, stroke: 0.8pt))
        ],

        block(height: 1cm)[
          #pad(top: 0.0cm)[
            #align(center + top)[#text(font: ("STFangsong", "Songti SC"), size: 16pt, weight: "bold")[英文题目]]
          ]
        ],
        block(width: 10cm, height: 1.5cm)[
          #set text(lang: "en", font: "Times New Roman", size: 16pt, spacing: 0.3em, hyphenate: true)
          #set par(leading: 0.6cm)
          #align(center + top)[#title-en]
          #place(top + left, dy: 0.55cm, line(length: 100%, stroke: 0.8pt))
          #place(top + left, dy: 2.45cm, line(length: 100%, stroke: 0.8pt))
          #place(bottom + left, line(length: 100%, stroke: 0.8pt))
        ],
      )
    ]

    v(3.5cm)
    align(center)[
      #grid(
        columns: (2.4cm, 5cm, 2.4cm, 8cm),
        column-gutter: (0cm, 1cm, 0cm),
        row-gutter: 0.5cm,
        align: (center + horizon, left + horizon, center + horizon, left + horizon),
        text(font: ("STKaiti", "Kaiti SC"), size: 14pt, weight: "bold")[学#h(1pt)生#h(1pt)姓#h(1pt)名],
        cover-line(author, font: ("STKaiti", "Kaiti SC"), size: 15pt, width: 5cm, height: 0.5cm),
        text(font: ("STKaiti", "Kaiti SC"), size: 14pt, weight: "bold")[学#h(3pt)#h(2em)号],
        cover-line(student-id, font: ("Times New Roman", "Kaiti SC"), size: 15pt, width: 5cm, height: 0.5cm),

        text(font: ("STKaiti", "Kaiti SC"), size: 14pt, weight: "bold")[学#h(2em)#h(3pt)院],
        cover-line(college, font: ("STKaiti", "Kaiti SC"), size: 15pt, width: 5cm, height: 0.5cm),
        text(font: ("STKaiti", "Kaiti SC"), size: 14pt, weight: "bold")[专#h(3pt)#h(2em)业],
        cover-line(major, font: ("STKaiti", "Kaiti SC"), size: 14pt, width: 5cm, height: 0.5cm),

        text(font: ("STKaiti", "Kaiti SC"), size: 14pt, weight: "bold")[指#h(1pt)导#h(1pt)教#h(1pt)师],
        cover-line(advisor, font: ("STKaiti", "Kaiti SC"), size: 15pt, width: 5cm, height: 0.5cm),
        text(font: ("STKaiti", "Kaiti SC"), size: 14pt, weight: "bold")[职#h(2em)#h(3pt)称],
        cover-line(advisor-title, font: ("STKaiti", "Kaiti SC"), size: 14pt, width: 5cm, height: 0.5cm),
      )
    ]

    v(3cm)
    align(center)[#text(font: "KaiTi_GB2312", size: 14pt, weight: "bold")[#date.at(0) 年 #date.at(1) 月]]
    pagebreak()
  }

  {
    set page(header: none, footer: none)
    set par(first-line-indent: 0pt)
    align(center)[
      #text(font: heading-font, size: 16pt, weight: "bold")[#school-name]
      #v(0.4cm)
      #text(font: heading-font, size: 16pt, weight: "bold")[#(kind-name + "原创性声明和使用授权的说明")]
    ]
    v(0.2cm)
    full-page-box[
      #block(width: 100%)[
        #table(
          columns: (2.5cm, 1fr, 1.5cm, 1fr, 2.5cm, 1fr),
          inset: 7pt,
          stroke: 0.5pt,
          align: center + horizon,
          [学院],
          table.cell(align: center + horizon)[
            #block(height: 0.6cm)[
              #set align(center + horizon)
              #set par(leading: 0.2em)
              #college
            ]
          ],
          [专业],
          table.cell(align: center + horizon)[
            #block(height: 0.6cm)[
              #set align(center + horizon)
              #set par(leading: 0.2em)
              #major
            ]
          ],
          [班级],
          [#class-name],
          [学号],
          table.cell(align: center + horizon)[
            #block(height: 0.6cm)[
              #set align(center + horizon)
              #student-id
            ]
          ],
          [姓名], [#author], [指导教师], [#advisor],
          table.cell(align: center + horizon)[
            #set par(leading: 0.2em)
            #(kind)题目
          ],
          table.cell(colspan: 5, align: center + horizon)[#title-raw],
          table.cell(colspan: 6, inset: 10pt)[
            #block(height: 9.2cm)[
              #set align(left)
              #set par(first-line-indent: 0pt)
              #align(center)[#text(font: body-font, size: 14pt, weight: "bold")[原创性声明]]
              #v(1cm)
              #set par(first-line-indent: (amount: 2em, all: true))
              本人声明所呈交的论文是我个人在导师指导下进行的研究工作及取得的研究成果。尽我所知，除了文中特别加以标注和致谢的地方外，论文中不包含其他人已经发表或撰写过的研究成果，也不包含为获得#(school-name-short)或其它教育机构的学位或证书而使用过的材料。与我一同工作的同志对本研究所做的任何贡献均已在论文中作了明确的说明并表示了谢意。
              #v(2cm)
              #sign-row([学生签名：], [导师确认签名：], declaration-date)
            ]
          ],
          table.cell(colspan: 6, inset: 10pt)[
            #block(height: 8.4cm)[
              #set align(left)
              #set par(first-line-indent: 0pt)
              #align(center)[#text(
                font: body-font,
                size: 14pt,
                weight: "bold",
              )[关于#if kind == "设计" { [毕业设计] } else { [论文] }使用授权的说明]]
              #v(0.8cm)
              #set par(first-line-indent: (amount: 2em, all: true))
              本人完全了解#(school-name-short)有关保留、使用学位论文的规定，即：学校有权保留送交论文的复印件，允许论文被查阅和借阅；学校可以公布论文的全部或部分内容，可以采用影印、缩印或其他复制手段保存论文。
              #v(0.25cm)
              #if secret-level == "公开" { [$square.filled$ 公开] } else { [$square$ 公开] } #h(2em) #if secret-level == "保密" { [$square.filled$ 保密（#underline[#if secret-year != "" { secret-year } else { h(2em) }]年）] } else { [$square$ 保密（#underline[#h(2em)]年）] } #h(1em) (保密的论文在解密后应遵守此规定)
              #v(2cm)
              #sign-row([学生签名：], [导师签名：], declaration-date)
            ]
          ],
        )
      ]
    ]
    pagebreak()
  }

  {
    set page(header: none, footer: none)
    set par(first-line-indent: 0pt)
    align(center)[#text(font: heading-font, size: 15pt, weight: "bold")[#school-name#(kind-name)任务书]]
    v(0.4cm)
    full-page-box[
      #block(width: 100%)[
        #table(
          columns: (2cm, 1fr, 1.5cm, 1fr, 2cm, 3cm),
          inset: 4pt,
          stroke: 0.5pt,
          align: center + horizon,
          [学院],
          table.cell(align: center + horizon)[
            #block(height: 0.8cm)[
              #set align(center + horizon)
              #set par(leading: 0.2em)
              #college
            ]
          ],
          [专业],
          [#major],
          [班级],
          [#class-name],
          [学号],
          table.cell(align: center + horizon)[
            #block(height: 0.8cm)[
              #set align(center + horizon)
              #student-id
            ]
          ],
          [姓名], [#author], [指导教师], [#advisor],
          table.cell(align: center + horizon)[
            #block(height: 0.8cm)[
              #set align(center + horizon)
              #set par(leading: 0.2em)
              #(kind)题目
            ]
          ],
          table.cell(colspan: 5, align: center + horizon)[#title-raw],
          table.cell(colspan: 6, inset: 10pt, align: top + left)[
            #block(height: 6.2cm)[
              #set par(first-line-indent: 0pt)
              #text(font: body-font, size: 12pt, weight: "bold")[#(kind-short + "主要内容和要求：")]
              #v(0.25cm)
              #set par(first-line-indent: (amount: 2em, all: true))
              #set text(font: ("SimSun", "Times New Roman"))
              #enum(..task-content)
            ]
          ],
          table.cell(colspan: 6, inset: 10pt, align: top + left)[
            #block(height: 6cm)[
              #set par(first-line-indent: 0pt)
              #text(font: body-font, size: 12pt, weight: "bold")[#(kind-short + "主要参考资料：")]
              #v(0.25cm)
              #set text(font: ("SimSun", "Times New Roman"))
              #enum(..task-references)
            ]
          ],
          table.cell(colspan: 6, inset: 10pt, align: top + left)[
            #block(height: 6.1cm)[
              #set par(first-line-indent: 0pt)
              #text(font: body-font, size: 12pt, weight: "bold")[#(kind-short + "应完成的主要工作：")]
              #v(0.25cm)
              #set par(first-line-indent: (amount: 2em, all: true))
              #set text(font: ("SimSun", "Times New Roman"))
              #enum(..task-work)
            ]
          ],
        )
      ]
    ]
    pagebreak()
  }

  {
    set page(header: none, footer: none)
    set par(first-line-indent: 0pt)
    full-page-box[
      #block(width: 100%)[
        #table(
          columns: (1.3cm, 1fr, 5cm, 2cm),
          inset: 0pt,
          stroke: 0.5pt,
          table.cell(colspan: 4, inset: 10pt, align: left + horizon)[
            #text(font: body-font, size: 12pt, weight: "bold")[#(kind-short + "进度安排：")]
          ],
          table.cell(inset: 4pt, align: center + horizon)[#block(height: 0.9cm)[#align(
            center + horizon,
          )[#strong[序号]]]],
          table.cell(inset: 4pt, align: center + horizon)[#block(height: 0.9cm)[#align(
            center + horizon,
          )[#strong[#(kind-short + "各阶段内容")]]]],
          table.cell(inset: 4pt, align: center + horizon)[#block(height: 0.9cm)[#align(
            center + horizon,
          )[#strong[时间安排]]]],
          table.cell(inset: 4pt, align: center + horizon)[#block(height: 0.9cm)[#align(
            center + horizon,
          )[#strong[备注]]]],
          ..for (index, item) in task-schedule.enumerate() {
            (
              table.cell(inset: 4pt, align: center + horizon)[#block(height: 0.85cm)[#align(center + horizon)[#(
                index + 1
              )]]],
              table.cell(inset: 4pt, align: center + horizon)[#block(height: 0.85cm)[#align(
                center + horizon,
              )[#item.content]]],
              table.cell(inset: 4pt, align: center + horizon)[#block(height: 0.85cm)[#align(
                center + horizon,
              )[#item.time]]],
              table.cell(inset: 4pt, align: center + horizon)[#block(height: 0.85cm)[#align(
                center + horizon,
              )[#item.remark]]],
            )
          },
          table.cell(colspan: 4, inset: 10pt, align: top + left)[
            #block(width: 100%, height: 5.2cm)[
              #set align(left)
              #text(font: body-font, size: 12pt, weight: "bold")[课题信息：]
              #v(0.4cm)
              #grid(
                columns: (2em, auto),
                row-gutter: 0.4cm,
                [],
                [课题性质：#h(1em) #if kind == "设计" { [$square.filled$ 设计 #h(1.5em) $square$ 论文] } else { [$square$ 设计 #h(1.5em) $square.filled$ 论文] }],

                [],
                [课题来源：#h(1em) #if task-source == "科学研究" { [$square.filled$ 科学研究] } else { [$square$ 科学研究] } #h(1.5em) #if task-source == "生产/社会实际" { [$square.filled$ 生产/社会实际] } else { [$square$ 生产/社会实际] } #h(1.5em) #if task-source == "自拟课题" { [$square.filled$ 自拟课题] } else { [$square$ 自拟课题] } #h(1.5em) #if task-source == "其他" { [$square.filled$ 其他] } else { [$square$ 其他] }],

                [],
                [发出任务书日期：#if task-issue-date != none { [#task-issue-date.at(0) 年 #h(0.5em) #task-issue-date.at(1) 月 #h(0.5em) #task-issue-date.at(2) 日] } else { [#box(width: 3em, stroke: (bottom: 0.5pt)) 年 #box(width: 1.5em, stroke: (bottom: 0.5pt)) 月 #box(width: 1.5em, stroke: (bottom: 0.5pt)) 日] }],
              )
              #v(1.2cm)
              #pad(right: 1.5cm)[
                #align(right)[
                  #box(width: 6.5cm)[
                    #grid(
                      columns: (auto, 1fr),
                      align: (left, left + bottom),
                      [指导教师签名：], line(length: 100%, stroke: 0.5pt),
                    )
                    #v(0.4cm)
                    #grid(
                      columns: (auto, 1fr),
                      [#h(5.5em)],
                      align(center)[#if task-advisor-date != none {
                        [#task-advisor-date.at(0) 年 #h(0.5em) #task-advisor-date.at(1) 月 #h(0.5em) #task-advisor-date.at(2) 日]
                      } else {
                        [#box(width: 2.5em, stroke: (bottom: 0.5pt)) 年 #box(width: 1.5em, stroke: (bottom: 0.5pt)) 月 #box(width: 1.5em, stroke: (bottom: 0.5pt)) 日]
                      }],
                    )
                  ]
                ]
              ]
            ]
          ],
          table.cell(colspan: 4, inset: 10pt, align: top + left)[
            #block(width: 100%, height: 4.2cm)[
              #text(font: body-font, size: 12pt, weight: "bold")[教研室意见：]
              #pad(right: 1.5cm)[
                #align(right)[
                  #v(2.5cm)
                  #box(width: 6.5cm)[
                    #grid(
                      columns: (auto, 1fr),
                      align: (left, left + bottom),
                      [教研室主任签名：], line(length: 100%, stroke: 0.5pt),
                    )
                    #v(0.4cm)
                    #grid(
                      columns: (auto, 1fr),
                      [#h(6.5em)],
                      align(center)[#if task-dept-date != none {
                        [#task-dept-date.at(0) 年 #h(0.5em) #task-dept-date.at(1) 月 #h(0.5em) #task-dept-date.at(2) 日]
                      } else {
                        [#box(width: 2em, stroke: (bottom: 0.5pt)) 年 #box(width: 1.5em, stroke: (bottom: 0.5pt)) 月 #box(width: 1.5em, stroke: (bottom: 0.5pt)) 日]
                      }],
                    )
                  ]
                ]
              ]
            ]
          ],
          table.cell(colspan: 4, inset: 10pt, align: top + right)[
            #block(width: 100%, height: 1.8cm)[
              #pad(right: 1.5cm)[
                #align(right)[
                  #v(0.7cm)
                  #box(width: 4.5cm)[
                    #grid(
                      columns: (auto, 1fr),
                      align: (left, left + bottom),
                      [学生签名：], line(length: 100%, stroke: 0.5pt),
                    )
                  ]
                ]
              ]
            ]
          ],
        )
      ]
    ]
    pagebreak()
  }

  set page(footer: roman-footer, numbering: "I")
  counter(page).update(1)

  heading(level: 1, numbering: none, outlined: false)[#text(font: heading-font, size: 15pt)[摘要]]
  set text(font: body-font, size: 12pt)
  set par(
    justify: true,
    leading: 1.1em,
    spacing: 1.1em,
    first-line-indent: (amount: 2em, all: true),
  )
  abstract-zh

  set par(first-line-indent: 0pt)
  block(above: 1em, below: 0pt)[
    #text(font: body-font, size: 12pt)[
      #strong[关键词：]#keywords-zh.join("；")
    ]
  ]

  pagebreak()

  heading(level: 1, numbering: none, outlined: false)[#text(
    font: "Times New Roman",
    size: 15pt,
    weight: "bold",
  )[Abstract]]
  set text(font: "Times New Roman", size: 12pt)
  set par(
    justify: true,
    leading: 1.1em,
    spacing: 1.1em,
    first-line-indent: (amount: 2em, all: true),
  )
  abstract-en

  set par(first-line-indent: 0pt)
  block(above: 1em, below: 0pt)[
    #text(font: "Times New Roman", size: 12pt)[
      #strong[Key words: ]#keywords-en.join("; ")
    ]
  ]

  pagebreak()

  heading(level: 1, numbering: none, outlined: false)[#text(font: heading-font, size: 15pt)[目录]]
  set text(font: body-font, size: 12pt)
  set par(justify: true, leading: 0.95em, spacing: 0pt, first-line-indent: 0pt)

  [#box(width: 0em, [])摘要 #box(width: 1fr, repeat[.]) #text(font: "Times New Roman", size: 12pt)[I] \ ]
  [#box(width: 0em, [])Abstract #box(width: 1fr, repeat[.]) #text(font: "Times New Roman", size: 12pt)[II] \ ]

  context {
    let toc-entries = query(heading).filter(entry => entry.level <= 3 and entry.location().page() > here().page())

    for entry in toc-entries {
      let loc = entry.location()
      let page-no = numbering(loc.page-numbering(), ..counter(page).at(loc))
      let head-no = if entry.numbering == none {
        none
      } else {
        numbering(entry.numbering, ..counter(heading).at(loc))
      }
      let indent = if entry.level == 1 { 0em } else if entry.level == 2 { 2em } else { 4em }
      let title = if head-no == none {
        entry.body
      } else {
        [#head-no #h(0.5em) #entry.body]
      }

      [#link(loc)[#box(width: indent, [])#title #box(width: 1fr, repeat[.]) #page-no] \ ]
    }
  }

  pagebreak()

  set page(header: body-header, footer: arabic-footer, numbering: "1")
  counter(page).update(1)
  set text(font: body-font, size: 12pt, lang: "zh")
  set par(
    justify: true,
    leading: 1.1em,
    spacing: 1.1em,
    first-line-indent: (amount: 2em, all: true),
  )
  body

  {
    show bibliography: it => box(width: 0pt, height: 0pt, hide(it))
    bibliography("references.bib", title: none)
  }
  {
    set text(font: body-font, size: small-font-size, lang: "zh")
    set par(
      justify: true,
      leading: 0.95em,
      spacing: 0.95em,
      first-line-indent: 0pt,
    )
    gb7714-bibliography(title: heading(level: 1, numbering: none)[参考文献])
  }

  if acknowledgements != none {
    pagebreak()
    heading(level: 1, numbering: none)[致谢]
    set text(font: body-font, size: 12pt)
    set par(first-line-indent: (amount: 2em, all: true))
    acknowledgements
  }

  if appendix != none {
    pagebreak()
    heading(level: 1, numbering: none)[附录]
    set text(font: body-font, size: 12pt)
    set par(first-line-indent: (amount: 2em, all: true))
    appendix
  }
}
