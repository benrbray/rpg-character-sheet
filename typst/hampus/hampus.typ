#import "../template/template.typ": template
#import "dnd.typ": *
#import "paladin.typ": *
#import "characterSheet.typ" : *
#show: template

////////////////////////////////////////////////////////////////////////////////

#let PALADIN_LEVEL = 1
#let LEVEL = PALADIN_LEVEL

#let PROFICIENCY_BONUS = proficiencyBonus(PALADIN_LEVEL)

////////////////////////////////////////////////////////////////////////////////

#let displayIcon(n, icon) = box[
  #n#box(icon, height: 0.6em, baseline: -0.2em /*, fill: gray */)
]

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

//// PALADIN TABLE /////////////////////////////////////////

#let RESOURCE_PREPARED_SPELLS = countPreparedSpells(PALADIN_LEVEL);

// from Paladin table
#let RESOURCE_CHANNEL_DIVINITY_ICON = { notoEmojiIcon("💫") }
#let RESOURCE_CHANNEL_DIVINITY = countChannelDivinity(PALADIN_LEVEL);
#let RESOURCE_CHANNEL_DIVINITY_DISPLAY(n: RESOURCE_CHANNEL_DIVINITY) = {
  displayIcon(n, RESOURCE_CHANNEL_DIVINITY_ICON)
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
#let RESOURCE_LAYONHANDS_DISPLAY(n) = { displayIcon(n, Icon.LayOnHands) }

// paladin smite
#let RESOURCE_PALADIN_SMITE = 1

// faithful steed
#let RESOURCE_FAITHFUL_STEED = 1

/////////////////////////////////////////////////////////////////////////////////

#let ATTR = (
  STR : 13,
  DEX : 16,
  CON : 14,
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
  WEAPON_ATTACK_STR: MODIFIER.STR + PROFICIENCY_BONUS,
  WEAPON_ATTACK_FINESSE: calc.max(MODIFIER.STR, MODIFIER.DEX) + PROFICIENCY_BONUS,
  WEAPON_ABILITY_FINESSE: calc.max(MODIFIER.STR, MODIFIER.DEX),
  SPELL_ATTACK  : MODIFIER.SPELL_ABILITY + PROFICIENCY_BONUS,
  SPELL_SAVE    : 8 + MODIFIER.SPELL_ABILITY + PROFICIENCY_BONUS,
)

// Genie's Splendor
#let ARMOR_CLASS = 10 + MODIFIER.DEX + MODIFIER.CHA

////////////////////////////////////////////////////////////////////////////////

#let featureOld(
  title,
  actionCost,
  info: none,
  costInfo: none,
  condition: true,
  descr
) = {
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
    columns: (1.4cm, 1fr),
    inset: (top: 0.5em),
    align: (center + top, left + horizon),
    ..features.pos().flatten()
  )
}

////////////////////////////////////////////////////////////

#let abilityScoreTable = {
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

////////////////////////////////////////////////////////////////////////////////


#grid(
  columns: (0.5fr, 0.6fr),
  align: (left, right),
  gutter: 1.0em,
  inset: 0em,
  [
    == *Hampus Wringle* (Level #PALADIN_LEVEL Paladin)
    #v(0.45em)
    #abilityScoreTable
  ],
  box(stroke: gray, inset: 0.5em)[
    #align(left)[*Oath of the Noble Genies* 
    - Sow the seeds of creation amid the ashes of destruction.
    - Lead with splendor and grace.
    - Respect the elements, and fear their wrath.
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
  *Paladin Features:* [#RESOURCE_LAYONHANDS_DISPLAY(RESOURCE_LAYONHANDS_VALUE)] [#duplicate(RESOURCE_PALADIN_SMITE, text(0.8em, Icon.FaithfulSteed))#duplicate(RESOURCE_FAITHFUL_STEED, text(0.8em,Icon.FaithfulSteed)) #text(0.8em, notoEmojiIcon("✨"))] per long rest
  ],[
    (#RESOURCE_PREPARED_SPELLS prepared spells, spell attack #signed(MODIFIER.SPELL_ATTACK), save #{DC}#MODIFIER.SPELL_SAVE) \
    Proficiency +#PROFICIENCY_BONUS, Initiative #MODIFIER.INITIATIVE \
    AC #ARMOR_CLASS, Hit Dice 4d10, 49 HP \
  ]
)

////////////////////////////////////////////////////////////

#let NobleGenie = (
  ELEMENTAL_SMITE :
    feature(
      "Elemental Smite",
      info: [Noble Genie],
      resourceCost: [#Icon.ChannelDivinity],
      condition: (PALADIN_LEVEL >= 3)
    )[
      Immediately after a *Divine Smite*, call upon an elemental genie.
      // https://www.reddit.com/r/dndnext/comments/1otrhmm/daos_crush_a_thorough_dissection_for_the_future/
      - (_Dao's Crush_) Earth surrounds the target, inflicting *Grappled* and *Restrained*.
        - Escaping requires using an action to succeed a #STR#MODIFIER.SPELL_SAVE (_Athletics_) or #DEX#MODIFIER.SPELL_SAVE (_Acrobatics_) save.
        - Condition ends if the target becomes *Incapacitated* or is moved (e.g. via shove) more than 5ft.
      
      - (_Djinni's Escape_) Teleport 30ft, and take on a _semi-incorporeal_ form until your next turn ends.
        - Grants *Resistance* to bludgeon, slash, and pierce damage.
        - Grants *Immunity* to _grappled_, _prone_, and _restrained_ conditions.

      - (_Efreeti's Fury_) Flames burn (#damageDice(2, D4, [fire])) your target, then burn (#damageDice(2, D4, [fire])) a second creature within 30ft.

      - (_Marid's Surge_) Your target and each creature of your choice within a #underline[10ft emanation] originating from you must succeed a #STR#MODIFIER.SPELL_SAVE saving throw or be pushed 15ft away and knocked *Prone*.
    ],
  GENIE_SPLENDOR :
    feature(
      "Genie's Splendor",
      info: [Noble Genie],
      resourceCost: [_passive_],
      condition: (PALADIN_LEVEL >= 3)
    )[
      While not wearing armor (shield is allowed), +#{MODIFIER.DEX+MODIFIER.CHA}#AC.
    ],
  ELEMENTAL_SHIELDING :
    feature(
      "Elemental Shielding",
      info: [Noble Genie],
      resourceCost: [_free_],
      condition: (PALADIN_LEVEL >= 7)
    )[
      While in your Aura of Protection, allies have *Resistance* to one elemental damage type (Acid, Cold, Fire, Lightning, Thunder), chosen at the start of your turn.
    ],
  ELEMENTAL_REBUKE :
    feature(
      "Elemental Rebuke",
      info: [Noble Genie],
      resourceCost: [_free_],
      condition: (PALADIN_LEVEL >= 15)
    )[
      When hit by an attack roll, take half damage (rounded down).  Upon a failed #DEX#MODIFIER.SPELL_SAVE save, attacker takes #underline[#dice(2, D10)+#{MODIFIER.CHA}] elemental damage of your choice (Acid, Cold, Fire, Lightning, or Thunder), or half damage on a successful save.  (Available #MODIFIER.CHA times per long rest.)
    ],
)

// #nobleGenieSpells = (
//   (3, (Spell.ChromaticOrb, Spell.Elementalism, Spell.ThunderousSmite)),
//   (5, (Spell.MirrorImage, Spell.PhantasmalForce)),
//   (9, (Spell.Fly, Spell.GaseousForm))
//   (13, (Spell.ConjureMinorElemental, Spell.SummonElemental))
//   (17, (Spell.BanishingSmite, Spell.ContactOtherPlane))
// )

////////////////////////////////////////////////////////////

#let AirGenasi = (
  Darkvision:
    feature(
      "Darkvision",
      info: [Air Genasi],
      resourceCost: [_passive_],
    )[
      You have 60ft of #underline[darkvision], but cannot discern colors in darkness.
    ],
  UnendingBreath:
    feature(
      "Unending Breath",
      info: [Air Genasi],
      resourceCost: [_passive_],
    )[
      You can hold your breath indefinitely while not incapacitated.
    ],
  LightningResistance:
    feature(
      "Lightning Resistance",
      info: [Air Genasi],
      resourceCost: [_passive_],
    )[
      You have resistance to #underline[lightning] damage.
    ],
  MingleWithWind:
    feature(
      "Mingle with the Wind",
      info: [Air Genasi],
      resourceCost: [#Icon.MingleWithWind],
    )[
      Once per long rest, cast *Feather Fall* or *Levitate* without using a spell slot and without requiring the material component.
    ],
  ShockingGrasp:
    feature(
      "Shocking Grasp",
      info: [Air Genasi],
      actionCost: "action",
      resourceCost: [_cantrip_],
    )[
      VS, make a melee spell attack.  Roll with advantage against targets wearing metal armor.  On a hit, target takes #damageDice(1, D8, [lightning]) and loses #underline[reactions] until its next turn.
    ],
  FeatherFall:
    feature(
      "Feather Fall",
      info: [Rank I],
      actionCost: "reaction",
      resourceCost: [#v(-1em)#Icon.MingleWithWind / *I*],
      condition: (LEVEL >= 3)
    )[
      VM, 60ft, 1 min, slow the descent of 5 falling creatures of your choice to 60ft per round.  Until the spell ends these creatures take no fall damage and may land on their feet.
    ],
  Levitate:
    feature(
      "Levitate",
      info: [Rank II],
      actionCost: "action",
      resourceCost: [#Icon.MingleWithWind / *II*],
      condition: (LEVEL >= 5)
    )[
      VSM, 60ft, concentration 10min, one creature or loose object less than #underline[500lb] rises up to 20ft and remains suspended.  An unwilling creature makes a #CON#MODIFIER.SPELL_SAVE save to avoid the effect.
      
      - The target can move only by pushing or pulling against a fixed object or surface, as if climbing.
      - Each turn, adjust altitude by $plus.minus$ 20ft  (costs _movement_ if levitating yourself, otherwise an _action_).
      - When the spell ends, the target floats gently to the ground.
    ],
)

////////////////////////////////////////////////////////////

#let Paladin = (
  DivineSense:
    feature(
      "Divine Sense",
      actionCost: "bonus_action",
      resourceCost: [#Icon.ChannelDivinity],
      condition: (PALADIN_LEVEL >= 3),
    )[
      For #underline[10 min.], open your awareness to detect Celestials, Fiends, and Undead.
      - You know the location and creature type of any such creatures within #underline[60 ft.]
      - You also detect the presence of any place or object that has been _consecrated_ or _desecrated_.
    ],
  ExtraAttack:
    feature(
      "Extra Attack",
      resourceCost: [_free_],
      condition: (PALADIN_LEVEL >= 5)
    )[
      Attack twice instead of once whenever you take the Attack action.
    ],
  FaithfulSteed:
      /* ---------- */
    feature(
      "Faithful Steed",
      resourceCost: [#Icon.FaithfulSteed],
      info: none,
      condition: (PALADIN_LEVEL >= 5)
    )[
      Once per long rest, cast *Find Steed* at Rank I without using a spell slot.
    ],
  /* ---------- */
  FindSteed: 
    feature(
      "Find Steed",
      info: [Rank I],
      resourceCost: [*I*],
      actionCost: "action",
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
  AuraOfProtection:
    feature(
      "Aura of Protection",
      resourceCost: [_passive_],
      condition: (PALADIN_LEVEL >= 6)
    )[
      You and allies within 10ft gain #underline[+#{calc.max(1, MODIFIER.CHA)}] to all saving throws.
      #withCondition(PALADIN_LEVEL >= 10)[
      - (_Aura of Courage_) also grants immunity from Frightened for allies within the aura
      ]
    ],
  /* ---------- */
  AbjureFoes:
    feature(
      "Abjure Foes",
      resourceCost: [#Icon.ChannelDivinity],
      actionCost: "action",
      condition: (PALADIN_LEVEL >= 9)
    )[
      #{MODIFIER.CHA} seen creatures within 60ft must succeed #{WIS}#{MODIFIER.SPELL_SAVE} save or become Frightened.  Each turn, target chooses (move OR action OR bonus action).  Lasts #underline[1 min.] or until creature takes damage.
    ],
  PaladinSmite:
    feature(
      "Paladin Smite",
      resourceCost: [#Icon.PaladinSmite],
      info: none,
      condition: (PALADIN_LEVEL >= 3),
    )[
      Once per long rest, cast *Divine Smite* without using a spell slot.
      - (Beyond affording an extra smite, this avoids expending multiple spell slots in a single turn!)
    ],
  SmiteSpellsRankI:
    feature(
      "Smite Spells",
      info: [Rank I],
      actionCost: "bonus_action",
      resourceCost: [*I*],
    )[
      V, cast immediately after melee or unarmed hit to increase damage.
      - (_Divine_) deals +#damageDice(2, D8, "radiant"), or +#damageDice(3, D8, "radiant") against Fiends and Undead.
      - (_Thundrous_) deals +#damageDice(2, D6, "thunder"), audible 300ft.  Target failing #{STR}#{MODIFIER.SPELL_SAVE} save is pushed 10ft and prone.
      - (_Searing_) deals +#damageDice(1, D6, "fire") now, and again each turn before extinguished by a #{CON}#{MODIFIER.SPELL_SAVE} save.
      - (_Wrathful_) deals +#damageDice(1, D6, "necrotic"), target is Frightened until succeeding an end-of-turn #{WIS}#{MODIFIER.SPELL_SAVE} save.
    ],
  SmiteSpellsRankII:
    feature(
      "Smite Spells",
      info: [Rank II],
      actionCost: "bonus_action",
      resourceCost: [*II*],
    )[
      V, cast immediately after melee or unarmed hit to increase damage.
      - (_Shining_) V, concentration (1min).  Deals +#damageDice(2, D6, "radiant").  While active, target sheds 5ft bright light, cannot benefit from Invisibility, and attackers receive #underline[advantage].  
    ],
  LayOnHands:
    feature(
      "Lay on Hands",
      actionCost: "bonus_action",
      info: none
    )[
      Touch a creature to heal 1#{HP} per #Icon.LayOnHands, or use 5 #Icon.LayOnHands to cure Poison.
    ],
)

// At Level 2, Paladins choose a Fighting Style.
#let FightingStyle = (
  Interception: 
    feature(
      "Interception",
      info: "Fighting Style",
      actionCost: "reaction",
      condition: (PALADIN_LEVEL >= 2)
    )[
      While holding a shield, simple, or martial weapon and a creature within #underline[5 ft.] of you is hit by a creature you can see, #underline[react] to reduce the damage taken by #underline[#dice(1, D10)+#{PROFICIENCY_BONUS}].
    ],
  Protection: 
    feature(
      "Protection",
      info: "Fighting Style",
      actionCost: "reaction",
      condition: (PALADIN_LEVEL >= 2)
    )[
      Use a shield to impose disadvantage on attack against creature within 5ft.
    ],
  TunnelFighter:
    feature(
      "Tunnel Fighter",
      info: "Fighting Style",
      actionCost: "bonus_action",
      condition: (PALADIN_LEVEL >= 2)
    )[
      Until your next turn, enter a _defensive stance_, allowing you to:
      - Make opportunity attacks without using your reaction.
      - Make one melee attack against a creature that moves more than 5ft, within your reach.
    ]
  // Dueling
  // Blessed Warrior
  // Great Weapon Fighting
)

#let Feature = (
  WeaponAttackPolearm:
    feature(
    "Weapon Attack",
    actionCost: "action",
    info: [Halberd or Glaive, Heavy, 2H]
  )[
    melee weapon attack #underline[#dice(1, D20)+#{MODIFIER.WEAPON_ATTACK_STR}], deals #underline[#dice(1, D10)+#MODIFIER.STR slashing].
    - (_Reach_) Extends your #underline[reach] by 5ft for attacks and opportunity attacks.
    - (_Halberd/Cleave_) On a hit, attack a second creature within 5ft of the first; deals #damageDice(1, D10, "slashing").
    - (_Glaive/Graze_) Whenever an attack misses, deal #underline[#{MODIFIER.STR} slashing] damage anyway.
  ],
  WeaponAttackScimitar:
    feature(
    "Weapon Attack",
    actionCost: "action",
    info: [Scimitar, Finesse, Light]
  )[
    melee weapon attack #underline[#dice(1, D20)+#{MODIFIER.WEAPON_ATTACK_FINESSE}], deals #underline[#dice(1, D6)+#MODIFIER.WEAPON_ABILITY_FINESSE slashing].
    - (_Light_) Use a bonus action to make an extra attack with a second Light weapon (base damage only).
    - (_Nick_) Once per turn, take your _Light_ attack during your Attack action (without spending #text(1.2em, ICON.bonus_action)).
  ],
)

////////////////////////////////////////////////////////////

// These feats come from a Background.
#let OriginFeat = (
  SavageAttacker: feature(
    "Savage Attacker",
    info: "Soldier",
    actionCost: [_free_],
  )[
    Once per turn, roll damage dice for a weapon attack with advantage.
  ],
)

#let Feat = (
  /* ---------- */
  PolearmMaster: (
    PoleStrike:
      feature(
        "Pole Strike",
        info: [Polearm Master],
        actionCost: RESOURCE_BONUS_ACTION,
      )[
        Immediately after attacking with a polearm (heavy, reach, melee), roll a second attack to strike with the opposite end of the weapon, dealing #underline[#dice(1, D4)+#{MODIFIER.STR} bludgeoning] damage.
      ],
    ReactiveStrike:
      feature(
        "Reactive Strike",
        info: [Polearm Master],
        actionCost: RESOURCE_REACTION,
      )[
        Opportunity attack any creature who enters your polearm's reach.
      ],
  ),
  /* ---------- */
  LordAlliance: (
    InspiringStrike: 
      feature(
        "Inspiring Strike",
        info: [Lord's Alliance],
        actionCost: [_free_],
      )[
        Upon a critical hit, grant *Inspiration* to an ally within 30ft.
      ],
    ReassertHonor: 
      feature(
        "Reassert Honor",
        info: [Lord's Alliance],
        actionCost: [_free_],
      )[
        When an enemy you can see deals damage to an ally within 5ft, gain Advantage on your next attack roll against the attacker, before the end of your next turn.
      ],
  ),
  /* ---------- */
  Sentinel: (
    Guardian:
      feature(
        "Guardian",
        info: [Sentinel],
        actionCost: [_free_],
      )[
        Immediately after a creature within 5ft uses *Disengage* or hits a target other than you with an attack, make an *Opportunity Attack*.
      ],
    Halt:
      feature(
        "Halt",
        info: [Sentinel],
        actionCost: [_free_],
      )[
        When you hit with an opportunity attack, target's speed becomes zero until next turn.
      ],
  ),
  ZhentarimRuffian: (
    ExploitOpening:
      feature(
        "Exploit Opening",
        info: [Zhentarim Ruffian],
        actionCost: [_free_],
      )[
        When you roll damage for an *Opportunity Attack*, you can roll the damage dice twice and use either roll against the target.
      ],
    FamilyFirst:
      feature(
        "Family First",
        info: [Zhentarim Ruffian],
        actionCost: [_free_],
      )[
        If you have Heroic Inspiration when you roll Initiative, you can expend it to give yourself and your allies Advantage on that Initiative roll.
      ],
  ),
  ZhentarimTactics: (
    Retaliate:
      feature(
        "Retaliate",
        info: [Zhentarim Tactics],
        actionCost: [_free_],
      )[
        Immediately after a creature within 5ft of you hits you with a melee attack, make an *Opportunity Attack*.
      ],
    VersatileMerc:
      feature(
        "Versatile Merc",
        info: [Zhentarim Tactics],
        actionCost: [_free_],
      )[
        Once per long rest, gain Expertise in a skill of your choice.
      ],
  ),
  /* ---------- */
  HarperTeamwork: (
    WitheringWordplay:
      feature(
        "Withering Wordplay",
        info: [Harper Teamwork],
        actionCost: [_free_],
      )[
        When you take the *Help* action to assist an ally's attack roll against an enemy, that enemy has *Disadvantage* on its first saving throw before your next turn.
      ],
    InspiringWillpower:
      feature(
        "Inspiring Willpower",
        info: [Harper Teamwork],
        actionCost: [_free_],
      )[
        If you succeed on a saving throw to end the Frightened or Paralyzed condition on yourself, you can choose one ally you can see within 30 feet of yourself that has the same condition. That condition immediately ends for that ally.
      ],
  ),
  /* ---------- */
  FairyTrickster: (
    FaerieTrodTrotter:
      feature(
        "Faerie Trod Trotter",
        info: [Fairy Trickster],
        actionCost: [_free_],
      )[
        When you *Disengage*, difficult terrain costs no extra movement for the rest of your turn.
      ],
    FlusteringStrike:
      feature(
        "Flustering Strike",
        info: [Flustering Strike],
        actionCost: [_free_],
      )[
        When you hit a creature with an attack roll, the target must succeed on a Wisdom saving throw (DC 8 plus the ability modifier of the score increased by this feat and your Proficiency Bonus) or have *Disadvantage* on saving throws until the end of your next turn.

        You can use this benefit a number of times equal to your Proficiency Bonus, and you regain all expended uses when you finish a Long Rest.
      ],
  ),
  Clearcasting: (
    Clearcasting:
      feature(
        "Clearcasting",
        info: [Clearcasting],
        actionCost: [_free_],
      )[
        When you score a Critical Hit with a spell's attack roll, take a *Reaction* to cast a cantrip with a casting time of an action.
      ],
    ForceAdept:
      feature(
        "Force Adept",
        info: [Clearcasting],
        actionCost: [_free_],
      )[
        When you roll damage for a spell you cast that deals Force damage, you can treat any 1 on a damage die as a 2.
      ],
  ),
)

////////////////////////////////////////////////////////////

#featureTable(
  NobleGenie.GENIE_SPLENDOR,
  AirGenasi.Darkvision,
  AirGenasi.UnendingBreath,
  AirGenasi.LightningResistance,
  AirGenasi.MingleWithWind,
  Paladin.DivineSense,
)

== Support

#featureTable(
  Paladin.LayOnHands,
  Paladin.AuraOfProtection,
  NobleGenie.ELEMENTAL_SHIELDING,
  AirGenasi.FeatherFall,
  AirGenasi.Levitate,
)

#pagebreak()

== Melee Combat

#featureTable(
  Paladin.ExtraAttack,
  OriginFeat.SavageAttacker,
  Feature.WeaponAttackPolearm,
  Feature.WeaponAttackScimitar,
  AirGenasi.ShockingGrasp,
  FightingStyle.Interception
)

== Paladin Smite Spells

#featureTable(
  Paladin.PaladinSmite,
  NobleGenie.ELEMENTAL_SMITE,
  Paladin.SmiteSpellsRankI,
  Paladin.SmiteSpellsRankII,
)

#pagebreak()
== Higher Levels

#featureTable(
  Paladin.FaithfulSteed,
  Paladin.FindSteed,
  Paladin.AbjureFoes,
  NobleGenie.ELEMENTAL_REBUKE,
)

#pagebreak()
= Leveling Up

== Fighting Style Options

At Level 2, a paladin chooses *one* fighting style.

#featureTable(
  FightingStyle.Interception,
  FightingStyle.Protection,
  FightingStyle.TunnelFighter,
)

== Feats

=== Lord's Alliance Agent
#featureTable(
  ..Feat.LordAlliance.values()
)

=== Polearm Master
#featureTable(
  ..Feat.PolearmMaster.values()
)

=== Sentinel
#featureTable(
  ..Feat.Sentinel.values()
)

=== Zhentarim Feats
#featureTable(
  ..Feat.ZhentarimRuffian.values()
)
#featureTable(
  ..Feat.ZhentarimTactics.values()
)

=== Harper Teamwork
#featureTable(
  ..Feat.HarperTeamwork.values()
)

=== Fairy Trickster
#featureTable(
  ..Feat.FairyTrickster.values()
)
=== Clearcasting
#featureTable(
  ..Feat.Clearcasting.values()
)

////////////////////////////////////////////////////////////

// #featureTable(

  /* ---------- */
  
  /* ---------- */
  /* ---------- */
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
  /* ---------- */
  /* ---------- */
  /* ---------- */
// )

#pagebreak()

== Healing Spells

#featureTable(
  featureOld(
    "Gentle Repose",
    info: [Rank II],
    [#ICON.action (-*II*)],
  )[
    VSM, touch, lasts 10 days.  Target is protected from decay and cannot become Undead.  Can be used to extend the time limit for raising the target from the dead.
  ],
  featureOld(
    "Lesser Restoration",
    info: [Rank II],
    text(baseline: -0.2em)[#text(1.8em, baseline: -0.05em, ICON.bonus_action) (-*II*)],
  )[
    VS, touch.  End one condition (Blinded, Deafened, Paralyzed, Poisoned).
  ],
  featureOld(
    "Prayer of Healing",
    info: [Rank II],
    [#text(size: 0.85em, [(10 min)])],
    costInfo: [-*II*],
  )[
    V.  Up to five creatures within 30ft gain the benefits of a *Short Rest* in addition to #underline[#dice(2, D8)#{HP}].  A creature can only be targeted by this spell once per long rest.
  ],
)



== Spells (Rank I, Paladin)

#featureTable(
  featureOld(
    "Cure Wounds",
    info: [Rank I],
    [#ICON.action (-*I*)],
  )[
    VS, touch.  Heal a creature for #underline[#dice(2, D8)+#{MODIFIER.SPELL_ABILITY}#{HP}].
  ],
  featureOld(
    "Bless",
    info: [Rank I],
    [#ICON.action (-*I*)],
  )[
    VSM, 30ft, concentration (1 min.).  Up to 3 targets receive #underline[+1d4] to attacks and saves.
  ],
  featureOld(
    "Divine Favor",
    info: [Rank I],
    text(baseline: -0.2em)[#text(1.8em, baseline: -0.05em, ICON.bonus_action) (-*I*)],
  )[
    VS, lasts 1 min, your weapon attacks deal an extra #damageDice(1, D4, "radiant") damage.
  ],
  featureOld(
    "Heroism",
    info: [Rank I],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    VS, concentration (1 min.).  Grants immunity from the Frightened condition.
    - The target also gains #underline[+#{MODIFIER.SPELL_ABILITY}] temporary #{HP} at the start of each of its turns.
  ],
  featureOld(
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
  featureOld(
    "Compelled Duel",
    info: [Rank I],
    RESOURCE_BONUS_ACTION,
    costInfo: [-*I*],
  )[
    V, 30ft, concentration (1 min.).  Target failing #{WIS}#{MODIFIER.SPELL_SAVE} save is drawn to you.
    - Target has #underline[disadvantage] against creatures other than you, and requires #{WIS}#{MODIFIER.SPELL_SAVE} to move beyond 30ft.
    - Ends when 1) you attack any other creature, 2) you cast a spell targeting another hostile creature, 3) friendly creature damages target or casts harmful spell on it, or 4) you end your turn 30ft away.
  ],
  featureOld(
    "Detect Evil and Good",
    info: [Rank I],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    VS, concentration (10 min.), self/30ft.
    - Sense location of any Aberration, Celestial, Elemental, Fey, Fiend, Undead, or Hallow spell.
  ],
  featureOld(
    "Detect Magic",
    info: [Rank I],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    VS, concentration (10 min.), sense magical effects within 30ft of self.
    - Spend #text(0.7em, baseline: -0.3em, ICON.action) to see a faint aura around creature or object bearing magic, and learn the school of magic.
  ],
  featureOld(
    "Detect Poison and Disease",
    info: [Rank I, Ritual],
    RESOURCE_ACTION,
    costInfo: [-*I*],
  )[
    Sense the location and kind of poisons, poisonous or venomous creatures, and magical contagions within 30ft of self.  
  ],
  featureOld(
    "Purify Food & Drink",
    info: [Rank I],
    [#ICON.action (-*I*)],
  )[
    Remove poison and rot from nonmagical food in a 5ft sphere.
  ],
)
== Spells (Rank II, Paladin)

#featureTable(
  featureOld(
    "Locate Object",
    info: [Rank II],
    RESOURCE_ACTION,
    costInfo: [-*II*],
  )[
    VSM, concentration (10 min.).  Sense direction and motion of familiar object within 1000 feet.  Can also be used to locate nearest object of a particular kind (tool, material, etc.).
  ],
)

// == Spells (Oath of Devotion)

// The following spells are always prepared.

// #featureTable(
//   featureOld(
//     "Protect from Evil and Good",
//     info: [Rank I],
//     RESOURCE_ACTION,
//     costInfo: [-*I*],
//     condition: PALADIN_LEVEL >= 3
//   )[
//     VSM, touch, concentration (10 min.)
//     - Affected creatures #underline[attack target with disadvantage], and cannot charm, frighten, or possess.
//     - Grants protection against Aberrations, Celestials, Fey, Fiends, and Undead.
//   ],
//   featureOld(
//     "Shield of Faith",
//     info: [Rank I],
//     text(baseline: -0.2em)[#text(1.8em, baseline: -0.05em, ICON.bonus_action) (-*I*)],
//     condition: PALADIN_LEVEL >= 3
//   )[
//     VSM, 60ft, concentration (10 min.), grants +2#{AC} to chosen target.
//   ],
//   featureOld(
//     "Aid",
//     info: [Rank II],
//     [#ICON.action (-*II*)],
//     condition: PALADIN_LEVEL >= 5
//   )[
//     VSM, 30ft, lasts 8 hours.  Max and current #{HP} of 3 chosen creatures increases by #underline[+5#{HP}]
//   ],
//   featureOld(
//     "Zone of Truth",
//     info: [Rank II],
//     RESOURCE_ACTION,
//     costInfo: [-*II*],
//     condition: PALADIN_LEVEL >= 5
//   )[
//     VS, 60ft, lasts 10min.  Creatures entering a 15ft sphere within range must pass a #{CHA}#{MODIFIER.SPELL_SAVE} save or become unable to speak a deliberate lie within.  You know the result of their save.  An affected creature is aware of the spell, and may respond evasively.
//   ],
//   featureOld(
//     "Beacon of Hope",
//     info: [Rank III],
//     RESOURCE_ACTION,
//     costInfo: [-*III*],
//     condition: PALADIN_LEVEL >= 9
//   )[
//     VS, 30ft, concentration (1 min.).  Choose any creatures within range.  Each target has #underline[advantage] on Wisdom and Death saving throws, and regains max #{HP} from healing.
//   ],
//   featureOld(
//     "Dispel Magic",
//     info: [Rank III],
//     RESOURCE_ACTION,
//     costInfo: [-*III*],
//     condition: PALADIN_LEVEL >= 9
//   )[
//     VS, 120ft.  Chose one creature, object, or magical effect.  Ends all ongoing spells of rank III or lower on the target.  For higher rank spells, make an ability check (#{DC}10+rank).
//   ],
// )