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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 88, page 50 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.58)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 50
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.58\mm
  paper-height = 293.08\mm
  top-margin = 6.48\mm
  bottom-margin = 3\mm
  left-margin = 15.00\mm
  right-margin = 11.17\mm
  indent = 14.4\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "88." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 6/8 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #0.68 \once \override Score.MetronomeMark.extra-offset = #'(0.40 . 0.54) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.02) (alignment-distances . (10.51))) \euterpes-bars "30.56 49.24 65.80 83.55 103.33" \euterpes-places "12.9 14.9 16.9 18.7 20.5 23.4 25.8 28.1 | 32.2 34 35.7 37.4 39.4 41.9 44.1 46.6 | 51.4 53.8 56.2 58.8 61.2 63.6 | 68 70.5 72.9 76.4 78.6 81.3 | 85.3 87.2 88.9 90.4 92.3 94.9 97.3 100" <f'-3 d'-\tweak extra-offset #'(0 . 6.5) -1>16([-\tweak extra-offset #'(-1.2 . 0.1) \p <g' es'> <f' d'> <g' es'>] <f' d'>8-.) <d''^\tweak extra-offset #'(0 . -0.4) -5 f'^1>-.[ <d''-4 f'>-. <d''-5 f'>-.] |
          <f' d'>16([ <g' es'> <f' d'> <g' es'>] <f' d'>8-.) <d''-\tweak extra-offset #'(0 . 0.4) -5 f'>-.[ <d''-\tweak extra-offset #'(0 . 0.4) -4 f'>-. <d''-5 f'>-.] |
          <b'!-\tweak extra-offset #'(0 . 0.7) -4 d'-\tweak extra-offset #'(0 . 8.6) -1>4( <c''^5 es'^1>8-.) <d''^5 f'^\tweak extra-offset #'(-0.4 . 0.0) -1>4( <c''^4 es'^1>8-.) |
          <a'-\tweak extra-offset #'(0 . 0.5) -5 cis'-\tweak extra-offset #'(0 . 7.8) -1>4( <bes'!^4 d'^1>8-.) <c''!^5 es'^1>4( <bes'-4 d'>8-.) |
          <f' d'>16([ <g' es'> <f' d'> <g' es'>] <f' d'>8-.) <d''-\tweak extra-offset #'(0 . 0.4) -5 f'>-.[ <d''-\tweak extra-offset #'(0 . 0.4) -4 f'>-. <d''-5 f'>-.] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.54) (alignment-distances . (10.08))) \euterpes-bars "28.21 47.73 69.30 92.05 111.79" \euterpes-places "9.59 11.29 13.09 14.89 16.89 19.34 21.79 24.2 | 29.63 31.38 33.03 34.63 36.38 38.78 40.39 41.99 43.64 45.48 | 49.89 51.82 53.46 55 56.69 58.38 60.16 62.71 65.2 | 73.08 75.78 77.48 79.28 80.83 83.13 84.88 86.68 88.18 89.88 | 93.53 95.33 97.03 98.78 100.33 102.69 104.39 106.28 107.98 109.58" <f' d'>16([ <g' es'> <f' d'> <g' es'>] <f' d'>8-.) <d''-\tweak extra-offset #'(0 . -0.2) -5 f'>-.[ <d''-\tweak extra-offset #'(0 . 0.0) -4 f'>-. <d''-5 f'>-.] |
          <c''-\tweak extra-offset #'(0 . 0.5) -3 a'-\tweak extra-offset #'(-0.1 . 8.8) -1>16([ <d'' bes'> <c'' a'> <d'' bes'>] <c'' a'>8-.) \ottava #1 \set Staff.ottavation = "8" <a''-\tweak extra-offset #'(-0.2 . 0.4) -3 f''-\tweak extra-offset #'(-0.3 . 7.7) -1>16([ <bes'' g''> <a'' f''> <bes'' g''>] <a'' f''>8-.) |
          <c'''^\tweak extra-offset #'(0 . -0.4) -5 e''!^\tweak extra-offset #'(0 . -0.4) -1>16([ bes''-\tweak extra-offset #'(0 . -1.4) -4 g''-3 e''-\tweak extra-offset #'(0 . -0.4) -2 c''^\tweak extra-offset #'(0 . -1.2) -1 e''-3] f''8-\tweak extra-offset #'(0 . -1.2) -4-.) \ottava #0 r r |
          } \repeat volta 2 { <f'-\tweak extra-offset #'(0.1 . 0.7) -3 c'-\tweak extra-offset #'(-0.1 . 7.9) -1>16([-\tweak extra-offset #'(-0.0 . 1.3) \p <g' es'!> <f' c'> <g' es'>] <f' c'>8-.) <f'' c''>16([ <g'' es''> <f'' c''> <g'' es''>] <f'' c''>8-.) |
          <f' d'>16([ <g' es'> <f' d'> <g' es'>] <f' d'>8-.) <f'' d''>16([ <g'' es''> <f'' d''> <g'' es''>] <f'' d''>8-.) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.87) (alignment-distances . (10.12))) \euterpes-bars "21.89 35.77 52.96 71.03 92.51 110.29" \euterpes-places "9.63 11.9 14.03 16.1 18.18 20.36 | 23.79 25.86 27.93 30.1 32.12 34.49 | 37.52 38.93 40.53 41.99 43.4 44.76 46.42 48.6 49.96 51.27 | 54.47 57.02 58.43 59.88 61.48 62.81 64.34 66.57 67.92 69.56 | 72.93 74.36 75.94 77.43 79.01 80.44 82.27 83.56 86.28 87.91 89.35 90.93 | 94.26 95.7 97.33 98.87 100.4 102.14 103.57 105.94 108.56" <es''^\tweak extra-offset #'(0 . -0.6) -4 c''^\tweak extra-offset #'(0 . -0.6) -2>8-. <c''-\tweak extra-offset #'(-0.1 . 0.7) -3 f'-\tweak extra-offset #'(-0.3 . 9.2) -1>4^> <es'' c''>8-. <c'' f'>4^> |
          <d''^\tweak extra-offset #'(0 . -0.4) -4 bes'^2>8-. <bes'^\tweak extra-offset #'(0 . -0.6) -3 d'^\tweak extra-offset #'(0 . -0.4) -1>4^> <d'' bes'>8-. <bes' d'>4^> |
          <f'-3 d'-\tweak extra-offset #'(-0.4 . 6.3) -1>16([ <g' es'> <f' d'> <g' es'> <f' d'> <g' es'>] <f' d'>8-.) bes'16-\tweak extra-offset #'(0 . -1.4) -2([ d''-\tweak extra-offset #'(0 . -1.2) -4] f''8-\tweak extra-offset #'(0 . -0.5) -5) |
          <bes' g'>16([ <c'' as'!> <bes' g'> <c'' as'> <bes' g'> <c'' as'>] <bes' g'>8-.) \ottava #1 \set Staff.ottavation = "8" es''16^\tweak extra-offset #'(0 . -1.6) -2([ g''^\tweak extra-offset #'(0 . -1.4) -4] bes''8^\tweak extra-offset #'(0 . -0.5) -5) |
          f''16^\tweak extra-offset #'(0 . -0.7) -1([ bes''^2 d'''-\tweak extra-offset #'(0 . -0.8) -4 f''' d''' bes''] es'''-\tweak extra-offset #'(0 . 0.0) -4[ c''' a''! f''-\tweak extra-offset #'(-0.4 . 0.0) -1 es''-3 c''-\tweak extra-offset #'(0 . -1.2) -1] |
          \ottava #0 bes'-2[ f''-5 d''-\tweak extra-offset #'(0 . -0.5) -4 bes'-\tweak extra-offset #'(0 . -1.1) -2 f'-1 d'-\tweak extra-offset #'(0 . -1.7) -4] bes8-\tweak extra-offset #'(0 . -1.3) -2) r r |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key bes \major \repeat volta 2 { bes,8^\tweak extra-offset #'(0 . -0.4) -4-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        bes,-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        f,^5-. <es a,>-. <es a,>-. f,-. <es a,>-. <es a,>-. |
        bes,-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        bes,-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        bes,-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        \clef treble c_\tweak extra-offset #'(0.3 . -0.4) -5^. <a f>^. <a f>^. c^. <a f>^. <a f>^. |
        c^. <bes g>^. <bes_1 g_2>^. <a_1 f_3>^. r r \clef bass |
        } \repeat volta 2 { f,^\tweak extra-offset #'(0.2 . -0.2) -5-. <es c a,>-. <es c a,>-. f,-. <es c a,>-. <es c a,>-. |
        bes,^\tweak extra-offset #'(0 . 0.0) -4-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        f,-. <es c a,>-. <es c a,>-. f,-. <es c a,>-. <es c a,>-. |
        bes,-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        bes,-. <f d>-. <f d>-. bes,-. <f d>-. <f d>-. |
        es,^\tweak extra-offset #'(0.3 . -0.4) -5-. <bes, g,>-. <bes, g,>-. es,-. <bes, g,>-. <bes, g,>-. |
        f,^\tweak extra-offset #'(0 . -0.3) -5-. <d bes,>-. <d bes,>-. f,-. <es c a,>-. <es c a,>-. |
        bes,^4-. <f d>-. <f d>-. bes,-. r r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
