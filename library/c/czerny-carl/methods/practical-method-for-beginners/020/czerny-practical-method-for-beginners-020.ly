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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 20, page 11 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.32)

\paper {
  oddFooterMarkup = \markup \raise #8.95 \with-dimensions #'(0 . 0) #'(-8.95 . 0) \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 11
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.4\mm
  paper-height = 292.84\mm
  top-margin = 9.99\mm
  bottom-margin = 3\mm
  left-margin = 15.99\mm
  right-margin = 12.44\mm
  indent = 13.2\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "20." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.71) (alignment-distances . (8.98))) \euterpes-bars "26.91 46.12 65.54 84.72 104.45" \euterpes-places "9.2 11.4 13.4 15.8 17.8 20.1 22 24.3 | 28.8 30.9 33 35 37.2 39.4 41.5 43.7 | 48 50.1 52.2 54.4 56.4 58.7 60.7 62.9 | 67.3 69.3 71.5 73.6 75.9 78.1 80.3 82.2 | 86.5 88.6 90.6 92.8 94.9 97.1 99.2 101.4" c'4-\tweak extra-offset #'(0 . -0.5) -1( e'-\tweak extra-offset #'(0 . -1.3) -2 g'-\tweak extra-offset #'(0 . -1.1) -3 c''-5 |
        b'8-\tweak extra-offset #'(0 . -0.8) -4 g'-2 a' b' c''4 g') |
        e'-\tweak extra-offset #'(0 . -0.5) -1( e'-\tweak extra-offset #'(0 . -1.3) -2 e'-1 g'^\tweak extra-offset #'(0 . -1.0) -4 |
        a'8-5 g' f' e' d'2-\tweak extra-offset #'(0 . -0.5) -1) |
        c'4-\tweak extra-offset #'(0 . -0.5) -1( e'-\tweak extra-offset #'(0 . -1.3) -2 g'-\tweak extra-offset #'(0 . -1.4) -3 c'' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.51) (alignment-distances . (8.90))) \euterpes-bars "25.05 46.05 67.32 91.25 112.29" \euterpes-places "6.1 8.5 10.9 13.1 15.5 17.9 20.3 22.6 | 27 29.3 31.6 34 36.4 38.8 41.1 43.4 | 48 50.3 52.7 55 57.5 59.7 62.1 64.4 | 72.4 74.6 77.1 79.4 81.6 83.9 86.2 88.5 | 93.5 95.7 98 100.3 102.5 104.9 107.1 109.5" b'8^\tweak extra-offset #'(0 . -1.0) -4 g' a' b' c''4 g'^\tweak extra-offset #'(0 . -1.3) -2) |
        e'8^1( g'-2 c''-5 b'-\tweak extra-offset #'(0 . -0.6) -4 a'-\tweak extra-offset #'(0 . -1.2) -3 g'-2 f'^1 e'-\tweak extra-offset #'(0 . -0.4) -2 |
        e'4-3 d' c'2) |
        } \repeat volta 2 { d'4-\tweak extra-offset #'(0 . -1.2) -3( d'-\tweak extra-offset #'(0 . -0.5) -2 d'-\tweak extra-offset #'(0 . -0.5) -1 f'-3 |
        e'8-\tweak extra-offset #'(0 . -0.4) -1 g'-2 c''-\tweak extra-offset #'(0 . -0.4) -5 b'^\tweak extra-offset #'(0 . -0.8) -4 a'-\tweak extra-offset #'(0 . -1) -3 g'-2 f'-\tweak extra-offset #'(0 . -0.4) -1 e'-\tweak extra-offset #'(0 . -0.5) -2) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.22) (alignment-distances . (8.85))) \euterpes-bars "22.47 40.62 59.13 77.17 95.45 110.73" \euterpes-places "6.1 8.3 10.3 12.3 14.3 16.4 18.5 20.5 | 24.4 26.4 28.4 30.5 32.6 34.5 36.6 38.5 | 42.6 44.7 46.7 48.8 50.9 52.9 54.9 56.9 | 60.9 63 64.9 67 69 71 73 75 | 78.9 80.8 82.9 84.9 87 89 91.1 93.2 | 97.5 99.6 101.5 103.7 106.4" d'4-\tweak extra-offset #'(0 . -1.4) -1( d'-\tweak extra-offset #'(0 . -0.7) -2 d'-\tweak extra-offset #'(0 . -0.5) -1 f'-3 |
        e'8-1 g'-2 c''-5 b' a' g' f'-1 e'-2) |
        f'-\tweak extra-offset #'(0 . -0.8) -3( c'-\tweak extra-offset #'(0 . -0.5) -1 f'-2 a'^\tweak extra-offset #'(0 . -1.1) -4 c''-5 a'-\tweak extra-offset #'(0 . -1.1) -3 c''-5 a'-\tweak extra-offset #'(0 . -1.2) -3 |
        g'4-\tweak extra-offset #'(0 . -1.2) -2 e'-\tweak extra-offset #'(0 . -0.5) -1) g'8-\tweak extra-offset #'(0 . -0.6) -4( f' e' d'-\tweak extra-offset #'(0 . -0.5) -1 |
        f'^\tweak extra-offset #'(0 . -1.8) -4 e' d' c'^\tweak extra-offset #'(0 . -2.2) -1 e'4-\tweak extra-offset #'(0 . -1.8) -3 d' |
        c'1) |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { c8_\tweak extra-offset #'(0 . -0.6) -5 g_1 e_\tweak extra-offset #'(0 . -0.6) -3 g_1 c g e g |
        d_4 g_1 f_2 g_1 c_\tweak extra-offset #'(0 . -0.5) -5 g e g |
        c g e g c g e g |
        g,_\tweak extra-offset #'(0 . -0.6) -5 e_\tweak extra-offset #'(0 . -0.5) -1 c_\tweak extra-offset #'(0 . -0.6) -2 e_\tweak extra-offset #'(0 . -0.5) -1 g,_\tweak extra-offset #'(0 . -0.6) -5 d_\tweak extra-offset #'(0 . -0.4) -1 b,_\tweak extra-offset #'(0 . -0.7) -3 d_\tweak extra-offset #'(0 . -0.4) -1 |
        c_\tweak extra-offset #'(0 . -0.6) -4 g e g c g e g |
        d_\tweak extra-offset #'(0 . -0.6) -4 g f g c g e g |
        g,_\tweak extra-offset #'(0 . -0.5) -5 e_\tweak extra-offset #'(0 . -0.4) -1 c_\tweak extra-offset #'(0 . -0.5) -2 e_\tweak extra-offset #'(0 . -0.4) -1 g, e c e |
        g,_\tweak extra-offset #'(0 . -0.6) -5 f_1 b,_\tweak extra-offset #'(0 . -0.6) -3 f_1 c_\tweak extra-offset #'(0 . -0.5) -4 g_1 e_\tweak extra-offset #'(0 . -0.5) -2 g_1 |
        } \repeat volta 2 { b,_\tweak extra-offset #'(0 . -0.8) -5 g d g b, g d g |
        c_\tweak extra-offset #'(0 . -0.7) -4 g_\tweak extra-offset #'(0 . -0.4) -1 e_\tweak extra-offset #'(0 . -0.8) -2 g_\tweak extra-offset #'(0 . -0.4) -1 c g e g |
        b, g d g b, g d g |
        c g e g c g e g |
        c_\tweak extra-offset #'(0 . -0.6) -5 a_1 f_2 a_1 c a f a |
        c_\tweak extra-offset #'(0 . -0.6) -5 g_1 e_\tweak extra-offset #'(0 . -0.5) -3 g_1 f,_\tweak extra-offset #'(0 . -0.6) -5 d_\tweak extra-offset #'(0 . -0.5) -1 a,_\tweak extra-offset #'(0 . -0.7) -3 d_\tweak extra-offset #'(0 . -0.5) -1 |
        g,_\tweak extra-offset #'(0 . -0.7) -5 e_\tweak extra-offset #'(0 . -0.4) -1 c_\tweak extra-offset #'(0 . -0.7) -2 e_\tweak extra-offset #'(0 . -0.4) -1 g,_\tweak extra-offset #'(0 . -0.4) -5 f_\tweak extra-offset #'(0 . -0.4) -1 b,_\tweak extra-offset #'(0 . -0.7) -3 f_\tweak extra-offset #'(0 . -0.5) -1 |
        c_\tweak extra-offset #'(0 . -0.8) -4 g_\tweak extra-offset #'(0 . -0.5) -1 e_\tweak extra-offset #'(0 . -0.8) -2 g_\tweak extra-offset #'(0 . -0.4) -1 c2_\tweak extra-offset #'(0 . -0.9) -4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
