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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 50, page 26 of the print, 3 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.46)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 26
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.43\mm
  paper-height = 292.89\mm
  top-margin = 5.89\mm
  bottom-margin = 3\mm
  left-margin = 15.49\mm
  right-margin = 10.83\mm
  indent = 13.46\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "50." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #0.46 \once \override Score.MetronomeMark.extra-offset = #'(-0.20 . -2.08) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . -0.60) (alignment-distances . (7.92))) \euterpes-bars "28.18 47.26 66.21 85.52 104.80" \euterpes-places "12 14.8 17.6 20.3 23.1 25.8 | 30.7 33.4 36.2 39 41.7 44.5 | 49.5 52.3 54.9 57.7 60.5 63.2 | 68.55 71.18 74.01 76.54 79.42 82.35 | 88.1 91 93.7 96.5 99.2 102" <fis'^\tweak extra-offset #'(-1.6 . -3.0) -3 a'^\tweak extra-offset #'(-1.6 . -3.2) -5>2.( |
        <g'-\tweak extra-offset #'(-1.5 . -1.2) -4 e'> |
        <fis'-\tweak extra-offset #'(0 . 1.4) -3 d'-\tweak extra-offset #'(0 . 7.4) -1>4)-. <fis' d'>-\tweak extra-offset #'(0 . 0.4) \staccato <fis' d'>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <e'-\tweak extra-offset #'(0.2 . 1.4) -4 cis'-\tweak extra-offset #'(0.2 . 6.2) -2> r r |
        <g'^\tweak extra-offset #'(0 . -0.9) -4 e'^\tweak extra-offset #'(0 . -0.9) -2>2.( |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.77) (alignment-distances . (10.16))) \euterpes-bars "26.74 47.96 68.67 91.57 112.32" \euterpes-places "8.9 11.9 14.9 17.8 20.9 24 | 30.4 33.4 36.4 39.4 42.3 45.3 | 51.25 54.36 57.37 60.28 63.24 66.25 | 74.1 77.1 80 83 86 89 | 94.4 97.5 100.3 103.2 106.3 109.4" <fis'^3 d'^1>) |
        <g e'-5 a>4-. <g e' a>-. <g e' a>-. |
        <fis d' a> r r |
        } \repeat volta 2 { <e'-\tweak extra-offset #'(0 . 0.7) -3 cis'-\tweak extra-offset #'(0 . 7.5) -2>8(-\tweak extra-offset #'(-1.7 . 2.0) \p a <e' cis'> a <e' cis'> a |
        <fis'^\tweak extra-offset #'(0 . -0.5) -4 d'^2> a <fis'-\tweak extra-offset #'(0 . 8.3) -3 a'-\tweak extra-offset #'(0 . 0.5) -5> a <fis'-\tweak extra-offset #'(0 . 0) -4 d'-\tweak extra-offset #'(0 . 7.4) -2> a) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.64) (alignment-distances . (9.30))) \euterpes-bars "23.71 40.81 57.70 74.96 94.31 110.69" \euterpes-places "8.8 11.3 13.8 16.3 18.9 21.2 | 26.2 28.6 31.2 33.7 36.2 38.6 | 43.1 45.7 48.3 50.7 53.2 55.8 | 60.1 62.7 65.3 67.6 70.1 72.6 | 78.2 80.9 83.9 86.5 89.5 92.1 | 97.35 99.74 102.08 104.56 106.61 109.14" <e'-\tweak extra-offset #'(0 . 0.6) -3 cis'-\tweak extra-offset #'(0 . 7.3) -2>( a <e' cis'> a <e' cis'> a |
        <fis'^4 d'^2> a <fis'-\tweak extra-offset #'(0 . 8.9) -3 a'-\tweak extra-offset #'(0 . 1) -5> a <fis'^\tweak extra-offset #'(0 . -1.2) -4 d'^\tweak extra-offset #'(0 . -1.0) -2> a^\tweak extra-offset #'(0 . -2.0) -1) |
        b^\tweak extra-offset #'(0 . -1.5) -2( d'-1 g'-2 b'-\tweak extra-offset #'(0 . -0.9) -3 d''-5 b'-\tweak extra-offset #'(0 . -1) -3 |
        a'-\tweak extra-offset #'(0.5 . 0.0) -2 d''-\tweak extra-offset #'(0 . -0.4) -5 cis'' d'' a'-3 fis'-2 |
        e'-1 a'^\tweak extra-offset #'(0 . -0.3) -4 gis'-3 a'-\tweak extra-offset #'(0 . -1.4) -5 g'!-4 e'-2 |
        d'-\tweak extra-offset #'(0 . -0.7) -1[ fis'-\tweak extra-offset #'(0.3 . -0.4) -3 a'-\tweak extra-offset #'(0.1 . -0.8) -5 fis'] d') r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key d \major \repeat volta 2 { d,8-\tweak extra-offset #'(0 . -1.0) -5( e, fis, g, a,-\tweak extra-offset #'(0 . -0.3) -1 b,-\tweak extra-offset #'(0 . -0.2) -3 |
        cis-\tweak extra-offset #'(0 . 0) -2 b, cis a,^\tweak extra-offset #'(0 . -1.3) -4 b, cis |
        d cis d a, fis, d,-\tweak extra-offset #'(0 . -1.0) -5 |
        a,-\tweak extra-offset #'(0 . -1.3) -1[ e,-\tweak extra-offset #'(0.4 . -1.9) -2 cis,^\tweak extra-offset #'(0 . -2.6) -3 e,-\tweak extra-offset #'(0 . -1.5) -2] a,,-\tweak extra-offset #'(0 . -0.4) -5) e,\rest |
        a,,-\tweak extra-offset #'(-0.5 . -0.8) -5( b,, cis, a,, b,, cis, |
        d,^\tweak extra-offset #'(0 . -1.4) -2 e,-\tweak extra-offset #'(0 . -0.7) -1 fis,^\tweak extra-offset #'(0 . -0.9) -4 g, a, b, |
        cis-2 b, cis a,-4 b, cis |
        d[ a,-\tweak extra-offset #'(0.2 . -0.2) -2 fis,^\tweak extra-offset #'(0 . -0.4) -3 a,-\tweak extra-offset #'(-0.2 . -1.4) -1] d,) r |
        } \repeat volta 2 { <e^\tweak extra-offset #'(-1.7 . -2.3) -2 a,_\tweak extra-offset #'(-1.7 . 4.7) -5>4-\tweak extra-offset #'(0 . 0.5) \staccato <e a,>-\tweak extra-offset #'(0 . 0.5) \staccato <e a,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <fis-\tweak extra-offset #'(-1.8 . -1.7) -1 d-\tweak extra-offset #'(-1.8 . 5.9) -3>2. |
        <e a,>4-. <e a,>-. <e a,>-. |
        <fis d>2. |
        <g,_\tweak extra-offset #'(0 . 0.7) -4 d b,>4-\tweak extra-offset #'(0 . 0.6) \staccato <g, d b,>-\tweak extra-offset #'(0 . 0.5) \staccato <g, d b,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <fis, d a,>2. |
        <g^\tweak extra-offset #'(-1.8 . -2.2) -1 cis a,_\tweak extra-offset #'(-1.5 . 5.6) -3>4-. <g cis a,>-. <g cis a,>-. |
        <fis^\tweak extra-offset #'(-1.7 . -1.7) -1 d_\tweak extra-offset #'(-1.5 . 5.9) -2>2 r4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.2) } }
  \midi { }
}
