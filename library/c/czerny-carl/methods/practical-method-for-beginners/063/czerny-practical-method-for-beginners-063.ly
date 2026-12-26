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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 63, page 34 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.63)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 34
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.68\mm
  paper-height = 293.22\mm
  top-margin = 6.52\mm
  bottom-margin = 3\mm
  left-margin = 11.77\mm
  right-margin = 12.12\mm
  indent = 12.88\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "63." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 4/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #0.82 \once \override Score.MetronomeMark.extra-offset = #'(-0.50 . 0.87) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.66) (alignment-distances . (10.76))) \euterpes-bars "34.49 59.07 83.74 105.86" \euterpes-places "12.3 14.1 16 17.8 19.7 21.5 23.6 25.4 27.2 29 31 32.7 | 36.4 38.2 40.1 42.1 43.9 45.8 47.8 49.6 51.5 53.3 55.2 57 | 61.2 62.9 64.8 66.6 68.5 70.3 72.3 74.1 75.9 77.8 79.7 81.7 | 86.08 87.95 89.73 91.76 93.58 95.36 97.33 99.76 102.39" \tupletDown \once \omit TupletBracket \tuplet 3/2 { d'8-\tweak extra-offset #'(0 . -0.4) -1(-\p_\( e' fis'\) } \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(-0.4 . -1.3) -1_\( a' b'-3\) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' g'-\tweak extra-offset #'(0 . -1.3) -1 fis'-3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' d' cis'-2 } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(-0.4 . -0.2) -1 e' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' a' b' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' g' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' d' cis'-2 } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-1 fis'-3 e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' fis' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' fis' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' e' fis' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(0 . -0.8) -4 a' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'-\tweak extra-offset #'(0 . -1.0) -3 g' fis' } e'-\tweak extra-offset #'(0 . -0.8) -2) r r4 |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.77) (alignment-distances . (10.62))) \euterpes-bars "35.39 62.52 90.21 111.69" \euterpes-places "9.8 11.8 13.9 16.1 18 20.2 22.2 24.4 26.3 28.3 30.3 33.2 | 37.5 39.6 41.6 43.7 45.7 47.7 49.7 51.9 53.9 55.8 58 60.8 | 64.6 66.6 68.8 71 73.1 75.1 78 80 82.1 84.3 86.3 88.4 | 93.09 95.06 97.23 99.36 101.28 103.35 105.62 108.78" \ottava #1 \set Staff.ottavation = "8" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'8-\tweak extra-offset #'(-0.4 . -1.4) -1 b' cis''-\tweak extra-offset #'(0 . -0.5) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''-\tweak extra-offset #'(0 . -0.4) -1 e'' fis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'' d''-1 cis''-\tweak extra-offset #'(0 . -0.4) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b' a'-1 gis'-\tweak extra-offset #'(0.5 . 0.0) -2 } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'-\tweak extra-offset #'(0 . -1) -1 b' cis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'' e'' fis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'' d'' cis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b' a' gis' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' b' cis''-3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''-1 e'' fis'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g''!-4 fis'' a''-5 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'' fis'' e'' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d''-\tweak extra-offset #'(-0.2 . 0.0) -1 a''-\tweak extra-offset #'(-0.1 . 0.0) -5 fis''-\tweak extra-offset #'(-0.1 . 0.0) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'' a'' fis'' } d''4 \ottava #0 r |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.35) (alignment-distances . (9.91))) \euterpes-bars "36.47 62.04 87.74 113.18" \euterpes-places "13.2 15.1 17.2 19.2 21 22.9 25 26.9 28.8 30.85 32.8 34.7 | 38.7 40.8 42.7 44.8 46.4 48.5 50.6 52.4 54.4 56.4 58.2 60.1 | 64.1 65.9 67.9 70 71.8 73.7 75.7 77.7 79.7 81.7 83.7 85.7 | 89.6 91.5 93.4 95.4 97.3 99.4 101.5 103.3 105.4 107.4 109.3 111.1" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \ottava #1 \set Staff.ottavation = "8" cis'''8-\tweak extra-offset #'(0 . -0.8) -3(-\tweak extra-offset #'(-1.72 . 0) \f e'''-\tweak extra-offset #'(0 . -0.4) -5 d''' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { cis''' b'' a''-1 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g''^3 b''-5 a'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'' fis'' e''-1 } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis''-3 a'' g'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'' e'' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'' a'' g'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'' e'' d'') } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \ottava #0 cis''-\tweak extra-offset #'(0 . -0.7) -3( e'' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { cis'' b' a'-1 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'-3 b' a' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' fis' e' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'-3 a' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' a' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' e' d') } |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.61) (alignment-distances . (9.48))) \euterpes-bars "33.92 60.65 89.87 111.64" \euterpes-places "9.25 11.2 13.4 15.55 17.4 19.5 21.6 23.7 25.8 27.85 29.8 31.8 | 36.4 38.3 40.3 42.5 44.5 46.5 48.7 50.6 52.6 54.8 56.9 58.8 | 63 66 68 70.2 73.1 75.2 77.4 79.3 81.4 83.6 85.6 87.6 | 92.9 94.85 97 99.35 101.31 103.46 105.47 108.92" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis'-3(-\tweak extra-offset #'(-1.1 . -0.3) \p e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'-\tweak extra-offset #'(0 . -0.5) -4 g' fis' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'-1 g' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' g' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' g' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' g'-3 b'-\tweak extra-offset #'(0 . -0.6) -5 } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'-\tweak extra-offset #'(0 . -1.0) -4 gis' b' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' g'! fis'-2 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'-3 fis'-2 a'-\tweak extra-offset #'(0 . -0.8) -5 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' fis' e' } |
          \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(-0.5 . -0.2) -1 a'-\tweak extra-offset #'(-0.2 . -0.5) -5 fis'-\tweak extra-offset #'(0 . 0.2) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' a' fis' } d'4) r |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key d \major \repeat volta 2 { <fis-\tweak extra-offset #'(-1.6 . -1.4) -1 d-\tweak extra-offset #'(-1.6 . 6.3) -2>4( a,-5 <g e> a, |
        <fis d> a, <g e> a,) |
        <fis d>( a, <fis d> a, |
        <e cis> a, <e cis> a,) |
        <g-\tweak extra-offset #'(-1.8 . -3.5) -1 e-\tweak extra-offset #'(-1.8 . -3.4) -2 cis-\tweak extra-offset #'(-1.7 . 5.5) -3>( a, <g e cis> a, |
        <g e cis> a, <g e cis> a,) |
        <g e cis>( a, <g e cis> a, |
        <fis^\tweak extra-offset #'(-1.8 . -1.6) -1 d_\tweak extra-offset #'(-1.7 . 6.5) -2>) <fis d>-. <fis^\tweak extra-offset #'(-2.0 . -1.7) -1 d_\tweak extra-offset #'(-1.8 . 6.5) -3>-. r |
        } \repeat volta 2 { <e-\tweak extra-offset #'(-1.6 . -1.6) -1 cis-\tweak extra-offset #'(-1.5 . 6) -3>( a, <e cis> a, |
        <fis d> a, <fis d> a,) |
        <e cis>( a, <e cis> a, |
        <fis d> a, <fis d> a,) |
        <fis,_\tweak extra-offset #'(0 . -0.5) -4 d a,>-\tweak extra-offset #'(0 . 0.7) \staccato <fis, d a,>-\tweak extra-offset #'(0 . 0.4) \staccato <fis, d a,>-\tweak extra-offset #'(0 . 0.4) \staccato <fis, d a,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g,_\tweak extra-offset #'(0 . 0.8) -5 e b,>-. <g, e b,>-. <g, e b,>-. <g, e b,>-. |
        <fis d a,>-. <fis d a,>-. <g^\tweak extra-offset #'(-2.1 . -1.9) -1 cis a,_\tweak extra-offset #'(-1.9 . 6.1) -3>-. <g cis a,>-. |
        <fis-\tweak extra-offset #'(-1.8 . -1.6) -1 d-\tweak extra-offset #'(-1.7 . 6.7) -2>-\tweak extra-offset #'(0 . 0.4) \staccato <fis d>-. <fis-\tweak extra-offset #'(-1.9 . -1.8) -1 d-\tweak extra-offset #'(-1.7 . 6.4) -3>-. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
