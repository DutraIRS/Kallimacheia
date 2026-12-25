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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 28, pages 14 and 15 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.38)

\paper {
  oddFooterMarkup = \markup \raise #9.5 \with-dimensions #'(0 . 0) #'(-9.5 . 0) \if \on-first-page \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 14
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 213.08\mm
  two-sided = ##t
  inner-margin = 9.49\mm
  outer-margin = 11.77\mm
  binding-offset = 0\mm
  paper-height = 292.94\mm
  indent = 11.43\mm
  top-margin = 6.16\mm
  bottom-margin = 3\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "28." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.36) (alignment-distances . (9.29))) \euterpes-bars "31.65 55.64 81.17 106.24" \euterpes-places "9.9 13 15.5 18.1 21.2 23.9 26.5 29.4 | 34.2 37.1 39.7 42.5 45.1 47.9 50.5 53.3 | 58.3 61.2 63.9 66.9 69.9 73.2 76 78.8 | 83.9 86.8 89.4 92.2 95 97.7 100.8 103.6" g'4^\tweak extra-offset #'(0 . 0.1) -1( e''8-\tweak extra-offset #'(0 . -0.4) -5 c''-\tweak extra-offset #'(0 . -1.1) -3 g'4^\tweak extra-offset #'(0 . -1.3) -1)-. g'^\tweak extra-offset #'(0 . 0.2) -2-. |
        g'-\tweak extra-offset #'(0 . -0.1) -1( e''8 c'' g'4^\tweak extra-offset #'(0 . -1.3) -1)-. g'-\tweak extra-offset #'(0 . 0.0) -2-. |
        f'-\tweak extra-offset #'(0 . 0.0) -1-. d''-\tweak extra-offset #'(0 . 0.0) -5-. e'^\tweak extra-offset #'(0 . -0.3) -1-. c''-\tweak extra-offset #'(0 . 0.2) -5-. |
        d'-\tweak extra-offset #'(0 . -0.3) -1-. b'^\tweak extra-offset #'(0 . -0.1) -4-. <e' c''>2 |
        \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.59) (alignment-distances . (8.14))) \euterpes-bars "31.85 59.19 85.78 112.26" \euterpes-places "6.7 9.9 13.2 16.4 19.6 22.8 25.9 28.9 | 34.1 37.5 40.5 43.8 46.9 50.3 53.2 56.4 | 61.6 64.9 67.8 71.1 74 77.2 80 83.1 | 88.4 91.5 94.3 97.3 100.5 103.7 106.6 109.5" g'4( e''8 c'' g'4-\tweak extra-offset #'(-0.3 . -1.1) -1)-. g'^\tweak extra-offset #'(-0.4 . 0.1) -2-. |
        g'-\tweak extra-offset #'(-0.4 . 0.2) -1( e''8 c'' g'4)-. g'-\tweak extra-offset #'(0 . 0.2) -2 |
        f'-\tweak extra-offset #'(0 . 0.3) -1-. d''-\tweak extra-offset #'(0 . 0.8) \staccato e'-. c''-\tweak extra-offset #'(0 . 0.6) \staccato |
        d'-. b'-\tweak extra-offset #'(0.1 . 0.4) -4-\tweak extra-offset #'(0 . 0.5) \staccato <e' c''>2 |
        \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.67) (alignment-distances . (8.05))) \euterpes-bars "34.79 61.81 87.18 112.93" \euterpes-places "10.5 13.9 16.7 20 23 26.1 29 32.2 | 37.5 40.7 43.7 46.8 49.7 52.9 56.1 58.9 | 64.1 67 69.7 72.7 75.6 78.7 81.6 84.5 | 89.7 92.7 95.4 98.4 101.3 104.4 107.1 110.2" g'4-\tweak extra-offset #'(-0.5 . -1.0) -1( b'8^\tweak extra-offset #'(0 . 0.5) -2 d''-\tweak extra-offset #'(-0.2 . 0.5) -3 f''4-\tweak extra-offset #'(-0.1 . 0) -5)-. f''-\tweak extra-offset #'(0 . 0.4) -4-\tweak extra-offset #'(0 . 0.4) \staccato |
        e''-\tweak extra-offset #'(0 . 0.2) -3-. g''-\tweak extra-offset #'(0 . 0.4) -5-\tweak extra-offset #'(0 . 0.4) \staccato c''2-\tweak extra-offset #'(0 . 0.3) -2 |
        g'4( b'8 d'' f''4)-\tweak extra-offset #'(0 . 0.4) \staccato f''-\tweak extra-offset #'(0.1 . 0.3) -4-. |
        e''^\tweak extra-offset #'(0 . 0.5) -3-. g''^\tweak extra-offset #'(0.3 . 0.4) -5-. c''2^\tweak extra-offset #'(0.4 . 0.3) -2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.84) (alignment-distances . (8.18))) \euterpes-bars "32.81 61.89 91.02 111.08" \euterpes-places "6.9 10.1 13.5 16.9 20.2 23.5 26.7 30.1 | 35.8 39.1 42.5 45.6 49 52.5 55.7 59.1 | 65 68.2 71.5 74.9 78.3 81.7 84.8 88.1 | 93.7 96.9 99.9 103.2 106.6" g'4( e''8 c'' g'4-\tweak extra-offset #'(-0.6 . -1.4) -1)-. g'-\tweak extra-offset #'(0 . 0.1) -2-. |
        g'-\tweak extra-offset #'(0 . 0.1) -1-. e''8 c'' g'4-. g'-\tweak extra-offset #'(-0.1 . 0.1) -2-. |
        f'-\tweak extra-offset #'(-0.4 . 0.2) -1-. d''-\tweak extra-offset #'(0 . 0.5) \staccato e'-. c''-\tweak extra-offset #'(0 . 0.6) \staccato |
        d'-. b'^\tweak extra-offset #'(-0.1 . 0.4) -4-. <e' c''>2 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble c8_\tweak extra-offset #'(0 . -0.3) -4 g_\tweak extra-offset #'(0 . 0.2) -1 e_\tweak extra-offset #'(0 . -0.2) -2 g_\tweak extra-offset #'(0 . 0.1) -1 c g e g |
        c g e g c g e g |
        b,_\tweak extra-offset #'(0 . -0.5) -5 g_\tweak extra-offset #'(0 . 0.2) -1 d_\tweak extra-offset #'(0 . -0.2) -3 g_\tweak extra-offset #'(0 . -0.1) -1 c_\tweak extra-offset #'(0 . -0.3) -4 g e g |
        g,_\tweak extra-offset #'(0 . -0.9) -5 f d f c_\tweak extra-offset #'(0 . -0.5) -4 g e g |
        c g e g c g e g |
        c g e g c g e g |
        b,_\tweak extra-offset #'(0 . -0.5) -5 g d g c_\tweak extra-offset #'(0 . -0.3) -4 g e g |
        g, f d f c_\tweak extra-offset #'(0 . -0.5) -4 g e g |
        \repeat volta 2 { b,_\tweak extra-offset #'(0 . -0.7) -5 g d g b, g d g |
        c_\tweak extra-offset #'(0 . -0.7) -4 g e g c g e g |
        b, g d g b, g d g |
        c_\tweak extra-offset #'(0.2 . -0.4) -4 g e g c g e g |
        c g e g c g e g |
        c g e g c g e g |
        b,_\tweak extra-offset #'(-0.1 . -0.7) -5 g d g c_\tweak extra-offset #'(0.1 . -0.5) -4 g e g |
        g, f d f <e c>2 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
