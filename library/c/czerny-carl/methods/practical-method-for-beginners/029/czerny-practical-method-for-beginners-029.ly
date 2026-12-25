\version "2.26.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 29, page 15 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.63)

\paper {
  oddFooterMarkup = \markup \raise #6.70 \with-dimensions #'(0 . 0) #'(-6.70 . 0) \fill-line { \line { \hspace #0.1 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 15
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.55\mm
  paper-height = 293.05\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 9.23\mm
  right-margin = 16.85\mm
  indent = 12.62\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "29." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.50) (alignment-distances . (7.96))) \euterpes-bars "23.88 40.12 56.56 72.97 88.45 104.12" \euterpes-places "9.7 12.2 14.5 16.8 19.3 21.7 | 26 28.5 30.9 33.2 35.7 38.1 | 42.4 44.8 47.1 49.6 52 54.2 | 58.7 61.2 63.4 65.9 68.5 70.7 | 75 77.4 79.6 81.9 84.2 86.3 | 90.4 92.7 94.9 97.2 99.6 102.1" g''4^\tweak extra-offset #'(0 . -0.4) -5( f''8^\tweak extra-offset #'(0 . 0) -4 e''4^3 d''8^2 |
        c''4-\tweak extra-offset #'(0 . 0.4) -1 e''8-\tweak extra-offset #'(0 . -0.4) -4 c''4-\tweak extra-offset #'(0 . -0.9) -2) g'8-\tweak extra-offset #'(0 . -1.0) -1( |
        b'4^\tweak extra-offset #'(0 . -1.1) -2 d''8-\tweak extra-offset #'(0 . -0.4) -4 b'4-\tweak extra-offset #'(0 . -0.7) -2) g'8-\tweak extra-offset #'(0 . -0.6) -1( |
        c''4-\tweak extra-offset #'(0 . -0.5) -3 g'8-1 c''4-2) e''8^\tweak extra-offset #'(0 . -0.6) -4( |
        g''4-\tweak extra-offset #'(0 . -0.4) -5 f''8 e''4 d''8 |
        c''4-\tweak extra-offset #'(0 . 0.5) -1 e''8-\tweak extra-offset #'(0 . -0.4) -4 c''4-\tweak extra-offset #'(0 . -0.8) -2) g'8^\tweak extra-offset #'(0 . -0.6) -1( |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.87) (alignment-distances . (8.12))) \euterpes-bars "21.95 36.08 56.27 74.11 92.76 111.49" \euterpes-places "6.8 9.5 12.1 14.6 17.1 19.8 | 24.4 27.1 29.6 32.2 | 41.3 43.8 46.6 49.1 51.7 54.3 | 58.8 61.4 64 66.7 69.6 72.1 | 76.6 79.4 82.1 84.9 87.8 90.7 | 95.2 98.2 101 103.8 106.5 109.2" b'4-\tweak extra-offset #'(0 . -1.5) -2 d''8 b'4) g'8( |
        c''-\tweak extra-offset #'(0 . -0.3) -3)-. c''-\tweak extra-offset #'(0 . -0.1) -2-. c''-\tweak extra-offset #'(-0.6 . -0.1) -1-. c''4.-\tweak extra-offset #'(0 . -0.2) -2 |
        } \repeat volta 2 { \ottava #1 \set Staff.ottavation = "8" d''8^\tweak extra-offset #'(0 . -0.8) -1( g''^\tweak extra-offset #'(0.4 . -3.1) -2 b''^\tweak extra-offset #'(0 . -1.3) -4 d'''^\tweak extra-offset #'(0 . -0.4) -5) d'''^\tweak extra-offset #'(0 . -0.2) -4-. d'''^\tweak extra-offset #'(0 . -0.1) -3-. |
        d'''-\tweak extra-offset #'(0 . -0.5) -5( c'''-\tweak extra-offset #'(0 . -1.2) -4 b'' a''4.) |
        d''8^\tweak extra-offset #'(0 . -0.7) -1( a''^\tweak extra-offset #'(0 . -0.9) -3 c'''^\tweak extra-offset #'(0 . -0.5) -5) c'''^\tweak extra-offset #'(0 . 0.0) -4-. c'''^\tweak extra-offset #'(0 . 0) -3-. c'''^\tweak extra-offset #'(0 . 0.0) -2-. |
        c'''-\tweak extra-offset #'(0 . -0.4) -5( b'' a'' g''4.) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.48) (alignment-distances . (8.27))) \euterpes-bars "22.45 40.24 58.21 76.31 94.19 111.65" \euterpes-places "6.8 9.7 12.3 15.1 17.5 20.3 | 24.8 27.5 30.2 32.9 35.6 38.2 | 42.7 45.4 48.3 50.8 53.5 56.3 | 60.8 63.3 65.9 68.6 71.2 74 | 79 81.7 84.1 86.7 89.3 91.9 | 96.6 99.1 101.4 103.9 106.6 109.2" d''8( g'' b'' d'''_\tweak extra-offset #'(-0.6 . 1.8) -5)-. d'''_\tweak extra-offset #'(-0.4 . 1.6) -4-. d'''_\tweak extra-offset #'(-0.8 . 1.5) -3-. |
        d'''_\tweak extra-offset #'(-0.6 . 1.8) -5( c''' b'' a''4.) |
        d''8( a'' c'''-\tweak extra-offset #'(0 . -0.4) -5) c'''^\tweak extra-offset #'(0 . -0.4) -4( b'' a'' |
        g''^\tweak extra-offset #'(0 . -0.1) -1) g''-\tweak extra-offset #'(0 . 0) -2-. g''-\tweak extra-offset #'(0 . 0.1) -1-. g''-\tweak extra-offset #'(0 . -0.1) -3-. g''-\tweak extra-offset #'(0 . -0.1) -2-. g''^\tweak extra-offset #'(0 . -0.1) -1-. |
        g''4-\tweak extra-offset #'(0 . -0.9) -5( f''8 e''4 d''8 |
        \ottava #0 c''4^\tweak extra-offset #'(0 . 0) -1 e''8^\tweak extra-offset #'(0 . -0.1) -4 c''4^\tweak extra-offset #'(0.4 . -0.9) -2) g'8^\tweak extra-offset #'(0 . -0.6) -1( |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.41) (alignment-distances . (8.11))) \euterpes-bars "23.17 41.60 60.10 78.57 96.08 110.30" \euterpes-places "6.8 9.9 12.6 15.2 18 20.6 | 25.4 28.2 30.9 33.6 36.5 39.1 | 44 46.7 49.4 52.2 55.1 57.9 | 62.6 65.5 68.2 70.9 73.7 76.4 | 80.6 83.3 86 88.6 91.2 93.7 | 98.4 101.1 103.8 106.4" b'4 d''8 b'4) g'8( |
        c''4-\tweak extra-offset #'(0 . -0.5) -3 g'8 c''4-\tweak extra-offset #'(0 . -0.4) -2) e''8( |
        g''4 f''8 e''4 d''8 |
        c''4-\tweak extra-offset #'(0 . 0.0) -1 e''8-\tweak extra-offset #'(0 . -0.7) -4 c''4-\tweak extra-offset #'(0 . -0.7) -2) g'8( |
        b'4 d''8 b'4) g'8( |
        c''-3)-. c''-2-. c''-1-. c''4.-2 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { g,8_\tweak extra-offset #'(0 . -0.7) -5^\markup { \fontsize #1 \italic "stacc. il basso." } <f_\tweak extra-offset #'(0 . -0.7) -1 b,_\tweak extra-offset #'(0 . -0.6) -3> <f b,> g, <f b,> <f b,> |
        c_\tweak extra-offset #'(0 . -0.6) -4 <g e> <g e> c <g e> <g e> |
        g, <f d> <f d> g, <f d> <f d> |
        c_4 <g e> <g e> c <g e> <g e> |
        g, <f b,> <f b,> g, <f b,> <f b,> |
        c <g e> <g e> c <g e> <g e> |
        g, <f d> <f d> g, <f d> <f d> |
        <e-\tweak extra-offset #'(0 . 0.7) -1 c-\tweak extra-offset #'(0.5 . 6.8) -3> <e c> <e c> <e c>4. |
        } \repeat volta 2 { g8^\tweak extra-offset #'(0 . -2.5) -4 <d'^\tweak extra-offset #'(0 . -0.9) -1 b^\tweak extra-offset #'(0 . -0.8) -2> <d' b> g <d' b> <d' b> |
        d_\tweak extra-offset #'(0 . -0.3) -5 <c' a> <c' a> d <c' a> <c' a> |
        d <c' a> <c' a> d <c' a> <c' a> |
        \stemUp g_\tweak extra-offset #'(0.5 . 0) -4 <d' b> <d' b> g <d' b> <d' b> |
        g <d' b> <d' b> g <d' b> <d' b> |
        \stemNeutral d <c' a> <c' a> d <c' a> <c' a> |
        d <c' a> <c' a> d <c' a> <c' a> |
        <g-\tweak extra-offset #'(0 . 5.8) -3 b-\tweak extra-offset #'(0 . 1.1) -1>2. |
        g,8^\tweak extra-offset #'(0.7 . -0.4) -5 <f-\tweak extra-offset #'(0 . 1.0) -1 b,-\tweak extra-offset #'(0.4 . 7.7) -3> <f b,> g, <f b,> <f b,> |
        c_\tweak extra-offset #'(0 . -0.4) -4 <g e> <g e> c <g e> <g e> |
        g, <f d> <f d> g, <f d> <f d> |
        c_\tweak extra-offset #'(0 . -0.5) -4 <g e> <g e> c <g e> <g e> |
        g, <f b,> <f b,> g, <f b,> <f b,> |
        c_4 <g e> <g e> c <g e> <g e> |
        g, <f d> <f d> g, <f d> <f d> |
        <e_1 c_3> <e c> <e c> <e c>4. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
