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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 86, pages 48 and 49 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \raise #9.95 \with-dimensions #'(0 . 0) #'(-9.95 . 0) \if \on-first-page \fill-line { \line { \hspace #3.60 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 48
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.47\mm
  paper-height = 292.94\mm
  indent = 19.89\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 12.69\mm
  right-margin = 9.99\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "86." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #0.11 \once \override Score.MetronomeMark.extra-offset = #'(-0.55 . 0.1) \tempo "Moderato." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.60) (alignment-distances . (9.22))) \euterpes-bars "31.74 54.29 77.98 103.11" \euterpes-places "11.27 13.07 14.54 16.56 18.39 19.88 21.71 23.4 24.95 26.8 28.51 30.17 | 33.6 35.32 37.03 38.73 40.74 42.26 44.36 45.83 47.41 49.17 51.05 52.83 | 56.47 58.12 59.91 61.69 63.34 65.2 66.91 68.56 70.35 72.34 74.47 76.19 | 80.1 82.03 83.81 86.01 87.86 89.65 92.19 94.05 95.83 97.55 99.61 101.47" g'4^\tweak extra-offset #'(-0.1 . -0.5) -5-.-\tweak extra-offset #'(-0.5 . -1.7) \p-\tweak extra-offset #'(2 . 11.0) _\markup { \fontsize #1 \italic "dolce." } \clef bass c,_\tweak extra-offset #'(0.1 . 0.5) -2^.^( c,_\tweak extra-offset #'(-0.1 . 0.0) -3^. c,_\tweak extra-offset #'(0 . 0.5) -2^. |
          c,_\tweak extra-offset #'(0 . -0.4) -3^.) \clef treble g'-\tweak extra-offset #'(0.1 . -0.5) -3( \grace { a'32_\( g' fis' g'^1\) } c''4-5 g'-\tweak extra-offset #'(-0.3 . -0.5) -2 |
          a'-\tweak extra-offset #'(-0.3 . -0.2) -3-.) \clef bass f,-.( f,^\tweak extra-offset #'(0 . -1.8) -3-. f,^\tweak extra-offset #'(0 . -0.4) -2-. |
          f,^\tweak extra-offset #'(0 . -0.8) -3-.) \clef treble a'-3( \grace { b'32_\( a' gis' a'^1\) } c''4-\tweak extra-offset #'(0 . 0.1) -4-\tweak extra-offset #'(0 . 0.6) -5 a'^\tweak extra-offset #'(0 . -0.1) -2 |
          \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.81) (alignment-distances . (7.75))) \euterpes-bars "32.41 59.63 86.39 110.11" \euterpes-places "6.9 9.25 11.05 13.1 15.34 17.27 19.6 21.6 23.7 26.05 28.15 30.3 | 34 36.17 38.26 40.4 42.45 44.6 46.6 48.9 51 53.2 55.4 57.5 | 61.2 63.3 65.6 67.6 69.8 71.9 74 76.2 78.2 80.3 82.4 84.6 | 88.14 90.44 92.4 94.7 96.81 98.89 101.04 105.59" g'-\tweak extra-offset #'(-0.5 . -1.0) -1) \clef bass c,_\tweak extra-offset #'(0 . -0.8) -2^( e,^\tweak extra-offset #'(0 . -2.0) -4 c,_\tweak extra-offset #'(0 . -0.5) -2 |
          g,-\tweak extra-offset #'(0 . -0.7) -5) \clef treble <e'^\tweak extra-offset #'(0 . -0.7) -2 c'^\tweak extra-offset #'(0 . -0.7) -1>( <g'^\tweak extra-offset #'(0 . -0.8) -5 e'^\tweak extra-offset #'(0 . -0.8) -3> <e'^\tweak extra-offset #'(0 . -0.5) -4 c'^2> |
          <d'-\tweak extra-offset #'(0 . 0.9) -3 b-\tweak extra-offset #'(0 . 5.8) -1> f') <b-\tweak extra-offset #'(0 . 0.5) -2 g-\tweak extra-offset #'(0 . 5.2) -1>( d'-4) |
          c'-\tweak extra-offset #'(0 . 1.1) -3-.( \clef bass c,_\tweak extra-offset #'(0 . 0.4) -2^. c,_\tweak extra-offset #'(0 . 0.5) -3^.) r \clef treble |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.60) (alignment-distances . (9.48))) \euterpes-bars "33.99 58.90 85.64 111.53" \euterpes-places "10.2 12.2 14.1 16.2 18.1 19.8 21.9 24 26.1 28 30.1 32.1 | 35.6 37.4 39.4 41.5 43.3 45.4 47.3 49.2 50.9 53 54.9 56.8 | 60.5 62.8 64.7 66.8 68.7 70.9 73.1 75.1 77.2 79.3 81.2 83.3 | 87 89.2 91.1 93.3 95.2 97.3 99.4 101.4 103.5 105.4 107.8 109.7" \once \omit TupletBracket \tuplet 3/2 { d'8-\tweak extra-offset #'(0 . -0.5) -4-\tweak extra-offset #'(-1.0 . -0.3) \p[ b-\tweak extra-offset #'(0 . -1.7) -2 g-\tweak extra-offset #'(0 . -2.5) -1] } \once \omit TupletBracket \tuplet 3/2 { d'[ b g] } \once \omit TupletBracket \tuplet 3/2 { d'[ b g] } \once \omit TupletBracket \tuplet 3/2 { d'[ b g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'[ b g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'-5\>[ d' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'-4[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-3[ b g\!] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'-4[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ c' g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'-5[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'-5\>[ b g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'-4[ c' g\!] } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.28) (alignment-distances . (9.44))) \euterpes-bars "32.95 61.76 89.42 110.23" \euterpes-places "6.4 8.7 10.7 13.2 15.4 17.5 19.6 21.9 24.1 26.2 28.3 30.5 | 34.6 36.9 39.1 41.4 43.5 45.7 47.8 50.2 52.4 54.7 56.7 59.3 | 63.4 65.6 67.6 69.9 72.3 74.3 76.6 78.7 80.7 83 85 87.1 | 91.17 93.17 95.47 97.57 99.82 102.02 104.42 107.4" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'[ c' a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'[ c' a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'[ c' a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'[ c' a] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'-4[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ c' g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'[ c' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'[ e' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'-4[ d' g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'_\tweak extra-offset #'(0 . 1.9) -5[ b f] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'_\tweak extra-offset #'(0 . 1.6) -4[ g e] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'_\tweak extra-offset #'(0 . 2.0) -5[ g e] } c'4-\tweak extra-offset #'(0.1 . -0.3) -4 r |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \clef bass \repeat volta 2 { \grace s8 \clef treble \tupletDown \once \omit TupletBracket \tuplet 3/2 { c8^\tweak extra-offset #'(0 . -2.8) -5[ e g] } \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletBracket \tuplet 3/2 { c[ e g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ f a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ f a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ f a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ f a] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ f a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ f a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ f a] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ f a] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ d f] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ d f] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ d f] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,[ d f] } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c_4[ e g] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c[ e g] } c4 r |
          } \repeat volta 2 { \clef bass g,^\tweak extra-offset #'(0 . -0.5) -5 \clef treble g'^\tweak extra-offset #'(0 . -0.4) -2_._( g'^3_. g'^2_. |
          g'^3_.) \clef bass g,^\tweak extra-offset #'(0 . -0.4) -5_._( g,^4_. g,^3_. |
          c^1_.) \clef treble g'^2_._( g'^3_. g'^2_. |
          g'^3_.) \clef bass e^1_( d^\tweak extra-offset #'(-1.3 . -1.5) -2 c^\tweak extra-offset #'(-1.3 . -1.5) -3 |
          f,^\tweak extra-offset #'(0 . -0.6) -5) \clef treble a'^4_(\< c''^2\> a'^4)\! |
          \clef bass c^5 \clef treble g'^5_(\< c''^2\> g'^5)\! |
          \clef bass g,2^1^( g,, |
          \stemUp c,4_1^.)^( c,,_\tweak extra-offset #'(0.7 . -0.3) -5^. c,,_\tweak extra-offset #'(0.2 . -0.3) -4^.) \stemNeutral r |
          }
        }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
