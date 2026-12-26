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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 44, pages 22 and 23 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.69)

\paper {
  oddFooterMarkup = \markup \raise #7.85 \with-dimensions #'(0 . 0) #'(-7.85 . 0) \if \on-first-page \fill-line { \line { \hspace #0.15 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 22
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 223.65\mm
  paper-height = 292.86\mm
  top-margin = 5.11\mm
  bottom-margin = 3\mm
  two-sided = ##t
  inner-margin = 13.97\mm
  outer-margin = 16.67\mm
  binding-offset = 0\mm
  indent = 12.69\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "44." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #1.46 \once \override Score.MetronomeMark.extra-offset = #'(0.05 . 0.21) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.22) (alignment-distances . (9.63))) \euterpes-bars "32.11 54.47 79.07 103.81" \euterpes-places "12.43 15.47 17.51 20.4 22.59 25.28 27.62 30.31 | 34.1 36.93 39.21 42.18 44.41 47.48 49.61 52.63 | 56.71 59.88 62.32 65.64 67.89 71.21 73.75 76.78 | 81.21 84.5 86.89 89.91 92.49 95.77 98.1 101.72" \grace s8 \once \override DynamicLineSpanner.Y-offset = #-4.91 g'8-\tweak extra-offset #'(0 . 0.0) -4\p r g'-\tweak extra-offset #'(0 . -0.1) -3 c'\rest g'-\tweak extra-offset #'(0.4 . -0.2) -2 r g'-\tweak extra-offset #'(0 . 0.2) -1 r |
        c''-\tweak extra-offset #'(0 . 0.4) -3-\tweak extra-offset #'(0 . 0.5) \staccato b'-\tweak extra-offset #'(0 . 0.4) \staccato c''-\tweak extra-offset #'(0 . 0.5) \staccato d''-\tweak extra-offset #'(0 . 0.5) \staccato e''2 |
        g'8-\tweak extra-offset #'(0 . 0.1) -1 r g'-\tweak extra-offset #'(0.4 . 0.1) -3 c'\rest g'-\tweak extra-offset #'(0.4 . 0.4) -2 c'\rest g'-\tweak extra-offset #'(0 . 0.1) -1 r |
        d''-\tweak extra-offset #'(0 . 0.2) -3-. cis''-\tweak extra-offset #'(0 . 0.6) \staccato d''-. e''-\tweak extra-offset #'(0 . 0.4) \staccato f''2-\tweak extra-offset #'(0.2 . 0.2) -5 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.87) (alignment-distances . (10.17))) \euterpes-bars "31.48 58.50 89.42 109.84" \euterpes-places "6.78 9.49 11.52 13.46 15.34 17.17 19.25 22.06 24.24 25.98 27.91 29.79 | 33.37 35.96 38.2 39.95 41.89 43.89 45.83 48.61 50.75 53.31 55.01 56.85 | 60.39 63.34 65.54 67.42 69.11 71.24 73.42 75.06 77.92 79.81 81.89 83.77 85.7 87.53 | 91.17 93.99 95.98 97.68 99.53 101.39 103.53 106.26 107.91" e''8^\tweak extra-offset #'(0.5 . 0.0) -3-\tweak extra-offset #'(0 . 0.5) \staccato c'\rest g''16-\tweak extra-offset #'(0 . -0.4) -5( f'' e'' d'' c''8^\tweak extra-offset #'(0 . -1.4) -1)-! r c''16-\tweak extra-offset #'(0 . -0.5) -3( b'-\tweak extra-offset #'(0 . 0.0) -2 c''-\tweak extra-offset #'(-0.4 . 0.0) -1 e''^\tweak extra-offset #'(0 . -0.6) -4 |
        d''8-\tweak extra-offset #'(0 . -0.5) -3) c'\rest d''16-5( c'' b' a' g'8^\tweak extra-offset #'(0 . -1.7) -1)-! c'\rest g'16-\tweak extra-offset #'(-0.1 . -0.6) -3( fis'^2 g'-\tweak extra-offset #'(-0.6 . 0.0) -1 b'-\tweak extra-offset #'(0 . -0.4) -4 |
        a'8-3) r c''16^\tweak extra-offset #'(0 . 0.2) -4 d''( c'' b' a' g'-\tweak extra-offset #'(0 . 0) -1 fis'^\tweak extra-offset #'(0.2 . 0.1) -4 e' d' c'-\tweak extra-offset #'(0 . -1.6) -1 b^\tweak extra-offset #'(0 . -1.6) -3 a^\tweak extra-offset #'(0 . -1.4) -2 |
        g8) r d'16-5( c' b a g8) r c'4\rest |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.39) (alignment-distances . (11.01))) \euterpes-bars "30.91 57.79 82.53 111.27" \euterpes-places "10.33 12.86 15.51 18.23 20.76 23.6 26.18 28.82 | 33.1 34.91 36.66 38.27 40.32 41.88 43.69 45.54 47.84 50.17 52.98 55.51 | 59.93 62.63 65.23 67.93 70.63 73.24 75.83 78.54 | 84.57 86.37 88.33 90.2 92.16 93.86 95.87 97.84 99.8 102.54 105.22 107.86" \once \override DynamicLineSpanner.Y-offset = #-4.06 d'8^\tweak extra-offset #'(0 . -0.7) -4-\tweak extra-offset #'(-0.1 . 0.2) \p r d'-\tweak extra-offset #'(0.1 . -0.8) -3 r d'-\tweak extra-offset #'(0.1 . -0.8) -2 c'\rest d'-\tweak extra-offset #'(-0.2 . -0.6) -1 r |
        e'16-\tweak extra-offset #'(0.4 . -0.7) -3( d' e' f' g' f' e' d' c'8) r e'-\tweak extra-offset #'(0.1 . -0.1) -3 r |
        d'-\tweak extra-offset #'(0 . -0.5) -2 r d'-\tweak extra-offset #'(0 . -0.3) -1 c'\rest d'-\tweak extra-offset #'(0 . -0.4) -3 r d'-\tweak extra-offset #'(0.1 . -0.5) -2 r |
        e'16-\tweak extra-offset #'(0 . -0.5) -3( d' e' f' g' f' e' d' c'8-\tweak extra-offset #'(0 . -0.3) -1) r g'-\tweak extra-offset #'(0 . -0.1) -2 c'\rest |
        \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.89) (alignment-distances . (10.40))) \euterpes-bars "30.89 58.09 87.90 108.70" \euterpes-places "6.48 9.1 11.75 13.76 15.43 17.14 18.96 21.67 24.13 26.04 27.75 29.52 | 32.64 35.43 37.94 40.71 42.35 44.24 46.17 48.87 51.27 53.06 54.9 56.64 | 59.94 62.66 65.18 66.99 68.79 70.35 73.03 74.83 77.6 79.12 81.21 82.92 84.53 86.29 | 89.99 92.41 94.93 96.58 98.49 100.09 102.18 106.27 106.86" bes'^\tweak extra-offset #'(0 . -0.4) -4 r bes'16-3( c'' bes' a' g'8) c'\rest c''16-\tweak extra-offset #'(0 . -0.4) -3( d'' c'' bes' |
        a'8) c'\rest \ottava #1 \set Staff.ottavation = "8" a''16-\tweak extra-offset #'(0 . -0.6) -3( bes'' a'' g'' f''8) c'\rest f''16-\tweak extra-offset #'(0 . 0.4) -1 a''( c''' a'' |
        g''8) c'\rest a''16-5( g'' f'' e'' \ottava #0 d''-1 c''^\tweak extra-offset #'(0 . -0.4) -4 b'! a' g'^\tweak extra-offset #'(0 . -0.9) -1 f'^\tweak extra-offset #'(0.5 . 0.3) -4 e' d' |
        c'8-\tweak extra-offset #'(0 . -0.8) -1) r c'16( e' g' e' c'8) r r4 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { \grace s8 \clef treble <g e c_4>8 r <g e c> r <g e c> r <g e c> r |
        <g e c> r <g e c> r <g e c> c'\rest <g e c> c'\rest |
        <g f d b,> c'\rest <g f d b,> c'\rest <g f d b,> r <g f d b,> r |
        <g f d b,> r <g f d b,> c'\rest <g f d b,> r <g f d b,> c'\rest |
        <g e c> c'\rest <g e c> c'\rest <g e c> r <g e c> r |
        <g d b,> c'\rest <g d b,> r <g d b,> r <g d b,> r |
        <e c a> r r4 \clef bass <fis, d, c>8 r r4 |
        <g, b,>8 r <g,, d, b,,> r <g,, d, b,,> r r4 |
        } \repeat volta 2 { <g, f! b,>8 r <g, f b,> r <g, f b,> r <g, f b,> r |
        <g, e c> r <g, e c> r <g, e c> e,\rest <g, e c> e,\rest |
        <g, f b,> r <g, f b,> r <g, f b,> r <g, f b,> r |
        \clef treble <g e c_\tweak extra-offset #'(0 . -0.3) -4> r <g e c> r <g e c> r <g e c> r |
        \clef bass <g, e,_\tweak extra-offset #'(-0.4 . -0.5) -5 c> r <g, e, c> e,\rest <g, e, c> r <g, e, c> r |
        <f,_\tweak extra-offset #'(-0.5 . -0.2) -4 c a,> r <f, c a,> r <f, c a,> e,\rest <f, c a,> r |
        <g,_\tweak extra-offset #'(-0.5 . 0) -5 e c> e,\rest <g, e c> r <g, f b,!> e,\rest <g, f b,> e,\rest |
        <e c> e,\rest <e c> r <e c> r r4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
