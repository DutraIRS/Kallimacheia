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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 23, pages 12 and 13 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.09)

\paper {
  oddFooterMarkup = \markup \raise #8.1 \with-dimensions #'(0 . 0) #'(-8.1 . 0) \if \on-first-page \fill-line { \line { \hspace #0.1 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 12
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.01\mm
  two-sided = ##t
  inner-margin = 13.13\mm
  outer-margin = 14.06\mm
  binding-offset = 0\mm
  paper-height = 293.15\mm
  top-margin = 5.30\mm
  bottom-margin = 3\mm
  indent = 13.30\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "23." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 6/8 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.73) (alignment-distances . (8.19))) \euterpes-bars "27.05 46.67 66.40 86.11 106.12" \euterpes-places "9.1 11.9 14.7 17.6 20.6 23.3 | 29 31.9 34.9 37.6 40.6 43.3 | 48.5 51.3 54 56.9 59.8 62.5 | 68.3 71.2 73.9 76.8 79.7 82.4 | 88 90.6 93.4 96.4 99.2 101.9" c'4^\tweak extra-offset #'(0 . -0.7) -1(_\markup { \fontsize #1 \italic "legato il basso." } e'8^\tweak extra-offset #'(0 . -0.5) -2 g'4^\tweak extra-offset #'(0 . -0.4) -3 c''8^\tweak extra-offset #'(0 . -0.5) -5) |
        c''4^\tweak extra-offset #'(0 . -0.6) -4( a'8-\tweak extra-offset #'(0 . -0.5) -2 f'4-\tweak extra-offset #'(0 . -0.4) -1 a'8-\tweak extra-offset #'(0 . -0.4) -4 |
        g'4-\tweak extra-offset #'(0.4 . -0.5) -3 e'8-\tweak extra-offset #'(0.5 . -0.6) -2 c'4-\tweak extra-offset #'(0 . -0.9) -1 e'8-\tweak extra-offset #'(0 . -2.1) -3 |
        d'4-\tweak extra-offset #'(0 . -0.9) -2) d'8-\tweak extra-offset #'(-0.2 . -0.2) -1 d'4.-\tweak extra-offset #'(0.1 . -0.8) -2 |
        c'4-\tweak extra-offset #'(-0.1 . -0.9) -1( e'8 g'4 c''8) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.59) (alignment-distances . (7.92))) \euterpes-bars "25.67 46.47 68.25 92.42 114.04" \euterpes-places "7.1 10.1 13.2 16.4 19.2 22.2 | 28 31 34 37.1 40.1 43.1 | 49 52 55.1 58.2 61.2 64.2 | 73.4 76.5 79.5 82.6 85.7 88.7 | 94.8 97.8 100.9 104 107.1 110" c''4-\tweak extra-offset #'(0.1 . -0.7) -4( a'8-\tweak extra-offset #'(0 . -0.5) -2 f'4^\tweak extra-offset #'(0 . -0.6) -1 a'8-\tweak extra-offset #'(0 . -1.7) -4 |
        g'4-\tweak extra-offset #'(0 . -0.6) -3 e'8-\tweak extra-offset #'(0 . -0.6) -1 g'-\tweak extra-offset #'(0 . -1.0) -5 f'^\tweak extra-offset #'(0 . -1.2) -4 d'-\tweak extra-offset #'(0.4 . -1.5) -2 |
        c'4-\tweak extra-offset #'(0 . -0.9) -1) c'8-\tweak extra-offset #'(0.4 . -0.9) -2-. c'4.^\tweak extra-offset #'(0 . -0.9) -1 |
        } \repeat volta 2 { d'8-\tweak extra-offset #'(0.2 . -1.1) -2( e'-\tweak extra-offset #'(0.1 . -1.7) -3 f'^\tweak extra-offset #'(0.1 . -1.6) -4 f'-\tweak extra-offset #'(0 . -1.9) -3 e' d'^\tweak extra-offset #'(-0.2 . -0.9) -1 |
        e'-\tweak extra-offset #'(0.2 . -0.9) -2 f'^\tweak extra-offset #'(0.1 . -1.0) -3 g'-\tweak extra-offset #'(0.1 . -1.8) -4 g'4.-\tweak extra-offset #'(0.1 . -1.2) -3) |
        \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.83) (alignment-distances . (8.24))) \euterpes-bars "22.22 40.41 58.55 77.68 96.57 112.43" \euterpes-places "6.6 9.1 11.7 14.3 16.9 19.4 | 24.4 27 29.6 32.2 35 37.5 | 42.5 45.2 47.8 50.5 53.2 55.6 | 60.5 63.4 66 68.8 71.6 74.3 | 79.7 82.7 85.4 88.1 91 93.5 | 98.6 101.4 104 107.6" d'8^\tweak extra-offset #'(-0.5 . -1.2) -2( e'-\tweak extra-offset #'(-0.3 . -1.7) -3 f'^\tweak extra-offset #'(-0.3 . -1.6) -4 f'-\tweak extra-offset #'(-0.3 . -1.8) -3 e' d' |
        e'-\tweak extra-offset #'(-0.5 . -0.6) -2 f' g'^\tweak extra-offset #'(0.1 . -1.4) -4 g'4.-\tweak extra-offset #'(-0.2 . -0.9) -3) |
        c'4( e'8 g'4 c''8-\tweak extra-offset #'(0.1 . -0.3) -5) |
        c''-\tweak extra-offset #'(-0.3 . -0.4) -4( b' a' g'-\tweak extra-offset #'(0.3 . -0.2) -1 f'-\tweak extra-offset #'(0.5 . -0.2) -3 e'-\tweak extra-offset #'(0.9 . -0.3) -2 |
        g'4-\tweak extra-offset #'(-0.3 . -1.6) -5 e'8-\tweak extra-offset #'(0 . -0.3) -3 f'4^\tweak extra-offset #'(0.3 . -1.1) -4 d'8-\tweak extra-offset #'(0.1 . -0.9) -2 |
        c'4-\tweak extra-offset #'(0.1 . -0.3) -1) c'8-\tweak extra-offset #'(0.1 . -0.3) -2-. c'4.^\tweak extra-offset #'(0.5 . -0.3) -1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c8_\tweak extra-offset #'(0 . -0.6) -5 e_\tweak extra-offset #'(0 . -0.5) -3 g_\tweak extra-offset #'(0 . -0.3) -1 c e g |
        c f a c f a |
        c e g c e g |
        b,_\tweak extra-offset #'(0.1 . -0.9) -5 f_\tweak extra-offset #'(0.2 . -0.8) -2 g_\tweak extra-offset #'(0 . -0.7) -1 b, f g |
        c_\tweak extra-offset #'(0.1 . -1.0) -5 e g c e g |
        c f a c f a |
        c e g b,_\tweak extra-offset #'(0 . 1.0) -5 f_\tweak extra-offset #'(0 . -0.5) -2 g_\tweak extra-offset #'(0 . -0.6) -1 |
        c_\tweak extra-offset #'(0 . -0.9) -4 e g c e g |
        } \repeat volta 2 { b,_\tweak extra-offset #'(0.2 . -0.9) -5 d g b, d g |
        c_\tweak extra-offset #'(0.2 . -1.0) -4 e g c e g |
        b, d g b, d g |
        c e g c e g |
        c_\tweak extra-offset #'(-0.2 . -0.6) -4 e g c e g |
        c e g c e g |
        g,_\tweak extra-offset #'(-0.1 . 1.1) -5 c_\tweak extra-offset #'(-0.1 . -0.6) -2 e_\tweak extra-offset #'(0 . -0.3) -1 g,_\tweak extra-offset #'(0.6 . -0.4) -5 b,_\tweak extra-offset #'(0.5 . -0.5) -3 f_\tweak extra-offset #'(0.5 . -0.3) -1 |
        c_\tweak extra-offset #'(0.5 . -0.5) -4 e g c4. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
