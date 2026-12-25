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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 12, page 6 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.29)

\paper {
  oddFooterMarkup = \markup \raise #8.57 \with-dimensions #'(0 . 0) #'(-8.57 . 0) \fill-line { \line { \hspace #0.2 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 6
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.64\mm
  paper-height = 293.16\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 18.89\mm
  right-margin = 9.66\mm
  indent = 12.03\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "12." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.27) (alignment-distances . (9.37))) \euterpes-bars "27.03 45.76 65.47 83.15 105.39" \euterpes-places "10.3 12.6 14.9 17.3 19.8 23.6 | 29.2 31.3 33.7 36.1 38.4 42.3 | 48.2 50.4 52.9 55.4 58 61.8 | 67.8 70 72.5 75 77.6 | 85.5 87.8 90.2 92.6 95.1 97.7 100.1 102.6" c'8^\tweak extra-offset #'(-0.4 . 0.0) -1( d' e' f' g'4^5)-. g'^4-. |
        g'8^\tweak extra-offset #'(-0.4 . 0.0) -5( f' e' d' c'4^1)-. e'^3-. |
        d'8-2( e' f' d' g'4) f'-. |
        e'8^\tweak extra-offset #'(-0.4 . -0.3) -3( f' g' e' c'2) |
        c'8( d' e' d' c' d' e' f' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.90) (alignment-distances . (9.41))) \euterpes-bars "25.46 48.10 65.68 91.23 112.59" \euterpes-places "7.9 10.2 12.6 15.2 17.5 21.4 | 28 30.3 32.7 35.1 37.7 40.3 42.7 45.1 | 50.4 52.7 55.2 57.8 60.6 | 70.8 73 75.5 78.1 80.8 83.2 85.7 88.3 | 93.7 96.1 98.6 101 103.7 108" g' f' e' d' c'4)-. e'-. |
        d'8( e' f' e' g' f' e' d' |
        c' e' g' e' c'2) |
        } \repeat volta 2 { d'8-\tweak extra-offset #'(0 . -0.8) -2( e' f' e' g' f' e' d' |
        e'^\tweak extra-offset #'(0 . -0.4) -3 f' g' e' c'4^\tweak extra-offset #'(0 . -1.0) -1)-. c'-\tweak extra-offset #'(0 . -0.5) -2-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.72) (alignment-distances . (9.28))) \euterpes-bars "23.75 40.46 58.41 76.87 95.60 111.02" \euterpes-places "7.9 9.7 11.7 13.7 15.7 17.7 19.8 21.7 | 25.9 27.6 29.7 31.6 33.6 37.1 | 42.5 44.3 46.2 48.3 50.4 52.5 54.4 56.4 | 60.5 62.4 64.3 66.4 68.4 70.5 72.5 74.5 | 79.2 81 83.1 85 87.2 89.1 91 93.2 | 97.9 99.6 101.7 103.8 106.8" d'8-\tweak extra-offset #'(-0.5 . -0.5) -1( e' f' e'-\tweak extra-offset #'(0 . -1.6) -2 g'-\tweak extra-offset #'(0 . -0.6) -4 f' e' d' |
        e'-\tweak extra-offset #'(-0.2 . 0.0) -2 f' g' e' c'4-\tweak extra-offset #'(0 . -1) -1)-. c'-\tweak extra-offset #'(0 . -0.4) -2-. |
        c'8-\tweak extra-offset #'(-0.6 . -0.3) -1( d' e' f' g'-5) g'^4 g'^3 g'-2 |
        g'-\tweak extra-offset #'(-0.5 . -0.3) -5( f' e' d' c' d' e' c') |
        d'( e' f' e' g' f' e' d' |
        c' e' g' e' c'2) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \clef treble \repeat volta 2 { <g^\tweak extra-offset #'(-0.2 . -1.9) -1 e^\tweak extra-offset #'(0 . -1.9) -2 c^\tweak extra-offset #'(0 . -1.8) -4>1 |
          <g e c> |
          <g^\tweak extra-offset #'(-0.5 . -2.1) -1 d^\tweak extra-offset #'(0 . -1.7) -3 b,^\tweak extra-offset #'(0 . -1.8) -5> |
          <g e c> |
          <g e c> |
          <g e c> |
          <g^\tweak extra-offset #'(-0.5 . -1.9) -1 f^\tweak extra-offset #'(0 . -1.9) -2 b,^\tweak extra-offset #'(0 . -2.1) -5> |
          <g e c> |
          } \repeat volta 2 { <g d b,> |
          <g e c> |
          <g d b,> |
          <g e c> |
          <g e c> |
          <g e c> |
          <g f b,>2 <g f b,> |
          <g e c>1 |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
