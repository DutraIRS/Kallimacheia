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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 51, page 26 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.46)

\paper {
  oddFooterMarkup = \markup \raise #11.92 \with-dimensions #'(0 . 0) #'(-11.92 . 0) \fill-line { \line { \hspace #-0.30 \bold \fontsize #-2.50 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 26
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.61\mm
  paper-height = 293.13\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 15.50\mm
  right-margin = 11.01\mm
  indent = 13.04\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "51." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 4/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #0.48 \once \override Score.MetronomeMark.extra-offset = #'(-0.35 . 0.95) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.45) (alignment-distances . (9.47))) \euterpes-bars "32.74 57.98 80.05 104.97" \euterpes-places "12 15.4 17.2 20.6 22.4 25.8 27.7 30.8 | 35.33 38.45 40.33 43.69 45.57 48.11 50.6 52.58 54.31 56.2 | 60.1 63.1 65.2 68.1 70.2 73.3 75.3 78.5 | 81.95 85.07 87.02 90.09 92.05 94.4 97.25 98.11 100.07 101.87" \autoBeamOff d'8.-\tweak extra-offset #'(0 . -0.3) -3([-\tweak extra-offset #'(-2.3 . 1.4) \p a16-\tweak extra-offset #'(-0.4 . -1.9) -1 d'8.-\tweak extra-offset #'(0 . -1.2) -4 a16] d'8.-\tweak extra-offset #'(0 . -1.4) -3[ a16-\tweak extra-offset #'(0 . -2.3) -1 d'8.-\tweak extra-offset #'(0 . -1.6) -2 fis'16^\tweak extra-offset #'(0 . -1.0) -4] |
          e'8.-\tweak extra-offset #'(-0.1 . -1.5) -3[ cis'16 a8. cis'16-\tweak extra-offset #'(0.1 . -1.0) -2] e'8-\tweak extra-offset #'(0 . -0.4) -4) c'\rest a16([ b cis' d'] |
          e'8.-\tweak extra-offset #'(0 . -0.6) -5[ a16-\tweak extra-offset #'(0 . -1.9) -1 e'8.-\tweak extra-offset #'(0 . -0.8) -4 a16^\tweak extra-offset #'(0 . -2.3) -1] e'8.-\tweak extra-offset #'(0 . -1.2) -3[ a16 e'8.-\tweak extra-offset #'(0 . -1.6) -2 g'16-\tweak extra-offset #'(0 . -0.7) -5] |
          fis'8.-\tweak extra-offset #'(0 . -1.1) -4[ d'16 a8. d'16] fis'8) r \once \override DynamicLineSpanner.Y-offset = #-4.47 d''16-\tweak extra-offset #'(0 . -0.6) -5([-\tweak extra-offset #'(-0.3 . 0.3) \f cis''^\tweak extra-offset #'(0 . -0.3) -4 d'' cis''] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.81) (alignment-distances . (9.75))) \euterpes-bars "33.55 60.75 83.88 110.98" \euterpes-places "8.71 12.05 14.08 17.57 19.65 22.4 25.25 27.27 29.45 31.47 | 35.84 39.09 41.42 44.81 46.85 49.67 52.59 54.83 56.67 58.71 | 63 66.1 68.3 71.3 73.5 76.7 78.9 82 | 86.52 89.88 93.04 95.07 97.3 99.19 101.23 104.88 107.84" << <g'-\tweak extra-offset #'(0 . -0.9) -1 b'>2-\tweak extra-offset #'(0 . -3.3) ^\markup \fontsize #-2.6 \finger "34" s2-\tweak extra-offset #'(-0.1 . -1.35) ^\markup \fontsize #2 "⏜" >> <fis'^\tweak extra-offset #'(0 . -0.2) -2 a'^\tweak extra-offset #'(0 . -0.3) -3>8) r d''16-\tweak extra-offset #'(0.1 . 0) -5([ cis''-\tweak extra-offset #'(0.1 . -0.9) -4 d'' cis''] |
          << <g'-\tweak extra-offset #'(0 . 0.3) -1 b'>2-\tweak extra-offset #'(0 . -3.3) ^\markup \fontsize #-2.6 \finger "34" s2-\tweak extra-offset #'(-0.1 . -1.35) ^\markup \fontsize #2 "⏜" >> <fis'^\tweak extra-offset #'(0.4 . 0.7) -2 a'^\tweak extra-offset #'(0 . 0.5) -3>8) r \once \override DynamicLineSpanner.Y-offset = #-4.01 b'16-\tweak extra-offset #'(0 . 0.1) -4([-\tweak extra-offset #'(-0.1 . 0.3) \p a' b' a'] |
          g'8.-\tweak extra-offset #'(0 . -0.3) -2[ e'16-\tweak extra-offset #'(0 . -0.1) -1 b'8.-\tweak extra-offset #'(0 . -0.9) -5 a'16] fis'8.-\tweak extra-offset #'(0 . -0.1) -2[ d'16 b'8. a'16] |
          e'8) r e16_\tweak extra-offset #'(0 . -0.4) -4([ cis e cis] a,8) r r4 |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.68) (alignment-distances . (11.32))) \euterpes-bars "37.08 61.83 85.74 112.50" \euterpes-places "11.85 14.33 15.86 18.53 21.16 22.89 24.51 26.89 28.57 31.5 33.63 35.6 | 38.68 40.88 42.93 44.48 46.48 48.53 50.33 52.58 54.23 56.18 58.33 60.03 | 63.28 65.47 66.94 68.77 71.01 72.53 74.26 76.53 77.97 80.55 82.92 84.45 | 87.59 90.29 91.45 93.3 96.2 97.51 99.21 101.76 104.46 106.31 109.09 110.74" \once \override DynamicLineSpanner.Y-offset = #-5.36 \stemUp a8-\tweak extra-offset #'(-0.1 . -0.9) -3_.[\ff r16 a-\tweak extra-offset #'(0.7 . -0.4) -2_( bes8-\tweak extra-offset #'(0.5 . -0.4) -3)_. r16 bes-\tweak extra-offset #'(0.6 . -0.4) -3_(] a8-\tweak extra-offset #'(0.7 . -0.4) -2)_.[ r16 a-\tweak extra-offset #'(0.5 . -0.3) -3_( gis8-\tweak extra-offset #'(0.6 . -0.3) -2)_. r16 gis-\tweak extra-offset #'(0.8 . -0.2) -3_(] |
          a8-\tweak extra-offset #'(0.4 . 0.0) -4)_.[ r16 a-\tweak extra-offset #'(0.4 . 0.4) -3_( e8-\tweak extra-offset #'(0.4 . 0.6) -1)_. r16 e-\tweak extra-offset #'(0.4 . 0.7) -4_(] cis8-\tweak extra-offset #'(0.4 . -1.1) -2)_.[ r16 cis-\tweak extra-offset #'(0.4 . -1.1) -3_( a,8-\tweak extra-offset #'(0 . -1.0) -1)_. r16 a,-\tweak extra-offset #'(0 . -1.2) -2_(] |
          d8-5)_.[ r16 d-4_( a,8-1)_. r16 a,-\tweak extra-offset #'(0.4 . -0.2) -2_(] d8-5)_.[ r16 d-2_( f!8-\tweak extra-offset #'(0.4 . 0.0) -4)_. r16 f-\tweak extra-offset #'(0.7 . 0.0) -3_(] |
          e8-2)_.[ r16 e-4_( cis8-\tweak extra-offset #'(0.4 . -0.2) -2)_. r16 cis-\tweak extra-offset #'(0.4 . -0.2) -3_(] a,8-\tweak extra-offset #'(0 . -1.2) -1) \stemNeutral r a'16-\tweak extra-offset #'(-0.1 . -0.3) -5([ g' fis'! e'] |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.25) (alignment-distances . (10.10))) \euterpes-bars "33.06 59.28 87.44 111.18" \euterpes-places "8.96 12.33 14.27 17.54 19.58 22.47 25.16 27.2 29.19 31.07 | 35.35 38.51 40.57 43.82 45.63 48.73 51.58 53.5 55.51 57.57 | 61.43 64.18 66.79 68.69 70.44 72.34 74.53 77.04 79.85 81.75 83.64 85.74 | 89.54 92.13 95.06 96.92 98.97 100.72 102.62 105.66 108.4" d'8.-\tweak extra-offset #'(-0.1 . -1.6) -1[ e'16 fis'8. g'16] a'8-\tweak extra-offset #'(0 . 0.0) -5) r b'16-\tweak extra-offset #'(-0.4 . -0.2) -5([ a' g' fis'] |
          e'8.[ fis'16 g'8. a'16] b'8-5) r e''16-\tweak extra-offset #'(0 . -0.4) -5([-\tweak extra-offset #'(-0.2 . 0.2) \f d'' cis'' b'] |
          a'8-\tweak extra-offset #'(-0.4 . -0.3) -1) r b'16-5([ a' g' fis'] e'8-\tweak extra-offset #'(-0.5 . -0.5) -1) r a'16-\tweak extra-offset #'(0 . -0.6) -5([ g' fis' e'] |
          d'8^\tweak extra-offset #'(0 . -2.0) -1)-! r a16^4([ fis a fis] d8) r r4 |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key d \major \repeat volta 2 { \autoBeamOff <fis-\tweak extra-offset #'(-1.4 . -1.7) -1 d-\tweak extra-offset #'(-1.6 . 6.3) -2>4-\tweak extra-offset #'(0 . 0.4) \staccato <fis d>-. <fis d>-\tweak extra-offset #'(0 . 0.4) \staccato <fis d>-\tweak extra-offset #'(0 . 0.5) \staccato |
        <e-\tweak extra-offset #'(-1.7 . -2.9) -1 cis-\tweak extra-offset #'(-1.6 . -2.9) -3 a,-\tweak extra-offset #'(-1.6 . 4.8) -5>-\tweak extra-offset #'(0 . 0.5) \staccato <e cis a,>-. <e cis a,>8-. r r4 |
        <e cis a,>-. <e cis a,>-. <e cis a,>-. <e cis a,>-. |
        <fis d>-. <fis d>-\tweak extra-offset #'(0 . 0.4) \staccato <fis d>8-\tweak extra-offset #'(0 . 0.5) \staccato r r4 |
        g,8.-\tweak extra-offset #'(-0.1 . -0.7) -5([ a,16 b,8. cis16^\tweak extra-offset #'(0 . -0.3) -2] d8^\tweak extra-offset #'(-0.2 . 0.3) -1) r r4 |
        g,8.([ a,16 b,8. cis16] d8) r r4 |
        <e, cis,_\tweak extra-offset #'(0 . -0.3) -4 a,>-\tweak extra-offset #'(0 . 0.5) \staccato <e, cis, a,>-\tweak extra-offset #'(0 . 0.6) \staccato <fis, d,_\tweak extra-offset #'(0 . -0.4) -4 a,>-\tweak extra-offset #'(0 . 0.5) \staccato <fis, d, a,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        <e, cis, a,,>8-. r \stemUp e,16_([ cis, e, cis,] \stemNeutral a,,8) r r4 |
        } \repeat volta 2 { a,_\tweak extra-offset #'(0 . 0.9) -1( bes,_\tweak extra-offset #'(0.1 . 1.1) -2 a,_\tweak extra-offset #'(0 . 0.9) -3 gis,_\tweak extra-offset #'(0 . 0.0) -4 |
        a,_\tweak extra-offset #'(0 . 0.9) -1 e,_2 cis,_3 a,,_5 |
        d,_\tweak extra-offset #'(-0.4 . 0.0) -1 a,,_\tweak extra-offset #'(0 . -0.4) -5 d,_2 f,!_\tweak extra-offset #'(0 . 0.9) -1 |
        e,_2 cis,_3 a,,8_\tweak extra-offset #'(-0.2 . -0.3) -5) r r4 |
        <fis,_\tweak extra-offset #'(0.1 . 0.0) -4 d a,>-\tweak extra-offset #'(0 . 0.5) \staccato <fis, d a,>-\tweak extra-offset #'(0 . 0.4) \staccato <fis, d a,>8-. e,\rest r4 |
        <g, e b,>-. <g, e b,>-. <g, e b,>8-. r r4 |
        <fis d a,>8-. r <fis d a,>-\tweak extra-offset #'(0 . 0.5) \staccato r <g cis a,>-. r <g cis a,>-\tweak extra-offset #'(0 . 0.7) \staccato r |
        <fis d>-\tweak extra-offset #'(0 . 0.4) \staccato r a,16([ fis, a, fis,] d,8) r r4 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
