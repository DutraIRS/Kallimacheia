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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 53, page 27 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.55)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 27
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.62\mm
  paper-height = 293.13\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 14.32\mm
  right-margin = 12.53\mm
  indent = 12.37\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "53." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #0.65 \once \override Score.MetronomeMark.extra-offset = #'(0.15 . -0.07) \tempo "Allegro vivace." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.32) (alignment-distances . (8.95))) \euterpes-bars "22.20 33.92 45.31 57.63 69.25 80.97 93.46 103.07" \euterpes-places "12.8 15.1 17.6 19.9 | 24.65 26.8 29.2 31.6 | 35.8 38.1 40.7 43 | 47.41 49.6 52.34 55.33 | 59.5 61.8 64.4 66.8 | 71.6 74 76.4 78.5 | 83.7 86.1 88.6 91 | 96.3 100.2" \autoBeamOff \once \override DynamicLineSpanner.Y-offset = #-3.8 f'8-\tweak extra-offset #'(0 . -1.8) -2(-\tweak extra-offset #'(-1.6 . 0.5) \p bes'4-\tweak extra-offset #'(0 . -0.7) -4 f'8^1 |
        d'-\tweak extra-offset #'(0 . -0.5) -2 f'4-4 d'8-\tweak extra-offset #'(0 . -0.4) -1 |
        f'^\tweak extra-offset #'(0 . -1.6) -5[ es'-4 c'-\tweak extra-offset #'(0 . -1.8) -2 a-\tweak extra-offset #'(0 . -2) -1] |
        bes-2)[-. d'-4]-. f-\tweak extra-offset #'(-0.5 . -1.3) -1 r |
        f'-\tweak extra-offset #'(0 . -1.4) -2( bes'4 f'8-1 |
        d'-\tweak extra-offset #'(0 . -0.5) -2 f'4 d'8-1 |
        f'-\tweak extra-offset #'(0 . -1.4) -5[ es' c' a] |
        bes2) |
        } \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.23) (alignment-distances . (9.04))) \euterpes-bars "19.87 33.63 46.65 59.00 72.55 85.44 98.69 111.53" \euterpes-places "9.1 12.1 14.7 17.2 | 22.37 25.57 28.37 30.77 | 36.52 38.67 41.47 44.17 | 49.17 51.57 54.16 56.66 | 61.64 64.94 67.54 70.24 | 75.14 77.54 80.24 82.74 | 88.54 91.04 93.73 96.13 | 101.41 103.91 106.56 109.11" f8^\tweak extra-offset #'(-0.5 . -1.7) -1( a4-\tweak extra-offset #'(0 . -1.8) -2 c'8^\tweak extra-offset #'(0 . -0.7) -4 |
        f^\tweak extra-offset #'(-0.6 . -1.5) -1 bes4-\tweak extra-offset #'(0 . -1.4) -2 d'8-\tweak extra-offset #'(0 . -0.5) -4 |
        es'-5[ c'-\tweak extra-offset #'(0 . -0.5) -3 d'-\tweak extra-offset #'(0 . -0.4) -4 bes-\tweak extra-offset #'(0 . -1) -2] |
        c'-4[ a-\tweak extra-offset #'(0.5 . 0) -2 f-\tweak extra-offset #'(0.6 . 0) -1 f-\tweak extra-offset #'(0.5 . 0) -2)] |
        f-\tweak extra-offset #'(-0.5 . -1.0) -1( a4 c'8 |
        bes-\tweak extra-offset #'(0 . -1.0) -2 d'4-1 f'8-2 |
        e'!-1[ g'-2 bes'-4 e'-1] |
        f'-3)[ f'-\tweak extra-offset #'(0 . 0.5) -2-. f'-\tweak extra-offset #'(-0.4 . 0.6) -1-. f'-\tweak extra-offset #'(0 . 0.5) -3]-. |
        \bar "||"
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key bes \major \repeat volta 2 { <d-\tweak extra-offset #'(-1.8 . -2.0) -1 bes,-\tweak extra-offset #'(-1.7 . 5.3) -3>4-\tweak extra-offset #'(0 . 0.4) \staccato <d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <d bes,>-. <d bes,>-. |
        <f, es c>-. <f, es c>-. |
        <d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <d bes,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        <d bes,>-\tweak extra-offset #'(0 . 0.4) \staccato <d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <d bes,>-. <d bes,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <f, es c>-. <f, es c>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <d bes,>-. <d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato-\tweak extra-offset #'(-0.50 . 0.69) _\markup { \fontsize #1.17 \italic "Fine." } |
        } <f, es c>-\tweak extra-offset #'(0 . 0.4) \staccato <f, es c> |
        <f, d bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <f, d bes,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        <f, c a,>-. <f, d bes,>-. |
        <f, c a,>-. <f, c a,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        <f, es c>-\tweak extra-offset #'(0 . 0.5) \staccato <f, es c>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <d bes,>-. <d bes,>-. |
        <g, c, bes,>-. <g, c, bes,>-\tweak extra-offset #'(0 . 0.4) \staccato-\tweak extra-offset #'(4.9 . 1.6) _\markup { \fontsize #1 \italic "D. C. al Fine." } |
        <f,-\tweak extra-offset #'(-1.5 . 4.1) -3 a,-\tweak extra-offset #'(-1.5 . -2) -1>-\tweak extra-offset #'(0 . 0.5) \staccato e,\rest |
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
