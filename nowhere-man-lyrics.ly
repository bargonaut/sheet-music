\version "2.24.0"

\header {
  title = "Nowhere Man"
  subtitle = "Rhythm Guitar Chord Progression (V1.0 with Lyrics)"
  composer = "The Beatles"
}

global = {
  \key d \major
  \time 4/4
  \tempo \markup {
    \concat {
      \smaller \general-align #Y #DOWN \note {4} #1
      " = 120   "
      \italic "(Capo 2nd Fret)"
    }
  }
}

% -------------------------------------------------------------
% 1. GUITAR STRUMMING PATTERNS
% -------------------------------------------------------------
strumVerse = \relative c'' {
  b4 b b8 b b8 b |  % Standard Verse Pattern: Q, Q, E-E, E-E
}

strumChorus = \relative c'' {
  b4 b8 b8 ~ b8 b8 b8 b8 | % Chorus Pattern: Q, E-E(tied to 3), E-E-E-E
}

guitarStrumming = {
  \global
  \improvisationOn
  
  % --- Measure 1: Intro ---
  \bar "||"
  \mark \markup { \box \bold "Intro" }
  R1 | R1 | R1 | 
  r2. r8 b8 ~ | % Measure 4: Silent until the final eighth note, tied over
  
  b4 b b8 b b8 b | % Measure 5: Em7
  \strumVerse % 6: Gm
  \strumVerse % 7: D
  \strumVerse % 8: D
  
  % --- Measure 9: Verse 1 ---
  \bar "||"
  \mark \markup { \box \bold "Verse 1" }
  \strumVerse % 9: D
  \strumVerse % 10: A
  \strumVerse % 11: G
  \strumVerse % 12: D
  \strumVerse % 13: Em7
  \strumVerse % 14: Gm
  \strumVerse % 15: D
  \strumVerse % 16: D 

  % --- Measure 17: Chorus 1 ---
  \bar "||"
  \mark \markup { \box \bold "Chorus" }
  \strumChorus % 17: F#m
  \strumChorus % 18: G
  \strumChorus % 19: F#m
  \strumChorus % 20: G
  \strumChorus % 21: F#m
  \strumChorus % 22: Em7
  \strumChorus % 23: Asus4
  \strumChorus % 24: A 

  % --- Measure 25: Guitar Solo ---
  \bar "||"
  \mark \markup { \box \bold "Solo" }
  \strumVerse % 25: D 
  \strumVerse % 26: A
  \strumVerse % 27: G
  \strumVerse % 28: D
  \strumVerse % 29: Em7
  \strumVerse % 30: Gm
  \strumVerse % 31: D
  \strumVerse % 32: D

  % --- Measure 33: Verse 2 ---
  \bar "||"
  \mark \markup { \box \bold "Verse 2" }
  \strumVerse % 33: D
  \strumVerse % 34: A
  \strumVerse % 35: G
  \strumVerse % 36: D
  \strumVerse % 37: Em7
  \strumVerse % 38: Gm
  \strumVerse % 39: D
  \strumVerse % 40: D

  % --- Measure 41: Chorus 2 ---
  \bar "||"
  \mark \markup { \box \bold "Chorus 2" }
  \strumChorus % 41: F#m
  \strumChorus % 42: G
  \strumChorus % 43: F#m
  \strumChorus % 44: G
  \strumChorus % 45: F#m
  \strumChorus % 46: Em7
  \strumChorus % 47: Asus4
  \strumChorus % 48: A 

  % --- Measure 49: Verse 3 ---
  \bar "||"
  \mark \markup { \box \bold "Verse 3" }
  \strumVerse % 49: D 
  \strumVerse % 50: A
  \strumVerse % 51: G
  \strumVerse % 52: D
  \strumVerse % 53: Em7
  \strumVerse % 54: Gm
  \strumVerse % 55: D
  \strumVerse % 56: D

  % --- Measure 57: Chorus 3 ---
  \bar "||"
  \mark \markup { \box \bold "Chorus 3" }
  \strumChorus % 57: F#m
  \strumChorus % 58: G
  \strumChorus % 59: F#m
  \strumChorus % 60: G
  \strumChorus % 61: F#m
  \strumChorus % 62: Em7
  \strumChorus % 63: Asus4
  \strumChorus % 64: A 

  % --- Measure 65: Verse 4 ---
  \bar "||"
  \mark \markup { \box \bold "Verse 4" }
  \strumVerse % 65: D 
  \strumVerse % 66: A
  \strumVerse % 67: G
  \strumVerse % 68: D
  \strumVerse % 69: Em7
  \strumVerse % 70: Gm
  \strumVerse % 71: D
  \strumVerse % 72: D

  % --- Measure 73: Outro ---
  \bar "||"
  \mark \markup { \box \bold "Outro" }
  \strumVerse % 73: Em7
  \strumVerse % 74: Gm
  \strumVerse % 75: D
  \strumVerse % 76: D
  \strumVerse % 77: Em7
  \strumVerse % 78: Gm
  \strumVerse % 79: D
  \strumVerse % 80: D
  b1 \bar "|." % 81: Final D resolution
}

% -------------------------------------------------------------
% 2. VOCAL ALIGNMENT TRACK (Hidden/Silent guide for the lyrics)
% -------------------------------------------------------------
vocalRhythmGuide = \relative c'' {
  \global
  % M1-2
  b4 b b2 | b4 b b2 |
  % M3-4
  b4 b b2 | b4 b b2 |
  % M5
  b4 b b b |
  % M6: "nowhere plans for"
  b4 b b b |
  % M7: "no-body"
  b4 b b2 |
  % M8: Transition bar
  r1 |
  
  % M9-10: "Doesn't have a / point of view"
  b4 b b b | b4 b b2 |
  % M11-12: "Knows not where / he's going to"
  b4 b b b | b4 b b2 |
  
  % M13: "Isn't he a bit"
  b4 b b b |
  % M14: "like you and"
  b4 b b2 |
  % M15: "me"
  b1 |
  
  % M16: Beats 1-2 rest, Beats 3-4 trigger "Nowhere"
  r2 b4 b |
  % M17: Beat 1-2 "man", Beat 3 "please", Beat 4 rest
  b2 b4 r4 |
  % M18: Beats 1-2 "listen", Beats 3-4 "You don't know"
  b4 b b8 b b4 |
  % M19: Beat 1 rest, Beat 2 "what you're"
  r4 b4 b2 |
  % M20: Beats 1-2 "missing", Beats 3-4 "Nowhere man"
  b4 b b4 b |
  
  % M21: Beats 1-3.5 rest, Beat 4.5 "the"
  r2. r8 b8 |
  % M22: Beats 1-3 "w-o-o-orld", Beat 4 rest, Beat 4.5 "is"
  b2. r8 b8 |
  % M23: Beats 1-4 "at your command"
  b4 b b2 |
  
  % M24: Transition measure at end of Chorus 1
  r1 |
  
  % M25-32: GUITAR SOLO SECTION (No lyrics)
  R1 * 8 |
  
  % M33-34: "He's as blind as | he can be."
  b4 b b b | b4 b b2 |
  % M35-36: "Just sees what he | wants to see"
  b4 b b b | b4 b b2 |
  
  % M37: "Nowhere Man can you"
  b4 b b b8 b |
  % M38: "see me at"
  b4 b b r4 |
  % M39: "all?"
  b1 |
  
  % M40: Beats 1-2 rest, Beats 3-4 "Nowhere Man"
  r2 b4 b |
  % M41: Beat 1 "don't", Beats 2-4 rest
  b4 r2. |
  % M42: "worry. Take your time,"
  b4 b b b |
  % M43: Beat 1 "don't", Beats 2-4 rest
  b4 r2. |
  % M44: "hurry. Leave it all"
  b4 b b b |
  % M45: Beat 1 "till", Beats 2-4 rest
  b4 r2. |
  % M46: "somebody else lends"
  b4 b8 b b4 b4 |
  % M47: "you a hand."
  b4 b4 b2 |
  
  % M48: Full measure rest before Verse 3
  r1 |
  
  % M49: "Doesn't have a"
  b4 b b b |
  % M50: "point of view."
  b4 b b2 |
  % M51: "Knows not where he's"
  b4 b b b |
  % M52: "going to."
  b4 b b2 |
  % M53: "Isn't he a bit"
  b4 b b b |
  % M54: "like you and"
  b4 b b r4 |
  % M55: "me?"
  b1 |
  
  % M56: Beats 1-2 rest, Beats 3-4 "No-where man"
  r2 b4 b |
  % M57: Beat 1-2 "please", Beat 3-4 rest
  b2 r2 |
  % M58: Beat 1 "listen.", Beat 2 rest, Beats 3-4 "You don't know"
  b4 r4 b8 b b4 |
  % M59: Beat 1 rest, Beats 2-3 "what you're", Beat 4 rest
  r4 b4 b2 |
  % M60: Beats 1-2 "mis-sing,", Beats 3-4 "Nowhere man,"
  b4 b b4 b |
  % M61: Beats 1-3.5 rest, Beat 4.5 "the"
  r2. r8 b8 |
  % M62: Beats 1-3 "w-o-o-orld", Beat 4 rest, Beat 4.5 "is"
  b2. r8 b8 |
  % M63: Beats 1-4 "at your command."
  b4 b b2 |
  
  % M64: Transition measure at end of Chorus 3
  r1 |

  % M65: "He's a real ___" (3 notes + tie)
  b4 b b2 ~ |
  % M66: "no-o-whe-ere man"
  b4 b b b |
  % M67: "Sit -- ting in his" (4 notes)
  b4 b b b |
  % M68: "no -- whe -- ere land"
  b4 b b b |
  % M69: "Ma-king all his" (4 notes)
  b4 b b b |
  % M70: "no -- where plans for" (4 notes)
  b4 b b b |
  % M71: "n -- o -- body" (3 notes)
  b4 b b2 |
  % M72: Instrumental transition bars before Outro chorus repeats
  r4 r r r |

  % M73: "Ma-king all his" (4 notes)
  b4 b b b |
  % M75: "no -- where plans for" (4 notes)
  b4 b b b |
  % M76: "n -- o -- body" (3 notes)
  b4 b b2 |

  % M76
  r1 |
 % M77: "Ma-king all his" (4 notes)
  b4 b b b |
  % M78: "no -- where plans for" (4 notes)
  b4 b b b |
  % M79: "n -- o -- body" (3 notes)
  b4 b b2 |

}

% -------------------------------------------------------------
% 3. CHORD PROGRESSION
% -------------------------------------------------------------
harmonies = \chordmode {
  % Verse 1 & Intro (1-16)
  s1 | s1 | s1 | 
  s2. s8 e8:m7 | 
  s1 | g1:m | d1 | d1 |
  d1 | a1 | g1 | d1 | e1:m7 | g1:m | d1 | d1 |
  % Chorus 1 (17-24)
  fis1:m | g1 | fis1:m | g1 | fis1:m | e1:m7 | a1:sus4 | a1 |
  % Solo (25-32)
  d1 | a1 | g1 | d1 | e1:m7 | g1:m | d1 | d1 |
  % Verse 2 (33-40)
  d1 | a1 | g1 | d1 | e1:m7 | g1:m | d1 | d1 |
  % Chorus 2 (41-48)
  fis1:m | g1 | fis1:m | g1 | fis1:m | e1:m7 | a1:sus4 | a1 |
  % Verse 3 (49-56)
  d1 | a1 | g1 | d1 | e1:m7 | g1:m | d1 | d1 |
  % Chorus 3 (57-64)
  fis1:m | g1 | fis1:m | g1 | fis1:m | e1:m7 | a1:sus4 | a1 |
  % Verse 4 (65-72)
  d1 | a1 | g1 | d1 | e1:m7 | g1:m | d1 | d1 |
  % Outro (73-81)
  e1:m7 | g1:m | d1 | d1 |   
  e1:m7 | g1:m | d1 | d1 |   
  d1 |                       
}

% -------------------------------------------------------------
% 4. TEXT & LYRIC CONFIGURATION
% -------------------------------------------------------------
words = \lyricmode {
  % M1-2
  He's a real No -- where Man,
  % M3-4
  Sitting in his No -- where Land.
  % M5
  Ma -- king all his
  % M6
  no -- where plans for
  % M7
  no -- bo -- dy.
  
  % M9-10
  Does -- n't have a point of view,
  % M11-12
  Knows not where he's go -- ing to,
  
  % M13
  Isn't he a bit
  % M14
  like you and
  % M15
  me.
  
  % M16 beat 3
  No -- where
  % M17 b3
  man, please
  % M18 b1
  lis -- ten.
  % M18 b3
  You don't know
  % M19 b2
  what you're
  % M20 b1
  mis -- sing,
  % M20 b3
  Nowhere man,
  
  % M21 b4&
  the
  % M22
  w-o-o-orld
  % M22 b4&
  is
  % M23
  at your command.
  
  % M33-34
  He's as blind as he can be.
  % M35-36
  Just sees what he wants to see,
  
  % M37-39
  No -- where Man can you see me at all?
  
  % M40 b3
  __ Nowhere Man
  % M41
  don't
  % M42
  worry. Take your time,
  % M43
  don't
  % M44
  hurry. Leave it all
  % M45
  till ___
  % M46
  some-bo-dy else lends ___
  % M47
  you a hand. ___
  
  % M49
  Doesn't have a
  % M50
  point of view.
  % M51
  Knows not where he's
  % M52
  go -- ing to.
  % M53
  Isn't he a bit
  % M54
  like you and
  % M55
  me?
  
  % M56 beat 3
  __ No-where man,
  % M57 b3
  __ please __
  % M58 b1
  listen.
  % M58 b3
  __ You don't know
  % M59 b2
  __ what you're
  % M60 b1
  mis -- sing,
  % M60 b3
  __ Nowhere man,
  
  % M61 b4&
  __ the
  % M62
  w-o-o-orld
  % M62 b4&
  is
  % M63
  at your command.

  % M65
  He's a real ___
  % M66
  no-o-whe-ere man ___
  % M67
  Sit -- ting in his
  % M68
  no -- whe -- ere land
  % M69
  Ma -- king all his
  % M70
  no -- where plans for
  % M71
  no -- o -- body
  % M74
  Ma -- king all his
  % M75
  no -- where plans for
  % M76
  n -- o -- body ___
  % M77
  Ma-king all his
  % M78
  no -- where plans for
  % M79
  n -- o -- body
}

% -------------------------------------------------------------
% 5. SCORE ASSEMBLY
% -------------------------------------------------------------
\score {
  <<
    \new ChordNames {
      \harmonies
    }
    \new Staff {
      <<
        \new Voice { \guitarStrumming }
        \new Devnull = "vocals" { \vocalRhythmGuide }
      >>
    }
    \new Lyrics \lyricsto "vocals" { \words }
  >>
  \layout {
    \context {
      \Score
      \override BarNumber.break-visibility = #end-of-line-invisible
      barNumberVisibility = #all-bar-numbers-visible
    }
  }
}