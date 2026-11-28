#let notoEmojiIcon(s) = { text(1.0em, font: "Noto Emoji", [#s]) }

#let Icon = (
  ChannelDivinity : notoEmojiIcon("💫")
)

#let feature(
  title,
  actionCost : none,
  resourceCost : none,
  info: none,
  condition: true,
  descr
) = {
  let infoContent = {
    if info != none { [ #emph[(#info)] ] }
    else { strong(":") }
  }
  (
    withCondition(condition, [
      #if actionCost != none { actionIcon(actionCost) }
      #if resourceCost != none { resourceCost }
    ]),
    withCondition(condition, [#strong(title)#infoContent #descr])
  )
}