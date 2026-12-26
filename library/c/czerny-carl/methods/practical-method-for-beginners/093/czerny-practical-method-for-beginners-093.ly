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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 93, pages 52 and 53 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.49)

\paper {
  oddFooterMarkup = \markup \raise #6.70 \with-dimensions #'(0 . 0) #'(-6.70 . 0) \if \on-first-page \fill-line { \line { \hspace #0.15 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 52
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 221.18\mm
  paper-height = 292.95\mm
  top-margin = 6.50\mm
  bottom-margin = 3\mm
  two-sided = ##t
  inner-margin = 11.10\mm
  outer-margin = 14.99\mm
  binding-offset = 0\mm
  indent = 14.3\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "93." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key as \major \once \override Score.MetronomeMark.font-size = #0.76 \once \override Score.MetronomeMark.extra-offset = #'(0.35 . -0.51) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.64) (alignment-distances . (9.80))) \euterpes-bars "32.53 52.29 72.32 86.74 105.06" \euterpes-places "15.17 17.43 19.42 21.55 23.82 26.09 28.15 30.28 | 34.33 36.66 38.86 40.99 43.4 45.25 47.45 49.78 | 54.2 56.4 59.8 61.85 64.4 66.35 68.6 70.58 | 74.39 77.73 80.77 83.82 | 88.63 89.33 92.59 93.42 96.7 97.55 100.9 101.6" as16_2( bes as g \stemUp as bes c'_\tweak extra-offset #'(0 . 1.0) -1 des' \stemNeutral |
        es' f'-\tweak extra-offset #'(0 . -0.8) -1 g' as' bes' c''-\tweak extra-offset #'(0 . -1.7) -1 des'' es'' |
        \ottava #1 \set Staff.ottavation = "8" f''-\tweak extra-offset #'(0 . -0.4) -4 es'' d'' es'' f''-\tweak extra-offset #'(0 . -0.4) -1 g'' as'' bes'' |
        c'''4)( as''8) \ottava #0 r |
        c'16-\tweak extra-offset #'(0 . -1.0) -\tweak extra-offset #'(0 . 0.5) -\tweak extra-offset #'(0 . 0.5) -\tweak extra-offset #'(0 . 0.5) -\tweak extra-offset #'(0 . -1.1) -1( des' es' f'-\tweak extra-offset #'(0 . -1.3) -1 g' as' bes' c''-1 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.16) (alignment-distances . (9.07))) \euterpes-bars "30.57 52.04 70.61 93.14 113.74" \euterpes-places "11.63 14.04 16.37 18.78 21.32 23.65 25.92 28.39 | 32.8 34.9 37.4 39.9 42.4 44.6 47.1 49.5 | 54.43 56.5 58.92 61.14 63.66 67.43 | 74.76 77 79.2 81.8 84.2 86.3 88.9 91.1 | 95.09 97.23 99.53 101.88 104.28 106.59 109.09 111.2" \ottava #1 \set Staff.ottavation = "8" des'' es'' f''-\tweak extra-offset #'(0 . -1.1) -1 g'' as'' bes'' c'''-\tweak extra-offset #'(0 . -1.7) -1 des'''-\tweak extra-offset #'(0 . -1.5) -2 |
        es'''-\tweak extra-offset #'(-0.2 . -1.5) -3 f'''-\tweak extra-offset #'(0 . -0.8) -5 des'''-\tweak extra-offset #'(0 . -1.6) -3 bes''-\tweak extra-offset #'(0 . -0.4) -2 g''-\tweak extra-offset #'(-0.4 . -0.5) -1 des'''-\tweak extra-offset #'(0 . -1.4) -4 bes''-\tweak extra-offset #'(0.1 . -0.3) -2 g''-\tweak extra-offset #'(0 . -0.4) -1 |
        as''-\tweak extra-offset #'(-0.3 . -0.3) -2 g'' as'' c''' as''8) \ottava #0 r |
        } \repeat volta 2 { \ottava #1 \set Staff.ottavation = "8" es'''16-\tweak extra-offset #'(0 . -0.4) -4-\tweak extra-offset #'(0.2 . -0.8) \p( des''' bes'' g''-\tweak extra-offset #'(-0.3 . 0.3) -1 es''-\tweak extra-offset #'(-0.1 . 0.0) -4 des'' bes' g'-\tweak extra-offset #'(0 . -2.0) -1 |
        as'-\tweak extra-offset #'(0 . -1.9) -2 c''-\tweak extra-offset #'(-0.3 . -0.6) -1 es''-2 as''-\tweak extra-offset #'(0 . 0.5) -4 c''' as'' es'' c''-\tweak extra-offset #'(0 . -1.9) -1) |
        \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.59) (alignment-distances . (7.77))) \euterpes-bars "26.80 43.92 61.36 78.68 95.90 111.64" \euterpes-places "11.15 13.28 15.34 17.06 18.78 20.63 22.49 24.48 | 28.2 30.1 32 33.8 35.8 37.7 39.8 41.7 | 45.6 47.3 49.2 51.2 53.2 55.2 57.1 58.9 | 62.85 64.8 66.7 68.5 70.6 72.4 73.05 74.97 | 80.06 81.84 83.77 85.69 87.75 89.88 91.67 93.38 | 97.5 99.16 101.07 103.09 105.2 108.42" \ottava #0 es''-\tweak extra-offset #'(0 . -1.4) -4( des'' bes' g' es' des' bes g |
        as-\tweak extra-offset #'(0.2 . -3.1) -2 c'-\tweak extra-offset #'(0 . -2.0) -1 es' as' c'' as' es' c') |
        as-\tweak extra-offset #'(-0.2 . -2.8) -2-\tweak extra-offset #'(0 . 6.1) _\markup { \fontsize #1 \italic "cresc." }( bes-\tweak extra-offset #'(0 . -1.8) -3 c'-\tweak extra-offset #'(0 . -1.6) -1 des' es' f'-\tweak extra-offset #'(0 . -1.1) -1 g' as' |
        \ottava #1 \set Staff.ottavation = "8" bes' c''^\tweak extra-offset #'(0.1 . -1.1) -1 des'' es'' f''-\tweak extra-offset #'(-0.4 . -0.1) -\tweak extra-offset #'(0 . -0.4) -\tweak extra-offset #'(0 . -0.4) -\tweak extra-offset #'(0 . -1.5) -\tweak extra-offset #'(-0.4 . -0.2) -1 g'' as'' bes'' |
        c'''-\tweak extra-offset #'(0 . -0.7) -1-\tweak extra-offset #'(-0.3 . 1.2) \f es'''-\tweak extra-offset #'(0 . 0.1) -3 des'''-\tweak extra-offset #'(0 . -0.8) -\tweak extra-offset #'(0 . -0.4) -2 c'''-\tweak extra-offset #'(0 . -0.9) -1 bes''-3 des'''-5 c''' bes'' |
        as''-\tweak extra-offset #'(0 . 0.2) -2 g'' as'' c''' as''8) \ottava #0 r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key as \major \repeat volta 2 { as,8^\tweak extra-offset #'(0 . -0.9) -4 r <c-\tweak extra-offset #'(-1.4 . 5.1) -2 es-\tweak extra-offset #'(-1.6 . -1.9) -1> r |
        as, r <c es> r |
        es, r <g, bes, des!> r |
        as,^4 r <c es> r |
        as,^4 r <c es> r |
        as, r <c es> r |
        es, r <bes,-\tweak extra-offset #'(-1.4 . 4.7) -2 des-\tweak extra-offset #'(-1.6 . -1.9) -1> r |
        <as,-\tweak extra-offset #'(-1.3 . 4.7) -3 c-\tweak extra-offset #'(-1.5 . -1.3) -1> r r4 |
        } \repeat volta 2 { es,8 r <bes,-\tweak extra-offset #'(-1.3 . 5.2) -2 des-\tweak extra-offset #'(-1.6 . -1.3) -1> r |
        as,^\tweak extra-offset #'(0 . 0.0) -\tweak extra-offset #'(0 . -0.8) -\tweak extra-offset #'(0 . 0.0) -4 r <c es> r |
        es, r <bes, des> r |
        as,^\tweak extra-offset #'(0 . -1.0) -4 r <c es> r |
        as, r <c es> r |
        as, r <c es> r |
        <es, as, c> r <es, g, des> r |
        <as,_\tweak extra-offset #'(0 . 0.5) -2 c_\tweak extra-offset #'(-0.4 . 0.5) -1> r r4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
