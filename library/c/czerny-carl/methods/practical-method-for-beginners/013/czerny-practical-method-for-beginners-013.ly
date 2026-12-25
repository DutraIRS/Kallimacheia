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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 13, page 7 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.21)

\paper {
  oddFooterMarkup = \markup \raise #13.07 \with-dimensions #'(0 . 0) #'(-13.07 . 0) \fill-line { \line { \hspace #1.1 \fontsize #0.1 \line { "+) Be careful to" \underline "hold" "the first note of the measure, in the left hand, and to play the last" \concat { \italic "staccato" "." } } } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 7
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.65\mm
  paper-height = 293.17\mm
  top-margin = 5.38\mm
  bottom-margin = 3\mm
  left-margin = 14.91\mm
  right-margin = 13.89\mm
  indent = 13.13\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "13." \raise #1.4 \fontsize #-2.6 "+)" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.86) (alignment-distances . (10.37))) \euterpes-bars "25.74 44.28 64.65 85.16 104.79" \euterpes-places "9.3 11.6 13.9 16.1 18.5 22.1 | 27.7 29.8 32.1 34.3 36.7 40.4 | 46.2 48.3 50.8 52.9 55.4 57.6 60 62.2 | 66.9 69.1 71.4 73.6 76.1 78.3 80.7 83 | 87.4 89.5 92 94.1 96.5 100.1" c'8( e' c' e' g'2) |
        g'8( e' g' e' c'2) |
        d'8-\tweak extra-offset #'(0 . -1.4) -2( g' f' g' e' g' d' g' |
        e' f' g' e' c' d' c' d') |
        e'( c' e' c' g'4^\tweak extra-offset #'(-0.2 . 0.0) -5)-. g'^\tweak extra-offset #'(-0.2 . 0.3) -4-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.51) (alignment-distances . (10.34))) \euterpes-bars "24.40 46.14 66.34 90.95 112.86" \euterpes-places "6.7 9.2 11.7 14.2 16.8 20.2 | 26.7 29.1 31.5 33.9 36.5 38.9 41.5 43.7 | 48.3 50.7 53.3 55.6 58.1 62.1 | 71.4 73.6 76.2 78.7 81.3 83.6 86.2 88.5 | 93.1 95.3 98 100.3 102.9 105.3 107.9 110.2" e'8^\tweak extra-offset #'(0 . -1.3) -2( g'^\tweak extra-offset #'(0 . -0.9) -4 e' g' c'4^\tweak extra-offset #'(-0.6 . -0.8) -1)-. c'^\tweak extra-offset #'(-0.1 . -0.8) -2-. |
        d'8^\tweak extra-offset #'(-0.4 . -0.3) -1( g'-\tweak extra-offset #'(-0.1 . -0.4) -4) g'-\tweak extra-offset #'(0 . -0.5) -3( f'-\tweak extra-offset #'(0 . -0.2) -2) f'-\tweak extra-offset #'(0 . -0.4) -3( e'-\tweak extra-offset #'(0 . -0.3) -2) e'-\tweak extra-offset #'(-0.4 . -0.2) -3( d'-\tweak extra-offset #'(0.1 . -0.2) -2) |
        c'-\tweak extra-offset #'(-0.4 . -0.5) -1( e' c' e' c'2) |
        } \repeat volta 2 { d'8^\tweak extra-offset #'(-0.4 . -0.2) -2( g'^\tweak extra-offset #'(-0.2 . 0.0) -5) g'^\tweak extra-offset #'(-0.2 . -0.1) -4 g'^\tweak extra-offset #'(-0.3 . 0.0) -3 g'^\tweak extra-offset #'(-0.4 . -0.2) -5( f' e' d') |
        e'-\tweak extra-offset #'(-0.5 . 0.1) -3( g'-\tweak extra-offset #'(-0.2 . 0.2) -5) c'-\tweak extra-offset #'(-0.6 . -0.1) -1 c'-\tweak extra-offset #'(0 . 0.0) -2 c'-\tweak extra-offset #'(-0.5 . 0.0) -1( d' e' c') |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.16) (alignment-distances . (9.28))) \euterpes-bars "23.49 40.61 58.98 76.81 94.50 111.39" \euterpes-places "7.1 8.9 11.1 13.2 15.3 17.4 19.5 21.4 | 25.5 27.5 29.7 31.5 33.8 37.3 | 42.5 44.3 46.5 48.5 50.8 52.7 55 56.8 | 61.2 62.9 65.1 66.9 69 70.8 72.9 74.6 | 78.9 80.6 82.7 84.6 86.6 88.4 90.6 92.3 | 96.8 98.4 100.5 102.2 104.4 108" d'-\tweak extra-offset #'(-0.4 . -0.6) -2( g'-\tweak extra-offset #'(0 . -0.6) -5) g'-\tweak extra-offset #'(-0.2 . -0.7) -4 g'-\tweak extra-offset #'(-0.1 . -0.6) -3 g'-\tweak extra-offset #'(-0.4 . -0.7) -5( f' e' d') |
        e'( g' e' g' c'2) |
        c'8^\tweak extra-offset #'(-0.8 . -0.6) -1( d' c' d' e'-\tweak extra-offset #'(0 . -1.5) -3 f' e' f') |
        g'^5 g'^\tweak extra-offset #'(-5.6 . 0.0) -4 g'^\tweak extra-offset #'(-5.7 . 0.0) -3 g'^\tweak extra-offset #'(-4.8 . -0.2) -2 e'^\tweak extra-offset #'(-3.9 . -0.9) -1( g'^\tweak extra-offset #'(-2.9 . -0.2) -4 e' c') |
        g'-\tweak extra-offset #'(-0.3 . 0.0) -5 g'-4 g'-3 g'-\tweak extra-offset #'(-0.1 . 0.0) -2 f'-\tweak extra-offset #'(-0.5 . -0.4) -1( g'^\tweak extra-offset #'(-0.1 . -0.2) -4 f'-\tweak extra-offset #'(-0.3 . -0.5) -3 d'-\tweak extra-offset #'(-0.3 . -0.2) -1) |
        c'-\tweak extra-offset #'(-0.4 . -0.3) -2( e'-4 c' e' c'2-\tweak extra-offset #'(-0.3 . -0.2) -1) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef treble \repeat volta 2 { c'4\rest <g^\tweak extra-offset #'(-0.6 . -0.8) -1 e^\tweak extra-offset #'(0 . -0.7) -2> <g e> <g e>_. |
          c'\rest <g e> <g e> <g e>_. |
          c'\rest <g-\tweak extra-offset #'(-0.7 . -0.7) -1 d-\tweak extra-offset #'(-0.5 . -0.5) -3> <g d> <g d>_. |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.5) \staccato |
          c'\rest <g e> <g e> <g e>_. |
          c'\rest <g e> <g e> <g e>_. |
          c'\rest <g f> <g f> <g f>_. |
          c'\rest <g e> <g e> <g e>_. |
          } \repeat volta 2 { c'\rest <g^\tweak extra-offset #'(-0.2 . -0.6) -1 d^\tweak extra-offset #'(0 . -0.4) -3> <g d> <g d>_. |
          c'\rest <g-\tweak extra-offset #'(-0.5 . -0.2) -1 e-\tweak extra-offset #'(0.5 . -0.2) -2> <g e> <g e>_. |
          c'\rest <g d> <g d> <g d>_. |
          c'\rest <g e> <g e> <g e>_. |
          c'\rest <g e> <g e> <g e>_. |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.5) \staccato |
          c'\rest <g f> <g f> <g f>_. |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.4) \staccato |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { c1_\tweak extra-offset #'(0.5 . -0.7) -4 |
          c |
          b,_\tweak extra-offset #'(0 . -0.5) -5 |
          c |
          c |
          c |
          b, |
          c |
          } \repeat volta 2 { b,_\tweak extra-offset #'(0.1 . -0.3) -5 |
          c_\tweak extra-offset #'(0.3 . -0.2) -4 |
          b, |
          c |
          c |
          c |
          b, |
          c |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
