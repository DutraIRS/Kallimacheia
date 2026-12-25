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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 6, page 5 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.35)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 5
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.6\mm
  paper-height = 293.11\mm
  top-margin = 7.08\mm
  bottom-margin = 3\mm
  left-margin = 11.95\mm
  right-margin = 16.09\mm
  indent = 9.99\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "6." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.06) (alignment-distances . (9.27))) \euterpes-bars "19.73 32.19 44.30 56.68 68.59 81.31 93.84 105.06" \euterpes-places "8.7 11.9 14.4 17 | 21.7 24.2 26.8 29.4 | 34.2 36.6 39.3 41.7 | 46.5 48.9 51.6 54.1 | 58.6 61.3 63.8 66.4 | 70.7 73.2 75.9 78.6 | 83.5 86.1 88.7 91.2 | 96.2 98.9 101.6" g4-\tweak extra-offset #'(-0.4 . -0.8) -1 b-\tweak extra-offset #'(0 . -0.5) -2 d'-\tweak extra-offset #'(0 . -0.5) -3 g'-5 |
        d'1-\tweak extra-offset #'(0 . -0.4) -2 |
        c'4^\tweak extra-offset #'(0 . -0.4) -1 a'-5 c'-\tweak extra-offset #'(0 . -0.5) -1 a'-5 |
        b-\tweak extra-offset #'(0 . -0.5) -1 g'-4 b-\tweak extra-offset #'(0 . -0.5) -1 g'-5 |
        d'-\tweak extra-offset #'(0 . -0.5) -1 g'-2 b'^4 d''-5 |
        b'1-3 |
        c''4-4 a'-2 c''^4 a'-2 |
        g'^1 g'-2 g'2^1 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.34) (alignment-distances . (9.24))) \euterpes-bars "20.31 33.46 46.42 59.57 72.12 85.19 98.93 110.71" \euterpes-places "9.2 11.9 14.6 17.3 | 22.5 25.1 27.8 30.6 | 35.4 38.1 40.8 43.4 | 48.6 51.2 53.9 56.5 | 61.5 64.2 66.9 69.5 | 74.3 77.1 79.8 82.5 | 87.5 90.3 93.2 95.8 | 101.5 104.1 106.9" a'-2 g'4-1 a'-2 |
        b'1-3 |
        a'2-2 g'4^1 a'-2 |
        b'1-3 |
        d''4-5 b'-3 d''-5 b'-3 |
        g'-1 b'-3 g'-1 b'-3 |
        c''^4 a'-2 c''-4 a'-2 |
        g'-1 g'-2 g'2-1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { g,1^\tweak extra-offset #'(0 . -0.5) -5 |
        g,4-\tweak extra-offset #'(0 . -0.4) -4 a,-\tweak extra-offset #'(0 . -0.5) -3 b,-2 c-\tweak extra-offset #'(0 . -0.5) -1 |
        d2-2 d-1 |
        g,-5 g,^4 |
        g,1^3 |
        g,4-5 d-1 b,-3 g,-5 |
        d2-1 d-2 |
        g,1-\tweak extra-offset #'(0 . -0.4) -5 |
        } \repeat volta 2 { d4-\tweak extra-offset #'(0 . -0.6) -1 c-\tweak extra-offset #'(0 . -0.5) -2 b,-\tweak extra-offset #'(0 . -0.5) -3 a,-\tweak extra-offset #'(0 . -0.5) -4 |
        g,-\tweak extra-offset #'(0 . -0.4) -5 d^\tweak extra-offset #'(0 . -0.5) -1 b,-\tweak extra-offset #'(0 . -0.4) -3 g,-5 |
        d-\tweak extra-offset #'(0 . -0.5) -1 c-\tweak extra-offset #'(0 . -0.5) -2 b,-\tweak extra-offset #'(0 . -0.4) -3 a,^\tweak extra-offset #'(0 . -0.4) -4 |
        g,-5 b,-\tweak extra-offset #'(0 . -0.4) -3 d-\tweak extra-offset #'(0 . -0.4) -1 b,-3 |
        g,1-5 |
        g,-\tweak extra-offset #'(0 . -0.4) -4 |
        d2-1 d-\tweak extra-offset #'(0 . -0.4) -2 |
        g,1 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
