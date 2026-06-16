// ── Tokens ───────────────────────────────────────────────────────────────────

#let paper    = rgb("#F5F3EE")
#let ink      = rgb("#1a1a1a")
#let dim      = rgb("#9C9890")
#let rule-lt  = rgb("#D0CEC8")

// ── Helpers ──────────────────────────────────────────────────────────────────

#let col-head(t) = text(
  size: 9pt,
  weight: "bold",
  tracking: 0.9pt,
  fill: ink,
)[#upper(t)]

#let title-block(title, pg) = {
  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + top),
    gutter: 12pt,
    text(
      font: ("Baskerville", "Georgia", "Times New Roman"),
      size: 30pt,
      weight: "bold",
      style: "normal",
      fill: ink,
    )[#title],
    text(size: 9pt, fill: dim, tracking: 1pt)[#pg],
  )
  v(0.55em)
  line(length: 100%, stroke: 1.5pt + ink)
  v(0.95em)
}

// Table: opens + closes with thick rules, interior rows with hairlines
#let tbl-stroke(x, y) = (
  top:    if y == 0 { 1.5pt + ink } else { none },
  bottom: if y == 0 { 1pt + ink }   else { 0.4pt + rule-lt },
  left:   none,
  right:  none,
)

#let tbl-fill(x, y) = if y > 0 and calc.odd(y) { rgb("#ECEAE4") }

#let note(t) = {
  v(0.9em)
  text(size: 9.5pt, fill: dim)[#t]
}

// ── Rulers ───────────────────────────────────────────────────────────────────

#let print-cal = 0.125in

#let draw-rulers(pw, ph, dx-cal: 0pt, dy-cal: 0pt, tb-outset: 0pt) = {
  let blk   = 28pt
  let tc-cm = 12pt; let tc-hf = 7pt; let tc-mm = 3.5pt
  let ti-in = 12pt; let ti-hf = 7pt; let ti-qt = 5pt; let ti-ei = 3pt; let ti-sx = 1.5pt

  // Left — vertical cm, ticks pointing right
  place(top + left, dx: -0.575in, dy: -0.9in - print-cal + dy-cal,
    block(width: blk, height: ph)[
      #{
        place(left + top, dx: blk,
          line(start: (0pt, 0pt), end: (0pt, ph), stroke: 0.7pt + ink)
        )
        for i in range(0, 30) {
          let y = float(i) * 10mm
          if y <= ph {
            place(left + top, dx: blk - tc-cm, dy: y,
              line(start: (0pt, 0pt), end: (tc-cm, 0pt), stroke: 0.5pt + ink)
            )
            if i > 0 {
              place(left + top, dx: blk - tc-cm - 10pt, dy: y - 4pt,
                text(size: 7pt, fill: ink, str(i))
              )
            }
            for j in range(1, 10) {
              let ymm = y + float(j) * 1mm
              if ymm <= ph {
                let t = if j == 5 { tc-hf } else { tc-mm }
                place(left + top, dx: blk - t, dy: ymm,
                  line(start: (0pt, 0pt), end: (t, 0pt), stroke: 0.5pt + ink)
                )
              }
            }
          }
        }
      }
    ]
  )

  // Right — vertical imperial, ticks pointing left
  place(top + right, dx: 0.575in, dy: -0.9in - print-cal + dy-cal,
    block(width: blk, height: ph)[
      #{
        place(left + top,
          line(start: (0pt, 0pt), end: (0pt, ph), stroke: 0.7pt + ink)
        )
        for i in range(0, 180) {
          let y   = float(i) * (1in / 16)
          if y <= ph {
            let rem = calc.rem(i, 16)
            let t   = if rem == 0              { ti-in }
                 else if rem == 8              { ti-hf }
                 else if calc.rem(i, 4) == 0   { ti-qt }
                 else if calc.rem(i, 2) == 0   { ti-ei }
                 else                          { ti-sx }
            place(left + top, dy: y,
              line(start: (0pt, 0pt), end: (t, 0pt), stroke: 0.5pt + ink)
            )
            if rem == 0 and i > 0 {
              place(left + top, dx: ti-in + 2pt, dy: y - 4pt,
                text(size: 7pt, fill: ink, str(int(i / 16)))
              )
            }
          }
        }
      }
    ]
  )

  // Top — horizontal cm, ticks pointing down
  place(top + left, dx: -0.95in + dx-cal, dy: -0.4in - tb-outset,
    block(width: pw, height: blk)[
      #{
        let rb-y = 4pt
        place(left + top, dy: rb-y,
          line(length: pw, stroke: 0.7pt + ink)
        )
        for i in range(0, 30) {
          let xcm = float(i) * 10mm
          if xcm <= pw {
            place(left + top, dx: xcm, dy: rb-y,
              line(start: (0pt, 0pt), end: (0pt, tc-cm), stroke: 0.5pt + ink)
            )
            place(left + top, dx: xcm - 3pt, dy: rb-y + tc-cm + 1pt,
              text(size: 7pt, fill: ink, str(i))
            )
            for j in range(1, 10) {
              let xmm = xcm + float(j) * 1mm
              if xmm <= pw {
                let t = if j == 5 { tc-hf } else { tc-mm }
                place(left + top, dx: xmm, dy: rb-y,
                  line(start: (0pt, 0pt), end: (0pt, t), stroke: 0.5pt + ink)
                )
              }
            }
          }
        }
      }
    ]
  )

  // Bottom — horizontal imperial, ticks pointing up
  place(bottom + left, dx: -0.95in + dx-cal, dy: 0.4in + tb-outset,
    block(width: pw, height: 28pt)[
      #{
        let rb-y = 22pt
        place(left + top, dy: rb-y,
          line(length: pw, stroke: 0.7pt + ink)
        )
        for i in range(0, 180) {
          let x   = float(i) * (1in / 16)
          if x <= pw {
            let rem = calc.rem(i, 16)
            let t   = if rem == 0              { ti-in }
                 else if rem == 8              { ti-hf }
                 else if calc.rem(i, 4) == 0   { ti-qt }
                 else if calc.rem(i, 2) == 0   { ti-ei }
                 else                          { ti-sx }
            place(left + top, dx: x, dy: rb-y - t,
              line(start: (0pt, 0pt), end: (0pt, t), stroke: 0.5pt + ink)
            )
            if rem == 0 {
              place(left + top, dx: x - 2.5pt, dy: 1pt,
                text(size: 7pt, fill: ink, str(int(i / 16)))
              )
            }
          }
        }
      }
    ]
  )
}

// ── Page 1: Ease Allowances ───────────────────────────────────────────────────

#set page(
  paper: "us-letter",
  flipped: true,
  margin: (x: 0.95in, y: 0.9in),
  fill: paper,
)
#set text(
  font: ("Helvetica Neue", "Gill Sans", "Arial"),
  size: 11pt,
  fill: ink,
)

#title-block("Ease Allowances", "01 / 06")
#draw-rulers(11in, 8.5in, dx-cal: -print-cal, dy-cal: print-cal)

#table(
  columns: (1.1fr, 0.8fr, 0.8fr, 0.8fr, 2.2fr),
  fill: tbl-fill,
  stroke: tbl-stroke,
  inset: (x: 10pt, y: 10pt),
  col-head[Fit], col-head[Bust], col-head[Waist], col-head[Hips], col-head[Typical Application],
  [Very close / fitted], [0 – 1″],    [0 – ½″],  [0 – 1″],   [Corsetry, swimwear, bodysuits],
  [Fitted],              [1½ – 2½″],  [½ – 1″],  [1½ – 2″],  [Fitted bodice, sheath dress, pencil skirt],
  [Semi-fitted],         [2½ – 4″],   [1 – 2″],  [2½ – 3″],  [Tailored jacket, A-line skirt],
  [Relaxed],             [4 – 6″],    [2 – 4″],  [4 – 5″],   [Casual shirt, loose dress, relaxed trousers],
  [Oversized],           [6″+],     [4″+],   [5″+],    [Boxy coat, volume pieces, drop-shoulder],
)
#line(length: 100%, stroke: 1.5pt + ink)

#note[For custom drafting: add wearing ease first, then layer design ease on top. Commercial patterns already include both.]

// ── Page 2: Stitch Stretch ────────────────────────────────────────────────────

#pagebreak()
#set page(
  paper: "us-letter",
  flipped: false,
  margin: (x: 0.95in, y: 0.9in),
  fill: paper,
)

#title-block("Stitch Stretch Capacity", "02 / 06")
#draw-rulers(8.5in, 11in, tb-outset: 0.25in)

#table(
  columns: (2fr, 0.7fr, 2.3fr),
  fill: tbl-fill,
  stroke: tbl-stroke,
  inset: (x: 10pt, y: 10pt),
  col-head[Stitch Type], col-head[Stretch], col-head[Best For],
  [Straight lockstitch],             [0%],       [Wovens, all stable seams],
  [Narrow zigzag (0.5–1 mm wide)],   [\~15%],    [Stable knit seams, understitching],
  [Medium zigzag (2–3 mm wide)],     [\~30%],    [Knit seams, elastic casings],
  [3-step zigzag],                   [\~50%],    [Applying and encasing elastic],
  [Lightning / stretch stitch],      [\~35–40%], [Strong stretch seams, activewear],
  [3-thread overlock (serger)],      [\~50%],    [Knit seam construction + edge finish],
  [4-thread safety stitch],          [\~25%],    [Stable seam with overlocked edge],
  [Coverstitch (2- or 3-needle)],    [\~75%],    [Knit hems, activewear topstitching],
)
#line(length: 100%, stroke: 1.5pt + ink)

#note[Stretch % = approximate elongation before the seam breaks. Wovens: ~0%. Lightweight jersey: ~50%. Activewear/spandex blends: up to 100%.]

// ── Page 3: Needle & Thread ───────────────────────────────────────────────────

#pagebreak()
#set page(
  paper: "us-letter",
  flipped: false,
  margin: (x: 0.95in, y: 0.9in),
  fill: paper,
)

#let tex-bar(lo, hi, max: 160) = {
  let l = float(lo) / float(max) * 100%
  let w = float(hi - lo) / float(max) * 100%
  box(width: 100%, height: 11pt)[
    #place(left + horizon, dx: l)[
      #rect(width: w, height: 11pt, fill: rgb("#1a1a1a"), radius: 1.5pt)
    ]
  ]
}

#title-block("Needle & Thread", "03 / 06")
#draw-rulers(8.5in, 11in, tb-outset: 0.25in)

#table(
  columns: (auto, auto, 1fr),
  fill: tbl-fill,
  stroke: tbl-stroke,
  inset: (x: 10pt, y: 5pt),
  col-head[Needle], col-head[Tex Range], col-head[Range  (0 → 160)],
  [60],  [18–25],   tex-bar(18, 25),
  [65],  [18–27],   tex-bar(18, 27),
  [70],  [25–35],   tex-bar(25, 35),
  [75],  [27–40],   tex-bar(27, 40),
  [80],  [35–50],   tex-bar(35, 50),
  [90],  [45–60],   tex-bar(45, 60),
  [100], [55–75],   tex-bar(55, 75),
  [110], [70–90],   tex-bar(70, 90),
  [120], [90–120],  tex-bar(90, 120),
  [130], [110–135], tex-bar(110, 135),
  [140], [120–150], tex-bar(120, 150),
)
#line(length: 100%, stroke: 1.5pt + ink)

#note[Ranges overlap intentionally. Sweet spot: thread fills ~40–60% of the needle eye. Too thin risks skipped stitches; too thick causes shredding or needle breakage.]

#v(0.9em)

#table(
  columns: (auto, auto, auto),
  fill: tbl-fill,
  stroke: tbl-stroke,
  inset: (x: 12pt, y: 5pt),
  col-head[Line], col-head[Tex], col-head[Needle (EU)],
  [Mara 11],      [265], [160+],
  [Mara 15],      [200], [160],
  [Mara 30],      [100], [120],
  [Mara 50],      [60],  [90–100],
  [Mara 70],      [40],  [80–90],
  [MaraFlex 120], [38],  [80],
  [Mara 100],     [30],  [70–80],
  [Mara 120],     [25],  [65–70],
  [Mara 150],     [20],  [65],
  [Mara 220],     [13],  [60],
)
#line(length: 100%, stroke: 1.5pt + ink)

#note[Higher Mara number = finer thread = lower Tex. MaraFlex 120 is a stretch/elastic thread.]

// ── Page 5: Inches ↔ Centimeters ─────────────────────────────────────────────

#pagebreak()
#set page(
  paper: "us-letter",
  flipped: false,
  margin: (x: 0.95in, y: 0.9in),
  fill: paper,
)

#let make-int-range(start, end) = range(start, end + 1)

#let make-inch-rows(nums) = {
  let rows = ()
  for i in nums {
    rows.push([#i])
    rows.push([#calc.round(i * 2.54, digits: 1)])
  }
  rows
}

#let inch-sub-table(rows) = table(
  columns: (auto, auto),
  fill: tbl-fill,
  stroke: tbl-stroke,
  inset: (x: 8pt, y: 4pt),
  col-head[in], col-head[cm],
  ..rows,
)

#let make-cm-rows(nums) = {
  let rows = ()
  for i in nums {
    rows.push([#i])
    rows.push([#calc.round(i / 2.54, digits: 2)])
  }
  rows
}

#let cm-sub-table(rows) = table(
  columns: (auto, auto),
  fill: tbl-fill,
  stroke: tbl-stroke,
  inset: (x: 8pt, y: 4pt),
  col-head[cm], col-head[in],
  ..rows,
)

#let frac16-table = {
  let rows = ()
  for x in range(1, 16, step: 1) {
    rows.push([#str(x)/16″])
    rows.push([#calc.round(float(x) / 16, digits: 4)])
  }
  table(
    columns: (auto, auto),
    fill: tbl-fill,
    stroke: tbl-stroke,
    inset: (x: 8pt, y: 4pt),
    col-head[frac], col-head[in],
    ..rows,
  )
}

#draw-rulers(8.5in, 11in, tb-outset: 0.25in)

#grid(
  columns: (auto, 1fr),
  gutter: 32pt,
  align: top,
  // Left: fractions — table placed directly so auto column measures only table width
  table(
    columns: (auto, auto),
    fill: tbl-fill,
    stroke: tbl-stroke,
    inset: (x: 10pt, y: 4pt),
    col-head[in], col-head[cm],
    [⅛″], [0.3],
    [¼″], [0.6],
    [⅜″], [1.0],
    [½″], [1.3],
    [⅝″], [1.6],
    [¾″], [1.9],
    [⅞″], [2.2],
    [1″],  [2.5],
    [1¼″], [3.2],
    [1½″], [3.8],
    [1¾″], [4.4],
    [2″],  [5.1],
    [2½″], [6.4],
    [3″],  [7.6],
    [3½″], [8.9],
    [4″],  [10.2],
  ),
  // Right: 3 sub-tables of 20 rows — grid placed directly in 1fr column
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 16pt,
    inch-sub-table(make-inch-rows(make-int-range(1, 20))),
    inch-sub-table(make-inch-rows(make-int-range(21, 40))),
    inch-sub-table(make-inch-rows(make-int-range(41, 60))),
  ),
)

#v(1.2em)

#grid(
  columns: (1fr, auto),
  gutter: 16pt,
  align: top,
  grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 16pt,
    cm-sub-table(make-cm-rows(range(1, 10).map(x => float(x) / 10))),
    cm-sub-table(make-cm-rows(make-int-range(1, 20))),
    cm-sub-table(make-cm-rows(make-int-range(21, 40))),
    cm-sub-table(make-cm-rows(make-int-range(41, 60))),
  ),
  frac16-table,
)

// ── Page 6: oz/yd² ↔ GSM ─────────────────────────────────────────────────────

#pagebreak()
#set page(
  paper: "us-letter",
  flipped: false,
  margin: (x: 0.95in, y: 0.9in),
  fill: paper,
)

#let fmt-oz(i) = {
  if calc.rem(i, 2) == 0 { str(int(i / 2)) }
  else { str(int((i - 1) / 2)) + ".5" }
}

#let make-oz-rows(start, end) = {
  let rows = ()
  for i in range(start, end + 1) {
    rows.push([#fmt-oz(i)])
    rows.push([#int(calc.round(float(i) * 0.5 * 33.9057))])
  }
  rows
}

#let oz-sub-table(start, end) = table(
  columns: (auto, auto),
  fill: tbl-fill,
  stroke: tbl-stroke,
  inset: (x: 14pt, y: 9pt),
  col-head[oz/yd²], col-head[GSM],
  ..make-oz-rows(start, end),
)

#title-block("oz/yd² ↔ GSM", "05 / 06")
#draw-rulers(8.5in, 11in, tb-outset: 0.25in)

#grid(
  columns: (auto, auto),
  gutter: 32pt,
  align: top,
  oz-sub-table(1, 16),
  oz-sub-table(17, 32),
)

// ── Page 6: Button Sizes ──────────────────────────────────────────────────────

#pagebreak()
#set page(
  paper: "us-letter",
  flipped: false,
  margin: (x: 0.95in, y: 0.9in),
  fill: paper,
)

#let gcd(a, b) = if b == 0 { a } else { gcd(b, calc.rem(a, b)) }

#let fmt-inch-frac(ligne) = {
  let total = int(calc.round(float(ligne) / 40 * 16))
  let whole = int(total / 16)
  let rem   = calc.rem(total, 16)
  if rem == 0 {
    str(whole) + "″"
  } else {
    let g   = gcd(rem, 16)
    let num = int(rem / g)
    let den = int(16 / g)
    let frac = str(num) + "/" + str(den) + "″"
    if whole == 0 { frac } else { str(whole) + "-" + frac }
  }
}

#let btn-cell(ligne) = {
  let diam   = float(ligne) * 0.635mm
  let mm-val = calc.round(float(ligne) * 0.635, digits: 1)
  align(center)[
    #ellipse(
      width:  diam,
      height: diam,
      stroke: 0.8pt + ink,
      fill:   none,
    )
    #v(5pt)
    #text(size: 11pt, weight: "bold")[#str(ligne)L]
    #linebreak()
    #text(size: 8.5pt, fill: dim)[#str(mm-val) mm · #fmt-inch-frac(ligne)]
  ]
}

#title-block("Button Sizes", "06 / 06")
#draw-rulers(8.5in, 11in, tb-outset: 0.25in)

#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  row-gutter: 20pt,
  align: center,
  btn-cell(14), btn-cell(16), btn-cell(18), btn-cell(20),
  btn-cell(22), btn-cell(24), btn-cell(26), btn-cell(28),
  btn-cell(30), btn-cell(32), btn-cell(36), btn-cell(40),
  btn-cell(44), btn-cell(48), btn-cell(54), btn-cell(60),
)
