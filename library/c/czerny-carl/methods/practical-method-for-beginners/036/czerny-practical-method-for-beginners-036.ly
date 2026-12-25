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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 36, pages 18 and 19 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.26)

\paper {
  oddFooterMarkup = \markup \raise #8.5 \with-dimensions #'(0 . 0) #'(-8.5 . 0) \if \on-first-page \fill-line { \line { \hspace #0.1 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 18
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 217.99\mm
  two-sided = ##t
  inner-margin = 11.01\mm
  outer-margin = 16.09\mm
  binding-offset = 0\mm
  paper-height = 293.12\mm
  top-margin = 6.71\mm
  bottom-margin = 3\mm
  indent = 12.03\mm
  top-markup-spacing.basic-distance = #111.5
}

\header {
  title = \markup \normal-weight \fontsize #1.4 "Exercises"
  subtitle = \markup \normal-weight \fontsize #1.8 "with Sharps and Flats."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "36." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.23) (alignment-distances . (8.18))) \euterpes-bars "27.83 48.35 67.79 86.80 105.25" \euterpes-places "9.9 12 14.1 16.3 19.5 21.6 23.9 25.9 | 30.4 32.5 34.8 36.9 40.1 42.3 44.4 46.5 | 50.8 53.1 55.2 57.3 59.5 61.6 63.8 66 | 70.4 72.6 74.7 76.7 78.8 81 82.9 84.9 | 88.4 90.6 93.5 95.6 97.6 99.6 101.5 103.3" fis'8^\tweak extra-offset #'(0 . -0.6) -2( g' a' g' f'4^\tweak extra-offset #'(0 . -1.1) -2 e') |
        dis'8^\tweak extra-offset #'(0 . 0) -2( e' f' e' d'4^\tweak extra-offset #'(0 . -0.7) -2 c') |
        cis'-\tweak extra-offset #'(0 . 0.4) -2( d'-\tweak extra-offset #'(0 . 0.4) -3) cis'^\tweak extra-offset #'(0 . 0.4) -2( d'-\tweak extra-offset #'(0 . 0.7) -3) |
        dis'^\tweak extra-offset #'(0 . 0.4) -2( e'-\tweak extra-offset #'(0 . 0.8) -3) e'2-\tweak extra-offset #'(0 . 0.6) -1 |
        a'8-\tweak extra-offset #'(0 . 0.5) -4( g' fis'-\tweak extra-offset #'(0 . 0.8) -2 g'^\tweak extra-offset #'(0 . 0.9) -1 c''4-\tweak extra-offset #'(0 . 0.9) -5 g'-\tweak extra-offset #'(0 . 0.2) -2) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.49) (alignment-distances . (8.46))) \euterpes-bars "27.97 49.76 64.73 89.94 112.61" \euterpes-places "7.7 10 13.5 16.1 18.4 20.9 23.3 26 | 30.3 32.9 35.3 37.6 40.2 42.9 45.1 47.7 | 51.6 54 56.5 58.7 61.3 | 69.6 72.2 74.5 77.2 79.9 82.4 85.1 87.7 | 92.1 95 97.4 100 102.6 105.2 108 110.3" f'!8-\tweak extra-offset #'(0 . -0.4) -4( e'-\tweak extra-offset #'(0 . -0.1) -3 dis'^\tweak extra-offset #'(0 . -0.5) -2 e'^1 g'4^\tweak extra-offset #'(0 . -0.6) -4 e'-\tweak extra-offset #'(0 . -0.5) -2) |
        d'!-\tweak extra-offset #'(-0.4 . 0.0) -1( b' a' fis') |
        a'^\tweak extra-offset #'(0 . 0.4) -4( g'-3) g'2-\tweak extra-offset #'(0 . 0.5) -2 |
        } \repeat volta 2 { f'!^\tweak extra-offset #'(0 . -0.8) -5( cis'8^\tweak extra-offset #'(0 . -0.5) -2 d'^\tweak extra-offset #'(0 . 0.5) -1 g'^\tweak extra-offset #'(0 . 0.9) -4 f'^\tweak extra-offset #'(0 . 0.9) -3 |
        e'4^\tweak extra-offset #'(0 . 0.8) -1 c''^\tweak extra-offset #'(0.4 . 0.2) -5 g'2^\tweak extra-offset #'(0.4 . -0.4) -2) |
        \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.45) (alignment-distances . (9.86))) \euterpes-bars "25.47 44.58 62.86 80.50 98.77 111.85" \euterpes-places "7 9.4 11.6 13.7 16.9 19.4 21.4 23.6 | 27.3 29.6 31.7 33.9 36.2 38.4 40.6 42.7 | 47.2 49.3 51.3 53.2 55.3 57.4 59.1 61.1 | 65 67 69 71 73 75 77 79 | 82.4 84.5 86.4 88.6 90.5 92.6 95.4 97.2 | 100.9 103.1 105.2 107.5 109.4" g'8^\tweak extra-offset #'(0 . -1.0) -4( f'-\tweak extra-offset #'(0.2 . 0.1) -3 e'-\tweak extra-offset #'(0.2 . 0) -2 f'-\tweak extra-offset #'(0.2 . -0.1) -4 cis'-\tweak extra-offset #'(0.3 . -0.5) -2 d'-\tweak extra-offset #'(-0.1 . -0.2) -1 g'^\tweak extra-offset #'(0.4 . 0) -4 f'-\tweak extra-offset #'(0.4 . 0.0) -3 |
        e'4-\tweak extra-offset #'(0.1 . 0) -1 c'' g'2) |
        bes'4^\tweak extra-offset #'(0.2 . 0.3) -4 bes'-\tweak extra-offset #'(0.2 . 0.3) -3 bes'-\tweak extra-offset #'(0 . 0.2) -2 bes'-\tweak extra-offset #'(0 . 0.3) -3 |
        a'-\tweak extra-offset #'(0.3 . -0.7) -2( c''-\tweak extra-offset #'(0.2 . -0.2) -4 b'!8 c'' a' f'-\tweak extra-offset #'(0 . 0.2) -1 |
        e'4-\tweak extra-offset #'(0.3 . 0.1) -2 g'^\tweak extra-offset #'(0.1 . -1.0) -4 fis'8 g' f' d'-\tweak extra-offset #'(0.2 . -0.6) -1) |
        d'4-\tweak extra-offset #'(0.2 . 0.1) -3( c'-\tweak extra-offset #'(0.2 . 0.1) -2) c'2-\tweak extra-offset #'(0.1 . 0) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { c,8^\tweak extra-offset #'(0 . -1.5) -4^\tweak extra-offset #'(-0.4 . -0.9) \p g,( e, g, c, g, e, g,) |
        c,( g, e, g, c, g, e, g,) |
        b,,-\tweak extra-offset #'(0 . -1.8) -5( g, f, g, b,, g, f, g,) |
        c,( g, e, g, c, g, e, g,) |
        c,( g, e, g, c, g, e, g,) |
        c,( g, e, g, c, g, e, g,) |
        d,-\tweak extra-offset #'(0 . -1.7) -5( b, g, b, d, c a, c) |
        g,^\tweak extra-offset #'(0 . -0.3) -4( d b, d g,2) |
        } \repeat volta 2 { g,8-\tweak extra-offset #'(0 . 0.3) -5( d b, d g, d b, d) |
        g,( e c e g, e c e) |
        g,( d b, d g, d b, d) |
        c,-\tweak extra-offset #'(0 . -2.1) -5( g, e, g, c, g, e, g,) |
        e,^\tweak extra-offset #'(0 . -1.9) -5( c g, c e, c g, c) |
        f,^\tweak extra-offset #'(0.2 . -1.6) -4( c a, c f, c a, c) |
        g,-\tweak extra-offset #'(0.2 . -0.1) -5( e c e g, f b, f) |
        c^\tweak extra-offset #'(0.1 . 0.4) -4( g e g c2) |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
