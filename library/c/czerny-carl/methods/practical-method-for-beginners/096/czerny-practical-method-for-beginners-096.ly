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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 96, page 54 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 54
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.53\mm
  paper-height = 293.02\mm
  top-margin = 6.95\mm
  bottom-margin = 3\mm
  left-margin = 14.14\mm
  right-margin = 10.83\mm
  indent = 14.99\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "96." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #0.86 \once \override Score.MetronomeMark.extra-offset = #'(0.70 . 0.64) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.12) (alignment-distances . (9.87))) \euterpes-bars "30.40 50.32 69.41 84.94 104.44" \euterpes-places "13.3 16.3 19.2 22.2 25 28 | 33.1 36.2 39 41.9 44.8 47.8 | 52.7 55.8 58.4 61.5 64.3 67.4 | 72.2 75 77.8 81.8 | 87.4 90.4 93.1 96.1 98.8 101.9" d8_1-\tweak extra-offset #'(-1.4 . 0.2) \p( a_\tweak extra-offset #'(0 . 0.9) -3 fis_2 d'_\tweak extra-offset #'(0 . 2.1) -5 a_\tweak extra-offset #'(0 . 0.9) -1 fis'_\tweak extra-offset #'(0 . 2.9) -4 |
        d'-1 a'-3 fis'-2 d''-\tweak extra-offset #'(0 . -1.1) -5 a'-1 fis''-4 |
        \ottava #1 \set Staff.ottavation = "8" d''-1 a''-3 fis''-2 d'''-\tweak extra-offset #'(0 . -1.3) -5 a''-3 fis''-2 |
        a''-4 g'' e''4-1)-. e''-\tweak extra-offset #'(0 . -0.5) -2-. |
        cis'''8-\tweak extra-offset #'(0 . -1.3) -3( e'''-\tweak extra-offset #'(0 . -0.9) -5 a''-\tweak extra-offset #'(0 . -0.4) -2 cis'''-\tweak extra-offset #'(0 . -1.7) -4 e''-\tweak extra-offset #'(0 . -0.6) -1 a''-\tweak extra-offset #'(0 . -2.1) -5 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.55) (alignment-distances . (10.03))) \euterpes-bars "28.82 50.62 65.80 90.53 112.93" \euterpes-places "10.2 13.4 16.6 19.9 23 26.3 | 31.7 35 37.9 41.2 44.45 47.8 | 53.42 57.8 62.1 | 71.05 74.24 77.38 80.62 84.4 87.74 | 93.32 96.61 99.95 103.2 106.39 109.83" \ottava #0 cis''-\tweak extra-offset #'(0 . 0.0) -2 e''-\tweak extra-offset #'(-0.1 . -0.8) -3 a'-1 cis''-4 e'-\tweak extra-offset #'(-0.4 . 0.0) -1 a'-\tweak extra-offset #'(-0.4 . 0.0) -5 |
        cis'-\tweak extra-offset #'(0.1 . -1.1) -2 e'-\tweak extra-offset #'(-0.1 . 0.0) -3 a-\tweak extra-offset #'(0 . -2.2) -1 g'-\tweak extra-offset #'(0 . -1.2) -5 e'-\tweak extra-offset #'(-0.4 . 0.0) -4 cis'-\tweak extra-offset #'(-0.4 . -2.3) -2 |
        d'4-\tweak extra-offset #'(-0.1 . -0.3) -3) r r |
        } \repeat volta 2 { b,8_2-\tweak extra-offset #'(-1.2 . 0.4) \p( d_\tweak extra-offset #'(-0.1 . -0.3) -1 g_\tweak extra-offset #'(-0.1 . -0.3) -2 b_\tweak extra-offset #'(0.1 . 0.5) -4 \stemDown d'-\tweak extra-offset #'(0.1 . -0.9) -5)-. \stemNeutral r |
        fis-\tweak extra-offset #'(0 . -3.7) -2-\tweak extra-offset #'(0.30 . -0.55) _\markup { \fontsize #0.49 \italic "cresc." }( a-\tweak extra-offset #'(0 . -2.6) -1 d'-\tweak extra-offset #'(0 . -2.0) -2 fis'-\tweak extra-offset #'(0 . -0.7) -4 a'-5)-. r |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.34) (alignment-distances . (8.66))) \euterpes-bars "26.30 44.85 63.28 81.98 99.65 111.55" \euterpes-places "10 12.75 15.65 18.35 21.15 23.85 | 28.69 31.49 34.29 37.09 39.94 42.64 | 47.4 50.2 52.9 55.7 58.3 61.1 | 65.7 68.4 71.15 73.9 76.7 79.43 | 84.1 86.9 89.5 92.43 94.87 97.82 | 101.8 105.23 108.71" b-\tweak extra-offset #'(0 . -1.3) -2( d'-\tweak extra-offset #'(-0.1 . -1.6) -1 g' b'-4 d'')-. r |
        fis'-\tweak extra-offset #'(-0.2 . -1.2) -2( a'-\tweak extra-offset #'(-0.2 . 0.0) -1 d'' fis''-4 a'')-. r |
        \ottava #1 \set Staff.ottavation = "8" cis''-\tweak extra-offset #'(-0.1 . -1.2) -2-\tweak extra-offset #'(-0.5 . -0.6) \f( e''-\tweak extra-offset #'(-0.2 . 0.0) -1 a''-\tweak extra-offset #'(0.1 . 0.0) -2 cis'''-\tweak extra-offset #'(0 . -1.3) -4 e'''-\tweak extra-offset #'(0.4 . -0.2) -5 cis'''-\tweak extra-offset #'(0 . -1.3) -3 |
        d'''-\tweak extra-offset #'(0.1 . -0.8) -5 a''-\tweak extra-offset #'(0 . -0.2) -3 fis''-2 d''-\tweak extra-offset #'(0 . -0.5) -1 a'-\tweak extra-offset #'(0 . -2.5) -3 fis'-\tweak extra-offset #'(0 . -3.6) -2 |
        \ottava #0 g'-\tweak extra-offset #'(0.4 . -0.4) -4 e'-\tweak extra-offset #'(0.4 . -0.6) -3 cis'-\tweak extra-offset #'(0.4 . -1.3) -2 a-\tweak extra-offset #'(0 . -2.4) -1 g-\tweak extra-offset #'(0.5 . -2.8) -4 e-\tweak extra-offset #'(0 . -5.0) -2 |
        d4^\tweak extra-offset #'(0 . -3.2) -1) r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key d \major \repeat volta 2 { d,4^\tweak extra-offset #'(0 . -0.4) -4-. <fis, a,>-. <fis, a,>-. |
        d,-. <fis, a,>-. <fis, a,>-. |
        d,-. <fis, a,>-. <fis, a,>-. |
        a,,^. <cis, e, g,>-. <cis, e, g,>-. |
        a,,^. <cis, e, g,>-. <cis, e, g,>-. |
        a,,^. <cis, e, g,>-. <cis, e, g,>-. |
        a,,^. <cis, e, g,>-. <cis, e, g,>-. |
        d,^\tweak extra-offset #'(0 . -0.5) -4-. <fis, a,>-. <fis, a,>-. |
        } \repeat volta 2 { d,^\tweak extra-offset #'(0 . -0.8) -5-. <g, b,>-. <g, b,>-. |
        d,-. <fis, a,>-. <fis, a,>-. |
        d,-. <g, b,>-. <g, b,>-. |
        d,-. <fis, a,>-. <fis, a,>-. |
        a,,^. <e, g,>-. <e, g,>-. |
        d,^\tweak extra-offset #'(0.1 . -0.6) -4-. <fis, a,>-. <fis, a,>-. |
        a,,^. <cis, g,>-. <cis, g,>-. |
        <d,-\tweak extra-offset #'(-1.1 . 2.6) -2 fis,-\tweak extra-offset #'(-1.4 . -2.0) -1> r r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
