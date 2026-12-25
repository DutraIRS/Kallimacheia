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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 31, page 16 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.66)

\paper {
  oddFooterMarkup = \markup \raise #8.47 \with-dimensions #'(0 . 0) #'(-8.47 . 0) \fill-line { \line { \hspace #0.1 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 16
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.7\mm
  paper-height = 293.24\mm
  top-margin = 10.01\mm
  bottom-margin = 3\mm
  left-margin = 16.09\mm
  right-margin = 11.19\mm
  indent = 12.37\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "31." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.89) (alignment-distances . (7.95))) \euterpes-bars "27.57 46.61 65.56 84.53 103.91" \euterpes-places "10.4 12.4 14.2 16.2 18 20 22.1 23.9 25.8 | 29.4 31.4 33.4 35.2 37.2 39.1 41.2 43.1 45 | 48.6 50.3 52.4 54.4 56.2 58.2 60.2 62 63.9 | 67.3 69.2 71.4 73.2 75.4 77.1 79.2 80.9 82.7 | 86.3 88.3 90.3 92.2 94.1 96.2 98.1 99.9 102" <e'^\tweak extra-offset #'(0 . 0.2) -1 c''^\tweak extra-offset #'(0 . 0.2) -4>4-. <e' c''>-. <e' c''>-. |
        <g'-\tweak extra-offset #'(0 . 9.7) -1 e''-\tweak extra-offset #'(0 . 1.2) -5>2( <e' c''>4) |
        <g'-\tweak extra-offset #'(-0.5 . 1.5) -2 e'-\tweak extra-offset #'(-0.8 . 7.7) -1>-. <e' c''>-\tweak extra-offset #'(0 . 0.4) \staccato <e'-\tweak extra-offset #'(-0.4 . 1.6) -2 c'-\tweak extra-offset #'(-0.5 . 6.8) -1>-. |
        <g'-\tweak extra-offset #'(0 . 1.2) -4 d'-\tweak extra-offset #'(0 . 7.2) -1>2( <f'-\tweak extra-offset #'(0 . 1.0) -3 d'-\tweak extra-offset #'(-0.4 . 6.5) -1>4) |
        <f'-\tweak extra-offset #'(0 . 9.5) -1 d''-\tweak extra-offset #'(0 . 1.4) -4>-. <f' d''>-. <f' d''>-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.00) (alignment-distances . (7.98))) \euterpes-bars "26.05 47.18 64.91 89.54 111.14" \euterpes-places "6.8 9.2 11.1 13.5 15.5 17.6 19.7 22.1 24.1 | 27.9 30.2 32.3 34.4 36.4 38.8 40.9 43.2 45.3 | 48.9 51.3 53.3 55.6 57.7 59.9 62.1 | 69.3 71.7 73.9 76.1 78.4 80.6 82.8 85.2 87.6 | 91.7 93.7 96.2 98.4 100.6 102.8 104.7 106.8 109" <f''^\tweak extra-offset #'(0 . -0.3) -5 d''^\tweak extra-offset #'(0.1 . -0.3) -3>2( <f'-\tweak extra-offset #'(0 . 8.9) -1 d''-\tweak extra-offset #'(0 . 0.8) -4>4) |
        <g'-\tweak extra-offset #'(0 . 8.7) -1 b'-\tweak extra-offset #'(0 . 1.6) -2>-. <g''-\tweak extra-offset #'(-1.6 . -3.2) -5 d''-\tweak extra-offset #'(-1.6 . -3.1) -2 b'-\tweak extra-offset #'(-1.5 . 6.5) -1>-. <g'' d'' b'>-. |
        c''2. |
        } \repeat volta 2 { <f'^\tweak extra-offset #'(0 . 0.7) -1 a'^\tweak extra-offset #'(0 . 0.6) -3>4 <c''-\tweak extra-offset #'(0 . 1.4) -4 a'-\tweak extra-offset #'(0 . 9.1) -2>-. <f'-\tweak extra-offset #'(0 . 8.2) -1 a'-\tweak extra-offset #'(0 . 1.5) -3>-. |
        <g'^\tweak extra-offset #'(0 . -0.5) -4 e'^\tweak extra-offset #'(0 . -0.5) -2>2( <e'^\tweak extra-offset #'(0 . -0.4) -1 c'>4) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.91) (alignment-distances . (7.81))) \euterpes-bars "23.70 40.79 58.01 75.77 94.08 109.80" \euterpes-places "6.8 8.8 10.6 12.6 14.5 16.3 18.3 20.2 22 | 25.4 27.2 29 30.6 32.6 34.3 35.9 37.6 39.3 | 42.9 44.5 46.1 47.8 49.6 51.4 52.9 54.7 56.4 | 59.8 61.6 63.4 65.1 67.1 69 70.6 72.4 74.3 | 77.5 79.4 81.4 83.3 85.2 87.2 89 90.6 92.4 | 96 97.7 99.6 101.3 103.4 105.5 107.6" <f'^2 a'^4>-. <c''-\tweak extra-offset #'(0 . 1.7) -5 a'-\tweak extra-offset #'(0 . 9.0) -3>-. <f'-\tweak extra-offset #'(0 . 8.5) -2 a'-\tweak extra-offset #'(0 . 1.8) -4>-. |
        <g'-\tweak extra-offset #'(0 . 1.4) -3 e'-\tweak extra-offset #'(0 . 7.1) -1>2. |
        <g' f' d''>4-.\f <g' f' d''>-. <g' f' d''>-. |
        <g' e''^4>2( <g''-\tweak extra-offset #'(0 . 1.1) -5 e''-\tweak extra-offset #'(0 . 10.7) -3>4) |
        <f''-\tweak extra-offset #'(0 . 1.8) -4 d''-\tweak extra-offset #'(0 . 10.8) -2>-. <d''^3 b'^1>-. <g'^2 b'^4>-. |
        <g' e' c''>2. |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { \tuplet 3/2 { c8_4 e g } \tuplet 3/2 { c e g } \tuplet 3/2 { c e g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b,_5 d g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,_\tweak extra-offset #'(0 . -0.4) -5 d f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g, d f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g, d f } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c_4 e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } c4 |
        } \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c8_5 f a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c f a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c f a } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c f a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c f a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c f a } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b,_\tweak extra-offset #'(0.1 . 0.0) -5 d g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b, d g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c_4 e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g,_5 d f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g, d f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g, d f } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c_4 e g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c e g } c4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
