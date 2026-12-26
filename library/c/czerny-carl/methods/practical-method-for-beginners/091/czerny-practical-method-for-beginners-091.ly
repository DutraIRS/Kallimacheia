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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 91, page 51 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \raise #8.52 \with-dimensions #'(0 . 0) #'(-8.52 . 0) \fill-line { \line { \hspace #0.05 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 51
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.54\mm
  paper-height = 293.03\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 10.08\mm
  right-margin = 14.39\mm
  indent = 15.07\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "91." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #0.86 \once \override Score.MetronomeMark.extra-offset = #'(0.85 . 0.58) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.16) (alignment-distances . (10.43))) \euterpes-bars "28.84 48.16 66.67 85.47 104.54" \euterpes-places "12.7 15.5 18.4 21.2 23.85 26.7 | 31.4 34.2 37 39.9 42.6 45.4 | 50.6 53.35 56 59 61.5 64.3 | 69.05 71.65 74.4 77.35 80 82.85 | 87.9 90.55 93.4 96.3 99 101.8" \stemUp <g-\tweak extra-offset #'(0 . -1.3) -1 b-\tweak extra-offset #'(0 . -7.3) -3>8-\tweak extra-offset #'(-1.5 . -0.3) \p-\tweak extra-offset #'(1.85 . 9.20) _\markup { \fontsize #1.46 \italic "legato." } <a c'> <g b> <a c'> <b_\tweak extra-offset #'(0 . 1.1) -1 d'_\tweak extra-offset #'(0 . 0.9) -3> <c' e'> \stemNeutral |
        <b d'> <c' e'> <b d'> <c' e'> <d'^1 fis'^3> <e' g'> |
        <d' fis'> <e' g'> <fis'^3 a'^5> <g'^1 b'^3> <a' c''> <b' d''> |
        <a'^2 c''^4> <b' d''> <a' c''> <b' d''> <a' c''> <g'^1 b'^\tweak extra-offset #'(0 . -0.6) -3> |
        <fis'^\tweak extra-offset #'(0 . -0.4) -2 a'^\tweak extra-offset #'(0 . -0.5) -4> <g'^\tweak extra-offset #'(0 . -0.5) -1 b'^\tweak extra-offset #'(0 . -0.7) -3> <a'^\tweak extra-offset #'(0 . -0.5) -2 c''^\tweak extra-offset #'(0 . -0.8) -4> <b'^\tweak extra-offset #'(0 . -0.4) -3 d''^\tweak extra-offset #'(0 . -0.6) -5> <c''^\tweak extra-offset #'(0 . -0.4) -1 e''^\tweak extra-offset #'(0 . -0.6) -3> <d''-\tweak extra-offset #'(0 . 9.3) -2 fis''-\tweak extra-offset #'(0 . 0.8) -4> |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.09) (alignment-distances . (9.44))) \euterpes-bars "27.17 48.04 66.56 91.01 112.76" \euterpes-places "9.1 12.34 15.24 18.5 21.55 24.74 | 29.8 33.05 36.09 39.5 42.45 45.65 | 50.6 53.8 56.95 59.95 63.09 | 71.65 75 78.25 81.55 84.7 88 | 93.7 97.15 100.15 103.5 106.45 109.95" \ottava #1 \set Staff.ottavation = "8" <e''^1 g''^3> <fis'' a''> <g''^1 b''^3> <a'' c'''> <b'' d'''> <a''^\tweak extra-offset #'(0.1 . 0.0) -2 c'''^\tweak extra-offset #'(0 . -0.3) -4> |
        <g'' b''> <a'' c'''> <b'' d'''> d'' <fis''^\tweak extra-offset #'(0.4 . 0.0) -2 c'''^\tweak extra-offset #'(0.4 . -0.4) -5> a''-4 |
        g''-3 d''-\tweak extra-offset #'(0 . -0.6) -1 b'-\tweak extra-offset #'(0.4 . -1.3) -2 d''-\tweak extra-offset #'(0.5 . -0.4) -4 g'4 |
        } \repeat volta 2 { <a''^1 c'''^\tweak extra-offset #'(0 . -0.4) -3>8-\tweak extra-offset #'(-0.5 . -0.5) \f <b'' d'''> <c''' e'''> <b'' d'''> <a''^\tweak extra-offset #'(0 . -0.4) -1 c'''^\tweak extra-offset #'(0 . -0.6) -3> <g''-\tweak extra-offset #'(0 . 7.5) -3 b''-\tweak extra-offset #'(0 . 0.8) -5> |
        <fis'' a''> <e''-\tweak extra-offset #'(0 . 6.7) -1 g''-\tweak extra-offset #'(0 . 0.5) -3> <d''^\tweak extra-offset #'(0.6 . -0.7) -2 fis''^\tweak extra-offset #'(0.4 . -0.7) -4> <c''^\tweak extra-offset #'(0 . -0.8) -1 e''^\tweak extra-offset #'(0 . -0.8) -3> <b'^\tweak extra-offset #'(0.5 . -1.0) -3 d''^\tweak extra-offset #'(0.4 . -1.0) -5> <a' c''> |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.42) (alignment-distances . (10.31))) \euterpes-bars "23.68 40.95 57.92 75.39 94.05 111.71" \euterpes-places "8.9 11.3 14 16.6 19.2 21.7 | 25.9 28.4 30.9 33.7 36 38.6 | 43.1 45.6 48 50.7 53.2 55.7 | 60 62.5 65 67.55 70.1 72.8 | 77.5 80.1 82.7 85.6 88.3 90.85 | 96.1 98.8 101.6 104.25 107" <g' b'> <a' c''> <g' b'> <a' c''> <b'-\tweak extra-offset #'(0 . 7.4) -1 d''-\tweak extra-offset #'(0 . 0.8) -3> <c'' e''> |
        <b' d''> g'' <b' d''> g'' <g'-\tweak extra-offset #'(0 . 6.5) -1 b'-2> d''-\tweak extra-offset #'(0 . -0.6) -4 |
        \ottava #0 <a'^1 c''^\tweak extra-offset #'(0 . -0.4) -3> <b' d''> <c'' e''> <b' d''> <a'^1 c''^\tweak extra-offset #'(0 . -0.4) -3> <g'^\tweak extra-offset #'(0 . -0.4) -3 b'^\tweak extra-offset #'(0 . -0.4) -5> |
        <fis' a'> <e'^\tweak extra-offset #'(0 . -0.4) -1 g'^\tweak extra-offset #'(0 . -0.4) -3> <d'^\tweak extra-offset #'(0 . -0.5) -2 fis'^\tweak extra-offset #'(0 . -0.7) -4> <c' e'> <b-\tweak extra-offset #'(0 . 6.6) -3 d'-\tweak extra-offset #'(0 . 0.5) -5> <a c'> |
        \stemDown <g b> d' <g b> d' <fis-\tweak extra-offset #'(0 . 5.5) -1 a-\tweak extra-offset #'(0 . -1.0) -2> d' \stemNeutral |
        g-\tweak extra-offset #'(0 . -2.8) -1 b d' g' g4 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key g \major \repeat volta 2 { g,4^\tweak extra-offset #'(0 . -0.6) -4( <b, d>) <b, d>-. |
        g,( <b, d>) <b, d>-. |
        d,( <a, c>) <a, c>-. |
        d,( <a, c>) <a, c>-. |
        d,( <a, c>) <a, c>-. |
        d,( <fis, a,>) <fis, a,>-. |
        g,( <b, d>) <d, a, c>-. |
        <g,^\tweak extra-offset #'(0 . -0.4) -3 b,^\tweak extra-offset #'(0 . -0.5) -1> r r |
        } \repeat volta 2 { d,( <fis, a, c>) <fis, a, c>-. |
        d,( <fis, a, c>) <fis, a, c>-. |
        g,^4( <b, d>) <b, d>-. |
        g,( <b, d>) <b, d>-. |
        d,( <fis, a, c>) <fis, a, c>-. |
        d,( <fis, a, c>) <fis, a, c>-. |
        <g, b,>-. <g, b,>-. <d, a, c>-. |
        <g, b,> r r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
