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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 41, page 21 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.8)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 21
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.59\mm
  paper-height = 293.1\mm
  top-margin = 8.10\mm
  bottom-margin = 3\mm
  left-margin = 11.01\mm
  right-margin = 15.42\mm
  indent = 12.96\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "41." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/8 \clef treble \key g \major \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.44) (alignment-distances . (10.10))) \euterpes-bars "23.10 35.86 48.54 61.11 74.93 88.65 102.92" \euterpes-places "12.2 14.4 16.1 17.8 19.8 21.7 | 24.9 26.9 28.8 30.7 32.5 34.4 | 37.6 39.7 41.5 43.4 45.1 47.1 | 50.4 52.3 54.2 56.2 58 59.8 | 63.1 65.2 67.2 69.3 71.1 73.3 | 76.7 78.9 80.7 82.8 84.8 87.1 | 90.6 92.6 94.7 96.9 98.9 101.3" d'4-\tweak extra-offset #'(0 . -0.5) -1( g'8-\tweak extra-offset #'(0 . -0.8) -3 |
        b'4-\tweak extra-offset #'(0 . -0.4) -5 g'8-\tweak extra-offset #'(0 . -0.2) -3 |
        fis'4-\tweak extra-offset #'(0 . 0.1) -2 c''8-\tweak extra-offset #'(0 . 0.0) -5) |
        c''-\tweak extra-offset #'(0 . 0) -5( a'^\tweak extra-offset #'(0 . 0.2) -4 fis'-\tweak extra-offset #'(0 . 0.2) -2 |
        d'4-\tweak extra-offset #'(0 . -0.1) -1 fis'8-\tweak extra-offset #'(0 . 0.2) -2 |
        a'4-\tweak extra-offset #'(0 . 0.4) -3 d''8^\tweak extra-offset #'(0 . -0.8) -5 |
        c''4.-\tweak extra-offset #'(0 . 0.3) -4 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.39) (alignment-distances . (10.34))) \euterpes-bars "19.48 31.80 43.91 54.98 66.32 79.04 91.45 102.82 108.95" \euterpes-places "10.1 11.7 13.4 15.1 16.7 18.3 | 21.3 23.1 25.8 27.6 29.1 30.7 | 33.6 35.3 38 39.8 41.3 42.8 | 45.7 47.4 49 50.7 52.2 53.9 | 57 58.7 60.4 62 63.5 65.2 | 68.3 70 71.6 73.2 74.9 76.5 | 80.9 82.7 85.2 86.9 88.5 90.1 | 93.5 95.1 96.6 98.4 99.8 101.5 | 105.4" b') |
        a'4^\tweak extra-offset #'(0.4 . 0.1) -2 a'8^\tweak extra-offset #'(0 . 0.2) -1-. |
        a'-\tweak extra-offset #'(0 . -0.3) -2( b'-\tweak extra-offset #'(0 . -0.5) -3 a'-\tweak extra-offset #'(0 . -0.4) -1) |
        a'4-\tweak extra-offset #'(0.4 . -0.6) -2( d''8) |
        b'4-\tweak extra-offset #'(0 . -0.4) -3( d''8) |
        fis'4-\tweak extra-offset #'(0.5 . -0.4) -2( a'8^\tweak extra-offset #'(0 . 0.1) -4) |
        a'-\tweak extra-offset #'(0.4 . -0.3) -5( g'^\tweak extra-offset #'(0 . 0.0) -4 e'-\tweak extra-offset #'(0.5 . 0.0) -2 |
        d'^\tweak extra-offset #'(0.4 . -0.1) -1)-. d'^\tweak extra-offset #'(0 . -0.1) -3-. d'-\tweak extra-offset #'(0.4 . 0) -2-. |
        d'4.-\tweak extra-offset #'(0 . -0.1) -1 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.07) (alignment-distances . (9.67))) \euterpes-bars "24.14 37.39 50.47 63.18 75.23 87.14 99.02 110.44" \euterpes-places "12.3 15.2 17 19 20.8 22.9 | 26.3 28.5 30.5 32.2 34.1 36.1 | 39.5 41.4 43.2 45.3 47.1 48.9 | 52.3 54.3 56.2 58.2 60 61.8 | 65.1 66.9 68.6 70.5 72.1 73.9 | 77.2 79 80.7 82.4 84.1 85.9 | 89.1 90.8 92.4 94.3 95.8 97.7 | 100.7 102.4 104.2 105.8 107.6 109.4" <fis'^\tweak extra-offset #'(0 . 0.1) -4 d' a>4 <fis' d' a>8-\tweak extra-offset #'(0 . 0.6) \staccato |
        <fis' d' a>4 <fis' d' a>8-\tweak extra-offset #'(0 . 0.5) \staccato |
        <g' d' b>4. |
        d'8-\tweak extra-offset #'(0 . -0.4) -1( g'-\tweak extra-offset #'(0 . -1.3) -2 b'-\tweak extra-offset #'(0 . -0.2) -4) |
        <d' c'' a'>4 <d' c'' a'>8-. |
        <g' d' b'-\tweak extra-offset #'(0 . 0.1) -4>4 <g' d' b'-\tweak extra-offset #'(0 . 0.2) -5>8-\tweak extra-offset #'(0 . 0.5) \staccato |
        <fis' d' a'-\tweak extra-offset #'(0.4 . -0.1) -4>4. |
        d'8^\tweak extra-offset #'(0 . -0.3) -1-. d'-\tweak extra-offset #'(0 . -0.2) -3-. d'-\tweak extra-offset #'(0.4 . -0.4) -2-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.56) (alignment-distances . (9.80))) \euterpes-bars "21.33 34.76 48.19 61.77 75.18 89.52 103.52 109.02" \euterpes-places "9.8 11.7 13.8 15.8 17.7 19.7 | 23.2 25.4 27.3 29.3 31.4 33.3 | 36.9 38.9 40.8 42.7 44.8 46.6 | 50.2 52.2 54.2 56.2 58.1 60.1 | 63.8 65.8 67.7 69.7 71.5 73.5 | 77.3 79.5 81.5 83.6 85.8 88 | 91.6 93.8 95.8 98 100 102 | 106" d'4-\tweak extra-offset #'(0 . -0.3) -1( g'8-\tweak extra-offset #'(0 . 0.0) -2 |
        b'4-\tweak extra-offset #'(0 . -1.2) -4 d''8-\tweak extra-offset #'(0 . -0.6) -5 |
        c''-\tweak extra-offset #'(0 . -1.0) -4 b' a'-\tweak extra-offset #'(0.4 . 0.1) -2 |
        g'-\tweak extra-offset #'(0 . -0.1) -1 fis'-\tweak extra-offset #'(0 . 0.1) -3 e'-\tweak extra-offset #'(0 . 0.0) -2 |
        d'4-\tweak extra-offset #'(0 . -0.3) -1 g'8-\tweak extra-offset #'(0 . 0.0) -2 |
        b'4-\tweak extra-offset #'(0 . -0.7) -5 a'8^\tweak extra-offset #'(0 . -0.9) -4 |
        g'-\tweak extra-offset #'(0.4 . -0.1) -3)-. g'-\tweak extra-offset #'(0 . -0.1) -2-. g'-\tweak extra-offset #'(0 . 0) -1-. |
        g'4.-\tweak extra-offset #'(0 . -0.1) -2 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key g \major \repeat volta 2 { g,16-\tweak extra-offset #'(0 . -0.3) -4 d b, d b, d |
        g, d b, d b, d |
        a,_\tweak extra-offset #'(-0.4 . 0.0) -4 d c d c d |
        a, d c d c d |
        fis,_\tweak extra-offset #'(-0.6 . -0.3) -4 d a, d a, d |
        fis, d a, d a, d |
        fis, d a, d a, d |
        g,_\tweak extra-offset #'(-0.5 . -0.4) -4 d b, d b, d |
        g,_\tweak extra-offset #'(-0.6 . -0.4) -5 e cis e cis e |
        g, e cis e cis e |
        fis,_\tweak extra-offset #'(-0.4 . -0.6) -4 d a, d a, d |
        g,_\tweak extra-offset #'(-0.5 . -0.6) -4 d b, d b, d |
        a,_\tweak extra-offset #'(0 . -0.2) -5 fis d fis d fis |
        \clef treble a, g cis g cis g |
        d_\tweak extra-offset #'(0.4 . 0.0) -4 a fis a fis a |
        d4. |
        } \clef bass \repeat volta 2 { d,16 c! a, c a, c |
        d, c a, c a, c |
        d, b, g, b, g, b, |
        d, b, g, b, g, b, |
        d, a, fis, a, fis, a, |
        d, b, g, b, g, b, |
        d, a, fis, a, fis, a, |
        d, a, fis, a, fis, a, |
        b,, g, d, g, d, g, |
        b,, g, d, g, d, g, |
        c,_\tweak extra-offset #'(-0.4 . -0.1) -4 a, e, a, e, a, |
        c, a, e, a, e, a, |
        d,_\tweak extra-offset #'(-0.5 . -0.3) -5 b, g, b, g, b, |
        d, c fis, c fis, c |
        g,-\tweak extra-offset #'(0 . -0.1) -4 d b, d b, d |
        g,4. |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 4.3) } }
  \midi { }
}
