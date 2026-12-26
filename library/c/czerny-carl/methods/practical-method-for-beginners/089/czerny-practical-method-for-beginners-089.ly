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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 89, page 50 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.69)

\paper {
  oddFooterMarkup = \markup \raise #8.84 \with-dimensions #'(0 . 0) #'(-8.84 . 0) \fill-line { \line { \hspace #0.80 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 50
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.52\mm
  paper-height = 293\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 15.57\mm
  right-margin = 10.50\mm
  indent = 14.65\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #81.7
}


\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "89." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #0.78 \once \override Score.MetronomeMark.extra-offset = #'(0.15 . -0.20) \tempo "Allegro al galop." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.27) (alignment-distances . (9.19))) \euterpes-bars "28.63 46.84 65.32 83.73 102.76" \euterpes-places "12.3 14.3 16.2 18.2 20.7 22.6 24.6 26.7 | 30.4 32.6 34.6 36.8 38.8 41 42.9 45 | 48.7 50.9 53 55 57.2 59.25 61.45 63.5 | 67.1 69.05 71.2 73.45 75.5 77.65 79.75 81.8 | 85.7 87.7 89.7 91.7 93.9 96.05 98.1 100.26" b16-\tweak extra-offset #'(-0.4 . -1.9) -1 d'-\tweak extra-offset #'(0 . -1.0) -3 e'-\tweak extra-offset #'(0 . -0.5) -4 d'-\tweak extra-offset #'(0 . -0.9) -2 b-\tweak extra-offset #'(-0.4 . -1.7) -1 d'-\tweak extra-offset #'(0 . -0.9) -2 g'-\tweak extra-offset #'(0 . -0.5) -4 b'-5 |
        b-\tweak extra-offset #'(0 . -1.6) -1 d'-\tweak extra-offset #'(0 . -0.6) -3 e'-4 d'-\tweak extra-offset #'(0 . -0.6) -2 b-\tweak extra-offset #'(-0.4 . -1.5) -1 d'-\tweak extra-offset #'(0 . -0.5) -2 g'-4 b'-5 |
        a-\tweak extra-offset #'(0 . -2.4) -1 c'-\tweak extra-offset #'(0 . -1.3) -3 d' c'-\tweak extra-offset #'(0 . -1.3) -2 a c' fis'-4 a' |
        \stemDown g b-\tweak extra-offset #'(0 . -1.3) -3 c' b-\tweak extra-offset #'(0 . -1.4) -2 \stemNeutral g b d'-\tweak extra-offset #'(0 . -0.4) -3 g' |
        b d' e' d' b d' g'-4 b' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.92) (alignment-distances . (10.13))) \euterpes-bars "26.83 47.15 64.40 89.17 111.21" \euterpes-places "8.6 10.8 13.2 15.5 17.9 20.2 22.6 24.6 | 28.7 31 33.4 35.6 38.2 40.4 42.7 45 | 49.2 51.5 53.8 55.7 58.3 61.65 | 69.2 71.65 74.2 76.5 79.1 81.45 83.9 86.51 | 91.15 93.6 96.2 98.4 101.1 103.3 106 108.26" b d' e' d' b d' g' b' |
        a c' d' c' a c' fis'-4 a' |
        g'-3 d' b' d' g'8 r |
        } \repeat volta 2 { d'16-\tweak extra-offset #'(0 . -0.5) -1-\tweak extra-offset #'(-0.1 . -1.1) \p e' fis' g'-1 a' b' c'' d''-\tweak extra-offset #'(-0.4 . 0.2) -1 |
        \ottava #1 \set Staff.ottavation = "8" e'' fis'' g''-1 a'' b'' c''' d'''-5 b'' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.07) (alignment-distances . (10.27))) \euterpes-bars "23.74 40.96 58.74 75.77 93.37 109.64" \euterpes-places "8.79 10.74 12.69 14.59 16.64 18.34 20.34 22.2 | 25.89 27.94 29.9 31.74 33.74 35.6 37.65 39.5 | 43.14 45.05 47.1 49.15 51.54 53.5 55.35 57.2 | 60.8 62.7 64.54 66.4 68.5 70.6 72.4 74.25 | 77.89 79.65 81.8 83.7 85.84 87.65 89.6 91.65 | 95.55 97.45 99.5 101.5 103.65 107.2" c'''-\tweak extra-offset #'(0 . -0.9) -4-\tweak extra-offset #'(-0.34 . -0.88) _\markup { \fontsize #0.48 \italic "cresc." } b'' a'' g'' fis''-\tweak extra-offset #'(0 . -0.8) -2 g'' a'' fis'' |
        g''-\tweak extra-offset #'(0 . -0.8) -3 b''-\tweak extra-offset #'(0 . -0.6) -5 g''-\tweak extra-offset #'(0 . -0.7) -4 d''-\tweak extra-offset #'(0 . -1.0) -2 b'-\tweak extra-offset #'(0 . -1.8) -1 d''-\tweak extra-offset #'(0 . -0.9) -5 b'-\tweak extra-offset #'(0 . -1.8) -4 g'-\tweak extra-offset #'(0 . -2.7) -2 |
        d'_\tweak extra-offset #'(0 . -0.4) -1-\tweak extra-offset #'(-1.7 . 0.5) \f e' fis' g'_1 a' b' c'' d''-\tweak extra-offset #'(0 . -0.6) -1 |
        e'' fis'' g''-1 a'' b'' c''' d'''-5 b'' |
        d''' c''' b'' a'' g''-1 fis''-2 e'' fis'' |
        g''-3 d'' g'' b'' g''8 \ottava #0 r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key g \major \repeat volta 2 { g,,8^\tweak extra-offset #'(0 . -2.8) -5-.[^\tweak extra-offset #'(-1.6 . -2.0) \mf <b,^\tweak extra-offset #'(0 . -1.0) -1 g,^\tweak extra-offset #'(0 . -0.4) -2>-. <b, g,>-. <b, g,>-.] |
        g,,-. <b, g,>-. <b, g,>-. <b, g,>-. |
        d,^\tweak extra-offset #'(0 . -0.5) -5-. <c a, fis,>-. <c a, fis,>-. <c a, fis,>-. |
        g,,-. <b, g,>-. <b, g,>-. <b, g,>-. |
        g,,-. <b, g,>-. <b, g,>-. <b, g,>-. |
        g,,-. <b, g,>-. <b, g,>-. <b, g,>-. |
        d,-. <c a, fis,>-. <c a, fis,>-. <c a, fis,>-. |
        <b,^\tweak extra-offset #'(-0.4 . -0.5) -1 g,^\tweak extra-offset #'(0 . -0.1) -3>-. <b, g,>-. <b,^\tweak extra-offset #'(0 . -0.2) -1 g,^\tweak extra-offset #'(0 . -0.4) -2>-. r |
        } \repeat volta 2 { <c a, fis,>^( d, <c a, fis,> d, |
        <b, g,> d, <b, g,> d, |
        <c a,> d, <c a,> d, |
        <b, g,> d, <b, g,> d,) |
        <c a, fis,>^( d, <c a, fis,> d, |
        <b, g,> d, <b, g,> d, |
        <c a,> d, <c a,> d, |
        <b,^\tweak extra-offset #'(0 . -0.5) -1 g,^\tweak extra-offset #'(0 . -0.4) -3>-.) <b, g,>-. <b,^1 g,^2>-. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
