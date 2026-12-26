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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 95, page 53 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.58)

\paper {
  oddFooterMarkup = \markup \raise #6.63 \with-dimensions #'(0 . 0) #'(-6.63 . 0) \fill-line { \line { \hspace #0.35 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 53
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.6\mm
  paper-height = 293.11\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 11.60\mm
  right-margin = 12.96\mm
  indent = 14.65\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #88.3
}


\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "95." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key a \major \once \override Score.MetronomeMark.font-size = #0.84 \once \override Score.MetronomeMark.extra-offset = #'(-0.20 . 1.14) \tempo "Allegro à la Valse." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.98) (alignment-distances . (8.63))) \euterpes-bars "29.99 48.96 66.78 84.05 104.00" \euterpes-places "15.26 17.61 20.17 23.02 25.82 28.03 | 33.82 36.35 38.68 42.05 44.49 46.77 | 52.49 54.78 57.27 59.51 62.25 64.29 | 70.21 72.17 74.96 77.25 79.95 82 | 87.93 90.08 92.78 95.96 98.61 101.21" \grace { cis'32^3_\( d'^4 } cis'8-\tweak extra-offset #'(0 . -0.6) -2\)-\tweak extra-offset #'(-1.9 . -1.7) \p^( b-\tweak extra-offset #'(0 . -0.5) -1 \stemUp a-\tweak extra-offset #'(0 . -0.5) -2)_. \stemNeutral r e'-\tweak extra-offset #'(0 . -0.7) -5-. r |
        \ottava #1 \set Staff.ottavation = "8" \grace { cis''32^3_\( d''^4 } cis''8-\tweak extra-offset #'(0 . -0.2) -2\)^( b'-\tweak extra-offset #'(-0.3 . -0.2) -1 \stemUp a'-\tweak extra-offset #'(-0.1 . -0.3) -2)_. \stemNeutral r e''-\tweak extra-offset #'(0 . -0.4) -5-. r |
        \grace { gis''32^3_\( a'' } gis''8\)^( fis'' e'')-. r b''-. r |
        \grace { cis'''32^3_\( d'''^4 } cis'''8-2\)^( b''-1 a''-\tweak extra-offset #'(-0.1 . 0.0) -2)-. r e'''-. \ottava #0 r |
        \grace { cis'32^3_\( d'^4 } cis'8-\tweak extra-offset #'(0 . -0.3) -2\)^( b-\tweak extra-offset #'(-0.1 . 0.0) -1 \stemUp a-\tweak extra-offset #'(-0.1 . 0.3) -2)_. \stemNeutral r e'-. r |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.80) (alignment-distances . (9.93))) \euterpes-bars "29.94 51.03 64.32 90.10 112.73" \euterpes-places "12.31 15.02 17.87 21.47 24.52 27.28 | 34.06 36.9 39.83 42.72 45.46 48.34 | 53.37 55.45 57.43 61.22 | 71.65 74.66 77.67 80.74 83.89 86.69 | 94.83 97.77 100.71 103.86 106.87 109.81" \ottava #1 \set Staff.ottavation = "8" \grace { cis''32_\( d'' } cis''8\)^( b' \stemUp a')_. \stemNeutral r e''-. r |
        \grace { gis''32_\( a'' } gis''8\)^( fis'' e'')-. r e'''-. r |
        a'' \ottava #0 r r4 r |
        } \repeat volta 2 { \ottava #1 \set Staff.ottavation = "8" \grace { b'32^1_\( cis''^4 } b'8_\tweak extra-offset #'(0 . 0.8) -3\)-\tweak extra-offset #'(-1.9 . 0.3) \p^( gis'_2 e'_1 gis'_2 b'_\tweak extra-offset #'(0 . 1.0) -1 fis''_\tweak extra-offset #'(0 . 2.8) -4) |
        \grace { e''32^1_\( fis''^4 } e''8-\tweak extra-offset #'(0 . -0.5) -3\)^( cis''-\tweak extra-offset #'(0 . -0.9) -2 a'-\tweak extra-offset #'(0 . -2.0) -1 cis''-\tweak extra-offset #'(0 . -1.0) -2 e''-1 cis'''-4) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.40) (alignment-distances . (9.88))) \euterpes-bars "27.39 44.26 62.00 79.27 97.59 111.19" \euterpes-places "12.4 14.9 17.9 20.2 22.9 25.2 | 29.6 32 34.6 37.3 39.8 42.3 | 46.8 49.3 51.9 54.5 57 59.63 | 64.6 67.1 69.8 72.1 74.9 77.5 | 82.58 85.11 87.58 90.17 92.64 95.37 | 100.3 104.2 108.25" cis'''-\tweak extra-offset #'(0 . -2.1) ^\prall-\tweak extra-offset #'(-0.6 . -2.5) ^\markup \fontsize #-2.6 \finger "342"( b''-\tweak extra-offset #'(0 . -0.9) -1 e'''-\tweak extra-offset #'(0 . -1.7) -5 e'''-\tweak extra-offset #'(0 . -1.8) -4 e'''-\tweak extra-offset #'(0 . -1.7) -3 e'''-\tweak extra-offset #'(0 . -1.3) -2) |
        e'''-\tweak extra-offset #'(0 . -1.1) -5( cis'''-\tweak extra-offset #'(0 . -2.0) -4 a''-\tweak extra-offset #'(0 . -0.7) -2 e''-\tweak extra-offset #'(0 . -0.7) -1 cis''-\tweak extra-offset #'(0 . -2.4) -4 a'-\tweak extra-offset #'(0 . -2.6) -2) |
        b'-\tweak extra-offset #'(0 . 0.3) _\prall-\tweak extra-offset #'(-0.6 . 2) _\markup \fontsize #-2.6 \finger "143"^( gis'_\tweak extra-offset #'(0 . -1.7) -\tweak extra-offset #'(0 . -9.0) -2 e'_\tweak extra-offset #'(0 . -1.7) -\tweak extra-offset #'(0 . -2.2) -\tweak extra-offset #'(0 . -10.0) -1 gis'_\tweak extra-offset #'(0 . -0.2) -2 b'_\tweak extra-offset #'(0 . 0.6) -1 fis''_\tweak extra-offset #'(0 . 2.4) -4) |
        e''-\tweak extra-offset #'(0 . -1.6) ^\prall-\tweak extra-offset #'(-0.6 . -1.4) ^\markup \fontsize #-2.6 \finger "143"( cis''-\tweak extra-offset #'(0 . -3.0) -\tweak extra-offset #'(0 . -1.5) -2 a'-\tweak extra-offset #'(0 . -3.8) -\tweak extra-offset #'(0 . -2.1) -1 cis''-\tweak extra-offset #'(0 . -2.9) -\tweak extra-offset #'(0 . -2.1) -\tweak extra-offset #'(0 . -1.4) -2 e''-\tweak extra-offset #'(0 . -0.4) -1 a''-\tweak extra-offset #'(0 . -0.6) -2) |
        cis'''-\tweak extra-offset #'(0 . -1.2) ^\prall-\tweak extra-offset #'(-0.6 . -1.3) ^\markup \fontsize #-2.6 \finger "342"( b''-\tweak extra-offset #'(0 . -0.2) -1 e'''-\tweak extra-offset #'(0 . -0.2) -5 e'''-\tweak extra-offset #'(0 . -0.1) -4 d'''-\tweak extra-offset #'(0 . -0.4) -3 b''-\tweak extra-offset #'(0 . -0.8) -2 |
        a''4-\tweak extra-offset #'(-0.2 . 0.1) -1) \ottava #0 r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key a \major \repeat volta 2 { a,,4_\tweak extra-offset #'(0 . -1.0) -5^. <a,_\tweak extra-offset #'(0 . -0.8) -4 cis e>-. <a, cis e>-. |
        a,,^. <a, cis e>-. <a, cis e>-. |
        e,-. <gis,_\tweak extra-offset #'(0 . -0.3) -3 b, d>-. <gis, b, d>-. |
        a,,^. <a,_\tweak extra-offset #'(0 . -0.2) -4 cis e>-. <a, cis e>-. |
        a,,^. <a, cis e>-. <a, cis e>-. |
        a,,^. <a, cis e>-. <a, cis e>-. |
        e,-. <gis,_\tweak extra-offset #'(0 . -0.7) -3 b, d>-. <gis, b, d>-. |
        <a,-\tweak extra-offset #'(-1.3 . 4.2) -4 cis-\tweak extra-offset #'(-1.3 . -2.5) -2>-. e,^\tweak extra-offset #'(-0.1 . -0.8) -1-. a,,^\tweak extra-offset #'(0 . -0.9) -5_. |
        } \repeat volta 2 { e,-. <gis, b, d>-. <gis, b, d>-. |
        a,-. <cis e>-. <cis e>-. |
        e,-. <gis, b, d>-. <gis, b, d>-. |
        a,-. <cis e>-. <cis e>-. |
        e,-. <gis, b, d>-. <gis, b, d>-. |
        a,^\tweak extra-offset #'(0 . -0.3) -4-. <cis e>-. <cis e>-. |
        <e, gis, d>-. <e, gis, d>-. <e, gis, d>-. |
        <a,-\tweak extra-offset #'(0 . 8.0) -4 cis-\tweak extra-offset #'(0 . 1.2) -2>-. e,^\tweak extra-offset #'(0 . -0.5) -1-. a,,_. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
