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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 87, page 49 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.63)

\paper {
  oddFooterMarkup = \markup \raise #8.12 \with-dimensions #'(0 . 0) #'(-8.12 . 0) \override #'(baseline-skip . 0.44) \column { \fill-line { \line { \hspace #0.20 \fontsize #-0.07 \line { "+)" "Also transpose into" "F♯," "retaining the original fingering." } } "" } \fill-line { \line { \hspace #-0.60 \bold \fontsize #-2.50 "11038" } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 49
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.46\mm
  paper-height = 292.92\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 11.25\mm
  right-margin = 15.49\mm
  indent = 15.66\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "87.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #0.60 \once \override Score.MetronomeMark.extra-offset = #'(-0.05 . 1.86) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.81) (alignment-distances . (9.41))) \euterpes-bars "31.66 52.00 74.46 102.31" \euterpes-places "12.1 14 16 18 19.7 21.6 23.8 26.4 29.4 | 33.41 35.19 37.12 39.05 40.98 42.66 44.64 47.37 49.91 | 54 56.05 58.1 60.1 62.2 64.1 66.3 69.1 71.8 | 76.5 78.4 80.4 82.5 84.6 86.4 88.8 90.8 92.9 95.1 97.15 99.4" a16-1(-\tweak extra-offset #'(-1.5 . -0.3) \p-\tweak extra-offset #'(4 . 10.8) _\markup { \fontsize #1 \italic "dolce." } c'-\tweak extra-offset #'(0 . -1.0) -2 f'-4 a'-1 c''-2 a''-5 f''4-\tweak extra-offset #'(0 . -1.2) -4 c''8-\tweak extra-offset #'(0 . -0.5) -2) |
        a16-\tweak extra-offset #'(0 . -1.2) -1( c'-2 f' a'-1 c''-2 a''-5 f''4-\tweak extra-offset #'(0.1 . -1.1) -4 c''8-\tweak extra-offset #'(0.2 . -0.6) -2) |
        c'16-\tweak extra-offset #'(0 . -2.6) -1( e'-2 g'-\tweak extra-offset #'(0 . -0.1) -3 c''-1 \ottava #1 \set Staff.ottavation = "8" e''-2 c'''-5 bes''4-\tweak extra-offset #'(0 . -0.7) -4 g''8-\tweak extra-offset #'(0 . -0.7) -2) |
        c'''16-5 a''-4 f''-2 c''-\tweak extra-offset #'(0 . -1.3) -1 a'-\tweak extra-offset #'(0 . -2.4) -3 f'-\tweak extra-offset #'(0 . -3.3) -1 \ottava #0 bes'-4 g'-3 e'-\tweak extra-offset #'(0 . -0.4) -2 c'^\tweak extra-offset #'(0 . -1.2) -1 bes-\tweak extra-offset #'(0 . -1.5) -4 g-\tweak extra-offset #'(0 . -2.4) -2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.19) (alignment-distances . (8.87))) \euterpes-bars "30.37 54.02 83.09 109.90" \euterpes-places "8.75 10.8 12.85 15 17.25 19.35 21.5 24.65 27.95 | 32.45 34.6 36.6 38.6 41 43.3 45.3 48.3 51.7 | 56.1 58.4 60.3 62.3 64.6 66.8 68.9 71.1 74.5 76.5 78.65 81.1 | 85.7 87.9 90.2 92.6 94.8 97.4 99.8 103.4 107.2" a-\tweak extra-offset #'(-0.5 . -2.2) -1( c' f' a'-1 c'' a'' f''4 c''8) |
        c'16-\tweak extra-offset #'(0 . -1.1) -1( e'-\tweak extra-offset #'(0 . -1.6) -2 g'-\tweak extra-offset #'(0 . -1.3) -3 c''-1 \ottava #1 \set Staff.ottavation = "8" e''-2 c''' g''4-3 e''8-\tweak extra-offset #'(0 . -0.7) -1) |
        e'''16-5( c'''-4 g''-2 e''-1 c''-\tweak extra-offset #'(0 . -1.2) -2 e''-4 \ottava #0 f''-5 d''-\tweak extra-offset #'(0 . -1.4) -3 b'!-2 g'-1 f'-4 d'-\tweak extra-offset #'(0 . -0.6) -2 |
        c'-\tweak extra-offset #'(0 . -1.4) -1 e' g' c'' g' e' c'8) r r |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.52) (alignment-distances . (10.41))) \euterpes-bars "36.81 60.85 87.66 111.29" \euterpes-places "10.7 12.8 15.95 18 20.2 22.3 24.4 26.5 28.6 30.8 32.7 34.9 | 39 41.1 43.3 45.5 47.6 49.6 52.1 55.3 58.4 | 62.9 65.2 67.2 69.4 71.3 73.5 75.7 77.8 79.9 81.9 84 86.2 | 89.7 91.7 93.9 95.9 98.1 100.3 102.3 105.4 108.7" \stemUp e16_1(-\tweak extra-offset #'(0.0 . -0.7) \p g_2 bes!_\tweak extra-offset #'(0 . 0.8) -3 c'_\tweak extra-offset #'(0 . 1.9) -1 e'_\tweak extra-offset #'(0 . 2.8) -2 g'_\tweak extra-offset #'(0 . 3.8) -3 \stemNeutral bes'-4 g' e' c'-\tweak extra-offset #'(0 . -1.2) -1 bes-\tweak extra-offset #'(0 . -1.5) -4 g-\tweak extra-offset #'(0 . -2.5) -2 |
        f-\tweak extra-offset #'(0 . -3.2) -1 a-\tweak extra-offset #'(0 . -2.3) -2 c'-\tweak extra-offset #'(0 . -1.2) -3 f'-1 a'-2 f''-\tweak extra-offset #'(0 . -0.4) -5 c''4.-\tweak extra-offset #'(0 . -1.6) -3) |
        \stemUp e16( g bes_\tweak extra-offset #'(0 . 0.7) -3 c'_\tweak extra-offset #'(0 . 1.8) -1 e' g' \stemNeutral bes'-4 g' e' c'-\tweak extra-offset #'(0 . -1.2) -1 bes-\tweak extra-offset #'(0 . -1.7) -4 g |
        f-\tweak extra-offset #'(0 . -3.5) -1 a c' f'-\tweak extra-offset #'(0 . -0.5) -1 a' f'' c''4.) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.71) (alignment-distances . (9.05))) \euterpes-bars "31.58 56.76 85.55 109.82" \euterpes-places "8.6 10.7 13.1 15.4 17.6 19.7 22.1 25.5 28.8 | 33.5 35.8 38.1 40.4 42.5 44.7 47.1 50.6 53.6 | 58.7 60.7 63 65.5 67.6 70 72.2 74.5 76.7 79 81.4 83.6 | 87.4 89.6 91.9 94.2 96.4 98.5 100.9 104 107.5" \ottava #1 \set Staff.ottavation = "8" f'16-\tweak extra-offset #'(0 . -3.4) -1( a'-\tweak extra-offset #'(0 . -2.4) -2 c''-\tweak extra-offset #'(0 . -2.7) -3 f''-1 a'' c''' f'''8-5-.) f'''-4-. f'''-3-. |
        f'16-\tweak extra-offset #'(0 . -3.2) -1( bes'-\tweak extra-offset #'(0 . -1.2) -2 d''-\tweak extra-offset #'(0 . -1.9) -4 f''-1 bes'' d''' f'''8-5-.) f'''-4-. f'''-3-. |
        f'''16-5( c''' a''-2 f''-1 c'''-4 a''-2 bes''-4 g''-\tweak extra-offset #'(0 . -0.4) -3 e''-\tweak extra-offset #'(0 . -0.5) -2 c''-\tweak extra-offset #'(0 . -1.2) -1 bes'-\tweak extra-offset #'(0 . -1.5) -4 g'-\tweak extra-offset #'(0 . -2.6) -2 |
        f'-\tweak extra-offset #'(0 . -3.5) -1 a' c'' f'' c'' a' f'8) \ottava #0 r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key f \major \repeat volta 2 { f,8_\tweak extra-offset #'(0.4 . 1.8) -4^. <c a,>-. <c a,>-. f,-. <c a,>-. <c a,>-. |
        f,-. <c a,>-. <c a,>-. f,-. <c a,>-. <c a,>-. |
        c,^\tweak extra-offset #'(0 . -1.3) -5-. <bes, g, e,>-. <bes, g, e,>-. c,-. <bes, g, e,>-. <bes, g, e,>-. |
        f,-. <c a,>-. <c a,>-. c,-. <bes, g, e,>-. <bes, g, e,>-. |
        f,-. <c a,>-. <c a,>-. f,-. <c a,>-. <c a,>-. |
        g,^5-. <e c>-. <e c>-. g,-. <e c>-. <e c>-. |
        g,-. <e c>-. <e c>-. g,-. <f d b,!>-. <f d b,>-. |
        <e_\tweak extra-offset #'(0 . 0.7) -1 c_\tweak extra-offset #'(0 . 0.8) -2>-. <e c>-. <e c>-. <e_\tweak extra-offset #'(0 . 0.7) -1 c_\tweak extra-offset #'(0 . 0.8) -3>-. r r |
        } \repeat volta 2 { c,^\tweak extra-offset #'(0 . -1.3) -5-. <bes,! g, e,>-. <bes, g, e,>-. c,-. <bes, g, e,>-. <bes, g, e,>-. |
        f,^4-. <c a,>-. <c a,>-. f,-. <c a,>-. <c a,>-. |
        c,-. <bes, g, e,>-. <bes, g, e,>-. c,-. <bes, g, e,>-. <bes, g, e,>-. |
        f,-. <c a,>-. <c a,>-. f,-. <c a,>-. <c a,>-. |
        \stemDown a,,^\tweak extra-offset #'(0 . -2.1) -5-. <f, c,>-. <f, c,>-. a,,-. <f, c,>-. <f, c,>-. \stemNeutral |
        bes,,^\tweak extra-offset #'(0 . -1.6) -4-. <f, d,>-. <f, d,>-. bes,,-. <f, d,>-. <f, d,>-. |
        c,^\tweak extra-offset #'(0 . -1.4) -5-. <a, f,>-. <a, f,>-. c,-. <bes, g, e,>-. <bes, g, e,>-. |
        <a,_\tweak extra-offset #'(0 . -0.6) -1 f,_\tweak extra-offset #'(0 . -0.6) -2>-. <a, f,>-. <a, f,>-. <a,_1 f,_3>-. r r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
