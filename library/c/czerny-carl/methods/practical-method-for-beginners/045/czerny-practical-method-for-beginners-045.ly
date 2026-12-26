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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 45, page 23 of the print, 5 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \raise #9.60 \with-dimensions #'(0 . 0) #'(-9.60 . 0) \fill-line { \line { \hspace #-0.60 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 23
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.41\mm
  paper-height = 292.85\mm
  top-margin = 9.99\mm
  bottom-margin = 3\mm
  left-margin = 14.46\mm
  right-margin = 13.63\mm
  indent = 12.02\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "45." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #1.23 \once \override Score.MetronomeMark.extra-offset = #'(0.20 . 0.84) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.46) (alignment-distances . (10.75))) \euterpes-bars "25.67 39.41 55.69 72.15 87.99 103.75" \euterpes-places "12.5 15.5 17.5 20 23 | 27.9 30.9 33.7 36.9 | 42.4 45.35 47.8 49.9 53 | 57.9 61.8 65.6 69.4 | 74.5 77.2 79.5 82 85.2 | 90.3 93.2 95.4 97.8 101" \once \override DynamicLineSpanner.Y-offset = #-4.63 r8-\tweak extra-offset #'(0.33 . 0) \p \stemDown g16([ b] d'8)-. g'-. \stemNeutral |
        d'2-\tweak extra-offset #'(0 . -0.6) -2 |
        c'8\rest a16( d' fis'8)-\tweak extra-offset #'(0 . 0.6) \staccato a'-\tweak extra-offset #'(0 . 0.5) \staccato |
        d'2-\tweak extra-offset #'(0 . -0.5) -2 |
        c'8\rest b16( d' g'8)-\tweak extra-offset #'(0 . 0.4) \staccato b'-\tweak extra-offset #'(0 . 0.4) \staccato |
        r d'16( g' b'8)-\tweak extra-offset #'(0 . 0.5) \staccato d''-\tweak extra-offset #'(0 . 0.4) \staccato |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.67) (alignment-distances . (10.66))) \euterpes-bars "28.08 47.94 64.53 79.52 96.04 111.07" \euterpes-places "10.2 12.5 14.7 17 19.3 21.6 23.8 26 | 29.9 32.3 34.6 36.6 39.1 41.3 43.6 45.7 | 50.2 53.5 55.6 58.1 61.4 | 66.7 70.1 73.4 76.4 | 81.9 85.1 87.2 89.7 93 | 98.4 101.9 104.9 108.1" a'16-\tweak extra-offset #'(0 . -1.3) -2( b' c'' b' a' g'-1 fis'-\tweak extra-offset #'(0 . 0.1) -3 e'-\tweak extra-offset #'(0 . -0.5) -2 |
        d'-\tweak extra-offset #'(0 . -0.5) -1 e'-3 d'-\tweak extra-offset #'(0 . -0.5) -2 e'-3 d'-\tweak extra-offset #'(0 . -0.4) -2 c'-\tweak extra-offset #'(0 . -0.4) -1 b-\tweak extra-offset #'(0 . -2.5) -3 a-\tweak extra-offset #'(0 . -3.4) -2 |
        \stemDown b8-\tweak extra-offset #'(0 . -0.4) -3)-.[ g16( b] d'8)-. \stemNeutral g'-. |
        d'2^2 |
        r8 a16( d' fis'8)-\tweak extra-offset #'(0 . 0.4) \staccato a'-. |
        d'2-2 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.50) (alignment-distances . (10.82))) \euterpes-bars "26.00 44.59 64.14 75.66 94.46 111.12" \euterpes-places "10.5 13.2 15 18.1 20 21.9 24 | 27.7 29.8 32 34.1 36.3 38.4 40.5 42.6 | 46.5 48.7 51 53.1 55.5 57.5 60.4 62.3 | 66.33 70.13 | 81.5 84.7 86.7 89 91.9 | 97 100.25 104.4 108.4" r8 b'16-\tweak extra-offset #'(0 . -1.2) -3( d''-\tweak extra-offset #'(0 . -0.6) -5 cis'' b' a' g'^1 |
        fis'-\tweak extra-offset #'(0 . -0.1) -3 a' g' fis' e'-2 g' fis' e' |
        d'-\tweak extra-offset #'(0 . -0.4) -1 e' fis'-3 g'-1 a' b' cis'' d'' |
        d'4) r |
        } \repeat volta 2 { \once \override DynamicLineSpanner.Y-offset = #-5.51 <fis' d' c'! a>2-\tweak extra-offset #'(-0.5 . 0.2) \f |
        r8 <fis' d' c' a>[-\tweak extra-offset #'(0 . 0.6) \staccato <fis' d' c' a>-\tweak extra-offset #'(0 . 0.6) \staccato <fis' d' c' a>]-\tweak extra-offset #'(0 . 0.6) \staccato |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.01) (alignment-distances . (11.14))) \euterpes-bars "21.23 32.61 47.89 64.08 80.80 97.76 111.10" \euterpes-places "10.4 12.9 14.6 16.6 19.1 | 23.19 25.5 28.1 30.5 | 34.5 37.2 39.1 40.9 42.7 44.6 46.4 | 49.8 51.6 53.4 55.2 57 58.9 60.7 62.5 | 66 69 71.9 73.55 75.5 77.4 79.2 | 82.7 84.4 87.2 89.1 90.7 92.5 94.3 96.56 | 99.7 102 104.1 106.3 109" <g' d' b>2 |
        r8 <g' d' b>[-. <g' d' b>-. <g' d' b>]-. |
        <fis' d' a'>4-\tweak extra-offset #'(0 . 0.4) \staccato-- <d' c'' a'>-.-- |
        <g' d' b'>-\tweak extra-offset #'(0 . 0.5) \staccato-- <g' d' b'>-\tweak extra-offset #'(0 . 0.5) \staccato-- |
        <fis' d' a'>-- r |
        R2 |
        c'8\rest-\tweak extra-offset #'(-0.1 . -2.1) \p \stemDown g16([ b] d'8)-. \stemNeutral g'-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.75) (alignment-distances . (10.98))) \euterpes-bars "20.99 34.81 47.57 66.50 83.95 101.68 109.69" \euterpes-places "10.55 13.4 16.3 18.8 | 23.7 26 28 30 32.6 | 37.2 39.8 42.5 45.3 | 49.8 51.7 54.3 56.4 59 61 62.9 65 | 68.2 70.2 72.2 74.3 76.5 78.5 80.3 82.25 | 86 88.1 90.1 92 94.3 96 98.2 100.2 | 104.02 107.4" d'2-\tweak extra-offset #'(0 . -0.5) -2 |
        r8 e'16( g' c''8)-\tweak extra-offset #'(0 . 1) \staccato e''-\tweak extra-offset #'(0 . 0.9) \staccato |
        c''2-\tweak extra-offset #'(0 . 0.0) -3 |
        \once \override DynamicLineSpanner.Y-offset = #-5.71 b'16-\tweak extra-offset #'(0 . -1.0) -2(-\tweak extra-offset #'(-0.5 . 0.0) \f d''-\tweak extra-offset #'(0 . -0.5) -4 cis''-\tweak extra-offset #'(0 . -0.9) -3 d''-\tweak extra-offset #'(0 . -0.6) -5 c''! b' a' g'-1 |
        fis'-2 g'-1 a' b' c''-1 d'' e'' fis'' |
        \ottava #1 \set Staff.ottavation = "8" g''-\tweak extra-offset #'(0 . 0.0) -1 a'' b'' c''' d'''^\tweak extra-offset #'(0 . -0.9) -5 b''-\tweak extra-offset #'(0 . 0.0) -2 d'''-\tweak extra-offset #'(0 . -0.7) -4 b''-\tweak extra-offset #'(0 . -0.1) -2 |
        g''4^\tweak extra-offset #'(-0.1 . 0.0) -1) \ottava #0 r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \clef bass \key g \major \repeat volta 2 { <g,_\tweak extra-offset #'(0 . -0.6) -4 d b,>4 r |
          r8 <g,_\tweak extra-offset #'(-0.4 . -0.6) -4 d b,>[-\tweak extra-offset #'(0 . 0.5) \staccato <g, d b,>-\tweak extra-offset #'(0 . 0.6) \staccato <g, d b,>]-\tweak extra-offset #'(0 . 0.6) \staccato |
          <fis, d c>4 r |
          e,8\rest <fis, d c>[-\tweak extra-offset #'(0 . 0.5) \staccato <fis, d c>-\tweak extra-offset #'(0 . 0.5) \staccato <fis, d c>]-\tweak extra-offset #'(0 . 0.5) \staccato |
          <g,_\tweak extra-offset #'(-0.4 . 0) -4 d b,>4 r |
          <g,_\tweak extra-offset #'(-0.5 . 0) -4 d b,> r |
          <fis, d,_\tweak extra-offset #'(0 . -1.6) -5 a,> r |
          R2 |
          <g,_\tweak extra-offset #'(-0.4 . 0.0) -4 d b,>4 r |
          r8 <g,_4 d b,>[-\tweak extra-offset #'(0 . 0.5) \staccato <g, d b,>-\tweak extra-offset #'(0 . 0.5) \staccato <g, d b,>]-\tweak extra-offset #'(0 . 0.8) \staccato |
          <fis, d a,>4 r |
          r8 <fis, d a,>[-\tweak extra-offset #'(0 . 0.6) \staccato <fis, d a,>-\tweak extra-offset #'(0 . 0.4) \staccato <fis, d a,>] |
          <g, d b,>4 r |
          \clef treble <fis-\tweak extra-offset #'(0 . 0.7) -1 d-\tweak extra-offset #'(0 . 0.8) -2 a,-\tweak extra-offset #'(0 . 7.9) -5>8 r <g cis a,> r |
          <fis-\tweak extra-offset #'(0.4 . 1.1) -1 d-\tweak extra-offset #'(0.4 . 6.6) -2> r <fis d> r |
          <fis d>4 r |
          } \repeat volta 2 { \clef bass e,8\rest d,16( fis, a,8)-. d-\tweak extra-offset #'(0 . 0.5) \staccato |
          d,2 |
          r8 d,16( g, b,8)-\tweak extra-offset #'(0 . 0.6) \staccato d-\tweak extra-offset #'(0 . 0.7) \staccato |
          d,2 |
          r8 d,16^\tweak extra-offset #'(0 . -1.5) -4 e,( fis,-2 d,^\tweak extra-offset #'(0 . -1.9) -4 e, fis, |
          g,-\tweak extra-offset #'(0 . -1.4) -1 fis,-\tweak extra-offset #'(0 . -1.8) -2 e,-\tweak extra-offset #'(0 . -1.8) -3 d,^\tweak extra-offset #'(0 . -1.2) -1 c,_\tweak extra-offset #'(0 . 0.8) -2 b,,_3 a,,_4 g,,_\tweak extra-offset #'(0 . -0.6) -5 |
          d,8_\tweak extra-offset #'(0 . 0.8) -1)[ d,16_\tweak extra-offset #'(0 . 0.5) -2^( cis,_\tweak extra-offset #'(0 . 0.4) -3] d, cis, d, cis, |
          \stemUp d,_\tweak extra-offset #'(0 . 0.7) -2 e,_\tweak extra-offset #'(0.1 . 1.7) -1 c,!_\tweak extra-offset #'(0 . 0.5) -3 d,_\tweak extra-offset #'(0 . 0.7) -2 \stemNeutral b,,_4 c,_1 a,,_3 g,,_\tweak extra-offset #'(0.5 . 0.0) -2 |
          g,,4_4) r |
          r8 <g,_\tweak extra-offset #'(-0.8 . -0.5) -5 d b,>[-\tweak extra-offset #'(0 . 0.6) \staccato <g, d b,>-\tweak extra-offset #'(0 . 0.6) \staccato <g, d b,>]-\tweak extra-offset #'(0 . 0.6) \staccato |
          <e_\tweak extra-offset #'(-0.6 . 0.6) -1 c_\tweak extra-offset #'(-0.7 . 0.4) -2>2 |
          r8 <g, e, c,>[-. <g, e, c,>-. <g, e, c,>]-. |
          <g, d, b,> r <g, d, b,> e,\rest |
          <d, c a,> r <d, c a,> e,\rest |
          <g,^3 b,^1> r <g, b,> e,\rest |
          <g, b,>4 r |
          }
        }
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 4.6) } }
  \midi { }
}
