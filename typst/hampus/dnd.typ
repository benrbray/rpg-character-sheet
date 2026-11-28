
// dice
#let D4 = 4
#let D6 = 6
#let D8 = 8
#let D10 = 10
#let D12 = 12
#let D20 = 20

// attributes / ability scores
#let HP  = { smallcaps[hp] }
#let AC  = { smallcaps[ac] }
#let DC  = { smallcaps[dc] }
#let STR = { smallcaps[str] }
#let DEX = { smallcaps[dex] }
#let CON = { smallcaps[con] }
#let INT = { smallcaps[int] }
#let WIS = { smallcaps[wis] }
#let CHA = { smallcaps[cha] }

////////////////////////////////////////////////////////////

#let dice(count, die) = {
  underline([#{count}d#{die}])
}

#let damageDice(count, die, type) = {underline[#dice(count, die) #type]}

////////////////////////////////////////////////////////////

#let ERROR = text(red, "ERROR")

// scaling should be an array of pairs (a,b), where
//   `b` is the value reached when `n >= a`
#let manuallyScaledValue(n, scaling, defaultValue: ERROR) = {
  // sort in descending order, and find greatest lower bound
  let descending = scaling.sorted(key: ((x,y)) => -x)
  let idx = descending.position(((x,y)) => (n >= x))
  
  if idx == none { defaultValue }
  else           { descending.at(idx).at(1) }
}

#let proficiencyBonus(level) = {
  manuallyScaledValue(
    level, (
      (1,  2), // at level 1, proficiency becomes 2...
      (5,  3), // at level 5, proficiency becomes 3...
      (9,  4), // ...and so on
      (13, 5),
      (17, 6)
    )
  )
}