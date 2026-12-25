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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 7, page 5 of the print, 1 system.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.23)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 5
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.51\mm
  paper-height = 292.99\mm
  indent = 0\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 22.18\mm
  right-margin = 16.16\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "7." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.76) (alignment-distances . (9.57))) \euterpes-bars "20.30 31.23 45.30 56.37 72.29 82.44 95.33 105.44" \euterpes-places "8.8 11.6 14.4 17.3 | 22.3 27 | 33.6 36.3 39.2 42.1 | 47.9 51.8 | 61.5 64.1 67 69.4 | 74.5 78.6 | 84.4 87.1 89.8 92.5 | 97.7 102.2" c''4^\tweak extra-offset #'(-0.4 . 0.0) -1 d''-2 e''-3 f''-\tweak extra-offset #'(0 . 0.1) -4 |
        g''2-5 g''-4 |
        f''4-3 d''^1 f''-4 d''-2 |
        c''2-\tweak extra-offset #'(-0.5 . 0.0) -1 c''-2 |
        } \repeat volta 2 { f''4-4 e''-3 d''-2 g''-5 |
        e''2-3 c''-\tweak extra-offset #'(-0.4 . 0.0) -1 |
        f''4^4 e'' d''-2 g''^5 |
        c''1^1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c1-\tweak extra-offset #'(0 . -0.5) -5 |
        c2^\tweak extra-offset #'(0 . -0.6) -5 e-\tweak extra-offset #'(-0.5 . -0.5) -3 |
        g-\tweak extra-offset #'(-0.4 . -0.4) -1 g-\tweak extra-offset #'(0 . -0.4) -2 |
        c1-\tweak extra-offset #'(0 . -0.4) -5 |
        } \repeat volta 2 { g2-1 g-2 |
        c-\tweak extra-offset #'(0 . -0.4) -5 e-\tweak extra-offset #'(-0.4 . -0.4) -3 |
        g-\tweak extra-offset #'(0 . -0.4) -1 g-\tweak extra-offset #'(0 . -0.4) -2 |
        c-\tweak extra-offset #'(0 . -0.5) -5 c-\tweak extra-offset #'(0 . -0.5) -4 |
        }
      }
    >>
  >>
  \layout { }
  \midi { }
}
