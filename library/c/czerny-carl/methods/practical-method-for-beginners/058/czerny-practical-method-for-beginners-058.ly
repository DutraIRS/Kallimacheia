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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 58, page 30 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.92)

\paper {
  oddFooterMarkup = \markup \raise #16.4 \with-dimensions #'(0 . 0) #'(-17.11 . 0) \fill-line { \line { \hspace #0.7 \fontsize #-0.9 \line { "+)" "Also practice a semitone higher, with the same fingering" } } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 30
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.62\mm
  paper-height = 293.14\mm
  top-margin = 6.96\mm
  bottom-margin = 3\mm
  left-margin = 14.05\mm
  right-margin = 12.46\mm
  indent = 12.7\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #0
  top-markup-spacing.padding = #0
}

\header {
  title = \markup \raise #3.5 \normal-weight \fontsize #1.84 "Exercises"
  subtitle = \markup \raise #3.6 \normal-weight \fontsize #1.3 "for the Attainment of Freedom and Agility."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "58.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \once \override Score.MetronomeMark.font-size = #0.69 \once \override Score.MetronomeMark.extra-offset = #'(-0.55 . 1.6) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.79) (alignment-distances . (11.02))) \euterpes-bars "58.77 108.30" \euterpes-places "9.8 12.85 15.6 18.8 22 24.95 28.2 31.15 34.25 37.35 40.05 43.32 46.5 49.4 52.4 55.6 | 62.1 65.3 68.3 71.7 74.7 77.9 80.9 84.0 87.2 90.3 93.6 96.6 100.0 104.4" \once \override DynamicLineSpanner.Y-offset = #-4.96 c'32-\tweak extra-offset #'(-0.4 . -1.0) -1(-\tweak extra-offset #'(-2.7 . 0.8) \f g'-5 f'^\tweak extra-offset #'(0 . -0.9) -4 \set stemRightBeamCount = #1 g'-\tweak extra-offset #'(0 . -0.4) -5 \set stemLeftBeamCount = #1 e'-\tweak extra-offset #'(0 . 0.0) -3 f'-\tweak extra-offset #'(0 . -1.2) -4 d'-2 e'-\tweak extra-offset #'(0 . 0.0) -3 c'-\tweak extra-offset #'(-0.4 . -0.3) -1 g' f' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 e' f' d' e' |
        c' d' e' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 g'-\tweak extra-offset #'(-0.3 . -0.7) -5 e'-\tweak extra-offset #'(-0.2 . 0.1) -3 g' e' g'-\tweak extra-offset #'(-0.2 . -0.4) -5[ f' e' \set stemRightBeamCount = #1 f'] \set stemLeftBeamCount = #1 d'16-\tweak extra-offset #'(-0.1 . -0.7) -2) r |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.13) (alignment-distances . (11.13))) \euterpes-bars "40.02 75.21 115.88" \euterpes-places "6.25 8.4 10.5 12.6 14.65 16.9 18.9 21.1 23.3 25.5 27.65 29.6 31.7 33.85 35.95 38 | 42.84 44.87 47.11 49.04 51.48 53.61 55.69 57.88 59.96 62.25 64.43 66.46 68.5 72.26 | 81 82.9 85.1 87.4 89.6 91.8 93.9 96 98.2 100.4 102.6 104.7 107.1 109.1 111.1 113.6" c'32( g' f' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 e' f' d' e' c' g' f' \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 e' f' d' e' |
        c' g' f' \set stemRightBeamCount = #1 e' \set stemLeftBeamCount = #1 d'-\tweak extra-offset #'(-0.5 . -0.4) -2 f'-\tweak extra-offset #'(-0.3 . 0.0) -4 e' d' c'[ e' g' \set stemRightBeamCount = #1 e'] \set stemLeftBeamCount = #1 c'16) r |
        } \repeat volta 2 { d'32-\tweak extra-offset #'(-0.4 . 0.0) -1(-\tweak extra-offset #'(-2.3 . 0.3) \f e' d' \set stemRightBeamCount = #1 e' \set stemLeftBeamCount = #1 f'-\tweak extra-offset #'(0 . -0.7) -3 e' f' d'-\tweak extra-offset #'(-0.4 . -0.3) -1 e'-2 f' e' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 g'-\tweak extra-offset #'(-0.4 . -0.7) -4 f' g' e' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.65) (alignment-distances . (11.10))) \euterpes-bars "41.12 78.55 113.9" \euterpes-places "6.3 8.5 10.65 12.8 15.1 17.1 19.2 21.3 23.5 25.85 27.95 30.05 32.2 34.35 36.65 38.8 | 43.9 46.15 48.15 50.3 52.43 54.7 57 59 61.31 63.35 65.5 67.65 69.8 71.9 74.15 76.35 | 81.37 83.57 85.76 88.16 90.41 92.75 94.95 97.14 99.49 101.84 104.09 106.13 108.53 112.21" f'-\tweak extra-offset #'(0 . -1.3) -3 g' f' \set stemRightBeamCount = #1 d' \set stemLeftBeamCount = #1 e'^2 g' e' c' d'^\tweak extra-offset #'(0 . -0.5) -2 g' f'-\tweak extra-offset #'(0 . -0.2) -4 \set stemRightBeamCount = #1 g' \set stemLeftBeamCount = #1 e' g' d' g') |
        c'-\tweak extra-offset #'(-0.3 . -0.7) -1( e'-\tweak extra-offset #'(-0.1 . -0.9) -3 d'-\tweak extra-offset #'(0.4 . -1.4) -2 \set stemRightBeamCount = #1 f'-\tweak extra-offset #'(0 . -0.6) -4 \set stemLeftBeamCount = #1 e'-\tweak extra-offset #'(0 . -1.2) -3 g'-\tweak extra-offset #'(0 . -0.5) -5 f'-\tweak extra-offset #'(-0.2 . -1.0) -4 d'-\tweak extra-offset #'(-0.1 . -1.9) -2 c' e' d' \set stemRightBeamCount = #1 f' \set stemLeftBeamCount = #1 e' g' f' d' |
        c' g' f' \set stemRightBeamCount = #1 e' \set stemLeftBeamCount = #1 g'-\tweak extra-offset #'(-0.2 . -0.7) -5 f' e' d' c'[ d' e' \set stemRightBeamCount = #1 d'] \set stemLeftBeamCount = #1 c'16) r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { \autoBeamOff <e-\tweak extra-offset #'(-1.7 . -1.5) -1 c-\tweak extra-offset #'(-1.7 . 6.1) -2>8([ g, <e c> g,)] |
        <e c>([ g, <d b,> g,)] |
        <e c>([ g, <e c> g,)] |
        <e c>[-. <g,-\tweak extra-offset #'(-1.7 . 4.4) -5 f-\tweak extra-offset #'(-2.0 . -3.3) -1 b,-\tweak extra-offset #'(-1.7 . -3.9) -3>-. <e c>]-. r |
        } \repeat volta 2 { <d-\tweak extra-offset #'(-1.9 . -1.5) -1 b,-\tweak extra-offset #'(-1.8 . 5.6) -3>([ g, <e c> g,)] |
        <g, d b,>[-\tweak extra-offset #'(0 . 0.9) \staccato <g, e c>-\tweak extra-offset #'(0 . 0.8) \staccato <g, d b,>]-\tweak extra-offset #'(0 . 0.6) \staccato r |
        <e c>([ g, <e c> g,)] |
        <e c>[-\tweak extra-offset #'(0 . 0.6) \staccato <g, f b,> <e c>]-\tweak extra-offset #'(0 . 0.6) \staccato r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
