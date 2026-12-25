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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 32, page 17 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.75)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 17
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.6\mm
  paper-height = 293.11\mm
  top-margin = 7\mm
  bottom-margin = 3\mm
  left-margin = 12.96\mm
  right-margin = 14.65\mm
  indent = 13.04\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #1.2
}

\header {
  title = \markup \normal-weight \fontsize #1.4 "Exercises"
  subtitle = \markup \normal-weight \fontsize #1.8 "for the Bass-Clef."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "32." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.45) (alignment-distances . (9.89))) \euterpes-bars "19.56 31.63 43.95 56.38 68.41 79.57 91.10 101.26" \euterpes-places "9.8 12.3 14.9 17.5 | 21.8 24.2 26.7 29.4 | 34 36.5 39.1 41.7 | 46.1 48.5 51.6 54.2 | 58.4 61.1 63.7 66.3 | 70.6 72.7 75.1 77.6 | 81.9 84.3 86.7 89.1 | 93 95.6 98.3" <g e c'^\tweak extra-offset #'(0 . 1.1) -4>4-._\tweak extra-offset #'(-0.8 . -0.9) \f <g e c'>-. <g e c'>-. <g e c'>-. |
          <g e c'>1 |
          <g d'-\tweak extra-offset #'(0 . 0) -5 b>4-. <g d' b>-. <g d' b>-. <g d' b>-. |
          <g d' b>1 |
          <g e'-\tweak extra-offset #'(0 . 0.1) -4 c'>4-. <g e' c'>-. <g e' c'>-. <g e' c'>-. |
          <g e' c'>1 |
          <g'^5 e'^3>4-. <f'^2 d'^4>-. <g e' c'>-. \stemDown <f d' b>-. \stemNeutral |
          <e c'>-. <e c'>-. <e c'>2 |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.56) (alignment-distances . (9.72))) \euterpes-bars "20.33 33.09 48.58 60.71 72.60 85.06 97.88 108.50" \euterpes-places "10.1 12.6 15.4 18.3 | 23 25.3 27.8 30.9 | 35.4 38.9 42.3 45.8 | 50.8 53.4 55.8 58.5 | 62.8 65.4 68 70.6 | 74.9 77.4 80 83 | 87.3 90.3 92.8 95.8 | 100.3 103 105.4" <g f'-\tweak extra-offset #'(0.4 . 0.1) -5 d'>4-\tweak extra-offset #'(0 . 0.5) \staccato <g f' d'>-\tweak extra-offset #'(0 . 0.5) \staccato <g f' d'>-\tweak extra-offset #'(0 . 0.5) \staccato <g f' d'>-. |
          <g e'^\tweak extra-offset #'(0 . 0.2) -4 c'>1 |
          <g f d'-\tweak extra-offset #'(0 . 1.1) -5>4-. <g f d'>-. <g f d'>-. <g f d'>-. |
          <g e c'-\tweak extra-offset #'(0 . -0.2) -4>1 |
          <f'-\tweak extra-offset #'(0.4 . 8.2) -2 a'-\tweak extra-offset #'(0.5 . 1.6) -4>4-. <f'-\tweak extra-offset #'(0 . 8.1) -1 a'-\tweak extra-offset #'(0 . 1.5) -3>-. <f'-\tweak extra-offset #'(0 . 8.2) -2 a'-\tweak extra-offset #'(0 . 1.7) -4>-. <f'-\tweak extra-offset #'(0 . 8.2) -1 a'-\tweak extra-offset #'(0 . 1.5) -3>-. |
          <g'-\tweak extra-offset #'(0.4 . 0.0) -5 e'>2( <f'-\tweak extra-offset #'(0.4 . -0.1) -4 d' a>4)-. <f'-\tweak extra-offset #'(0 . 0.2) -5 d' a>-\tweak extra-offset #'(0 . 0.5) \staccato |
          <g e'^\tweak extra-offset #'(0 . 0) -4 c'>-. <g e'^\tweak extra-offset #'(0 . 0) -5 c'>-. \stemDown <f d'^\tweak extra-offset #'(0 . -0.1) -4 b>-. <f d'^\tweak extra-offset #'(0 . -0.2) -5 b>-. \stemNeutral |
          <e c'-\tweak extra-offset #'(0 . -0.3) -4>1 |
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { c,4^\tweak extra-offset #'(0.4 . 0.0) -4-\tweak extra-offset #'(-0.5 . 0) _\markup { \fontsize #1.2 \italic "stacc.il basso." } e,-\tweak extra-offset #'(0.4 . -0.3) -2 g,-\tweak extra-offset #'(0 . 0.0) -1 e,^\tweak extra-offset #'(0 . -0.3) -2 |
        c,-\tweak extra-offset #'(0 . 0.1) -4 g,-\tweak extra-offset #'(0 . -0.1) -1 e,-\tweak extra-offset #'(0 . -0.4) -2 c,-\tweak extra-offset #'(0 . 0) -3 |
        g,,_5 b,,_3 \stemUp d,_\tweak extra-offset #'(0 . 1.1) -1 \stemNeutral b,,_3 |
        g,,_\tweak extra-offset #'(0 . 0.1) -5 b,,_\tweak extra-offset #'(0 . 0.2) -4 d,-\tweak extra-offset #'(0 . -1.2) -2 g,-\tweak extra-offset #'(0 . 0.0) -1 |
        c,^\tweak extra-offset #'(0 . 0.1) -4 e,-\tweak extra-offset #'(0 . -0.5) -2 g,-\tweak extra-offset #'(0 . 0.0) -1 e,-\tweak extra-offset #'(0 . -0.5) -3 |
        c,-\tweak extra-offset #'(0 . 0.0) -5 e,^\tweak extra-offset #'(0 . -0.5) -4 g,-\tweak extra-offset #'(0 . -0.1) -2 c-\tweak extra-offset #'(0 . 0.1) -1 |
        g,-\tweak extra-offset #'(0 . 0) -3 g,-\tweak extra-offset #'(0 . -0.1) -2 g,-\tweak extra-offset #'(0 . -0.1) -1 g,-\tweak extra-offset #'(0 . -0.2) -2 |
        c-\tweak extra-offset #'(0 . -0.3) -1 g,-\tweak extra-offset #'(0 . -0.2) -2 c,2-\tweak extra-offset #'(0 . -0.2) -5 |
        } \repeat volta 2 { g,,4_\tweak extra-offset #'(0 . -0.4) -5 a,,_\tweak extra-offset #'(0 . -0.1) -4 b,,_\tweak extra-offset #'(0 . 0) -3 g,,_\tweak extra-offset #'(0 . -0.4) -5 |
        c,_\tweak extra-offset #'(-0.1 . 0.8) -2 g,,_\tweak extra-offset #'(0 . -0.1) -5 c,_\tweak extra-offset #'(0 . 0.2) -3 e,-\tweak extra-offset #'(0 . -0.5) -2 |
        g,-\tweak extra-offset #'(0 . -0.1) -1 d,^\tweak extra-offset #'(0 . -1.4) -2 b,,_\tweak extra-offset #'(0 . 0.1) -4 g,,_\tweak extra-offset #'(0 . -0.2) -5 |
        c,-\tweak extra-offset #'(0 . 0) -3 g,-\tweak extra-offset #'(0 . -0.1) -1 e,-\tweak extra-offset #'(0 . -0.5) -2 c,-\tweak extra-offset #'(0 . -0.1) -3 |
        f,,_\tweak extra-offset #'(0 . 1.3) -5 g,,_\tweak extra-offset #'(0 . -0.2) -4 a,,_\tweak extra-offset #'(0 . -0.2) -3 b,,_\tweak extra-offset #'(0 . 0.0) -2 |
        c,_\tweak extra-offset #'(0 . 0.2) -1 c,_\tweak extra-offset #'(0 . 0.3) -2 f,, f, |
        g,, g, g,, g, |
        c,_\tweak extra-offset #'(0 . -0.2) -5 c c,2 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
