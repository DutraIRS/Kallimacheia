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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 16, pages 8 and 9 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.09)

\paper {
  oddFooterMarkup = \markup \raise #12.0 \with-dimensions #'(0 . 0) #'(-12.0 . 0) \if \on-first-page \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 8
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 217.57\mm
  two-sided = ##t
  inner-margin = 11.94\mm
  outer-margin = 15.07\mm
  binding-offset = 0\mm
  paper-height = 293.2\mm
  indent = 12.20\mm
  top-margin = 5.66\mm
  bottom-margin = 3\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "16." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.66) (alignment-distances . (9.95))) \euterpes-bars "32.18 57.93 83.44 106.25" \euterpes-places "9 10.8 12.9 14.8 16.6 20.7 22.7 24.5 26.4 28.5 | 34.5 36.3 38.3 40.3 42.2 46 48.2 50.1 52.1 54 | 60 61.9 63.8 65.6 67.7 71.7 73.8 75.7 77.6 79.4 | 85.6 87.7 89.7 91.6 93.3 97.6 102" c'16^\tweak extra-offset #'(-0.7 . -0.4) -1( d' e' f' g'4)-. c'16( d' e' f' g'4)-. |
        g'16( f' e' d' c'4)-. g'16( f' e' d' c'4)-. |
        d'16-\tweak extra-offset #'(0 . -1.4) -2( e' f' e' d'4)-. d'16( e' f' e' d'4)-. |
        e'16-\tweak extra-offset #'(0 . -1.4) -3( f' g' f' e'4)-. e'2-\tweak extra-offset #'(0.4 . -1.3) -2 |
        \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.14) (alignment-distances . (9.76))) \euterpes-bars "32.33 60.09 89.18 111.90" \euterpes-places "6.5 8.6 10.7 12.8 15.3 19.7 21.7 23.8 25.8 28.2 | 34.4 36.4 38.5 40.8 43 47.2 49.1 51.4 53.5 55.8 | 62 64 66.2 68.3 70.6 75.6 77.7 80 82 84.5 | 91.2 93.2 95.2 97.4 99.6 103.8 107.9" c'16( d' e' f' g'4)-. g'16( f' e' d' c'4)-. |
        g'16( f' e' d' c'4)-. g'16( f' e' d' c'4)-. |
        d'16( e' f' e' d'4)-. d'16( e' f' e' d'4)-. |
        c'16-\tweak extra-offset #'(-0.4 . -0.3) -1( d' e' d' c'4)-. c'2-\tweak extra-offset #'(0 . -0.3) -2 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.53) (alignment-distances . (9.90))) \euterpes-bars "32.63 58.33 85.18 113.42" \euterpes-places "8.7 10.7 12.6 14.5 16.7 20.7 22.6 24.6 26.5 28.6 | 34.8 36.6 38.5 40.5 42.5 46.4 48.5 50.5 52.5 54.4 | 60.3 62.2 64.2 66.3 68.5 72.8 74.7 76.8 78.9 81 | 87.2 89.1 91.3 93.4 95.7 100 102 104.2 106.3 108.6" d'16-\tweak extra-offset #'(-0.2 . -0.4) -2( e' f' g' f'4-\tweak extra-offset #'(0 . -0.3) -4)-. d'16( e' f' g' f'4)-. |
        e'16^\tweak extra-offset #'(-0.2 . -0.2) -3( f' e' d' c'4)-. e'16( f' e' d' c'4)-. |
        d'16( e' f' g' f'4)-. d'16( e' f' g' f'4)-. |
        e'16( f' e' d' c'4)-. e'16( f' e' d' c'4)-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.02) (alignment-distances . (10.08))) \euterpes-bars "33.09 61.20 89.22 111.82" \euterpes-places "6.7 8.3 9.9 11.6 13.4 14.9 16.5 18.2 20.1 21.5 23.1 24.9 26.6 28.1 29.8 31.4 | 35.1 36.6 38.2 39.9 41.6 43 44.7 46.4 48.3 49.8 51.5 53.1 54.8 56.4 57.9 59.5 | 63.1 64.7 66.3 67.9 69.6 71.2 72.9 74.5 76.3 78 79.5 81.1 83 84.5 86.1 87.7 | 91.4 92.9 94.5 96.1 97.9 99.3 101.1 102.7 105.3 108.8" c'16-\tweak extra-offset #'(-0.4 . -0.8) -1 d' e' f' g'-\tweak extra-offset #'(-0.3 . -0.4) -5 f' e' d' c' d' e' f' g' f' e' d' |
        c' d' e' f' g' f' e' d' c' d' e' f' g' e' c' e' |
        g'^\tweak extra-offset #'(0.1 . -0.1) -5 f' e' d'^\tweak extra-offset #'(0.1 . -0.1) -2 g' f' e' d' g' f' e' d' g' f' e' d' |
        c' d' e' f' g' e' g' e' c'2 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef treble \repeat volta 2 { c'4\rest <g^\tweak extra-offset #'(0 . -0.6) -1 e^\tweak extra-offset #'(0 . -0.5) -2>_. <g e>_. <g e>_. |
          c'\rest <g e>_\tweak extra-offset #'(0 . -0.6) \staccato <g e>_\tweak extra-offset #'(0 . -0.6) \staccato <g e>_\tweak extra-offset #'(0 . -0.5) \staccato |
          c'\rest <g^\tweak extra-offset #'(-0.5 . -1.1) -1 d^\tweak extra-offset #'(-0.4 . -0.9) -3>_. <g d>_. <g d>_. |
          c'\rest <g e>_. <g e>_. <g e>_. |
          \clef treble c'\rest <g e>_. <g e>_. <g e>_\tweak extra-offset #'(0 . -0.4) \staccato |
          c'\rest <g e>_\tweak extra-offset #'(0 . -0.4) \staccato <g e>_. <g e>_. |
          c'\rest <g-\tweak extra-offset #'(0 . -0.5) -1 f-\tweak extra-offset #'(0 . -0.4) -2>_. <g f>_. <g f>_. |
          c'\rest <g e>_. <g e>_. <g e>_. |
          } \repeat volta 2 { c'\rest <g^\tweak extra-offset #'(-0.4 . -0.7) -1 d^\tweak extra-offset #'(-0.2 . -0.6) -3>_. <g d>_. <g d>_. |
          c'\rest <g^\tweak extra-offset #'(-0.3 . -0.7) -1 e^\tweak extra-offset #'(0 . -0.5) -2>_. <g e>_. <g e>_. |
          c'\rest <g d>_\tweak extra-offset #'(0 . -0.4) \staccato <g d>_. <g d>_. |
          c'\rest <g e>_\tweak extra-offset #'(0 . -0.4) \staccato <g e>_\tweak extra-offset #'(0 . -0.4) \staccato <g e>_\tweak extra-offset #'(0 . -0.5) \staccato |
          c'\rest <g e>_\tweak extra-offset #'(0 . -0.5) \staccato <g e>_. <g e>_. |
          c'\rest <g e>_. <g e>_\tweak extra-offset #'(0 . -0.5) \staccato <g e>_. |
          c'\rest <g-\tweak extra-offset #'(-0.2 . -0.5) -1 f-\tweak extra-offset #'(0.9 . -0.4) -2>_. <g f>_. <g f>_. |
          c'\rest <g e>_. <g e>_. <g e>_. |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { c1_\tweak extra-offset #'(0 . -0.4) -4 |
          c |
          b,_\tweak extra-offset #'(0 . -0.8) -5 |
          c |
          c |
          c |
          b,_\tweak extra-offset #'(0.4 . -0.5) -5 |
          c |
          } \repeat volta 2 { b,_\tweak extra-offset #'(0.2 . -0.7) -5 |
          c_\tweak extra-offset #'(0 . -0.6) -4 |
          b, |
          c |
          c |
          c |
          b,_\tweak extra-offset #'(0.3 . -0.5) -5 |
          c |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
