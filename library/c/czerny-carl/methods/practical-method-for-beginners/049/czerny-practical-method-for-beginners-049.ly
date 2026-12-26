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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 49, page 25 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.6)

\paper {
  oddFooterMarkup = \markup \raise #10.06 \with-dimensions #'(0 . 0) #'(-10.06 . 0) \fill-line { \line { \hspace #0.15 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 25
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.68\mm
  paper-height = 293.22\mm
  top-margin = 10.01\mm
  bottom-margin = 3\mm
  left-margin = 11.69\mm
  right-margin = 14.83\mm
  indent = 13.22\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "49." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #0.45 \once \override Score.MetronomeMark.extra-offset = #'(0.80 . 2.20) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.66) (alignment-distances . (10.56))) \euterpes-bars "39.68 62.33 85.18 104.31" \euterpes-places "12.4 14.1 15.8 17.5 19.1 21.2 22.8 24.3 26.2 27.8 29.6 31.1 33.1 34.7 36.5 38.2 | 41.43 43.93 46.04 48.24 50.79 53.19 55.74 57.36 59.08 60.71 | 64.08 66.41 68.63 71.06 73.48 76.1 78.62 80.26 82 83.79 | 86.93 89.1 91.27 93.35 95.72 97.89 99.96 102.14" r16-\tweak extra-offset #'(-1.4 . 1.3) \f bes^\tweak extra-offset #'(0 . -1.4) -2( c'-\tweak extra-offset #'(0 . -1.1) -1 d' es' f'-\tweak extra-offset #'(0 . -0.8) -1 g' a' bes'-\tweak extra-offset #'(0 . -0.5) -4 f'^1 g' a' bes'-4 c''-1 d'' es'' |
        f''2.) d''16-\tweak extra-offset #'(0 . -0.8) -2( f''^4 es''-\tweak extra-offset #'(0 . -0.7) -3 d''-\tweak extra-offset #'(0 . -1.2) -2 |
        c''8-\tweak extra-offset #'(-0.4 . -0.6) -1) r c''-\tweak extra-offset #'(-0.5 . 0.0) -3 c'\rest c''-\tweak extra-offset #'(-0.5 . 0.0) -2 r c''16-1 es''-3 d'' c'' |
        bes'8-2 r bes'-3 r bes'-2 r r4 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.54) (alignment-distances . (10.62))) \euterpes-bars "35.36 58.75 87.51 110.21" \euterpes-places "9 10.5 12.1 13.9 15.6 17.2 18.8 20.6 22.3 23.9 25.6 27.3 29.1 30.6 32.3 34 | 37.5 39.85 42.1 44.1 46.5 48.85 51.24 52.7 55.22 56.87 | 60.75 63.71 66.18 67.87 69.49 71.16 72.71 74.4 77.17 78.99 80.56 82.36 84.22 85.94 | 89.85 92.76 95.08 98.09 100.21 103.27 105.39" r16 bes-\tweak extra-offset #'(0 . -1.1) -2( c'-\tweak extra-offset #'(-0.5 . -0.2) -1 d' es' f'^\tweak extra-offset #'(-0.4 . -0.4) -1 g' a' bes' f' g' a' bes' c''-\tweak extra-offset #'(0 . 0.2) -1 d'' es'' |
        f''2.)-\tweak extra-offset #'(-1.38 . 0) \sf d''16-\tweak extra-offset #'(-0.1 . -1.0) -2( f''-\tweak extra-offset #'(0 . -0.2) -4 e'' d'' |
        c''8) r \ottava #1 \set Staff.ottavation = "8" a''16-\tweak extra-offset #'(0 . -1.0) -3( c''' bes'' a'' g'' f''-\tweak extra-offset #'(-0.1 . -0.2) -1 e''-\tweak extra-offset #'(0 . -0.1) -3 d'' \stemDown c'' bes'^\tweak extra-offset #'(0 . -1.5) -4 a' g' \stemNeutral |
        f'8) r f'' r f' \ottava #0 r r4 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.58) (alignment-distances . (10.62))) \euterpes-bars "40.86 64.77 87.95 111.64" \euterpes-places "13.3 15.3 17.4 19.4 21.4 23.6 25.7 27.7 29.6 32.4 35.8 38.4 | 43.4 46.1 48.9 51.5 54.3 56.9 59.7 62.3 | 67.3 70 72.7 75.3 78 80.4 83.1 85.7 | 90.59 93.13 95.78 98.37 101.11 103.86 106.5 109.09" c'16\rest-\tweak extra-offset #'(-0.33 . 0) \p \ottava #1 \set Staff.ottavation = "8" f''-1( g'' a'' bes'' c'''-1 d''' es''' f'''8-\tweak extra-offset #'(0 . 0.4) -4)-\tweak extra-offset #'(0 . 0.5) \staccato f'''-\tweak extra-offset #'(0 . 0.4) -3-\tweak extra-offset #'(0 . 0.5) \staccato f'''-\tweak extra-offset #'(0 . 0.4) -2-\tweak extra-offset #'(0 . 0.5) \staccato f'''-\tweak extra-offset #'(0 . 0.4) -1-\tweak extra-offset #'(0 . 0.6) \staccato |
        f'''-\tweak extra-offset #'(0 . 0.4) -4-\tweak extra-offset #'(0 . 0.5) \staccato es'''-. d'''-\tweak extra-offset #'(0 . 0.6) \staccato c'''-1-. bes''-\tweak extra-offset #'(0 . 0.6) -2-\tweak extra-offset #'(0 . 0.6) \staccato c'''-\tweak extra-offset #'(0 . 0.5) \staccato d'''-\tweak extra-offset #'(0 . 0.4) \staccato bes''-\tweak extra-offset #'(0 . 0.4) \staccato |
        c'''-5-. bes''-\tweak extra-offset #'(0 . 0.5) \staccato a''-\tweak extra-offset #'(0 . 0.7) \staccato g''-. f''-1-\tweak extra-offset #'(0 . 0.5) \staccato es''-3-. d''-. c''-. |
        bes'-\tweak extra-offset #'(-0.1 . -0.2) -3-. c''-. d''-. bes'-. f'2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.25) (alignment-distances . (10.92))) \euterpes-bars "35.16 56.22 89.26 110.24" \euterpes-places "9.6 11.6 13.4 15.3 17.4 19.2 21.1 23.1 25 27.4 30.5 32.8 | 37 39.6 41.9 44.3 46.7 49.1 51.6 53.9 | 58.3 60.2 62.2 64.1 66 67.9 69.7 71.8 73.7 75.7 77.5 79.4 81.4 83.3 85.2 87.2 | 91.8 94.32 96.95 99.38 102 104.63 107.11" \ottava #0 c'16\rest \ottava #1 \set Staff.ottavation = "8" f''( g'' a'' bes'' c''' d''' es''' f'''8-4)-! f'''-\tweak extra-offset #'(0 . 0.4) -3-\tweak extra-offset #'(0 . 0.5) \staccato f'''-\tweak extra-offset #'(0 . 0.4) -2-\tweak extra-offset #'(0 . 0.5) \staccato f'''-\tweak extra-offset #'(0 . 0.4) -1-\tweak extra-offset #'(0 . 0.6) \staccato |
        f'''^\tweak extra-offset #'(0 . 0.5) -4-\tweak extra-offset #'(0 . 0.5) \staccato es'''-. d'''-\tweak extra-offset #'(0 . 0.7) \staccato c'''-\tweak extra-offset #'(0 . 0.6) \staccato bes''-2-\tweak extra-offset #'(0 . 0.5) \staccato c'''-. d'''-\tweak extra-offset #'(0 . 0.5) \staccato bes''-\tweak extra-offset #'(0 . 0.5) \staccato |
        c'''16-\tweak extra-offset #'(0 . -0.8) -1( d''' es''' d''' c'''^1 bes''-4 a'' g'' \ottava #0 f''-\tweak extra-offset #'(0 . -0.4) -1 es''-\tweak extra-offset #'(0 . -0.9) -3 d'' c'' bes'-3 a' g' a' |
        bes'8) r bes-\tweak extra-offset #'(-0.3 . -1.0) -1 r bes r r4 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key bes \major \repeat volta 2 { <f d bes,_\tweak extra-offset #'(-0.4 . 0.0) -4>8 e,\rest <f d bes,> r <f d bes,> r <f d bes,> r |
        <f d bes,> e,\rest <f d bes,> r <f d bes,> r <f d bes,> r |
        <f, es c a,> r <f, es c a,> r <f, es c a,> r <f, es c a,> r |
        <d_\tweak extra-offset #'(-0.5 . 1) -1 bes,_\tweak extra-offset #'(-0.5 . 1.1) -2> r <f d bes,_\tweak extra-offset #'(-0.5 . 0.0) -4> r <f d bes,> r <f d bes,> r |
        <f d bes,> e,\rest <f d bes,> r <f d bes,> r <f d bes,> r |
        <f d bes,> r <f d bes,> r <f d bes,> r <f d bes,> r |
        \clef treble <f c a> r <f c a> r <e c bes> r <e c bes> r |
        <f a> r <f a> r <f a> r r4 |
        } \clef bass \repeat volta 2 { <f es! c a,>8 r <f es c a,> e,\rest <f es c a,> r <f es c a,> r |
        <f d bes,> e,\rest <f d bes,> r <f d bes,> r <f d bes,> r |
        <f, es a,> r <f, es a,> r <f, es a,> r <f, es a,> r |
        <d-\tweak extra-offset #'(-0.6 . -7.2) -1 bes,-\tweak extra-offset #'(-0.5 . -0.6) -2> e,\rest <d bes,> r <d bes,> r <d bes,> r |
        <f es c a,> r <f es c a,> r <f es c a,> r <f es c a,> r |
        <f d bes,> r <f d bes,> r <f d bes,> r <f d bes,> r |
        <f, es c> e,\rest <f, es c> r <f, es c> r <f, es c> r |
        <d bes,> e,\rest <d bes,> r <d bes,-\tweak extra-offset #'(0 . 7.8) -2> r r4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
