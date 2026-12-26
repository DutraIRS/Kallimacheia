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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 68, page 37 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 18.64)

\paper {
  oddFooterMarkup = \markup \raise #9.33 \with-dimensions #'(0 . 0) #'(-9.33 . 0) \override #'(baseline-skip . 3.25) \column { \fill-line { \line { \hspace #0.1 \fontsize #-0.9 \line { "+)" "May also be practiced a semitone higher and lower." } } "" } \fill-line { \line { \hspace #-0.15 \bold \fontsize #-2.50 "11038" } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 37
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.57\mm
  paper-height = 293.07\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 14.23\mm
  right-margin = 13.29\mm
  indent = 11.94\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "68.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/8 \clef treble \once \override Score.MetronomeMark.font-size = #1.28 \once \override Score.MetronomeMark.extra-offset = #'(-0.26 . 0.26) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.41) (alignment-distances . (8.53))) \euterpes-bars "21.67 34.19 46.75 59.04 72.87 86.92 98.55 109.41" \euterpes-places "10.9 12.9 15 16.9 19.1 | 23.61 25.87 27.71 29.4 31.6 | 36.27 38.27 40.1 40.9 43.9 | 48.77 50.56 52.35 54.41 56.4 | 60.8 62.6 65.95 67.91 70.1 | 74.5 76.3 80.05 82.11 84.24 | 88.8 90.54 92.7 95.6 | 101.26 104.04 106.8" \grace s8 \autoBeamOff c'16-\tweak extra-offset #'(-0.3 . -0.6) -4[ c'^\tweak extra-offset #'(0 . -0.7) -3 c'^\tweak extra-offset #'(0 . -0.6) -2 c'^\tweak extra-offset #'(0 . -0.8) -1] e'8-\tweak extra-offset #'(0 . -0.4) -3-. |
        e'16-\tweak extra-offset #'(0.1 . -0.3) -4[ e'-\tweak extra-offset #'(-0.1 . -0.3) -3 e'^\tweak extra-offset #'(0 . -0.4) -2 e'-\tweak extra-offset #'(-0.2 . -0.3) -1] g'8-\tweak extra-offset #'(-0.1 . 0.0) -3-. |
        g'16-\tweak extra-offset #'(0 . -0.2) -4[ g'-\tweak extra-offset #'(0 . -0.3) -3 g'-\tweak extra-offset #'(-0.1 . -0.2) -2 g'-\tweak extra-offset #'(-0.2 . -0.2) -1] c''8^\tweak extra-offset #'(0 . 0.3) -3-. |
        c''16-\tweak extra-offset #'(-0.1 . 0.0) -4[ c''-\tweak extra-offset #'(0.1 . 0.0) -3 c''-\tweak extra-offset #'(0.3 . 0.2) -2 c''-\tweak extra-offset #'(-0.3 . 0.3) -1] e''8-\tweak extra-offset #'(-0.1 . 0.3) -3-. |
        e''16-\tweak extra-offset #'(0 . 0.6) -4([ d'' cis'' d''] g'8) |
        e''16-\tweak extra-offset #'(0 . 0.6) -4([ d'' cis'' d''] g'8) |
        g''16-\tweak extra-offset #'(0.2 . -0.5) -3([ a''-\tweak extra-offset #'(0.5 . -0.5) -4] g''8-\tweak extra-offset #'(0.7 . 1.7) -3)[-. e''-\tweak extra-offset #'(0.6 . 0.9) -2-.] |
        c''!4.-\tweak extra-offset #'(0 . 0.5) -1 |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.61) (alignment-distances . (8.76))) \euterpes-bars "18.13 31.71 45.29 58.71 74.77 91.67 106.59 115.13" \euterpes-places "6.8 9.1 11.2 12.3 15.77 | 20.57 22.62 24.75 26.78 28.98 | 34.46 36.37 38.47 40.52 42.77 | 47.61 49.72 51.98 54.02 56.33 | 61.1 63.4 67.21 69.32 71.47 73.16 | 77.1 79.24 81.29 83.5 85.79 89.65 | 94.2 96.2 98.49 100.6 102.99 105.2 | 108.7 111.74 113.93" c'16-\tweak extra-offset #'(0 . -0.7) -4[ c'-\tweak extra-offset #'(0 . -0.7) -3 c'-\tweak extra-offset #'(-0.1 . -0.7) -2 c'-\tweak extra-offset #'(0 . -0.7) -1] e'8-\tweak extra-offset #'(-0.2 . 0.0) -3-. |
        e'16[ e' e' e'] g'8-. |
        g'16[ g' g' g'] c''8-\tweak extra-offset #'(0 . 0.6) \staccato |
        \ottava #1 \set Staff.ottavation = "8" c''16-\tweak extra-offset #'(-0.2 . -0.5) -4[ c''^\tweak extra-offset #'(0 . -0.6) -\tweak extra-offset #'(0 . -0.6) -3 c''^\tweak extra-offset #'(0 . -0.6) -2 c''^1] e''8^\tweak extra-offset #'(0 . -0.2) -3-. |
        d''16-\tweak extra-offset #'(-0.1 . -0.4) -1[ e'' fis''-3 g''^1 a'' b''] |
        d'''-\tweak extra-offset #'(0.1 . 0.2) -5[ c''' b'' a'' g''-\tweak extra-offset #'(0.2 . 0.0) -1 fis''-\tweak extra-offset #'(0.1 . 0.0) -2] |
        g''-\tweak extra-offset #'(0.1 . 0.4) -3[ d'' g''-\tweak extra-offset #'(-0.1 . 0.3) -4 d'' b''-\tweak extra-offset #'(0.1 . 0.4) -5 d''] |
        g''8-\tweak extra-offset #'(0.1 . 0.6) -3-. \ottava #0 r r |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.90) (alignment-distances . (9.14))) \euterpes-bars "21.41 35.51 49.86 60.80 75.13 89.53 103.92 116.69" \euterpes-places "9.1 11.48 13.69 15.8 17.88 19.85 | 23.45 25.45 27.58 29.76 31.76 33.9 | 37.57 39.81 41.9 43.9 45.85 47.96 | 51.9 54.85 57.84 | 62.92 65.07 67.12 69.18 71.28 73.41 | 77.29 78.09 81.37 83.57 85.77 87.92 | 91.63 93.53 95.87 98.17 100.21 102.2 | 105.64 108.68 112.03" g'16-\tweak extra-offset #'(0 . -0.3) -4[ g'-\tweak extra-offset #'(0 . -0.3) -3 g'-\tweak extra-offset #'(0 . -0.2) -2 g'^\tweak extra-offset #'(-0.3 . -0.2) -1 g'-\tweak extra-offset #'(-0.2 . -0.3) -4 g'-\tweak extra-offset #'(-0.1 . -0.2) -3] |
        g'-2[ g'-1 g'-4 g'-3 g'-2 g'-1] |
        g'-\tweak extra-offset #'(0 . -0.9) -2([ a'-\tweak extra-offset #'(0 . -1.4) -3 b'-\tweak extra-offset #'(0 . -1.4) -4 c''-\tweak extra-offset #'(0 . -1.5) -1 d'' e''] |
        f''4.-4) |
        g'16-4[ g'-3 g'-2 g'-\tweak extra-offset #'(-0.2 . 0.0) -1 g'-\tweak extra-offset #'(0 . 0.0) -4 g'-3] |
        g'-\tweak extra-offset #'(0.2 . -0.2) -2[ g'-\tweak extra-offset #'(0.1 . 0.0) -1 g'-\tweak extra-offset #'(0 . 0.0) -4 g'-3 g'-2 g'-\tweak extra-offset #'(-0.1 . 0.0) -1] |
        \ottava #1 \set Staff.ottavation = "8" g'-\tweak extra-offset #'(-0.1 . -2.3) -2([ c''-\tweak extra-offset #'(0.1 . -0.3) -4 e''-\tweak extra-offset #'(0.2 . -0.7) -5 g'-\tweak extra-offset #'(-0.1 . -3.1) -1 c''-\tweak extra-offset #'(0 . -2.5) -2 e''] |
        g''4.) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.54) (alignment-distances . (10.91))) \euterpes-bars "18.83 32.93 47.31 61.61 76.06 90.65 104.73 114.93" \euterpes-places "6.7 9 11.4 12.5 16.1 | 21 23.3 25.66 27.76 30 | 35.1 37.4 39.7 40.6 44.13 | 49.9 52.4 54.44 56.53 58.7 | 63.9 66.5 68.6 70.78 73.23 | 78.5 80.6 82.7 84.7 86.7 88.7 | 92.5 94.6 96.6 98.8 100.8 102.8 | 106.69 109.52 111.53" g''16-4[ g''-3 g''-2 g''-1] c'''8-\tweak extra-offset #'(0.1 . 0.0) -5-. |
        e''16-4[ e''-3 e''-\tweak extra-offset #'(0 . -0.4) -2 e''-1] g''8-3-. |
        f''16^4[ f'' f'' f''] a''8-\tweak extra-offset #'(0 . 0.0) -3-\tweak extra-offset #'(0 . 0.6) \staccato |
        d''16-\tweak extra-offset #'(0 . -0.4) -4[ d'' d'' d''] f''8-\tweak extra-offset #'(0 . 0.7) -3-\tweak extra-offset #'(0 . 0.6) \staccato |
        e''16-4[ e'' e'' e''] g''8-\tweak extra-offset #'(-0.1 . 0.0) -3-. |
        g''16-5([ f'' e'' d'' c''^\tweak extra-offset #'(0 . -1.0) -1 b'-\tweak extra-offset #'(0.4 . -1.2) -2] |
        c''-\tweak extra-offset #'(0 . -1.2) -3[ g' c''-\tweak extra-offset #'(0.4 . -0.4) -4 g' e''-\tweak extra-offset #'(0 . -1.1) -5 g'] |
        c''8-3)-. \ottava #0 r r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \clef bass \repeat volta 2 { \grace s8 \clef treble c8_\tweak extra-offset #'(0 . -0.9) -4-. <g e>-. <g e>-. |
          c-. <g e>-. <g e>-. |
          c-. <g e>-. <g e>-. |
          c-. <g e>-. <g e>-. |
          g,_\tweak extra-offset #'(0.3 . -0.8) -5-. <f b,>-. <f b,>-. |
          g,-. <f b,>-. <f b,>-. |
          c!_\tweak extra-offset #'(0.1 . -0.6) -4-. <g e>-. <g e>-. |
          \oneVoice c-. <g e>-. <g e>-. |
          c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. <g e>-. |
          c-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-. <g e>-. |
          c-\tweak extra-offset #'(0 . -0.4) \staccato <g e>-. <g e>-\tweak extra-offset #'(0 . -0.4) \staccato |
          c-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.4) \staccato |
          d_\tweak extra-offset #'(0 . -1.1) -5-\tweak extra-offset #'(0 . -0.5) \staccato <g b>-. <g b>-. |
          d-\tweak extra-offset #'(0 . -0.5) \staccato <c' a>-. <c' a>-. |
          <g_\tweak extra-offset #'(0.3 . 0.0) -3 b_\tweak extra-offset #'(0.1 . 0.0) -1>-. <g b>-. <g b>-. |
          <g b>-. r r |
          } \repeat volta 2 { g,_\tweak extra-offset #'(-0.2 . -1.2) -5-. <f d b,!>-. <f d b,>-. |
          g,-\tweak extra-offset #'(0 . -0.7) \staccato <f d b,>-\tweak extra-offset #'(0 . -0.7) \staccato <f d b,>-\tweak extra-offset #'(0 . -0.7) \staccato |
          g,-\tweak extra-offset #'(0 . -0.6) \staccato <f d b,>-\tweak extra-offset #'(0 . -0.5) \staccato <f d b,>-\tweak extra-offset #'(0 . -0.7) \staccato |
          g,-\tweak extra-offset #'(0 . -0.6) \staccato <f d b,>-\tweak extra-offset #'(0 . -0.5) \staccato <f d b,>-\tweak extra-offset #'(0 . -0.5) \staccato |
          c_\tweak extra-offset #'(0 . -0.9) -4-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato |
          c-\tweak extra-offset #'(0 . -0.7) \staccato <g e>-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. |
          c-\tweak extra-offset #'(0 . -0.5) \staccato <g e>-. <g e>-. |
          c-\tweak extra-offset #'(0 . -0.6) \staccato <g e>-. <g e>-. |
          \clef bass e,-\tweak extra-offset #'(0 . -0.5) -5-. <g, c>-\tweak extra-offset #'(0 . 0.5) \staccato <g, c>-\tweak extra-offset #'(0 . 0.5) \staccato |
          e,-. <g, c>-\tweak extra-offset #'(0 . 0.6) \staccato <g, c>-\tweak extra-offset #'(0 . 0.6) \staccato |
          f,-\tweak extra-offset #'(0 . -0.4) -5-. <d a,>-\tweak extra-offset #'(0 . 0.5) \staccato <d a,>-\tweak extra-offset #'(0 . 0.5) \staccato |
          f,-. <d a,>-\tweak extra-offset #'(0 . 0.5) \staccato <d a,>-\tweak extra-offset #'(0 . 0.6) \staccato |
          g,-\tweak extra-offset #'(0 . 0.0) -5-. <e c> <e c>-. |
          g,-\tweak extra-offset #'(0 . 0.5) \staccato <f d>-\tweak extra-offset #'(0 . 0.6) \staccato <f d>-\tweak extra-offset #'(0 . 0.5) \staccato |
          <e_\tweak extra-offset #'(0 . 0.7) -1 c_\tweak extra-offset #'(0 . 0.7) -3>-. <e c>-. <e c>-. |
          <e c>-. r r |
          } \clef treble
        }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
