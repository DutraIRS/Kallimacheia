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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 97, pages 54 and 55 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.55)

\paper {
  oddFooterMarkup = \markup \raise #8.16 \with-dimensions #'(0 . 0) #'(-8.16 . 0) \if \on-first-page \fill-line { \line { \hspace #0.30 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 54
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 217.67\mm
  paper-height = 293.03\mm
  top-margin = 5.82\mm
  bottom-margin = 3\mm
  two-sided = ##t
  inner-margin = 9.49\mm
  outer-margin = 13.38\mm
  binding-offset = 0\mm
  indent = 15.24\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #82.2
}


\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "97." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #1.28 \once \override Score.MetronomeMark.extra-offset = #'(0.30 . 1.27) \tempo "Allegretto vivace." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.95) (alignment-distances . (9.14))) \euterpes-bars "33.12 60.45 84.95 104.39" \euterpes-places "14.5 18.24 25.8 29.37 | 37.12 40.87 44.47 46.87 49.17 51.77 55.67 58.07 | 62.67 66.27 69.77 72.37 75.07 77.37 79.96 82.46 | 87.74 91.89 95.64 99.54" \grace { g32-\tweak extra-offset #'(0.6 . 0) _\markup \draw-line #'(2.8 . -8.2)_\( b d' } g'8-.\)-\tweak extra-offset #'(-2.4 . -0.6) \f r \grace { b32-\tweak extra-offset #'(0 . 0) _\markup \draw-line #'(3.7 . -9.5)_\( d' g' } b'8-.\) r |
        \grace { d'32-\tweak extra-offset #'(0.6 . 0) _\markup \draw-line #'(2.7 . -10.9)_\( g' b' } d''4-\tweak extra-offset #'(0 . 0.5) -5\)-\tweak extra-offset #'(-0.9 . 0.1) \f \once \omit TupletBracket \tuplet 3/2 { cis''16-\tweak extra-offset #'(0 . -0.7) -2([ d'' e''] } \once \omit TupletBracket \tuplet 3/2 { d''[ c''! b'-1] } |
        c''8-\tweak extra-offset #'(0 . -0.4) -4 a'-\tweak extra-offset #'(0 . -0.8) -2) \once \omit TupletBracket \tuplet 3/2 { b'16-\tweak extra-offset #'(0 . -1.0) -2([ c'' d'' } \once \omit TupletBracket \tuplet 3/2 { c'' b' a'] } |
        b'8-\tweak extra-offset #'(0 . -0.7) -4)-. g'-\tweak extra-offset #'(0 . -0.5) -2-. d'-\tweak extra-offset #'(0 . -0.6) -1-. b-\tweak extra-offset #'(0 . -0.9) -2-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.43) (alignment-distances . (9.17))) \euterpes-bars "31.10 60.19 94.06 111.51" \euterpes-places "12 16 23.8 27.6 | 36.3 39.8 43.8 46.8 49.5 52.1 54.9 57.7 | 62.5 65.15 67.8 70.6 73.3 76 78.6 81.3 84.1 86.5 89.4 92 | 96.8 100.77 104.65 108.77" \grace { g32-\tweak extra-offset #'(0.6 . 0) _\markup \draw-line #'(2.8 . -8.3)_\( b d' } g'8-.->\) r \grace { b32-\tweak extra-offset #'(0 . 0) _\markup \draw-line #'(3.5 . -9.9)_\( d' g' } b'8-.->\) r |
        \ottava #1 \set Staff.ottavation = "8" \grace { d'32-\tweak extra-offset #'(0.6 . 0) _\markup \draw-line #'(2.7 . -7.6)_\( g' b' } d''4-5-.\)-\tweak extra-offset #'(-0.9 . -0.7) \f \once \omit TupletBracket \tuplet 3/2 { d''16-1([ e'' fis'' } \once \omit TupletBracket \tuplet 3/2 { g''-1 a'' b''] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c'''-\tweak extra-offset #'(0 . -0.7) -4[ d''' c''' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b'' a'' g''-\tweak extra-offset #'(0 . -0.4) -1] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis''-\tweak extra-offset #'(0 . -0.4) -4[ e'' d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c''-\tweak extra-offset #'(0 . -1.4) -1 b'-\tweak extra-offset #'(0 . -1.7) -3 a'] } |
        g'8^\tweak extra-offset #'(-0.1 . -0.2) -1)_. b'^\tweak extra-offset #'(0.1 . -0.9) -4_. g'^2_. \ottava #0 r |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.87) (alignment-distances . (9.39))) \euterpes-bars "31.31 53.98 83.07 113.07" \euterpes-places "11 14 16.2 18.4 21.4 24.2 26.4 28.5 | 33.3 36.4 38.3 40.7 43.7 46.7 48.9 51.1 | 56.5 58.8 60.9 63 65.3 67.7 69.6 72 74.2 76.3 78.5 80.8 | 85.2 87.4 89.6 91.8 94.3 96.3 98.5 100.8 102.9 105.6 108 110.4" \ottava #1 \set Staff.ottavation = "8" \once \omit TupletBracket \tuplet 3/2 { d'16_\tweak extra-offset #'(0 . 0.5) -3-\tweak extra-offset #'(-1.7 . 2.0) \p_([ cis' e'_\tweak extra-offset #'(0 . -0.4) -4] } d'8_\tweak extra-offset #'(0 . 0.5) -1)_. \once \omit TupletBracket \tuplet 3/2 { d''16-\tweak extra-offset #'(0 . -1.2) -3([ cis'' e''] } d''8-\tweak extra-offset #'(0 . -0.4) -1)-. |
        \once \omit TupletBracket \tuplet 3/2 { d'''16-\tweak extra-offset #'(0 . -0.7) -3([ cis''' e'''] } d'''8-\tweak extra-offset #'(0 . -0.9) -1)-. \once \omit TupletBracket \tuplet 3/2 { d''16-\tweak extra-offset #'(0 . -1.0) -3([ cis'' e''] } d''8-1)-. |
        \once \omit TupletBracket \tuplet 3/2 { c'''!16-3([ b''-\tweak extra-offset #'(0 . -1.3) -2 d'''-\tweak extra-offset #'(0 . -0.4) -5 } \once \omit TupletBracket \tuplet 3/2 { c'''-\tweak extra-offset #'(0 . -1.1) -4 b'' a''] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g''-1[ fis''-3 e'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'' e'' fis''] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g''-\tweak extra-offset #'(0 . -0.4) -5[ fis'' e'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'' c''-\tweak extra-offset #'(0 . -0.7) -1 b'-\tweak extra-offset #'(0 . -1.6) -3] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'[ g'_1 fis'_\tweak extra-offset #'(0 . -0.9) -2 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'_\tweak extra-offset #'(0 . -0.5) -3 b'_\tweak extra-offset #'(0 . 0.5) -5 g'_\tweak extra-offset #'(0 . -0.5) -3)] } |
        \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.35) (alignment-distances . (10.36))) \euterpes-bars "31.42 56.23 86.86 111.06" \euterpes-places "8.6 14.07 14.59 16.5 20.2 23.2 25.4 28.2 | 33 36.2 38.6 41.1 44.4 47.7 50.3 52.7 | 58.4 60.8 63.1 65.5 67.8 70.1 72.5 74.7 77.2 79.6 81.8 84.3 | 88.71 91.07 93.33 95.69 98.14 100.5 102.66 107.2" \once \omit TupletBracket \tuplet 3/2 { d'16_\tweak extra-offset #'(0 . -0.2) -1-\tweak extra-offset #'(-2.2 . 0.3) \f_([ cis'_\tweak extra-offset #'(-2.2 . 0.3) -2 e'_\tweak extra-offset #'(-0.4 . -1.1) -4] } d'8_\tweak extra-offset #'(0 . -0.5) -3)_. \once \omit TupletBracket \tuplet 3/2 { d''16-\tweak extra-offset #'(0 . -2.1) -3([ cis'' e''] } d''8-\tweak extra-offset #'(-0.4 . -0.9) -1)-. |
        \once \omit TupletBracket \tuplet 3/2 { d'''16-\tweak extra-offset #'(0 . -1.3) -3([ cis''' e'''] } d'''8-\tweak extra-offset #'(0 . -0.3) -1)-. \once \omit TupletBracket \tuplet 3/2 { d''16-\tweak extra-offset #'(0 . -1.7) -3([ cis'' e''] } d''8-\tweak extra-offset #'(0 . -0.8) -1)-. |
        \once \omit TupletBracket \tuplet 3/2 { c'''!16-\tweak extra-offset #'(0 . -0.6) -3([ d'''-\tweak extra-offset #'(0 . -0.6) -5 c'''-\tweak extra-offset #'(0 . -1.5) -4 } \once \omit TupletBracket \tuplet 3/2 { a'' fis'' d''-\tweak extra-offset #'(0 . -0.3) -1] } \ottava #0 \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { c''-\tweak extra-offset #'(0 . 0.0) -4[ a' fis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'-\tweak extra-offset #'(0 . -0.3) -1 c'-\tweak extra-offset #'(0 . -1.3) -4 a-\tweak extra-offset #'(0 . -2.3) -2] } |
        \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g-\tweak extra-offset #'(0 . -2.2) -1[ b-\tweak extra-offset #'(0 . -1.1) -2 d'-\tweak extra-offset #'(0 . -0.3) -3 } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { g'-\tweak extra-offset #'(0 . 0) -1 b' d''] } g''8) r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key g \major \repeat volta 2 { g,,8^. <g,_\tweak extra-offset #'(0 . 3.9) -4 b, d>-. g,,^. <g, b, d>-. |
        g,,^. <g, b, d>-. g,,^. <g, b, d>-. |
        d,-. <fis, a, d>-. d,-. <fis, a, d>-. |
        g,,^. <g, b, d>-. g,,^. <g, b, d>-. |
        g,,^. <g, b, d>-. g,,^. <g, b, d>-. |
        g,,^. <g, b, d>-. g,,^. <g, b, d>-. |
        d,-. <fis, a, c>-. d,-. <fis, a, c>-. |
        g,,^. <d, g, b,>-. \stemDown g,,^. \stemNeutral r |
        } \repeat volta 2 { d,^\tweak extra-offset #'(0 . -0.5) -5-. <fis, a, c!>-. d,-. <fis, a, c>-. |
        d,-. <g, b,>-. d,-. <g, b,>-. |
        d,-. <fis, a, c>-. d,-. <fis, a, c>-. |
        d,-. <g, b,>-. d,-. <g, b,>-. |
        d,-. <fis, a, c!>-. d,-. <fis, a, c>-. |
        d,-. <g, b,>-. d,-. <g, b,>-. |
        d,-. <fis, a, c>-. d,-. <fis, a, c>-. |
        g,,^. <g,-\tweak extra-offset #'(-1.4 . 6.1) -2 b,-\tweak extra-offset #'(-1.5 . -0.8) -1>-. g,,_. r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
