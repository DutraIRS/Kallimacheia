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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 39, page 20 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.69)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 20
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.67\mm
  paper-height = 293.2\mm
  top-margin = 6.5\mm
  bottom-margin = 3\mm
  left-margin = 15.84\mm
  right-margin = 11.61\mm
  indent = 12.62\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #0.8
  top-markup-spacing.padding = #0.8
}

\header {
  title = \markup \normal-weight \fontsize #1.4 "Exercises"
  subtitle = \markup \normal-weight \fontsize #1.8 "in other easy Keys."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "39." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \key g \major \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.58) (alignment-distances . (9.82))) \euterpes-bars "27.96 45.91 64.86 84.40 103.65" \euterpes-places "11.7 13.7 15.8 17.8 20 22.3 24.2 26.3 | 29.9 31.9 33.9 36.2 38.1 40.3 42.1 44.3 | 47.9 50.2 52.3 54.3 56.6 58.8 60.8 63.1 | 66.7 69 71.2 73.3 75.6 77.9 80.3 82.6 | 86.4 88.7 90.8 92.8 95.1 97.3 99.6 101.7" \once \override DynamicLineSpanner.Y-offset = #-4.06 g'4-2-.\p g'-1-. fis'-3-. fis'-2-. |
        g'-1-. g'-\tweak extra-offset #'(0 . 0.4) -2-. a'-3-. a'-\tweak extra-offset #'(0 . 0.4) -2-\tweak extra-offset #'(0 . 0.5) \staccato |
        b'8-\tweak extra-offset #'(0 . -0.8) -3( d''-5 c'' b' a' g'-1 fis'-2 g'-3 |
        a'-\tweak extra-offset #'(0 . -0.9) -4 b' a' fis' d'2-\tweak extra-offset #'(0 . -1.1) -1) |
        g'4-2-. g'-1-. fis'-\tweak extra-offset #'(0 . 0.5) -3-. fis'-\tweak extra-offset #'(0 . 0.4) -2-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.96) (alignment-distances . (9.71))) \euterpes-bars "29.14 50.43 65.09 89.78 110.98" \euterpes-places "10 12.8 14.9 17.5 19.9 22.3 24.6 27.1 | 31.4 33.7 36.1 38.6 41.1 43.6 45.8 48.4 | 52.4 54.9 57.3 59.7 62.2 | 70.6 73.1 75.5 78.1 80.3 82.9 85.4 87.6 | 92.1 94.5 96.8 99.4 101.8 104.2 106.6 109" g'-1-. g'-2-. a'^3-\tweak extra-offset #'(0 . 0.4) \staccato a'-\tweak extra-offset #'(0 . 0.0) -2-\tweak extra-offset #'(0 . 0.5) \staccato |
        b'8^\tweak extra-offset #'(0 . -0.9) -3( d'' b' g'^1 fis'^2 c''^\tweak extra-offset #'(0 . -1.1) -5 a' fis' |
        g'4-\tweak extra-offset #'(0 . -0.4) -1)-\tweak extra-offset #'(0 . 0.4) \staccato g'-2-. g'2-1 |
        } \repeat volta 2 { g'4-\tweak extra-offset #'(0 . 0.4) -2-. g'-\tweak extra-offset #'(0 . 0.5) -1-. g'8-\tweak extra-offset #'(0 . -0.4) -3( fis' g' a'-\tweak extra-offset #'(0 . -0.4) -4 |
        fis'4-\tweak extra-offset #'(0 . -0.4) -2)-. a'-\tweak extra-offset #'(0 . 0.5) -3-\tweak extra-offset #'(0 . 0.5) \staccato d''2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.09) (alignment-distances . (9.54))) \euterpes-bars "26.26 44.31 62.93 79.69 96.79 109.34" \euterpes-places "10.3 12.3 14.4 16.4 18.4 20.4 22.5 24.5 | 28.1 30.3 32.3 34.2 36.4 38.5 40.5 42.4 | 46.7 48.9 50.9 52.8 55 57 59.1 61.2 | 64.6 66.6 68.5 70.4 72.3 74.3 76.2 78 | 81.5 83.5 85.5 87.4 89.2 91.3 93.1 95.2 | 98.9 101.1 102.8 104.9 107.5" cis''4-\tweak extra-offset #'(0 . 0.5) -4-\tweak extra-offset #'(0 . 0.6) \staccato cis''-\tweak extra-offset #'(0 . 0.5) -3-\tweak extra-offset #'(0 . 0.4) \staccato cis''8-\tweak extra-offset #'(0 . 0) -2( a' b' cis'' |
        d''1) |
        c''!4-\tweak extra-offset #'(0 . 0.0) -2-. c''-\tweak extra-offset #'(0 . 0.4) -1-\tweak extra-offset #'(0 . 0.5) \staccato c''8-\tweak extra-offset #'(0 . 0.0) -2 e''^\tweak extra-offset #'(0 . 0.2) -4 d'' c'' |
        b'-\tweak extra-offset #'(0 . 0.2) -1 d''-\tweak extra-offset #'(0 . 0) -4 c'' b' a'-\tweak extra-offset #'(0 . 0.2) -1 c''-\tweak extra-offset #'(0 . 0.1) -4 b'^\tweak extra-offset #'(0 . 0.3) -3 a'-\tweak extra-offset #'(0 . 0.1) -2 |
        g'-\tweak extra-offset #'(0 . 0.2) -1 b'-\tweak extra-offset #'(0 . 0.1) -4 a'^\tweak extra-offset #'(0 . 0.1) -3 g'^\tweak extra-offset #'(0 . 0.2) -1 fis'-\tweak extra-offset #'(0 . 0.1) -2 a'^\tweak extra-offset #'(0 . 0.2) -4 g' fis' |
        g'4-\tweak extra-offset #'(0 . 0.6) -1 g'-\tweak extra-offset #'(0 . 0) -2-. g'2-\tweak extra-offset #'(0 . 0.3) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key g \major \repeat volta 2 { g,8^4 d b, d a,-\tweak extra-offset #'(0 . 0.5) -3 d c d |
        g,^4 d b, d fis,-5 d a, d |
        g,-4 d b, d g, d b, d |
        d,-\tweak extra-offset #'(0 . -0.9) -5 a, fis, a, d, a, fis, a, |
        g,-4 d b, d a,-3 d c d |
        g,^4 d b, d fis,-\tweak extra-offset #'(0 . -0.5) -5 d a, d |
        g,-\tweak extra-offset #'(0 . 0) -4 d b, d d, c a, c |
        g,-3 d-1 b,-2 d g,2-4 |
        } \repeat volta 2 { cis,8^\tweak extra-offset #'(0 . -1.2) -4 a, e, a, cis, a, e, a, |
        d,^\tweak extra-offset #'(0 . -1.2) -4 a, fis, a, d, a, fis, a, |
        e,-\tweak extra-offset #'(0 . -0.4) -3 a, g, a, e, a, g, a, |
        d,-\tweak extra-offset #'(0 . -1.1) -4 a, fis, a, d,-\tweak extra-offset #'(0 . -1.0) -5 a, fis, a, |
        fis,^4 d a, d fis, d a, d |
        g,-\tweak extra-offset #'(0 . 0.3) -4 d b, d c,-\tweak extra-offset #'(0 . -1.0) -5 a, e, a, |
        d,-\tweak extra-offset #'(0 . -0.4) -4 b, g, b, d,-\tweak extra-offset #'(0 . -0.9) -5 c a, c |
        g,-\tweak extra-offset #'(0 . 0.2) -3 d b,-\tweak extra-offset #'(0 . 0.0) -2 d g,2-\tweak extra-offset #'(0 . 0.1) -4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 4.3) } }
  \midi { }
}
