\version "2.24.0"

\header {
  title = "Nowhere Man"
  subtitle = "Rhythm Guitar Chord Progression"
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
  b4 b8 b r8 b8 b8 b8 | % Chorus Pattern: Q, E-E, E-Rest, E-E-E
}

guitarStrumming = {
  \global
  \improvisationOn
  
  % --- Measure 1: Verse 1 ---
  \bar "||"
  \mark \markup { \box \bold "Verse 1" }
  R1 | R1 | R1 | 
  r2. r8 b8 ~ | % Measure 4: Silent until the final eighth note, tied over
  
  b4 b b8 b b8 b | % Measure 5: Em7
  \strumVerse % 6: Gm
  \strumVerse % 7: D
  \strumVerse % 8: D
  
  \strumVerse % 9: D
  \strumVerse % 10: A
  \strumVerse % 11: G
  \strumVerse % 12: D
  \strumVerse % 13: Em7
  \strumVerse % 14: Gm
  \strumVerse % 15: D
  \strumVerse % 16: D 

  % --- Measure 17: Chorus ---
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
% 2. CHORD PROGRESSION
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
% 3. SCORE ASSEMBLY
% -------------------------------------------------------------
\score {
  <<
    \new ChordNames {
      \harmonies
    }
    \new Staff {
      \new Voice { \guitarStrumming }
    }
  >>
  \layout {
    \context {
      \Score
      \override BarNumber.break-visibility = #end-of-line-invisible
      barNumberVisibility = #all-bar-numbers-visible
    }
  }
}