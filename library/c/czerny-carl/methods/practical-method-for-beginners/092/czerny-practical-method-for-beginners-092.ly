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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 92, page 52 of the print, 5 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.66)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 52
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.55\mm
  paper-height = 293.04\mm
  top-margin = 9.25\mm
  bottom-margin = 3\mm
  left-margin = 12.95\mm
  right-margin = 11.52\mm
  indent = 14.48\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "92." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \once \override Score.MetronomeMark.font-size = #0.65 \once \override Score.MetronomeMark.extra-offset = #'(-0.70 . -0.02) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.35) (alignment-distances . (8.83))) \euterpes-bars "38.84 70.49 103.42" \euterpes-places "9.79 12.3 14.6 17.3 20 22.3 24.8 27 29.4 32.1 34.3 37 | 41.1 43.6 46 48.6 50.9 53.6 56.3 58.6 61.1 63.6 65.9 68.35 | 72.7 75.3 77.7 80.2 82.8 83.92 88.05 88.84 92.91 95.56 98.06 98.93" <e' g'>2-\tweak extra-offset #'(-0.7 . -0.8) \f( c''8) r |
        <c' e'>2( g'8) r |
        <e g c'-\tweak extra-offset #'(0 . 1.6) -4>4-. <e g c'>-. <e g c'>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.24) (alignment-distances . (7.85))) \euterpes-bars "42.08 78.55 112.04" \euterpes-places "6.63 9.55 12.07 14.73 20.04 22.76 26.51 29.03 31.75 34.2 36.93 39.38 | 44.8 47.7 50.2 52.8 55.2 58 60.4 63.2 68.2 71.2 73.6 76.1 | 80.7 83.6 86.1 88.9 91.5 94.3 96.9 99.4 101.94 104.61 107.21 109.85" <g b d'-\tweak extra-offset #'(0 . -1.1) -5>-- r r |
        <b d'>-. <b d' g'>-. <b d' g'>-. |
        <b d' g'>-- r r |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.07) (alignment-distances . (9.57))) \euterpes-bars "41.26 74.48 112.19" \euterpes-places "6.96 9.96 13.02 15.82 18.54 21.54 24.47 27.05 30.12 33.25 35.77 38.43 | 43.7 47.11 49.78 52.56 55.23 58.4 61.27 63.99 66.67 70.82 | 79.26 82.19 84.75 87.3 90.2 92.6 94.9 97.4 101 104.54 106.85 109.42" r <d' g' b'>-. <d' f' g' b'>-. |
        <e' g' c''>-- r r |
        } \repeat volta 2 { <a'-\tweak extra-offset #'(-1.6 . -2.9) -2 c''^\tweak extra-offset #'(-1.8 . -3.0) -4>2( <f'^\tweak extra-offset #'(-1.5 . -2.4) -1 a'^\tweak extra-offset #'(-1.4 . -2.9) -3>4 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.62) (alignment-distances . (9.32))) \euterpes-bars "40.21 76.45 112.14" \euterpes-places "7.16 10.09 13.02 15.68 18.67 21.06 23.44 26.1 30.25 32.84 35.5 38.29 | 42.7 45.9 48.7 51.4 54.55 56.95 59.6 62.1 66.3 69.1 71.7 74.3 | 79.12 81.9 84.7 87.45 90.55 93.2 95.8 98.35 102.35 104.95 107.69 110.11" <e'-\tweak extra-offset #'(-0.3 . 6.3) -1 g'-\tweak extra-offset #'(-0.1 . 0.0) -2>2.) |
        <a'-\tweak extra-offset #'(0.2 . 7.9) -2 c''-\tweak extra-offset #'(0.1 . 0.4) -4>2( <f'-\tweak extra-offset #'(0 . 7.3) -1 a'-\tweak extra-offset #'(0 . 1.0) -3>4 |
        <e'-\tweak extra-offset #'(0 . 7.2) -1 g'-\tweak extra-offset #'(0 . 0.9) -2>2.) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.70) (alignment-distances . (7.50))) \euterpes-bars "31.11 56.65 83.62 112.25" \euterpes-places "7.5 9.68 11.59 13.7 15.61 17.65 19.56 21.53 23.58 25.41 27.46 29.5 | 33.24 35.2 37.15 39.1 41.4 43.4 45.1 47.1 49.3 51.1 53.05 54.95 | 58.46 60.56 62.66 64.71 67.22 69.12 72.19 74.21 76.16 78.21 80.11 82.01 | 85.83 86.74 89.92 93.15 94.99 96.97 98.95 101.13 103.25 107.69" <d' g' b'-4>4-. <d' g' b'>-. <d' g' b'>-. |
        <e' g' c''>2. |
        <e'-\tweak extra-offset #'(0.5 . 8.2) -3 g'-\tweak extra-offset #'(0.4 . 2.0) -5>4-. <g c' e'^\tweak extra-offset #'(0.5 . 0.7) -4>-. <f! b d'-\tweak extra-offset #'(0.4 . 2.6) -5>-. |
        <e c'^\tweak extra-offset #'(0.5 . 2.3) -4>-. r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { c,16( d, e, f, g,^\tweak extra-offset #'(-0.4 . -1.7) -1 a,^\tweak extra-offset #'(0 . -1.5) -3 b,^\tweak extra-offset #'(0 . -1.3) -2 c^\tweak extra-offset #'(0 . -0.8) -1 b,^\tweak extra-offset #'(0 . -1.5) -2 c b, c) |
        c,^\tweak extra-offset #'(0.4 . -2.6) -5( d, e, f, g,^\tweak extra-offset #'(0 . -1.1) -1 a,^\tweak extra-offset #'(0 . -1.0) -3 b,^\tweak extra-offset #'(0 . -0.8) -2 c^\tweak extra-offset #'(0 . -0.4) -1 b,^\tweak extra-offset #'(0 . -1.3) -2 c b, c) |
        c,^\tweak extra-offset #'(0 . -2.2) -5( d, e, f, g, a,^\tweak extra-offset #'(0 . -0.7) -3 b, c b, c b, c) |
        g,^\tweak extra-offset #'(0 . -2.1) -5( a, b, c \clef treble d_\tweak extra-offset #'(0 . -0.9) -1 e_\tweak extra-offset #'(0 . -1.2) -3 fis_\tweak extra-offset #'(0 . -1.1) -2 g_\tweak extra-offset #'(0 . -0.7) -1 fis g fis g) |
        f!_\tweak extra-offset #'(0 . -0.7) -2( g_1 e_\tweak extra-offset #'(0 . -0.7) -3 f_\tweak extra-offset #'(0 . -0.4) -2 d_\tweak extra-offset #'(0 . -0.4) -4 e_\tweak extra-offset #'(0 . -0.5) -1 c_\tweak extra-offset #'(0 . -0.6) -3 d_2 \clef bass b,^\tweak extra-offset #'(0 . -1.1) -4 c^\tweak extra-offset #'(0 . -0.6) -1 a,^3 b,^\tweak extra-offset #'(0 . -1.2) -2 |
        g,^4 a,^1 f,^3 g,^2 e,^\tweak extra-offset #'(0 . -1.1) -4 f,^1 d, e, c,_\tweak extra-offset #'(0.3 . 1.0) -4 d,_\tweak extra-offset #'(0 . 1.2) -1 b,, c,) |
        a,,_\tweak extra-offset #'(0 . -1.5) -4^( b,,_\tweak extra-offset #'(-0.1 . -1.0) -1 g,, a,, f,,_\tweak extra-offset #'(0.1 . -1.1) -4 g,,_\tweak extra-offset #'(-0.3 . -1.2) -1 e,,_\tweak extra-offset #'(-0.1 . -1.3) -3 f,,_\tweak extra-offset #'(0 . -1.0) -2 d,,_\tweak extra-offset #'(0.4 . -0.9) -4 e,, f,, g,,_\tweak extra-offset #'(-0.1 . -0.8) -1) |
        c,,_\tweak extra-offset #'(0.4 . -0.7) -5^( d,, e,, f,, g,,_\tweak extra-offset #'(0 . -0.5) -1 a,,_\tweak extra-offset #'(0 . -0.2) -3 b,, c, c,,8) r |
        } \repeat volta 2 { c,16^\tweak extra-offset #'(0 . -2.3) -5( f,^\tweak extra-offset #'(0 . -1.1) -3 a,^\tweak extra-offset #'(0 . -1.0) -2 c^\tweak extra-offset #'(0 . -0.7) -1 \clef treble f_\tweak extra-offset #'(0 . 0.1) -3 a_\tweak extra-offset #'(0 . 1.1) -2 c'_\tweak extra-offset #'(0 . 2.3) -1 a_\tweak extra-offset #'(0.2 . 1.2) -2 \clef bass f^\tweak extra-offset #'(0.7 . 0.2) -3 c^\tweak extra-offset #'(0 . -0.6) -1 a,^\tweak extra-offset #'(-0.4 . 0.3) -2 f,^\tweak extra-offset #'(0 . -0.3) -3) |
        c,^\tweak extra-offset #'(-0.1 . -3.4) -5( e,^\tweak extra-offset #'(-0.1 . -3.0) -4 g,^\tweak extra-offset #'(-0.2 . -1.1) -2 c^\tweak extra-offset #'(-0.2 . -1.5) -1 \clef treble e_\tweak extra-offset #'(0 . 0.4) -4 g_\tweak extra-offset #'(0 . -0.9) -2 c'_\tweak extra-offset #'(0 . 0.4) -1 g_\tweak extra-offset #'(0 . -0.6) -2 \clef bass e^\tweak extra-offset #'(-0.1 . -0.7) -4 c^\tweak extra-offset #'(-0.3 . -1.3) -1 g,^\tweak extra-offset #'(0 . -2.2) -2 e,^\tweak extra-offset #'(-0.4 . -1.8) -4) |
        c,( f, a, c \clef treble f a c' a \clef bass f c a, f,) |
        c,( e, g, c \clef treble e g c' g \clef bass e c g, e,) |
        f,^\tweak extra-offset #'(0 . -0.6) -2( g, e,^\tweak extra-offset #'(0 . -1.9) -3 g, d,^\tweak extra-offset #'(0 . -2.4) -4 g, e, g, f, g, d, g, |
        e,^\tweak extra-offset #'(0 . -2.2) -2 g, d,^\tweak extra-offset #'(0 . -2.3) -3 g, c,^\tweak extra-offset #'(0 . -3.3) -4 g, d, g, e, g, c, g,) |
        g,,_\tweak extra-offset #'(0.7 . 0.8) -5( a,, b,, c, d,^\tweak extra-offset #'(0.4 . -0.4) -1 e,^\tweak extra-offset #'(0.5 . -0.2) -3 fis, g, fis, g, fis, g,) |
        c,^\tweak extra-offset #'(0.8 . -2.4) -5( d, e, f,! g,^\tweak extra-offset #'(0.7 . 0.9) -1 a,^\tweak extra-offset #'(0.7 . 1.0) -3 b, c c,8) r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
