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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 26, page 14 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.69)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 14
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.68\mm
  paper-height = 293.22\mm
  top-margin = 6.58\mm
  bottom-margin = 3\mm
  left-margin = 11.26\mm
  right-margin = 15.68\mm
  indent = 12.37\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "26." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/8 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.15) (alignment-distances . (8.83))) \euterpes-bars "19.94 33.36 43.48 53.27 65.37 78.90 92.19 102.59" \euterpes-places "9.5 11.6 13.6 15.7 17.5 | 21.9 23.8 26 27.8 29.8 31.8 | 35.3 38.2 41 | 45.3 48.1 51 | 55.1 57 59.2 61 63.1 | 67.2 69.2 71.3 73.3 75.5 77.2 | 80.7 82.6 84.8 86.7 88.8 90.5 | 94 97.4 100.2" c'16-\tweak extra-offset #'(0 . -1.0) -1([ d'-\tweak extra-offset #'(0 . -1.1) -2 e'-\tweak extra-offset #'(0 . -1.2) -3 f'-\tweak extra-offset #'(0 . -0.9) -4] g'8-\tweak extra-offset #'(0 . -0.3) -5) |
        e'16-\tweak extra-offset #'(0 . -0.7) -2( f'-\tweak extra-offset #'(0 . -0.6) -1 g'-\tweak extra-offset #'(0 . -1.0) -2 a'-\tweak extra-offset #'(0 . -0.7) -3 b'^\tweak extra-offset #'(0 . -0.4) -4 c''-\tweak extra-offset #'(0 . -0.1) -5 |
        <f'-\tweak extra-offset #'(0 . 8.2) -2 a'-\tweak extra-offset #'(0 . 1.3) -4>8)-. <f'^\tweak extra-offset #'(0 . 0.1) -1 a'^\tweak extra-offset #'(0 . 0.1) -3>-. <f'-\tweak extra-offset #'(0 . 8.1) -2 a'-\tweak extra-offset #'(0 . 1.5) -4>-. |
        <g'-\tweak extra-offset #'(0 . 1.4) -3 e'-\tweak extra-offset #'(0 . 7.1) -1>4. |
        c'16([ d' e' f'] g'8) |
        e'16^\tweak extra-offset #'(0 . -0.7) -2( f'^\tweak extra-offset #'(0 . -1.1) -1 g' a' b' c'') |
        g'^\tweak extra-offset #'(0 . -0.4) -2( a'^\tweak extra-offset #'(0 . -0.2) -3 g'^\tweak extra-offset #'(0 . -0.8) -2 f'^\tweak extra-offset #'(0 . -1.0) -1 e'^\tweak extra-offset #'(0 . -1.3) -3 d'^\tweak extra-offset #'(0 . -1.3) -2 |
        c'4.) |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.36) (alignment-distances . (9.24))) \euterpes-bars "21.30 34.43 45.28 56.09 69.22 83.17 98.32 109.71" \euterpes-places "9.8 11.9 14 16.2 18.3 | 23.4 25.6 27.7 29.6 31.9 | 36.5 39.5 42.6 | 47.2 50.4 53.4 | 58 60.5 62.5 64.4 66.6 | 71.3 73.6 75.9 78.3 80.5 | 85.1 87.5 89.7 91.9 94.2 96.6 | 100.6 103.9 107.2" d'16^\tweak extra-offset #'(0 . -0.4) -1([ g'^3 b'^5 g'^2] b'8^4) |
        e'16-\tweak extra-offset #'(0 . -0.5) -1([ g'-\tweak extra-offset #'(0 . -1.2) -2 c''-5 g'-2] c''8-5) |
        <g'-\tweak extra-offset #'(0 . 2.1) -2 d'-\tweak extra-offset #'(0 . 9.1) -1 b'-\tweak extra-offset #'(0 . 2) -4> <g' d' b'>-\tweak extra-offset #'(0 . 0.5) \staccato <g' d' b'>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <g'-\tweak extra-offset #'(0 . 1.6) -2 e'-\tweak extra-offset #'(0 . 9) -1 c''-\tweak extra-offset #'(0 . 1.5) -5>4. |
        d'16([ g'-\tweak extra-offset #'(0 . -0.5) -3 b'-5 g'-2] b'8-4) |
        e'16([ g'-\tweak extra-offset #'(0 . -0.9) -2 c''-5 g'] c''8) |
        b'16^4( a' g' f'-1 e'-3 d'-\tweak extra-offset #'(0 . -1.6) -2 |
        c'4.) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c8_\tweak extra-offset #'(0 . -0.3) -5-. <g_\tweak extra-offset #'(0 . -0.1) -1 e_\tweak extra-offset #'(0 . 0) -3>-. <g e>-. |
        c-. <g e>-. <g e>-. |
        c-. <f a>-. <f a>-. |
        c-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. <g e>-. |
        c-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato |
        c-. <g e>-. <g e>-. |
        g,_\tweak extra-offset #'(0 . -0.7) -5-. <f_\tweak extra-offset #'(0 . -0.4) -1 b,_3>-. <f b,>-. |
        c_\tweak extra-offset #'(0 . -0.6) -4-. <g e>-. <g e>-. |
        } \repeat volta 2 { g,_\tweak extra-offset #'(0 . -0.6) -5-\tweak extra-offset #'(0 . -0.7) \staccato <f_1 d_\tweak extra-offset #'(0 . -0.4) -2>-. <f d>-\tweak extra-offset #'(0 . -0.4) \staccato |
        g,-\tweak extra-offset #'(0 . -0.5) \staccato <e c>-. <e c>-\tweak extra-offset #'(0 . -0.4) \staccato |
        g,-\tweak extra-offset #'(0 . -0.6) \staccato <f d>-. <f d>-. |
        g, <e c>-. <e c>-. |
        g, <f d>-. <f d>-. |
        g,-\tweak extra-offset #'(0 . -0.5) \staccato <e c>-. <e c>-. |
        g,-\tweak extra-offset #'(0 . -0.7) \staccato <f b,>-. <f b,>-\tweak extra-offset #'(0 . -0.6) \staccato |
        c_\tweak extra-offset #'(0 . -0.6) -4-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. <g e>-. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
