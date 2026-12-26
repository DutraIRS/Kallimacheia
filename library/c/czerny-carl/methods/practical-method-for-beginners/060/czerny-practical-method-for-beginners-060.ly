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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 60, page 31 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.4)

\paper {
  oddFooterMarkup = \markup \raise #8.87 \with-dimensions #'(0 . 0) #'(-8.87 . 0) \override #'(baseline-skip . 2.17) \column { \fill-line { \line { \hspace #1.65 \fontsize #-0.40 \line { "+)" "Also practice in" "F♯," "with a slight change of fingering in the 7th measure." } } "" } \fill-line { \line { \hspace #-0.30 \bold \fontsize #-2.50 "11038" } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 31
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.57\mm
  paper-height = 293.07\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 10.83\mm
  right-margin = 16.69\mm
  indent = 12.36\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "60.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #0.50 \once \override Score.MetronomeMark.extra-offset = #'(-0.05 . -1.70) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.40) (alignment-distances . (11.01))) \euterpes-bars "33.25 57.49 80.87 105.01" \euterpes-places "10.8 12.6 14.5 16.3 18.1 20 22 23.9 25.8 27.7 29.6 31.5 | 34.9 36.8 38.8 40.6 42.4 44.3 46.2 48.1 50 51.8 53.8 55.5 | 59.3 60.9 62.7 64.6 66.2 68 69.9 71.6 73.4 75.3 77.1 78.8 | 82.5 84.5 86.3 88.2 90 91.8 93.6 95.4 97.25 99 100.9 102.8" \once \override DynamicLineSpanner.Y-offset = #-5.67 f'16-5-\tweak extra-offset #'(-1.9 . 0.2) \f a c' a f' a f' a c' a f' a |
        g'-5 bes-\tweak extra-offset #'(0 . -0.8) -1 c'-\tweak extra-offset #'(0 . -0.5) -2 bes-\tweak extra-offset #'(0 . -0.9) -1 g' bes f'^4 a c' a f'-5 a |
        e'-4 g-\tweak extra-offset #'(0 . -1.1) -1 c'-\tweak extra-offset #'(0 . -0.5) -2 g e' g e' g c' g e' g |
        f'-5 a c' a f' a f' a c' a f'-4 a |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.07) (alignment-distances . (10.30))) \euterpes-bars "31.61 57.30 86.61 110.88" \euterpes-places "8.2 10.1 12 14.1 16 17.9 20 21.9 24 25.8 27.9 29.8 | 33.6 35.6 37.6 39.5 41.4 43.25 45.4 47.3 49.4 51.3 53.3 55.3 | 59.2 62.1 63.9 65.8 67.8 69.75 71.65 74.7 77.6 79.6 82.45 84.4 | 89.21 91.31 93.41 95.5 97.7 99.5 101.69 105.02 108.3" a'-5 c' f' c' a' c' a' c' f' c' a'-4 c' |
        bes'-5 c'-\tweak extra-offset #'(0 . -0.4) -1 g'-3 c'-\tweak extra-offset #'(0 . -0.4) -1 bes' c' a'-4 c' f' c' a' c' |
        g'-3 fis'-2 g'-1 c'' g'-2 e'-1 d'-3 cis'-\tweak extra-offset #'(0 . -0.4) -2 d'-1 g'-5 f'!-4 d'-2 |
        c'!-1 e'-3 g'-5 e'-2 g'-4 e' c'8 r r |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.59) (alignment-distances . (10.31))) \euterpes-bars "35.10 60.58 86.47 112.36" \euterpes-places "11.8 13.7 15.8 17.8 19.8 21.7 23.8 25.8 27.7 29.7 31.7 33.5 | 37 38.8 40.9 42.8 44.7 46.8 48.8 51 52.9 54.7 56.7 58.7 | 62.6 64.6 66.5 68.5 70.5 72.5 74.5 76.6 78.6 80.6 82.5 84.5 | 88.35 90.3 92.4 94.4 96.3 98.4 100.2 102.4 104.3 106.3 108.3 110.3" c'16-\tweak extra-offset #'(0 . -0.5) -1-\tweak extra-offset #'(-1.51 . 0) \p e'-2 g'-3 c'' g' e' c' e' g' c'' g' e' |
        c'-\tweak extra-offset #'(0 . -0.5) -1 f'-\tweak extra-offset #'(0 . 0.5) -2 a'^4 c'' a' f' c' f' a' c'' a' f' |
        c'^\tweak extra-offset #'(0 . -0.5) -1 g'-2 bes'-4 c'' bes' g' c' g' bes' c'' bes' g' |
        c' f' a' c'' a' f' c' f' a' c'' a' f' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.19) (alignment-distances . (8.99))) \euterpes-bars "32.15 59.98 89.66 110.82" \euterpes-places "8.9 11 12.9 14.9 16.8 18.8 20.6 22.7 24.7 26.6 28.5 30.3 | 34.1 36.2 38 40 42 43.9 46.7 49.5 52.2 54.2 56.2 58.1 | 62.2 65.1 66.9 69 71.9 73.9 76.7 79.7 81.7 83.6 85.5 87.5 | 92.25 94.16 96.12 98.13 99.99 101.9 104.01 106.46 109.06" a'-5 c' f'-3 c' a' c' a' c' f' c' a' c' |
        bes'-4 d' f' d' bes' d' d''-5 f' as' f' d'' f' |
        c''-4 b'!-3 d''-5 c''-4 a'!-2 f'-\tweak extra-offset #'(-0.4 . 0.0) -1 bes'!-4 a' c'' bes' g' e'-1 |
        f'-\tweak extra-offset #'(0.1 . 0.0) -3 c'-\tweak extra-offset #'(-0.1 . -0.5) -1 a'-\tweak extra-offset #'(0.3 . 0.0) -4 f'-\tweak extra-offset #'(0.2 . 0.0) -2 c''-\tweak extra-offset #'(0 . 0.0) -5 a'-\tweak extra-offset #'(0 . -0.2) -3 f'8^\tweak extra-offset #'(0 . 0.0) -1 r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key f \major \repeat volta 2 { f,16-\tweak extra-offset #'(0 . -0.5) -4-\tweak extra-offset #'(3.33 . -10.40) ^\markup { \fontsize #-0.38 \italic "legato sempre" } c a, c f, c f, c a, c f, c |
        e,-\tweak extra-offset #'(0 . -0.5) -5 c g,-3 c e, c f,-4 c a, c f, c |
        c, bes, g, bes, c, bes, c, bes, g, bes, c, bes, |
        f,-3 c a, c f,-4 c f, c a, c f, c |
        f, c a, c f, c f, c a, c f, c |
        e,-\tweak extra-offset #'(0 . -0.6) -5 c g, c e, c f,-\tweak extra-offset #'(0 . -0.4) -4 c a, c f, c |
        g,-5 e c e g, e g, f b,! f g, f |
        <e-\tweak extra-offset #'(-1.6 . -1.9) -2 c-\tweak extra-offset #'(-1.7 . 5.7) -3>8-. <e-\tweak extra-offset #'(-1.6 . -1.7) -1 c-\tweak extra-offset #'(-1.5 . 5.9) -3>-. <e c>-. <e c>-. r r |
        } \repeat volta 2 { bes,!-\tweak extra-offset #'(0 . -0.9) -3( c-\tweak extra-offset #'(0 . -1) -2 e-\tweak extra-offset #'(0 . -0.6) -1 bes, c e) |
        a,-\tweak extra-offset #'(0 . -0.9) -4( c f a, c f) |
        e,-5( g, c e, g, c) |
        f,-\tweak extra-offset #'(0 . -0.5) -4( a, c f, a, c) |
        es,16-\tweak extra-offset #'(0 . -0.5) -4 c f, c es, c es, c f, c es, c |
        d, bes, f, bes, d, bes, b,,!-\tweak extra-offset #'(0 . -1.5) -5 as,-1 f,-\tweak extra-offset #'(0 . -0.6) -2 as,-1 b,, as, |
        c, a,! f, a, c, a, c,-\tweak extra-offset #'(0 . -1.5) -5 bes,!-1 g,-2 bes,-1 c, bes, |
        <f,_\tweak extra-offset #'(-1.4 . 3.6) -3 a,-\tweak extra-offset #'(-1.5 . -2.3) -1>8-. <f, a,>-. <f, a,>-. <f, a,>-. r r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
