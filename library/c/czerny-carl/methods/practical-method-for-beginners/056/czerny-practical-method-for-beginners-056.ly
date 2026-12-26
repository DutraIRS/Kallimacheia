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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 56, pages 28 and 29 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.4)

\paper {
  oddFooterMarkup = \markup \raise #10.56 \with-dimensions #'(0 . 0) #'(-10.56 . 0) \if \on-first-page \fill-line { \line { \hspace #0.10 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 28
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 218.91\mm
  paper-height = 292.98\mm
  top-margin = 5.25\mm
  bottom-margin = 3\mm
  two-sided = ##t
  inner-margin = 13.04\mm
  outer-margin = 12.54\mm
  binding-offset = 0\mm
  indent = 13.12\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "56." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/8 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #0.52 \once \override Score.MetronomeMark.extra-offset = #'(0.80 . 5.30) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.57) (alignment-distances . (10.64))) \euterpes-bars "23.84 39.89 51.18 61.23 76.74 93.17 105.33" \euterpes-places "11 13 16 17.7 20.6 22.4 | 26.5 28.4 30.4 33.3 35.1 37.8 | 42.1 45.5 49 | 53.5 56.1 58.7 | 63.4 66.25 68.2 71.2 73 74.9 | 79.6 81.4 84.4 86.2 89.4 91.3 | 95.7 98.7 102.5" \ottava #1 \set Staff.ottavation = "8" a'16-\tweak extra-offset #'(0 . -1.6) -1(-\tweak extra-offset #'(-1.6 . -0.1) \p bes'-\tweak extra-offset #'(0 . -1.5) -2 b'^\tweak extra-offset #'(0 . -1.4) -3 c''-\tweak extra-offset #'(0 . -1.0) -1 cis''-\tweak extra-offset #'(0 . -1.4) -2 d''-\tweak extra-offset #'(0 . -1.3) -3 |
        dis''-\tweak extra-offset #'(0 . -0.5) -4 e''-1 f''-\tweak extra-offset #'(0 . -0.4) -2 fis''-3 g''-1 gis''-2 |
        a''8-3)-.[ bes''!-2-. b''-3-.] |
        d'''4-\tweak extra-offset #'(0 . -0.7) -5( c'''8-\tweak extra-offset #'(0 . -0.6) -4) |
        \stemUp f'16-\tweak extra-offset #'(0 . -1.0) -1( fis'-\tweak extra-offset #'(0.5 . -1.2) -2 g'-\tweak extra-offset #'(0.7 . -1.3) -3 gis'-\tweak extra-offset #'(0.6 . -1.2) -4 a'-\tweak extra-offset #'(0.5 . -1.2) -1 bes' \stemNeutral |
        b'-\tweak extra-offset #'(0 . -1.5) -3 c''-\tweak extra-offset #'(0 . -0.6) -1 cis''-\tweak extra-offset #'(0 . -0.7) -2 d''-\tweak extra-offset #'(0 . -0.6) -3 dis''-\tweak extra-offset #'(0 . -0.5) -4 e''-1 |
        f''8-\tweak extra-offset #'(0 . -0.7) -2)-.[ g''-3-. gis''-\tweak extra-offset #'(0 . -0.4) -2-.] |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.23) (alignment-distances . (10.27))) \euterpes-bars "17.25 29.25 41.35 53.22 64.82 76.96 89.10 100.17 111.51" \euterpes-places "9.2 12 14.9 | 19.5 21.3 23.2 25.1 26.9 | 31.4 33.4 35.2 37.1 39 | 43.4 45.3 47.1 48.95 50.8 | 55.5 57.4 59.1 60.9 62.9 | 67.1 68.9 70.7 72.7 74.7 | 79.2 81.15 83 85 87 | 91.8 94.6 97.6 | 102.42 105.96 109.16" bes''!4-\tweak extra-offset #'(0 . -0.5) -4( a''8-\tweak extra-offset #'(0 . -0.5) -3) |
        g''16-\tweak extra-offset #'(0 . -1.0) -1([ a''-\tweak extra-offset #'(0 . -1.3) -3 g''-\tweak extra-offset #'(0 . -0.4) -2 a''-\tweak extra-offset #'(0 . -1.4) -3] g''8-\tweak extra-offset #'(0 . -0.8) -2)-. |
        c'''16-\tweak extra-offset #'(0 . -1.1) -1([ d'''-\tweak extra-offset #'(0 . -1.5) -3 c'''-2 d'''-\tweak extra-offset #'(0 . -1.5) -3] c'''8-\tweak extra-offset #'(0 . -0.7) -2)-. |
        a''16-\tweak extra-offset #'(0 . -1.3) -1([ bes'' a''^\tweak extra-offset #'(0 . -0.4) -2 bes''] a''8)-\tweak extra-offset #'(0 . 0.7) \staccato |
        f''16-\tweak extra-offset #'(0 . -1.3) -1([ g'' f''-\tweak extra-offset #'(0 . -0.4) -2 g''] f''8)-\tweak extra-offset #'(0 . 0.6) \staccato |
        g''16-\tweak extra-offset #'(0 . -1.4) -1([ a'' g''-\tweak extra-offset #'(0 . -0.6) -2 a''] g''8)-. |
        c''16-\tweak extra-offset #'(0 . -0.8) -1([ d'' c''-\tweak extra-offset #'(0 . -1.3) -2 d''] c''8)-. |
        f''-5[-\tweak extra-offset #'(0 . 0.5) \staccato c''-\tweak extra-offset #'(0 . -0.7) -3-. a'^\tweak extra-offset #'(0 . -1.8) -2]-. |
        f'-\tweak extra-offset #'(0 . -1.5) -1-. \ottava #0 r r |
        } \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.74) (alignment-distances . (10.16))) \euterpes-bars "21.54 38.05 48.49 58.20 72.93 89.77 101.11 112.15" \euterpes-places "8.1 10.7 13.4 15.1 17.9 19.7 | 23.9 25.8 28.6 31.3 33.3 35.9 | 39.7 42.8 46 | 50.3 52.8 55.6 | 59.7 61.6 64.2 66 68.9 70.8 | 75.2 78 80.1 82.8 84.9 87.6 | 92.1 95.4 98.5 | 103.3 106.6 109.3" \once \override DynamicLineSpanner.Y-offset = #-5.05 \ottava #1 \set Staff.ottavation = "8" g''16-\tweak extra-offset #'(0 . -0.7) -4(-\tweak extra-offset #'(-0.9 . 0.3) \p fis''-\tweak extra-offset #'(0 . -1.4) -3 f''-\tweak extra-offset #'(0 . -1.5) -2 e''-1 es''-\tweak extra-offset #'(0 . -0.2) -4 d''-\tweak extra-offset #'(0 . -1.8) -3 |
        des''-\tweak extra-offset #'(0 . -1.4) -2 c''-\tweak extra-offset #'(0 . -1.3) -1 b'-\tweak extra-offset #'(0 . -1.7) -3 bes'-\tweak extra-offset #'(0 . -1.3) -2 a'-\tweak extra-offset #'(0 . -1.3) -1 as'-\tweak extra-offset #'(0 . -1.2) -2 |
        \stemUp g'8)_.[ a'!_. b'^\tweak extra-offset #'(0.4 . 0.0) -3_.] \stemNeutral |
        c''-1[-. d''-. e'']-\tweak extra-offset #'(0 . 0.5) \staccato |
        f''16-\tweak extra-offset #'(0 . -0.5) -4( e'' es'' d''-1 des''-3 c''-2 |
        \stemUp b'-\tweak extra-offset #'(0.6 . -0.8) -1 bes'-\tweak extra-offset #'(0.7 . -0.7) -4 a'-\tweak extra-offset #'(0.6 . -0.7) -3 as'-\tweak extra-offset #'(0.8 . -0.8) -2 g'-\tweak extra-offset #'(0.6 . -0.8) -1 fis'-\tweak extra-offset #'(0.7 . -0.7) -2 |
        f'!8^\tweak extra-offset #'(0 . -1.9) -1)_.[ g'_. a'_.] \stemNeutral |
        b'-1[-. c''-. d'']-. |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.30) (alignment-distances . (10.40))) \euterpes-bars "19.83 33.70 47.80 60.99 75.15 88.62 99.66 111.52" \euterpes-places "8.2 11.3 13.1 15.2 17.2 | 21.8 24.9 26.9 28.9 30.9 | 36.2 39.1 41.2 43.2 45.2 | 50.2 52.1 54.1 56.1 58.1 | 63.5 66.4 68.6 70.5 72.5 | 77.2 80.1 82.2 84.3 86.1 | 91.1 94 97 | 102.2 105.1 108.3" e''16-\tweak extra-offset #'(0 . -1.3) -4([ dis''-\tweak extra-offset #'(0 . -0.7) -2 e''-\tweak extra-offset #'(0 . -0.4) -3 dis''-\tweak extra-offset #'(0 . -0.7) -2] e''8-\tweak extra-offset #'(0 . -0.5) -3)-. |
        g''16-\tweak extra-offset #'(0 . -0.9) -4([ fis''-2 g''-3 fis''] g''8)-\tweak extra-offset #'(0 . 0.5) \staccato |
        d''!16-\tweak extra-offset #'(0 . -1.6) -4([ cis''-\tweak extra-offset #'(0 . -0.4) -2 d''-\tweak extra-offset #'(0 . -0.4) -3 cis''] d''8)-. |
        f''16-\tweak extra-offset #'(0 . -1.1) -4([ e''-2 f''-3 e''] f''8)-. |
        \stemUp b'16^\tweak extra-offset #'(0 . -0.7) -4_([ ais'^\tweak extra-offset #'(0.8 . 0.0) -2 b'^\tweak extra-offset #'(0.6 . -0.3) -3 ais'] b'8)_. \stemNeutral |
        d''16-\tweak extra-offset #'(0 . -1.0) -4([ cis'' d'' cis''] d''8)-. |
        c''!8-1-.[ d''-4-. c''-\tweak extra-offset #'(0.4 . 0.0) -3-.] |
        \stemUp bes'!8^2_.[ a'^\tweak extra-offset #'(0.9 . 0.0) -1_. g'^\tweak extra-offset #'(0.9 . 0.0) -2_.] \stemNeutral |
        \bar "||" \ottava #0
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key f \major \repeat volta 2 { f,8-\tweak extra-offset #'(0 . 0.5) -4 <c a,>-\tweak extra-offset #'(0 . 0.5) \staccato <c a,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        f,-. <c a,>-. <c a,>-. |
        f,-. <c a,> <c a,>-. |
        f,-. <c a,>-. <c a,>-. |
        f,-. <c a,>-\tweak extra-offset #'(0 . 0.4) \staccato <c a,>-. |
        f,-. <c a,>-. <c a,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        f,-. <c a,>-\tweak extra-offset #'(0 . 0.4) \staccato <c a,>-. |
        f,-. <c a,>-. <c a,>-. |
        e,-. <c bes,>-\tweak extra-offset #'(0 . 0.4) \staccato <c bes,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        e,-. <c bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <c bes,>-. |
        f,-. <c a,> <c a,> |
        f,-. <c a,>-. <c a,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        c,-. <e, bes,>-. <e, bes,>-. |
        c,-. <e, bes,> <e, bes,>-. |
        <f, a,>-\tweak extra-offset #'(0 . 0.5) \staccato <f, a,>-\tweak extra-offset #'(0 . 0.6) \staccato <f, a,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        <f, a,>-. e,\rest-\tweak extra-offset #'(2.20 . -0.15) _\markup { \fontsize #1.67 \italic "Fine." } r |
        } e,-\tweak extra-offset #'(0 . -0.8) -4-. <g, c>-. <g, c>-\tweak extra-offset #'(0 . 0.5) \staccato |
        e,-. <g, c>-. <g, c>-. |
        e,-. <g, c>-\tweak extra-offset #'(0 . 0.5) \staccato <g, c>-\tweak extra-offset #'(0 . 0.5) \staccato |
        e,-. <g, c>-\tweak extra-offset #'(0 . 0.5) \staccato <g, c>-\tweak extra-offset #'(0 . 0.5) \staccato |
        d, <g, b,>-\tweak extra-offset #'(0 . 0.4) \staccato <g, b,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        d,-. <g, b,>-\tweak extra-offset #'(0 . 0.5) \staccato <g, b,>-\tweak extra-offset #'(0 . 0.5) \staccato |
        d,-. <g, b,>-\tweak extra-offset #'(0 . 0.7) \staccato <g, b,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        d,-. <g, b,>-\tweak extra-offset #'(0 . 0.5) \staccato <g, b,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        c,-. <g, e,>-. <g, e,>-. |
        c,-. <g, e,>-. <g, e,>-. |
        f,-5-. <d a,>-\tweak extra-offset #'(0 . 0.6) \staccato <d a,>-\tweak extra-offset #'(0 . 0.7) \staccato |
        f,-. <d a,>-. <d a,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        g,-. <f d>-\tweak extra-offset #'(0 . 0.6) \staccato <f d>-\tweak extra-offset #'(0 . 0.5) \staccato |
        g,-. <f b,>-\tweak extra-offset #'(0 . 0.5) \staccato <f b,>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <e-\tweak extra-offset #'(-1.6 . -1.6) -1 c-\tweak extra-offset #'(-1.2 . 6.1) -2>4-\tweak extra-offset #'(0 . 0.4) \staccato r8-\tweak extra-offset #'(2.40 . -0.25) _\markup { \fontsize #1.00 \italic "D.C. al Fine." } |
        R4. |
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
