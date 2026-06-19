// ============================================================
// lib/privacy.typ: 输出层隐名辅助
// ============================================================

#let _disabled-selector = "__modern-upc-thesis-privacy-disabled__"

#let _field(info, key, default: "") = {
  info.at(key, default: default)
}

#let _privacy(info) = {
  info.at("privacy", default: (
    hide-author: false,
    hide-advisor: false,
    mask: "***",
  ))
}

#let _signatures(info) = {
  info.at("signatures", default: (:))
}

#let _hidden-name(info, key, hidden) = {
  let name = _field(info, key)
  if hidden and name != "" {
    name
  } else {
    _disabled-selector + key
  }
}

#let _advisor-surname(info, hidden) = {
  let advisor = _field(info, "advisor")
  if hidden and advisor != "" {
    advisor.first(default: _disabled-selector + "advisor-surname")
  } else {
    _disabled-selector + "advisor-surname"
  }
}

#let display-info(info) = {
  let privacy = _privacy(info)
  let hide-author = privacy.at("hide-author", default: false)
  let hide-advisor = privacy.at("hide-advisor", default: false)
  let mask = privacy.at("mask", default: "***")
  let author = _field(info, "author")
  let advisor = _field(info, "advisor")

  (
    title: _field(info, "title"),
    subtitle: _field(info, "subtitle"),
    author: if hide-author and author != "" { mask } else { author },
    advisor: if hide-advisor and advisor != "" { mask } else { advisor },
    student-id: _field(info, "student-id"),
    college: _field(info, "college"),
    major: _field(info, "major"),
    date: _field(info, "date"),
  )
}

#let display-signatures(info) = {
  let privacy = _privacy(info)
  let signatures = _signatures(info)
  let hide-author = privacy.at("hide-author", default: false)
  let hide-advisor = privacy.at("hide-advisor", default: false)

  (
    author: if hide-author { none } else { signatures.at("author", default: none) },
    advisor: if hide-advisor { none } else { signatures.at("advisor", default: none) },
    date: signatures.at("date", default: none),
  )
}

#let apply(body, info: (:)) = {
  let privacy = _privacy(info)
  let hide-author = privacy.at("hide-author", default: false)
  let hide-advisor = privacy.at("hide-advisor", default: false)
  let mask = privacy.at("mask", default: "***")
  let author-name = _hidden-name(info, "author", hide-author)
  let advisor-name = _hidden-name(info, "advisor", hide-advisor)
  let advisor-surname = _advisor-surname(info, hide-advisor)

  show author-name: mask
  show advisor-name: mask
  show advisor-surname + "老师": mask + "老师"
  show advisor-surname + "教授": mask + "教授"

  body
}
