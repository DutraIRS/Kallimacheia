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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 3, page 4 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.35)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 4
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.42\mm
  paper-height = 292.87\mm
  top-margin = 9.99\mm
  bottom-margin = 3\mm
  left-margin = 16.42\mm
  right-margin = 11.51\mm
  indent = 9.73\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "3." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.84) (alignment-distances . (9.09))) \euterpes-bars "19.41 32.23 45.48 58.52 71.54 83.76 96.13 105.10" \euterpes-places "9.6 14.8 | 23 27.7 | 35.7 40.8 | 48.7 53.7 | 61.6 67.1 | 74.5 79.3 | 87 91.8 | 100.7" g2-\tweak extra-offset #'(-0.5 . -0.5) -1 b-\tweak extra-offset #'(0 . -0.5) -3 |
        d'-\tweak extra-offset #'(0 . -0.5) -5 d'^\tweak extra-offset #'(0 . -0.5) -4 |
        d'1^\tweak extra-offset #'(0 . -0.4) -3 |
        b-\tweak extra-offset #'(0 . -0.5) -1 |
        a2-2 b-\tweak extra-offset #'(0 . -0.5) -3 |
        c'-\tweak extra-offset #'(0 . -0.5) -4 a-2 |
        b-\tweak extra-offset #'(0 . -0.5) -3 d'-\tweak extra-offset #'(0 . -0.6) -5 |
        g1-\tweak extra-offset #'(-0.4 . -0.5) -1 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.41) (alignment-distances . (9.50))) \euterpes-bars "19.69 33.86 47.49 61.25 74.70 87.60 101.27 110.86" \euterpes-places "9.4 14.4 | 23.6 28.7 | 37.4 42.5 | 51.1 56.3 | 64.5 69.4 | 77.5 82.6 | 90.7 95.9 | 105.3" a-\tweak extra-offset #'(0 . -0.9) -2-\tweak extra-offset #'(0 . -5.1) \fermata |
        g2-\tweak extra-offset #'(-0.5 . -0.5) -1 a-\tweak extra-offset #'(0 . -0.6) -2 |
        b^\tweak extra-offset #'(-0.4 . -0.6) -3 c'^\tweak extra-offset #'(0 . -0.5) -4 |
        d'1-\tweak extra-offset #'(0 . -0.5) -5 |
        d'2-4 b-\tweak extra-offset #'(0 . -0.4) -2 |
        c'-3 a^1 |
        b-\tweak extra-offset #'(0 . -0.5) -4 g-2 |
        g1-\tweak extra-offset #'(0 . -0.5) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { g,1-\tweak extra-offset #'(0 . -0.5) -5 |
        g,-\tweak extra-offset #'(0 . -0.6) -4 |
        g,2-\tweak extra-offset #'(0 . -0.4) -3 b,-\tweak extra-offset #'(0 . -0.4) -2 |
        d-1 d-2 |
        d1-1 |
        d-2 |
        g,2-5 b,-\tweak extra-offset #'(0 . -0.4) -3 |
        g,1^\tweak extra-offset #'(0 . -0.4) -5 |
        } \repeat volta 2 { d2-\tweak extra-offset #'(-0.4 . -0.8) -1 c^\tweak extra-offset #'(0 . -0.7) -2 |
        b,-\tweak extra-offset #'(-0.4 . -0.6) -3 a,-\tweak extra-offset #'(0 . -0.4) -4 |
        g,^\tweak extra-offset #'(0 . -0.5) -5 a,^\tweak extra-offset #'(0 . -0.5) -4 |
        b,-\tweak extra-offset #'(0 . -0.4) -3 g, |
        d1^1 |
        d-2 |
        g,2-5 b,-\tweak extra-offset #'(0 . -0.4) -3 |
        g,1^5 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
