#import "dnd.typ" as dnd

// Calculates available number of Channel Divinity uses.
#let countChannelDivinity(paladinLevel)= {
  dnd.manuallyScaledValue(
    paladinLevel, (
      (1,  0),
      (3,  2),
      (11, 3)
    )
  )
}

//// SPELLCASTING //////////////////////////////////////////

// Calculate available number of prepared spells.
#let countPreparedSpells(paladinLevel) = {
  dnd.manuallyScaledValue(
    paladinLevel, (
      (1,  2),
      (2,  3),
      (3,  4),
      (4,  5),
      (5,  6),
      (7,  7),
      (9,  8),
      (11, 10),
      (13, 11),
      (15, 12),
      (17, 14),
      (19, 15)
    )
  )
}

