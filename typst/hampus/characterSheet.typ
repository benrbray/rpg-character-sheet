
////////////////////////////////////////////////////////////

#let notoEmojiIcon(s, size:1.0em) = { text(size, font: "Noto Emoji", [#s]) }

#let Icon = (
  ChannelDivinity : notoEmojiIcon("💫"),
  MingleWithWind: notoEmojiIcon("🌀", size: 0.9em), // 🌀🌪️
  PaladinSmite: notoEmojiIcon("☄️"),
  FaithfulSteed: notoEmojiIcon("🐴"),
  LayOnHands: notoEmojiIcon("🤲"),
  RankI: [*I*],
  RankII: [*II*],
  RankIII: [*III*],
  RankIV: [*IV*],
  RankV: [*V*],
)

// action economy

#let RESOURCE_ACTION = "action"
#let RESOURCE_BONUS_ACTION = "bonus_action"
#let RESOURCE_FREE = "free_action"
#let RESOURCE_REACTION = "reaction"

#let ICON = (
  action : text(0.6em, "⬤"),
  bonus_action: sym.triangle.stroked.t,
  reaction: "⁕",
)

#let actionIcon(action) = {
  if action == RESOURCE_ACTION            { text(0.6em, "⬤") }
  else if action == RESOURCE_BONUS_ACTION { text(1.8em, sym.triangle.stroked.t) }
  else if action == RESOURCE_REACTION     { text(1.6em, [⁕]) }
  else if action == RESOURCE_FREE         { text(1.0em, emph[free]) }
  else { action }
}

////////////////////////////////////////////////////////////

#let withCondition(condition, content) = {
  if(condition) { content }
  else          { text(gray, content) }
}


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
      #if actionCost != none and resourceCost != none { 
        linebreak()
      }
      #if resourceCost != none { resourceCost }
    ]),
    withCondition(condition, [#strong(title)#infoContent #descr])
  )
}