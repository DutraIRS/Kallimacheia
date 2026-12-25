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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 18, page 10 of the print, 6 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.35)

\paper {
  oddFooterMarkup = \markup \raise #9.78 \with-dimensions #'(0 . 0) #'(-9.78 . 0) \fill-line { \line { \hspace #0.1 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 10
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.42\mm
  paper-height = 292.87\mm
  top-margin = 6.42\mm
  bottom-margin = 3\mm
  left-margin = 17.51\mm
  right-margin = 9.48\mm
  indent = 14.13\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "18." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.08) (alignment-distances . (11.62))) \euterpes-bars "55.9 104.67" \euterpes-places "9.8 12.7 15.5 18.3 21.2 24.3 27.2 29.9 32.8 35.7 38.6 41.4 44.3 47.2 50.1 53 | 58 60.9 63.8 66.6 69.5 72.6 75.5 78.2 81.1 84 87 89.8 92.7 95.8 98.6 101.6" c'16-\tweak extra-offset #'(-0.4 . -0.4) -1 e' d' c' d'-2 f' e' d' e'-3 g' f' e' d'-2 f' e' d' |
        c' e' d' c' d' f' e' d' e' g' f' e' c' e' d' c' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.73) (alignment-distances . (10.08))) \euterpes-bars "40.86 76.09 112.45" \euterpes-places "7.1 9.2 11.4 13.4 15.4 17.7 19.7 21.8 23.9 26 28.1 30.2 32.3 34.4 36.5 38.6 | 42.8 45 47 49 51.2 53.2 55.3 57.5 59.6 61.6 63.8 65.9 68 70.2 72.2 74.4 | 78.2 80.5 82.5 84.6 86.7 88.8 90.9 92.9 95 97.2 99.4 101.4 103.4 105.6 107.8 109.9" d'-\tweak extra-offset #'(0 . -0.4) -2 g' d' g' e'-3 g' e' g' f'-\tweak extra-offset #'(0 . -0.4) -4 g' f' g' d'^2 g' d' g' |
        e'-3 g' e' g' e' g' e' g' c'-\tweak extra-offset #'(0 . -0.5) -1 g' c' g' c' g' c' g' |
        c' e' d' c' d' f' e' d' e' g' f' e' d' f' e' d' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.77) (alignment-distances . (10.03))) \euterpes-bars "44.04 83.63 110.86" \euterpes-places "6.9 9.4 11.7 14 16.3 18.7 21 23.3 25.7 28 30.4 32.5 35 37.3 39.7 42 | 46.2 48.5 50.7 53.1 55.5 57.8 60.1 62.5 64.8 67.2 69.5 71.8 74.2 76.5 78.9 81.3 | 86.2 88.2 90.8 93.1 95.4 97.8 100.2 102.6 105.6" c' e' d' c' d' f' e' d' e' g' f' e' c' e' d' c' |
        d'-\tweak extra-offset #'(0 . -0.5) -2 g' d' g' e'-3 g' e' g' f'-4 g' f' g' d'-\tweak extra-offset #'(0 . -0.5) -2 g' d' g' |
        c'-\tweak extra-offset #'(0 . -0.5) -1 e' g' e' c' e' g' e' c'2 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.60) (alignment-distances . (11.82))) \euterpes-bars "58.94 112.62" \euterpes-places "10.2 13 16 19 22.1 25.2 28.3 31.2 34.4 37.4 40.4 43.3 46.5 49.5 52.6 55.5 | 61.6 64.7 67.8 70.9 74 77.3 80.3 83.5 86.6 89.7 92.9 96.1 99.2 102.5 105.6 108.8" g'16-5 f' e' d' g' f' e' d' g' f' e' d' g' f' e' d' |
        e' f' e' d' c' d' e' f' g' c' e' c' g' c' e' c' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.46) (alignment-distances . (10.12))) \euterpes-bars "40.66 76.52 112.52" \euterpes-places "7 9 11 13 15.2 17.3 19.4 21.5 23.8 25.8 27.9 30.1 32.1 34.3 36.4 38.5 | 42.9 44.8 47 49 51.2 53.4 55.4 57.4 59.5 61.7 63.8 65.9 68.1 70.2 72.3 74.5 | 78.4 80.6 82.7 84.7 86.9 89 91.2 93.2 95.4 97.4 99.5 101.6 103.7 105.8 108 110" g' f' e' d' g' f' e' d' g' f' e' d' g' f' e' d' |
        e' f' e' d' c' d' e' f' g' c' e' c' g' c' e' c' |
        e' g' f' e' d' f' e' d' c' e' d' c' d' f' e' d' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.84) (alignment-distances . (11.66))) \euterpes-bars "43.71 82.5 111.04" \euterpes-places "6.8 9.1 11.4 13.7 16.2 18.5 20.8 23.1 25.4 27.6 30 32.3 34.6 36.9 39.3 41.5 | 45.8 47.8 50.2 52.4 54.8 57.1 59.3 61.7 64.1 66.3 68.7 71 73.3 75.6 77.9 80.2 | 84.7 86.9 89.4 92 94.6 97.1 99.6 102.1 104.8" e' g' f' e' d' f' e' d' c' e' d' c' e' g' f' e' |
        d'-\tweak extra-offset #'(0 . -0.5) -2 g' e'-\tweak extra-offset #'(0 . -0.4) -3 g' f'^4 g' e'-\tweak extra-offset #'(0 . -0.4) -3 g' d'-\tweak extra-offset #'(0 . -0.5) -2 g' f'-\tweak extra-offset #'(0 . -0.4) -4 g' e' g' d' g' |
        c' g' e' g' c' g' e' g' c'2 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { <g-\tweak extra-offset #'(-0.4 . 1.0) -1 e-\tweak extra-offset #'(0 . 1.1) -2 c-\tweak extra-offset #'(0 . 7.6) -4>4-. <g-\tweak extra-offset #'(-0.6 . 0.7) -1 d-\tweak extra-offset #'(-0.4 . 0.9) -3 b,-\tweak extra-offset #'(-0.4 . 8.1) -5>-\tweak extra-offset #'(0 . -0.4) \staccato <g e c>-. <g d b,>-\tweak extra-offset #'(0 . -0.4) \staccato |
        <g e c>-. <g d b,>-\tweak extra-offset #'(0 . -0.5) \staccato <g e c>2 |
        <g b,_\tweak extra-offset #'(0 . -0.4) -5>4-. <g c_\tweak extra-offset #'(0 . -0.5) -4>-. <g d_\tweak extra-offset #'(0 . -0.4) -3>-\tweak extra-offset #'(0 . -0.4) \staccato <g b,_\tweak extra-offset #'(0 . -0.6) -5>-\tweak extra-offset #'(0 . -0.7) \staccato |
        <g c_4>2 <g e_\tweak extra-offset #'(0.4 . -0.3) -2> |
        <g e c>4-. <g d b,>-\tweak extra-offset #'(0 . -0.7) \staccato <g e c>-. <g d b,>-\tweak extra-offset #'(0 . -0.7) \staccato |
        <g e c>-. <g d b,>-\tweak extra-offset #'(0 . -0.7) \staccato <g e c>2 |
        <g b,_\tweak extra-offset #'(0 . -0.4) -5>4-\tweak extra-offset #'(0 . -0.5) \staccato <g c_\tweak extra-offset #'(0 . -0.5) -4>-. <g d_\tweak extra-offset #'(0 . -0.7) -3>-\tweak extra-offset #'(0 . -0.4) \staccato <g b,_\tweak extra-offset #'(0.4 . -0.9) -5>-\tweak extra-offset #'(0 . -0.5) \staccato |
        <g e c>1 |
        } \repeat volta 2 { <g-\tweak extra-offset #'(-0.4 . 0.7) -1 d-\tweak extra-offset #'(-0.4 . 0.8) -3 b,-\tweak extra-offset #'(0 . 7.6) -5>2 <g d b,> |
        <g^\tweak extra-offset #'(-0.1 . -1.0) -1 e^\tweak extra-offset #'(0 . -0.9) -2 c^\tweak extra-offset #'(-0.1 . -0.7) -4>1 |
        <g d b,>2 <g d b,> |
        <g e c>1 |
        <g e c>4-. <g d b,>-\tweak extra-offset #'(0 . -0.6) \staccato <g e c>-\tweak extra-offset #'(0 . -0.5) \staccato <g d b,>-\tweak extra-offset #'(0 . -0.7) \staccato |
        <g e c>-. <g d b,>-\tweak extra-offset #'(0 . -0.6) \staccato <g e c>2 |
        <g^\tweak extra-offset #'(-0.5 . -1.0) -1 f^\tweak extra-offset #'(0 . -0.8) -2 b,^\tweak extra-offset #'(0 . -0.6) -5> <g f b,> |
        <g e c>1 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
