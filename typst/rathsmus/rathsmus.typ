#import "../template/template.typ": template
#show: template

////////////////////////////////////////////////////////////////////////////////

#let ERROR = text(red, "ERROR")

////////////////////////////////////////////////////////////////////////////////

#let D4 = 4
#let D6 = 6
#let D8 = 8
#let D10 = 10
#let D12 = 12
#let D20 = 20

#let STR = { smallcaps[str] }
#let DEX = { smallcaps[dex] }
#let CON = { smallcaps[con] }
#let INT = { smallcaps[int] }
#let WIS = { smallcaps[wis] }
#let CHA = { smallcaps[cha] }
#let HP = { smallcaps[hp] }
#let AC = { smallcaps[ac] }
#let DC = { smallcaps[dc] }

#let dice(count, die) = {
  underline([#{count}d#{die}])
}

#let damageDice(count, die, type) = {underline[#dice(count, die) #type]}

////////////////////////////////////////////////////////////////////////////////

#let PALADIN_LEVEL = 5
#let LEVEL = PALADIN_LEVEL

////////////////////////////////////////////////////////////////////////////////

#let displayIcon(n, icon) = box[
  #n#box(icon, height: 0.6em, baseline: -0.2em /*, fill: gray */)
]
#let notoEmojiIcon(s) = { text(1.0em, font: "Noto Emoji", [#s]) }

#let signed(x) = {
  if x >= 0 { [+#x] }
  else      { [#x] }
}

#let duplicate(n, s) = {
  let k = 0
  while k < n {
    k = k + 1
    [#s]
  }
}

#let circles(n) = { duplicate(n, "○") }

//// PALADIN TABLE /////////////////////////////////////////////////////////////

// scaling should be an array of pairs (a,b), where
//   `b` is the value reached when `n >= a`
#let manuallyScaledValue(n, scaling, defaultValue: ERROR) = {
  // sort in descending order, and find greatest lower bound
  let descending = scaling.sorted(key: ((x,y)) => -x)
  let idx = descending.position(((x,y)) => (n >= x))
  
  if idx == none { defaultValue }
  else           { descending.at(idx).at(1) }
}

// from Paladin table
#let PROFICIENCY_BONUS = {
  manuallyScaledValue(
    PALADIN_LEVEL, (
      (1,  2), // at level 1, proficiency becomes 2...
      (5,  3), // at level 5, proficiency becomes 3...
      (9,  4), // ...and so on
      (13, 5),
      (17, 6)
    )
  )
}

// from Paladin table
#let RESOURCE_CHANNEL_DIVINITY_ICON = { notoEmojiIcon("💫") }
#let RESOURCE_CHANNEL_DIVINITY = {
  manuallyScaledValue(
    PALADIN_LEVEL, (
      (1,  0),
      (3,  2),
      (11, 3)
    )
  )
}
#let RESOURCE_CHANNEL_DIVINITY_DISPLAY(n: RESOURCE_CHANNEL_DIVINITY) = {
  displayIcon(n, RESOURCE_CHANNEL_DIVINITY_ICON)
}


// from Paladin table
#let RESOURCE_PREPARED_SPELLS = {
  manuallyScaledValue(
    PALADIN_LEVEL, (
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

// from Paladin table
#let RESOURCE_SPELL_I_ICON = "Ⅰ"
#let RESOURCE_SPELL_I = {
  manuallyScaledValue(
    PALADIN_LEVEL, (
      (1,  2),
      (3,  3),
      (5,  4)
    )
  )
}
#let RESOURCE_SPELL_I_DISPLAY(n: RESOURCE_SPELL_I) = {
  displayIcon(n, RESOURCE_SPELL_I_ICON)
}

// from Paladin table
#let RESOURCE_SPELL_II_ICON = "Ⅱ"
#let RESOURCE_SPELL_II = {
  manuallyScaledValue(
    PALADIN_LEVEL, (
      (1,  0),
      (5,  2),
      (7,  3)
    )
  )
}
#let RESOURCE_SPELL_II_DISPLAY(n: RESOURCE_SPELL_II) = {
  displayIcon(n, RESOURCE_SPELL_II_ICON)
}

// from Paladin table
#let RESOURCE_SPELL_III_ICON = "Ⅲ"
#let RESOURCE_SPELL_III = {
  manuallyScaledValue(
    PALADIN_LEVEL, (
      (1,  0),
      (9,  2),
      (11,  3)
    )
  )
}
#let RESOURCE_SPELL_III_DISPLAY(n: RESOURCE_SPELL_III) = {
  displayIcon(n, RESOURCE_SPELL_III_ICON)
}

// from Paladin table
#let RESOURCE_SPELL_IV_ICON = "Ⅳ"
#let RESOURCE_SPELL_IV = {
  manuallyScaledValue(
    PALADIN_LEVEL, (
      (1,  0),
      (13, 1),
      (15, 2),
      (17, 3)
    )
  )
}
#let RESOURCE_SPELL_IV_DISPLAY(n: RESOURCE_SPELL_IV) = {
  displayIcon(n, RESOURCE_SPELL_IV_ICON)
}

// from Paladin table
#let RESOURCE_SPELL_V_ICON = { "V" }
#let RESOURCE_SPELL_V = {
  manuallyScaledValue(
    PALADIN_LEVEL, (
      (1,  0),
      (17, 1),
      (19, 2)
    )
  )
}
#let RESOURCE_SPELL_V_DISPLAY(n: RESOURCE_SPELL_V) = {
  displayIcon(n, RESOURCE_SPELL_V_ICON)
}

// lay on hands

#let RESOURCE_LAYONHANDS_VALUE = { PALADIN_LEVEL * 5 }
#let RESOURCE_LAYONHANDS_ICON = { notoEmojiIcon("🤲") }
#let RESOURCE_LAYONHANDS_DISPLAY(n) = { displayIcon(n, RESOURCE_LAYONHANDS_ICON) }

// paladin smite
#let RESOURCE_PALADIN_SMITE_ICON = { notoEmojiIcon("☄️") }
#let RESOURCE_PALADIN_SMITE = 1

// faithful steed
#let RESOURCE_FAITHFUL_STEED_ICON = { notoEmojiIcon("🐴") }
#let RESOURCE_FAITHFUL_STEED = 1

/////////////////////////////////////////////////////////////////////////////////

#let ATTR = (
  STR : 17,
  DEX : 8,
  CON : 16,
  INT : 8,
  WIS : 8,
  CHA : 15
)

#let PROFICIENCY = (
  STR : false,
  DEX : false,
  CON : false,
  INT : false,
  WIS : true,
  CHA : true
)

// first calculate attribute modifiers
#let MODIFIER = {
  let calcModifier(x) = calc.floor((x - 10)/2)
  (
    STR : calcModifier(ATTR.STR),
    DEX : calcModifier(ATTR.DEX),
    CON : calcModifier(ATTR.CON),
    INT : calcModifier(ATTR.INT),
    WIS : calcModifier(ATTR.WIS),
    CHA : calcModifier(ATTR.CHA)
  )
}

// next calculate derived modifiers
#let MODIFIER = (
  ..MODIFIER,
  STR_SAVE : MODIFIER.STR + (if PROFICIENCY.STR { 2 } else { 0 }),
  DEX_SAVE : MODIFIER.DEX + (if PROFICIENCY.DEX { 2 } else { 0 }),
  CON_SAVE : MODIFIER.CON + (if PROFICIENCY.CON { 2 } else { 0 }),
  INT_SAVE : MODIFIER.INT + (if PROFICIENCY.INT { 2 } else { 0 }),
  WIS_SAVE : MODIFIER.WIS + (if PROFICIENCY.WIS { 2 } else { 0 }),
  CHA_SAVE : MODIFIER.CHA + (if PROFICIENCY.CHA { 2 } else { 0 }),
)

// next calculate derived modifiers
#let MODIFIER = (
  ..MODIFIER,
  SPELL_ABILITY : MODIFIER.CHA, // Paladin casts with Charisma
  INITIATIVE    : MODIFIER.DEX
)

#let MODIFIER = (
  ..MODIFIER,
  WEAPON_ATTACK : MODIFIER.STR + PROFICIENCY_BONUS,
  SPELL_ATTACK  : MODIFIER.SPELL_ABILITY + PROFICIENCY_BONUS,
  SPELL_SAVE    : 8 + MODIFIER.SPELL_ABILITY + PROFICIENCY_BONUS,
)

//// ACTIONS ////////////////////////////////////////////////////////////////////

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
  else if action == RESOURCE_REACTION     { text(1.8em, [⁕]) }
  else if action == RESOURCE_FREE         { text(1.0em, emph[free]) }
  else { action }
}

////////////////////////////////////////////////////////////////////////////////

#let withCondition(condition, content) = {
  if(condition) { content }
  else          { text(gray, content) }
}

#let feature(title, actionCost, info: none, costInfo: none, condition: true, descr) = {
  let infoContent = {
    if info != none { [ #emph[(#info)] ] }
    else { strong(":") }
  }
  let costInfoContent = {
    if costInfo != none { [\ (#costInfo)] }
    else { none }
  }
  (
    withCondition(condition, [#actionIcon(actionCost)#costInfoContent]),
    withCondition(condition, [#strong(title)#infoContent #descr])
  )
}

#let featureTable(..features) = {
  table(
    //
    // table.header(
    //   [*Volume*], [*Parameters*],
    // ),
    //
    // stroke: none,
    columns: (1.4cm, 1fr),
    inset: (top: 0.5em),
    align: (center + top, left + horizon),
    ..features.pos().flatten()
    // for d in ingredients.pos() [
    //   #d 
    // ]
  )
}

////////////////////////////////////////////////////////////////////////////////


#grid(
  columns: (0.5fr, 0.5fr),
  align: (left, right),
  gutter: 1.0em,
  inset: 0em,
  [
    == *Rathsmus Raskolnikov* (Level #PALADIN_LEVEL Paladin)
    #v(0.45em)
    #{
      let label(s) = text(rgb("#333"), 0.8em, s)
      let labelMod = label(smallcaps[mod])
      let labelSave = label(smallcaps[save])
      
      table(
        columns: 12,
        stroke: none,
        inset: 0.25em,
        fill: (x,y) => {
          if      calc.rem(x, 4) == 2 { luma(200) }
          else if calc.rem(x, 4) == 3 { luma(230) }
          else { none }
        },
        none, none, labelMod, labelSave,
        none, none, labelMod, labelSave,
        none, none, labelMod, labelSave,
        align: center,
        [#{STR}], [#ATTR.STR], signed(MODIFIER.STR), signed(MODIFIER.STR_SAVE),
        [#{DEX}], [#ATTR.DEX], signed(MODIFIER.DEX), signed(MODIFIER.DEX_SAVE),
        [#{CON}], [#ATTR.CON], signed(MODIFIER.CON), signed(MODIFIER.CON_SAVE),
        [#{INT}], [#ATTR.INT], signed(MODIFIER.INT), signed(MODIFIER.INT_SAVE),
        [#{WIS}], [#ATTR.WIS], signed(MODIFIER.WIS), signed(MODIFIER.WIS_SAVE),
        [#{CHA}], [#ATTR.CHA], signed(MODIFIER.CHA), signed(MODIFIER.CHA_SAVE),
      )
    }
  ],box(stroke: gray, inset: 0.5em)[
    #align(left)[*Oath of Devotion* 
    - Let your word be your promise.
    - Protect the weak and never fear to act.
    - Let your honorable deeds be an example
    ]
  ]
)

#grid(
  columns: (0.55fr, 0.45fr),
  align: (left, right),
  [
  *Spell Slots:*
  #{ if RESOURCE_SPELL_I > 0   { [[#RESOURCE_SPELL_I_ICON #circles(RESOURCE_SPELL_I)]]     }}
  #{ if RESOURCE_SPELL_II > 0  { [[#RESOURCE_SPELL_II_ICON #circles(RESOURCE_SPELL_II)]]   }}
  #{ if RESOURCE_SPELL_III > 0 { [[#RESOURCE_SPELL_III_ICON #circles(RESOURCE_SPELL_III)]] }}
  #{ if RESOURCE_SPELL_IV > 0  { [[#RESOURCE_SPELL_IV_ICON #circles(RESOURCE_SPELL_IV)]]   }}
  #{ if RESOURCE_SPELL_V > 0   { [[#RESOURCE_SPELL_V_ICON #circles(RESOURCE_SPELL_V)]]     }}
  per long rest\
  *Channel Divinity:* [#RESOURCE_CHANNEL_DIVINITY_DISPLAY()] per long rest (+#RESOURCE_CHANNEL_DIVINITY_DISPLAY(n: 1) per short rest) \
  *Paladin Features:* [#RESOURCE_LAYONHANDS_DISPLAY(RESOURCE_LAYONHANDS_VALUE)] [#duplicate(RESOURCE_PALADIN_SMITE, text(0.8em, RESOURCE_PALADIN_SMITE_ICON))#duplicate(RESOURCE_FAITHFUL_STEED, text(0.8em,RESOURCE_FAITHFUL_STEED_ICON)) #text(0.8em, notoEmojiIcon("✨"))] per long rest
  ],[
    (#RESOURCE_PREPARED_SPELLS prepared spells, spell attack #signed(MODIFIER.SPELL_ATTACK), save #{DC}#MODIFIER.SPELL_SAVE) \
    Proficiency +#PROFICIENCY_BONUS, Initiative #MODIFIER.INITIATIVE \
    AC 16, Hit Dice 4d10, 49 HP \
  ]
)

#featureTable(
  feature(
    "Celestial Resistance",
    info: [Aasimar],
    [_passive_]
  )[
    You have resistance to #underline[necrotic] and #underline[radiant] damage.
  ],
  feature(
    "Darkvision",
    info: [Aasimar],
    [_passive_]
  )[
    You have 60ft of #underline[darkvision].
  ],
  /* ---------- */
  feature(
    "Weapon Attack",
    RESOURCE_ACTION,
    info: [Halberd or Glaive, Heavy, 2H]
  )[
    melee weapon attack #underline[#dice(1, D20)+#{MODIFIER.WEAPON_ATTACK}], deals #underline[#dice(1, D10)+#MODIFIER.STR slashing].
    - (_Reach_) Extends your #underline[reach] by 5ft for attacks and opportunity attacks.
    - (_Halberd/Cleave_) On a hit, attack a second creature within 5ft of the first; deals #damageDice(1, D10, "slashing").
    - (_Glaive/Graze_) Whenever an attack misses, deal #underline[#{MODIFIER.STR} slashing] damage anyway.
  ],
  /* ---------- */
  feature(
    "Savage Attacker",
    info: "Soldier",
    [_free_],
    condition: (PALADIN_LEVEL >= 2)
  )[
    Once per turn, roll damage dice for a weapon attack with advantage.
  ],
  /* ---------- */
  feature(
    "Extra Attack",
    [_free_],
    condition: (PALADIN_LEVEL >= 5)
  )[
    Attack twice instead of once whenever you take the Attack action.
  ],
  /* ---------- */
  feature(
    "Pole Strike",
    info: [Polearm Master],
    RESOURCE_BONUS_ACTION,
    condition: PALADIN_LEVEL >= 4
  )[
    Immediately after attacking with a polearm (heavy, reach, melee), roll a second attack to strike with the opposite end of the weapon, dealing #underline[#dice(1, D4)+#{MODIFIER.STR} bludgeoning] damage.
  ],
  /* ---------- */
  feature(
    "Interception",
    info: "Fighting Style",
    RESOURCE_REACTION,
    condition: (PALADIN_LEVEL >= 2)
  )[
    While holding a shield, simple, or martial weapon and a creature within #underline[5 ft.] of you is hit by a creature you can see, #underline[react] to reduce the damage taken by #underline[#dice(1, D10)+#{PROFICIENCY_BONUS}].
  ],
  /* ---------- */
  feature(
    "Reactive Strike",
    info: [Polearm Master],
    RESOURCE_REACTION,
    condition: PALADIN_LEVEL >= 4
  )[
    Opportunity attack any creature who enters your polearm's reach.
  ],
  /* ---------- */
  // feature(
  //   "Weapon Mastery",
  //   none,
  //   info: none
  // )[
  //   Grants mastery abilities for two weapons you are proficient with, per long rest.
    
  //   - _Cleave_ (Halberd): On a hit, take an #underline[attack] against a second creature #underline[within 5ft] of the first.
  //   - _Graze_ (Glaive): On a #underline[miss], deal damage equal to the ability modifier used for the attack roll.
  //   - _Topple_ (Lance): On a hit, the target is knocked #underline[prone] upon failing a #{CON}#{8 + MODIFIER.STR + PROFICIENCY_BONUS} save.
  //   - _Sap_ (Longsword, Flail): Hit creature has #underline[disadvantage] on its next attack roll before your next turn.
  //   These abilities apply even when it is not your turn, for example when attacking as a reaction!
  // ],
  /* ---------- */
  feature(
    "Celestial Revelation",
    info: [Aasimar],
    RESOURCE_BONUS_ACTION,
    costInfo: [-#text(0.8em, notoEmojiIcon("✨"))],
    condition: LEVEL >= 3
  )[
    Once per long rest, choose a transformation lasting #underline[1 min.].
    - (_Heavenly Wings_) Spectral wings sprout from your back, granting #underline[fly speed] equal to your speed.
    - (_Inner Radiance_) Searing light radiates from your ears and mouth.  Shed 10ft bright + 10ft dim light, dealing #underline[#{PROFICIENCY_BONUS} radiant] damage to creatures within #underline[10ft] at the end of each turn.
    - (_Necrotic Shroud_) Your eyes become pools of darkness and you sprout flightless wings.  Hostile creatures within 10ft must succeed a #{CHA}#{8+MODIFIER.CHA+PROFICIENCY_BONUS} save or become #underline[frightened] until your next turn ends.
    #v(-0.5em)
    On each turn, add #underline[+#{PROFICIENCY_BONUS}] radiant or necrotic damage to one attack or spell, depending on your choice.
  ],
  /* ---------- */
  feature(
    "Sacred Weapon",
    info: [Oath],
    RESOURCE_FREE,
    costInfo: [-#RESOURCE_CHANNEL_DIVINITY_ICON],
    condition: (PALADIN_LEVEL >= 3)
  )[
    For #underline[10 min.], imbue one held melee weapon with positive energy.
    - grants #underline[+#{calc.max(1, MODIFIER.CHA)}] to attack rolls, and you can choose to deal #underline[radiant] damage
    - weapon becomes magical and emits bright light in 20ft radius, dim light for additional 20ft
  ],
  /* ---------- */
  feature(
    "Paladin Smite",
    [(-#RESOURCE_PALADIN_SMITE_ICON)],
    info: none
  )[
    Cast *Divine Smite* without using a spell slot.
  ],
  /* ---------- */
  feature(
    "Smite Spells",
    info: [Rank I],
    RESOURCE_BONUS_ACTION,
    costInfo: [-*I*],
  )[V, cast immediately after melee or unarmed hit to increase damage.
  - (_Divine_) deals +#damageDice(2, D8, "radiant"), or +#damageDice(3, D8, "radiant") against Fiends and Undead.
  - (_Thundrous_) deals +#damageDice(2, D6, "thunder"), audible 300ft.  Target failing #{STR}#{MODIFIER.SPELL_SAVE} save is pushed 10ft and prone.
  - (_Searing_) deals +#damageDice(1, D6, "fire") now, and again each turn before extinguished by a #{CON}#{MODIFIER.SPELL_SAVE} save.
  - (_Wrathful_) deals +#damageDice(1, D6, "necrotic"), target is Frightened until succeeding an end-of-turn #{WIS}#{MODIFIER.SPELL_SAVE} save.
  ],
  feature(
    "Smite Spells",
    info: [Rank II],
    RESOURCE_BONUS_ACTION,
    costInfo: [-*II*],
  )[V, cast immediately after melee or unarmed hit to increase damage.
  - (_Shining_) V, concentration (1min).  Deals +#damageDice(2, D6, "radiant").  While active, target sheds 5ft bright light, cannot benefit from Invisibility, and attackers receive #underline[advantage].  
  ],
  /* ---------- */
  feature(
    "Divine Sense",
    RESOURCE_BONUS_ACTION,
    costInfo: [-#RESOURCE_CHANNEL_DIVINITY_ICON]
  )[
    For #underline[10 min.], open your awareness to detect Celestials, Fiends, and Undead.
    - You know the location and creature type of any such creatures within #underline[60 ft.]
    - You also detect the presence of any place or object that has been _consecrated_ or _desecrated_.
  ],
  feature(
    "Light",
    info: [Aasimar, cantrip],
    RESOURCE_ACTION,
  )[
    VM, touch a large or smaller object not worn or carried by someone else, causing it to shed 20ft bright + 40ft dim light for #underline[1 hour], colored as you like.
  ],
)

#pagebreak()

== Healing Spells

#featureTable(
  feature(
    "Lay on Hands",
    RESOURCE_BONUS_ACTION,
    info: none
  )[
    Touch a creature to heal 1#{HP} per #RESOURCE_LAYONHANDS_ICON, or use #RESOURCE_LAYONHANDS_DISPLAY(5) to cure Poison.
  ],
  feature(
    "Healing Hands",
    info: [Aasimar],
    RESOURCE_ACTION,
  )[
    Once per long rest, touch a creature to heal #underline[#dice(PROFICIENCY_BONUS, D4)#{HP}]. 
  ],
  feature(
    "Gentle Repose",
    info: [Rank II],
    [#ICON.action (-*II*)],
  )[
    VSM, touch, lasts 10 days.  Target is protected from decay and cannot become Undead.  Can be used to extend the time limit for raising the target from the dead.
  ],
  feature(
    "Lesser Restoration",
    info: [Rank II],
    text(baseline: -0.2em)[#text(1.8em, baseline: -0.05em, ICON.bonus_action) (-*II*)],
  )[
    VS, touch.  End one condition (Blinded, Deafened, Paralyzed, Poisoned).
  ],
  feature(
    "Prayer of Healing",
    info: [Rank II],
    [#text(size: 0.85em, [(10 min)])],
    costInfo: [-*II*],
  )[
    V.  Up to five creatures within 30ft gain the benefits of a *Short Rest* in addition to #underline[#dice(2, D8)#{HP}].  A creature can only be targeted by this spell once per long rest.
  ],
)

== Higher Levels
#featureTable(
  /* ---------- */
  feature(
    "Aura of Protection",
    [_passive_],
    condition: (PALADIN_LEVEL >= 6)
  )[
    You and allies within 10ft gain #underline[+#{calc.max(1, MODIFIER.CHA)}] to all saving throws.
    #withCondition(PALADIN_LEVEL >= 7)[
    - (_Aura of Devotion_) also grants immunity from Charmed for allies within the aura
    ]
    #withCondition(PALADIN_LEVEL >= 10)[
    - (_Aura of Courage_) also grants immunity from Frightened for allies within the aura
    ]
  ],
  /* ---------- */
  feature(
    "Faithful Steed",
    [#RESOURCE_FAITHFUL_STEED_ICON],
    info: none,
    condition: (PALADIN_LEVEL >= 5)
  )[
    Once per long rest, cast *Find Steed* at Rank I without using a spell slot.
  ],
  /* ---------- */
  feature(
    "Find Steed",
    info: [Rank I],
    costInfo: [-*I*],
    RESOURCE_ACTION,
    condition: (PALADIN_LEVEL >= 5),
    {
      let default_cast_rank=1;
      let cast_rank = default_cast_rank;
      [VS, 30ft, summon an #underline[Otherworldly Steed], resembling a large, rideable animal.
      - Disappears at 0#{HP} or upon your death.  Shares your Initiative, follows mounted combat rules.
      - #{AC}#{10+cast_rank} / #{HP}#{5+10*cast_rank} / speed 60ft / #{STR}18, #{DEX}12, #{CON}14, #{INT}6, #{WIS}12, #{CHA}8 / Telepathy #underline[1 mile]
      - (_Life Bond_) Within 5ft, steed also regains hitpoints when you are healed by a non-cantrip spell.
      - (_Slam_, #ICON.action) #underline[#dice(1, D20)+#{MODIFIER.SPELL_ATTACK}] to hit, deals #underline[#dice(1, D8)+#{cast_rank}] of #underline[radiant] (celestial), #underline[psychic] (fey), or #underline[necrotic] (fiend) damage
      - Use special ability per long rest, depending on your choice of creature type (Celestial, Fey, Fiend),
        - (_Fell Glare_, _Fiend_, #ICON.bonus_action)  Target failing #{WIS}#{MODIFIER.SPELL_SAVE} save is #underline[Frightened] until end of your next turn.
        - (_Fey Step_, _Fey_, #ICON.bonus_action) Steed and rider #underline[teleport] to unoccupied space up to 60ft away.
        - (_Healing Touch_, _Celestial_, #ICON.bonus_action) Heal creature within 5ft for #underline[#dice(2, D8)+#{cast_rank}]#{HP}.
      ]
    }
  ),
  /* ---------- */
  feature(
    "Abjure Foes",
    costInfo: [-#RESOURCE_CHANNEL_DIVINITY_ICON],
    RESOURCE_ACTION,
    condition: (PALADIN_LEVEL >= 9)
  )[
    #{MODIFIER.CHA} seen creatures within 60ft must succeed #{WIS}#{MODIFIER.SPELL_SAVE} save or become Frightened.  Each turn, target chooses (move OR action OR bonus action).  Lasts #underline[1 min.] or until creature takes damage.
  ],
)

== Spells (Oath of Devotion)

The following spells are always prepared.

#featureTable(
  feature(
    "Protect from Evil and Good",
    info: [Rank I],
    RESOURCE_ACTION,
    costInfo: [-*I*],
    condition: PALADIN_LEVEL >= 3
  )[
    VSM, touch, concentration (10 min.)
    - Affected creatures #underline[attack target with disadvantage], and cannot charm, frighten, or possess.
    - Grants protection against Aberrations, Celestials, Fey, Fiends, and Undead.
  ],
  feature(
    "Shield of Faith",
    info: [Rank I],
    text(baseline: -0.2em)[#text(1.8em, baseline: -0.05em, ICON.bonus_action) (-*I*)],
    condition: PALADIN_LEVEL >= 3
  )[
    VSM, 60ft, concentration (10 min.), grants +2#{AC} to chosen target.
  ],
  feature(
    "Aid",
    info: [Rank II],
    [#ICON.action (-*II*)],
    condition: PALADIN_LEVEL >= 5
  )[
    VSM, 30ft, lasts 8 hours.  Max and current #{HP} of 3 chosen creatures increases by #underline[+5#{HP}]
  ],
  feature(
    "Zone of Truth",
    info: [Rank II],
    RESOURCE_ACTION,
    costInfo: [-*II*],
    condition: PALADIN_LEVEL >= 5
  )[
    VS, 60ft, lasts 10min.  Creatures entering a 15ft sphere within range must pass a #{CHA}#{MODIFIER.SPELL_SAVE} save or become unable to speak a deliberate lie within.  You know the result of their save.  An affected creature is aware of the spell, and may respond evasively.
  ],
  feature(
    "Beacon of Hope",
    info: [Rank III],
    RESOURCE_ACTION,
    costInfo: [-*III*],
    condition: PALADIN_LEVEL >= 9
  )[
    VS, 30ft, concentration (1 min.).  Choose any creatures within range.  Each target has #underline[advantage] on Wisdom and Death saving throws, and regains max #{HP} from healing.
  ],
  feature(
    "Dispel Magic",
    info: [Rank III],
    RESOURCE_ACTION,
    costInfo: [-*III*],
    condition: PALADIN_LEVEL >= 9
  )[
    VS, 120ft.  Chose one creature, object, or magical effect.  Ends all ongoing spells of rank III or lower on the target.  For higher rank spells, make an ability check (#{DC}10+rank).
  ],
)

#pagebreak()
== Spells (Rank I, Paladin)

#featureTable(
  feature(
    "Cure Wounds",
    info: [Rank I],
    [#ICON.action (-*I*)],
  )[
    VS, touch.  Heal a creature for #underline[#dice(2, D8)+#{MODIFIER.SPELL_ABILITY}#{HP}].
  ],
  feature(
    "Bless",
    info: [Rank I],
    [#ICON.action (-*I*)],
  )[
    VSM, 30ft, concentration (1 min.).  Up to 3 targets receive #underline[+1d4] to attacks and saves.
  ],
  feature(
    "Divine Favor",
    info: [Rank I],
    text(baseline: -0.2em)[#text(1.8em, baseline: -0.05em, ICON.bonus_action) (-*I*)],
  )[
    VS, lasts 1 min, your weapon attacks deal an extra #damageDice(1, D4, "radiant") damage.
  ],
  feature(
    "Heroism",
    info: [Rank I],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    VS, concentration (1 min.).  Grants immunity from the Frightened condition.
    - The target also gains #underline[+#{MODIFIER.SPELL_ABILITY}] temporary #{HP} at the start of each of its turns.
  ],
  feature(
    "Command",
    info: [Rank I],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    V, 60ft.  Target failing #{WIS}#{MODIFIER.SPELL_SAVE} save must obey your command on its next turn:
    - (_Approach_) Target approaches you by most direct route, ending its turn once within 5ft.
    - (_Drop_) Target drops whatever it is holding and ends its turn.
    - (_Flee_) Target moves away from you by fastest possible means.
    - (_Grovel_) Target becomes Prone and ends its turn.
    - (_Halt_) Target cannot move and loses its bonus action.
  ],
  feature(
    "Compelled Duel",
    info: [Rank I],
    RESOURCE_BONUS_ACTION,
    costInfo: [-*I*],
  )[
    V, 30ft, concentration (1 min.).  Target failing #{WIS}#{MODIFIER.SPELL_SAVE} save is drawn to you.
    - Target has #underline[disadvantage] against creatures other than you, and requires #{WIS}#{MODIFIER.SPELL_SAVE} to move beyond 30ft.
    - Ends when 1) you attack any other creature, 2) you cast a spell targeting another hostile creature, 3) friendly creature damages target or casts harmful spell on it, or 4) you end your turn 30ft away.
  ],
  feature(
    "Detect Evil and Good",
    info: [Rank I],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    VS, concentration (10 min.), self/30ft.
    - Sense location of any Aberration, Celestial, Elemental, Fey, Fiend, Undead, or Hallow spell.
  ],
  feature(
    "Detect Magic",
    info: [Rank I],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    VS, concentration (10 min.), sense magical effects within 30ft of self.
    - Spend #text(0.7em, baseline: -0.3em, ICON.action) to see a faint aura around creature or object bearing magic, and learn the school of magic.
  ],
  feature(
    "Detect Poison and Disease",
    info: [Rank I, Ritual],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    Sense the location and kind of poisons, poisonous or venomous creatures, and magical contagions within 30ft of self.  
  ],
  feature(
    "Purify Food & Drink",
    info: [Rank I],
    [#ICON.action (-*I*)],
  )[
    Remove poison and rot from nonmagical food in a 5ft sphere.
  ],
)
== Spells (Rank II, Paladin)

#featureTable(
  feature(
    "Locate Object",
    info: [Rank II],
    RESOURCE_ACTION,
    costInfo: [-*II*],
  )[
    VSM, concentration (10 min.).  Sense direction and motion of familiar object within 1000 feet.  Can also be used to locate nearest object of a particular kind (tool, material, etc.).
  ],
)

== Aasimar
Aasimar carry a spark of the Upper Planes within their souls. Whether descended from an angelic being or infused with celestial power, they can fan that spark to bring light, healing, and heavenly fury.

Aasimar can arise among any population of mortals. They resemble their parents, but live for up to 160 years and have features that hint at their celestial heritage, such as metallic freckles, luminous eyes, a halo, or the skin color of an angel (silver, opalescent green, or coppery red). These features start subtle and become obvious when the aasimar learns to reveal their full celestial nature.

== Personality / History

- Has spent time in jail, labor camps, asylums.
- No awareness of celestial heritage until very late in life.
  - perhaps lived normal life, but witnessed his friends, siblings, children, all age faster than him and pass on
- Has an anecdote for every situation, but not always believable.
- Always follows through on promises, although not necessarily as expected.