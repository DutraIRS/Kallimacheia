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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 15, page 8 of the print, 5 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.4)

\paper {
  oddFooterMarkup = \markup \raise #15.12 \with-dimensions #'(0 . 0) #'(-15.12 . 0) \fill-line { \line { \hspace #0.2 \fontsize #0.3 "+) Compare Remark to Nº 13." } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 8
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.51\mm
  paper-height = 292.99\mm
  top-margin = 5.50\mm
  bottom-margin = 3\mm
  left-margin = 13.63\mm
  right-margin = 12.36\mm
  indent = 14.98\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "15." \raise #1.4 \fontsize #-2.6 "+)" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.22) (alignment-distances . (10.03))) \euterpes-bars "40.03 72.50 104.37" \euterpes-places "9.8 12.1 14.7 17.1 19.6 22.1 24.7 27.2 29.6 32.1 34.9 37.3 | 42.1 44.6 47.1 49.5 52.2 54.6 57.2 59.8 62.2 64.7 67.4 69.8 | 74.7 77 79.4 81.8 84.3 86.7 89.1 91.6 94 96.5 99 101.5" \tuplet 3/2 { c'8-\tweak extra-offset #'(0 . 0.2) -1_( e'-\tweak extra-offset #'(0 . 0.4) -3 g'-\tweak extra-offset #'(0 . 0.5) -5) } \tuplet 3/2 { c'_( e' g') } \tuplet 3/2 { c'_( e' g') } \tuplet 3/2 { c'_( e' g') } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' e' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' e' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' e' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' e' g' } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(0 . -0.3) -2 f'^\tweak extra-offset #'(0 . -0.3) -4 g'-5 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' f' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' f' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' f' g' } |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.44) (alignment-distances . (10.09))) \euterpes-bars "35.48 73.81 112.36" \euterpes-places "7.7 10.5 13.5 16.5 19.5 22.5 25.4 30.6 | 38.3 41.3 44.3 47.3 50.3 53.4 56.2 59.4 62.4 65.3 68.3 71.3 | 76.7 79.6 82.6 85.6 88.5 91.5 94.5 97.6 100.6 103.6 106.5 109.5" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'^\tweak extra-offset #'(-0.1 . 0.4) -3 f' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f' e' d' } c'2 |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'8 e' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' e' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' e' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' e' c' } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' e' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' e' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' e' c' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' e' c' } |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.49) (alignment-distances . (10.32))) \euterpes-bars "35.75 60.52 87.62 112.42" \euterpes-places "7.4 9.7 12.1 14.4 17 19.3 21.8 24.1 26.6 29 31.5 33.8 | 38.1 40.5 42.9 45.4 47.7 50.2 52.6 56.6 | 65.9 68 70.4 72.7 75 77.3 79.6 84 | 90.3 92.5 94.9 97.2 99.5 101.8 104.2 108.2" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(0 . 0.6) -5 f'-\tweak extra-offset #'(0 . 0.5) -4 d'-\tweak extra-offset #'(0 . 0.3) -2 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' f' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' f' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g' f' d' } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } c'2 |
        } \repeat volta 2 { \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'8-\tweak extra-offset #'(0 . 0.0) -4 d'-2 g'-\tweak extra-offset #'(0 . -0.1) -5 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f' d' g' } f'4-. d'-. |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'8-\tweak extra-offset #'(0 . -0.3) -3 c' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' c' g' } e'4-. c'-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.30) (alignment-distances . (10.07))) \euterpes-bars "37.17 69.54 112.44" \euterpes-places "7.2 10.2 13.5 16.6 19.9 22.9 26 31.5 | 40.2 43.1 46.2 49.5 52.7 55.9 59 64.2 | 72.5 75.8 79 82.4 85.7 89 92.5 95.8 99 102.3 105.6 109" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'8 d' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f' d' g' } f'4-. d'-. |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'8 c' g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e' c' g' } e'2 |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'8 g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.99) (alignment-distances . (10.07))) \euterpes-bars "43.26 80.57 111.14" \euterpes-places "7 9.9 12.8 15.9 19 22 24.9 28 30.9 33.9 37 40 | 46.2 48.9 51.7 54.6 57.6 60.4 63.3 66.3 69 71.9 74.8 77.6 | 83.1 85.9 88.8 91.6 94.6 97.4 100.3 105.7" \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' g' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d' g' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(0 . -0.2) -2 e' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'-4 e' d' } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c' g' e' } c'2 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef treble \repeat volta 2 { c'4\rest <g-\tweak extra-offset #'(-0.4 . 0.1) -1 e-\tweak extra-offset #'(0 . 0.1) -2> <g e> <g e>_\tweak extra-offset #'(0 . -0.4) \staccato |
          c'\rest <g e> <g e> <g e>_. |
          c'\rest <g^\tweak extra-offset #'(-0.4 . -0.8) -1 d^\tweak extra-offset #'(0 . -0.7) -3> <g d> <g d>_\tweak extra-offset #'(0 . -0.4) \staccato |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.5) \staccato |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.4) \staccato |
          c'\rest <g e> <g e> <g e>_. |
          c'\rest <g d> <g d> <g d>_. |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.5) \staccato |
          } \repeat volta 2 { c'\rest <g-\tweak extra-offset #'(0 . -0.6) -1 d-\tweak extra-offset #'(0 . -0.5) -3> <g d> <g d>_. |
          c'\rest <g^\tweak extra-offset #'(0 . -0.6) -1 e^\tweak extra-offset #'(0 . -0.5) -2> <g e> <g e>_. |
          c'\rest <g d> <g d> <g d>_\tweak extra-offset #'(0 . -0.5) \staccato |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.5) \staccato |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.5) \staccato |
          c'\rest <g e> <g e> <g e>_\tweak extra-offset #'(0 . -0.6) \staccato |
          c'\rest <g d> <g d> <g d>_. |
          c'\rest <g e> <g e> <g e>_. |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { c1_\tweak extra-offset #'(0 . 0.5) -4 |
          c |
          b,_\tweak extra-offset #'(0 . -0.5) -5 |
          c |
          c |
          c |
          b, |
          c |
          } \repeat volta 2 { b,_\tweak extra-offset #'(0 . -0.5) -5 |
          c_\tweak extra-offset #'(0.6 . -0.4) -4 |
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
