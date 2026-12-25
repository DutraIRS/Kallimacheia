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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 21, page 12 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.4)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 12
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.63\mm
  paper-height = 293.15\mm
  top-margin = 6.45\mm
  bottom-margin = 3\mm
  left-margin = 14.65\mm
  right-margin = 12.45\mm
  indent = 13.72\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "21." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.24) (alignment-distances . (8.49))) \euterpes-bars "16.55 26.21 36.01 45.70 55.40 65.23 75.02 84.82 94.58 104.71" \euterpes-places "8.2 10.8 13.4 | 18.4 20.8 23.3 | 28 30.4 32.9 | 38 40.3 42.7 | 47.7 49.9 52.4 | 57.3 59.8 62.3 | 66.8 69.4 71.9 | 76.9 79.3 81.9 | 86.7 89 91.4 | 96.7 98.9 101.4" <g'-\tweak extra-offset #'(0 . 1.1) -5 e'-\tweak extra-offset #'(0 . 7.2) -3>2( <f'-4 d'-\tweak extra-offset #'(0 . 6.6) -2>4 |
        <e'-\tweak extra-offset #'(0 . 0.9) -3 c'-\tweak extra-offset #'(-0.4 . 6.1) -1>2.) |
        <c''-\tweak extra-offset #'(0 . 1.3) -5 a'-\tweak extra-offset #'(0 . 8.9) -3>2( <g' b'>4 |
        <f'-\tweak extra-offset #'(-0.4 . 7.6) -1 a'-\tweak extra-offset #'(-0.4 . 1.1) -3>2.) |
        <g'-\tweak extra-offset #'(0 . 1.4) -4 e'-\tweak extra-offset #'(0 . 7) -2>2 <g'-\tweak extra-offset #'(0 . 1.5) -3 e'-\tweak extra-offset #'(0 . 7.1) -1>4 |
        <g'-\tweak extra-offset #'(0 . 0.9) -5 e'-\tweak extra-offset #'(0 . 7) -3>( <f' d'> <e'-\tweak extra-offset #'(0 . 0.9) -3 c'-\tweak extra-offset #'(0 . 5.6) -1> |
        d'-\tweak extra-offset #'(0 . -0.9) -2)-. d'-\tweak extra-offset #'(0 . -0.5) -1-. d'-\tweak extra-offset #'(0 . -0.5) -3-. |
        d'2.-\tweak extra-offset #'(0 . -0.7) -2 |
        <g' e'>2( <f' d'>4 |
        <e' c'>2.) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.88) (alignment-distances . (8.42))) \euterpes-bars "14.12 23.51 33.04 42.80 52.23 61.58 73.60 83.23 92.79 102.51 112.38" \euterpes-places "6.1 8.6 11 | 16.1 18.4 20.8 | 25.8 27.9 30.3 | 35.1 37.5 40 | 45 47.3 49.7 | 54.3 56.6 59 | 66.2 68.4 70.9 | 75.6 78 80.4 | 85.5 87.7 90.1 | 94.7 97.2 99.6 | 104.6 106.9 109.5" <c'' a'>2( <g' b'>4 |
        <f' a'>2.) |
        <g'^4 e'^2>2 e'4-\tweak extra-offset #'(0 . -0.4) -3( |
        g'-5 f'^\tweak extra-offset #'(0 . -0.8) -4 d'-\tweak extra-offset #'(0 . -1.2) -2 |
        c'^\tweak extra-offset #'(0 . -0.4) -1)-. c'^\tweak extra-offset #'(0 . -0.5) -3-. c'-\tweak extra-offset #'(0 . -0.5) -2-. |
        c'2.^\tweak extra-offset #'(0 . -0.6) -1 |
        } \repeat volta 2 { <f'-\tweak extra-offset #'(0 . 1.5) -4 d'-\tweak extra-offset #'(0 . 6.3) -2>2 <f'-\tweak extra-offset #'(0 . 0.9) -3 d'-\tweak extra-offset #'(0 . 6.6) -1>4-. |
        <f'-\tweak extra-offset #'(-0.9 . 2.9) -5 d'-\tweak extra-offset #'(0 . 6.3) -2>( <g' e'> <f' d'> |
        <e'-\tweak extra-offset #'(0 . 0.6) -3 c'-\tweak extra-offset #'(0 . 5.7) -1>2) g'4-\tweak extra-offset #'(0 . -0.6) -5( |
        e'-\tweak extra-offset #'(0 . -0.5) -1 c''-\tweak extra-offset #'(0 . -1.2) -5 g'-\tweak extra-offset #'(0 . -0.5) -2) |
        <g'-\tweak extra-offset #'(0 . 0.7) -5 e'-\tweak extra-offset #'(0 . 6.6) -3>( <f'^\tweak extra-offset #'(0 . -0.6) -4 d'^\tweak extra-offset #'(0 . -0.4) -2>) <f'-\tweak extra-offset #'(0 . 0.8) -3 d'-\tweak extra-offset #'(0 . 6.5) -1>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.81) (alignment-distances . (8.40))) \euterpes-bars "14.47 24.50 34.40 44.23 54.36 64.19 74.18 84.21 94.11 104.21 111.01" \euterpes-places "6 8.6 11.1 | 16.4 18.7 21.2 | 26.3 28.9 31.3 | 36.2 38.6 41.1 | 46.2 48.6 51.1 | 56.4 58.8 61.2 | 66 68.6 71 | 76 78.4 81 | 86.1 88.5 91.2 | 96.1 98.6 101.1 | 107" <f'^4 d'^2>( <g' e'> <f' d'> |
        <e'-\tweak extra-offset #'(0 . 1.5) -3 c'-\tweak extra-offset #'(0 . 6.6) -1>2) g'4-\tweak extra-offset #'(0 . -0.4) -4( |
        e'^\tweak extra-offset #'(0 . -0.5) -1) c''^5-. c''^4-. |
        <c''-\tweak extra-offset #'(0 . 1.5) -5 a'-\tweak extra-offset #'(0 . 8.8) -3>2 <c''-\tweak extra-offset #'(0 . 1.6) -4 a'-\tweak extra-offset #'(0 . 9.3) -2>4-\tweak extra-offset #'(0 . 0.5) \staccato |
        <c''-\tweak extra-offset #'(0 . 1.2) -5 a'-\tweak extra-offset #'(0 . 8.7) -3>( <g' b'> <f'-\tweak extra-offset #'(0 . 7.7) -1 a'-\tweak extra-offset #'(0 . 1.6) -3> |
        <g'-\tweak extra-offset #'(0 . 0.9) -2 e'-\tweak extra-offset #'(-0.4 . 6.9) -1>2) <g'-\tweak extra-offset #'(0 . 1.5) -4 e'-\tweak extra-offset #'(0 . 7.4) -2>4-. |
        <g'-\tweak extra-offset #'(0 . 1.1) -5 e'-\tweak extra-offset #'(0 . 6.8) -3>( <f' d'> <e' c'> |
        d'^\tweak extra-offset #'(0 . -0.4) -2) d'-\tweak extra-offset #'(0 . -0.7) -1-. d'-\tweak extra-offset #'(0 . -0.6) -2-. |
        g'-\tweak extra-offset #'(0 . -0.7) -5( f' d' |
        c'^\tweak extra-offset #'(0 . -0.9) -1) c'-\tweak extra-offset #'(0 . -0.8) -2-. e'^\tweak extra-offset #'(0 . -0.6) -4-. |
        c'2.-\tweak extra-offset #'(-0.4 . -0.9) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c4_\tweak extra-offset #'(0 . -0.4) -5-\tweak extra-offset #'(0 . -0.4) \staccato <g_1 e_3>-. <g e>-. |
        c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. <g e>-. |
        c-\tweak extra-offset #'(0 . -0.5) \staccato <f a>-. <f a>-. |
        c-. <f_\tweak extra-offset #'(0 . -0.4) -2 a_\tweak extra-offset #'(0 . -0.4) -1>-. <f a>-. |
        c-. <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato |
        c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato |
        g,_\tweak extra-offset #'(0.5 . -3.2) -4-\tweak extra-offset #'(0 . -0.6) \staccato <d b,>-\tweak extra-offset #'(0 . -0.5) \staccato <d b,>-\tweak extra-offset #'(0 . -0.6) \staccato |
        g,-\tweak extra-offset #'(0 . -0.5) \staccato <d b,>-\tweak extra-offset #'(0 . -0.6) \staccato <d b,>-\tweak extra-offset #'(0 . -0.6) \staccato |
        c_\tweak extra-offset #'(0 . -1.0) -4-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-. <g e>-. |
        c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato |
        c_5-\tweak extra-offset #'(0 . -0.5) \staccato <f a>-. <f a>-. |
        c-\tweak extra-offset #'(0 . -0.6) \staccato <f a>-. <f a>-. |
        c_\tweak extra-offset #'(-0.4 . -0.4) -4-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. <g e>-. |
        g,-\tweak extra-offset #'(0 . -0.5) \staccato <f b,>-. <f b,>-. |
        c_\tweak extra-offset #'(0 . -0.5) -4-. <g e>-. <g e>-. |
        c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. |
        } \repeat volta 2 { b,_\tweak extra-offset #'(-0.4 . -0.7) -5-\tweak extra-offset #'(0 . -0.4) \staccato <g d>-. <g d>-. |
        b,-\tweak extra-offset #'(0 . -0.6) \staccato <g d>-. <g d>-. |
        c_\tweak extra-offset #'(0 . -1.0) -4-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. <g e>-. |
        c-. <g e>-. <g e>-. |
        b,-\tweak extra-offset #'(0 . -0.5) \staccato <g d>-. <g d>-. |
        b,-\tweak extra-offset #'(0 . -0.5) \staccato <g d>-\tweak extra-offset #'(0 . -0.4) \staccato <g d>-\tweak extra-offset #'(0 . -0.4) \staccato |
        c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato |
        c-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. |
        c_5-. <f a>-. <f a>-. |
        c-\tweak extra-offset #'(0 . -0.5) \staccato <f a>-. <f a>-. |
        c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. <g e>-. |
        c-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. |
        g, <f b,>-. <f b,>-. |
        g,-\tweak extra-offset #'(0 . -0.6) \staccato <f b,>-\tweak extra-offset #'(0 . -0.6) \staccato <f b,>-\tweak extra-offset #'(0 . -0.6) \staccato |
        c_\tweak extra-offset #'(0 . -0.8) -4-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. <g e>-. |
        <g e c>2. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
