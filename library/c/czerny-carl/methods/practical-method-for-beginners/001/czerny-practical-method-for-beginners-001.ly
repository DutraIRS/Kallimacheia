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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 1, page 3 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.26)

\paper {
  oddFooterMarkup = \markup \raise #14.75 \with-dimensions #'(0 . 0) #'(-14.75 . 0) \override #'(baseline-skip . 2.52) \column { \fill-line { \line { \hspace #0.1 \fontsize #0.1 "+) It is also well to practice the first 18 Exercises transposed a semitone higher and a semitone lower, retain-" } "" } \fill-line { \line { \hspace #0.1 \fontsize #0.1 "ing the original fingering." } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 3
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.51\mm
  paper-height = 292.99\mm
  top-margin = 7.03\mm
  bottom-margin = 3\mm
  left-margin = 8.47\mm
  right-margin = 19.72\mm
  indent = 27.01\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #0
  top-markup-spacing.padding = #0
}

\header {
  title = \markup \raise #-0.7 \normal-weight \fontsize #2 "Practical Method for Beginners on the Pianoforte."
  subtitle = \markup \raise #-7.3 \normal-weight \fontsize #4.6 "First Lessons"
  composer = \markup \raise #-8.4 \fontsize #1 "C. CZERNY. Op.599."
  instrument = \markup \raise #-6.7 \normal-weight \fontsize #2.1 "in learning the Notes."
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "1." \raise #1.4 \fontsize #-2.6 "+)" \hspace #1.5 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.32) (alignment-distances . (8.78))) \euterpes-bars "18.01 28.97 40.77 51.94 62.97 73.90 85.26 95.23" \euterpes-places "9.7 14 | 21.2 25.2 | 32.3 36.5 | 43.8 48 | 55 59.1 | 66 70 | 76.9 81.1 | 89.9" c'1^\tweak extra-offset #'(0 . -0.2) -1-\tweak extra-offset #'(-24.9 . -5.2) ^\markup \bold \fontsize #0.4 "Right Hand." |
        d'2-\tweak extra-offset #'(0 . -0.2) -2 e'-\tweak extra-offset #'(0 . -0.1) -3 |
        c'1^\tweak extra-offset #'(0 . -0.3) -1 |
        d'2-\tweak extra-offset #'(0 . -0.3) -2 e'-\tweak extra-offset #'(0 . -0.3) -3 |
        c'^\tweak extra-offset #'(0 . -0.5) -1 e'-\tweak extra-offset #'(0 . -0.4) -3 |
        g'-\tweak extra-offset #'(0 . -0.3) -5 f'-\tweak extra-offset #'(0 . -0.4) -4 |
        e'-\tweak extra-offset #'(0 . -0.5) -3 d'-\tweak extra-offset #'(0 . -0.7) -2 |
        c'1-\tweak extra-offset #'(-0.6 . -3.1) -1 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.52) (alignment-distances . (8.94))) \euterpes-bars "19.42 32.80 46.55 60.21 73.64 87.15 100.32 110.98" \euterpes-places "9.5 14.6 | 23 27.9 | 36.3 41.4 | 50.2 55.3 | 63.7 68.8 | 77 82.1 | 90.2 95.3 | 105.4" d'2-\tweak extra-offset #'(-0.4 . -0.5) -2 e'-\tweak extra-offset #'(-0.4 . -0.4) -3 |
        f'-4 d'-2 |
        e'-3 f'-4 |
        g'-5 e'-3 |
        d'-\tweak extra-offset #'(0 . -0.4) -2 e'-\tweak extra-offset #'(0 . -0.4) -3 |
        f'-\tweak extra-offset #'(0 . -0.4) -4 d'-\tweak extra-offset #'(0 . -0.5) -2 |
        c'-\tweak extra-offset #'(0 . -0.5) -1 e'-\tweak extra-offset #'(0 . -0.4) -3 |
        c'1-\tweak extra-offset #'(0 . -0.9) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c2-\tweak extra-offset #'(0 . -0.3) -5-\tweak extra-offset #'(-24 . -15.7) ^\markup \bold \fontsize #0.4 "Left Hand." e-\tweak extra-offset #'(-0.4 . -0.3) -3 |
        g1-\tweak extra-offset #'(0 . -0.3) -1 |
        c2-\tweak extra-offset #'(0 . -0.3) -5 e-\tweak extra-offset #'(0 . -0.3) -3 |
        g1-\tweak extra-offset #'(0 . -0.5) -1 |
        c-\tweak extra-offset #'(0 . -0.5) -5 |
        e2-\tweak extra-offset #'(0 . -0.5) -3 f-\tweak extra-offset #'(0 . -0.6) -2 |
        g-\tweak extra-offset #'(-0.4 . -0.7) -1 f-\tweak extra-offset #'(0 . -0.7) -2 |
        e1-\tweak extra-offset #'(0 . -0.8) -3 |
        } \repeat volta 2 { g-\tweak extra-offset #'(-0.4 . -0.5) -1 |
        g-\tweak extra-offset #'(0 . -0.5) -2 |
        c2-\tweak extra-offset #'(-0.4 . -0.5) -5 d^\tweak extra-offset #'(0 . -0.5) -4 |
        e-\tweak extra-offset #'(0 . -0.4) -3 c-\tweak extra-offset #'(0 . -0.5) -5 |
        g1-\tweak extra-offset #'(0 . -0.5) -1 |
        g-\tweak extra-offset #'(0 . -0.5) -2 |
        e2-\tweak extra-offset #'(0 . -0.5) -3 g-\tweak extra-offset #'(0 . -0.5) -1 |
        c1-\tweak extra-offset #'(0 . -0.5) -5 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
