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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 52, page 27 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.55)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 27
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.55\mm
  paper-height = 293.04\mm
  top-margin = 6.61\mm
  bottom-margin = 3\mm
  left-margin = 13.38\mm
  right-margin = 13.54\mm
  indent = 12.19\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "52." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 2/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #0.07 \once \override Score.MetronomeMark.extra-offset = #'(0.10 . -1.95) \tempo "Andante." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . -0.38) (alignment-distances . (8.46))) \euterpes-bars "21.08 32.30 43.67 54.59 66.20 78.29 90.22 103.01" \euterpes-places "11.8 14.3 16.6 18.7 | 23.5 25.6 27.8 29.9 | 34.6 36.9 39.3 41.4 | 45.8 48.1 50.2 52.6 | 56.7 59 61.3 63.2 | 68.6 71.2 73.5 75.5 | 80.7 83.2 85.5 87.9 | 92.66 95.08 97.49 100.55" \autoBeamOff <fis^\tweak extra-offset #'(-0.4 . -0.5) -2 d'^\tweak extra-offset #'(-0.4 . -0.6) -5>4.(-\tweak extra-offset #'(-1.6 . -11.9) ^\markup { \fontsize #0.99 \italic "dolce" } <e-\tweak extra-offset #'(-0.4 . 5.1) -1 cis'-\tweak extra-offset #'(-0.5 . -0.4) -4>8) |
          \stemUp <g^\tweak extra-offset #'(-0.7 . 0.5) -1 e'^\tweak extra-offset #'(-0.6 . 0.4) -5>4._( \stemNeutral <fis-\tweak extra-offset #'(-0.6 . 6.9) -1 d'-\tweak extra-offset #'(-0.4 . 1.5) -4>8) |
          <g'-\tweak extra-offset #'(0 . -0.5) -5 b>4. <g'-4 b>8-\tweak extra-offset #'(0 . 0.5) \staccato |
          <g' b>8-\tweak extra-offset #'(0 . -0.8) -5([ <fis' a>-\tweak extra-offset #'(0 . -1.5) -4 <e'^\tweak extra-offset #'(0 . -1.6) -5 g^\tweak extra-offset #'(0 . -1.5) -1> <d'-\tweak extra-offset #'(0 . 0.5) -5 fis-\tweak extra-offset #'(0 . 7.6) -2>)] |
          <e^\tweak extra-offset #'(-0.5 . 0.0) -1 cis'^\tweak extra-offset #'(-0.4 . 0.0) -4>4.( <fis-\tweak extra-offset #'(0 . 7.4) -2 d'-\tweak extra-offset #'(0 . 2.2) -5>8) |
          \stemUp <g-\tweak extra-offset #'(-0.4 . 7.0) -1 e'-\tweak extra-offset #'(-0.5 . 2.2) -5>4._( \stemNeutral <fis^\tweak extra-offset #'(-0.5 . 1.0) -1 d'^\tweak extra-offset #'(-0.4 . 1.0) -4>8) |
          <fis^\tweak extra-offset #'(0 . -0.6) -2 a^\tweak extra-offset #'(0 . -0.4) -4>([ <g^\tweak extra-offset #'(0.4 . -0.4) -3 e^1>)] <g^\tweak extra-offset #'(0.4 . -0.5) -4 e^\tweak extra-offset #'(0 . -0.4) -2>([ <fis^\tweak extra-offset #'(0.4 . -0.4) -3 d^\tweak extra-offset #'(0.4 . 0.0) -1>)] |
          <fis-\tweak extra-offset #'(0 . 0.7) -4 d-\tweak extra-offset #'(0 . 6.9) -1>4( <e-\tweak extra-offset #'(0 . 0.5) -3 cis-\tweak extra-offset #'(0 . 7.1) -2>8) r |
          } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.71) (alignment-distances . (9.49))) \euterpes-bars "20.61 32.87 45.21 58.07 70.64 86.09 98.50 110.26" \euterpes-places "11.2 13.8 16.2 18.5 | 22.8 25.7 28.3 30.6 | 34.9 37.4 39.9 43 | 47.6 50.3 52.55 56 | 60.65 62.9 65.4 68 | 73.2 76.1 80.2 83.2 | 89 91.3 93.7 96 | 101.14 103.89 106.04 108.55" <e^\tweak extra-offset #'(0 . -1.9) -4 cis a,>4 <e^\tweak extra-offset #'(0 . -1.0) -3 cis a,>8_([ <fis^\tweak extra-offset #'(0 . -0.9) -4 d a,>] |
          <g^\tweak extra-offset #'(-0.4 . -0.7) -5 cis a,>) <e^\tweak extra-offset #'(-0.5 . -0.7) -1 a^\tweak extra-offset #'(-0.4 . -0.8) -5>4_( <g-\tweak extra-offset #'(0 . 0.8) -4 e-\tweak extra-offset #'(0 . 6.0) -2>8 |
          <fis d>)[ <fis d b>_._( <e cis a>_. <gis d b,>_.)] |
          <cis a>4 c'\rest |
          r8 <d-\tweak extra-offset #'(-0.4 . 0.2) -3 a,-\tweak extra-offset #'(-0.5 . 8.3) -1>_._([ <d a,>_. <d a,>]_. |
          <e^\tweak extra-offset #'(0 . -1.6) -4 d^\tweak extra-offset #'(0 . -1.4) -3 b,^\tweak extra-offset #'(-0.1 . -1.3) -2>_.[ <e d b,>_. <eis^\tweak extra-offset #'(0.4 . -0.3) -3 d b,>_. <eis d b,>_.)] |
          <fis^\tweak extra-offset #'(0 . -0.1) -4 d a,>_._([ <a-\tweak extra-offset #'(0.4 . 1.9) -5 fis-\tweak extra-offset #'(0.6 . 7.5) -3>_. <g^\tweak extra-offset #'(0.4 . 0.6) -2 e>_. <e^\tweak extra-offset #'(0.4 . 0.8) -5 cis g,>_.)] |
          <fis,-\tweak extra-offset #'(0 . 8.7) -1 d-4>4 r |
          }
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key d \major \repeat volta 2 { \autoBeamOff r8 d,,_\tweak extra-offset #'(0 . -0.6) -5_([ fis,,_\tweak extra-offset #'(0 . 0.3) -3 a,,_\tweak extra-offset #'(0 . 0.0) -1)] |
        r a,,,_\tweak extra-offset #'(0 . -0.5) -4([ cis,,_\tweak extra-offset #'(0 . 0.5) -2 d,,_\tweak extra-offset #'(0 . 0.3) -1)] |
        r g,,,_\tweak extra-offset #'(0 . -0.4) -5_([ b,,,_\tweak extra-offset #'(0 . -0.2) -3 g,,,_\tweak extra-offset #'(0 . 0) -5] |
        d,,2) |
        r8 a,,,_([ a,,)] e,\rest |
        r a,,,_([ a,,_\tweak extra-offset #'(0 . -5.6) -5)] r |
        r a,,,_([ cis,, d,,_\tweak extra-offset #'(-0.8 . -2.5) -4] |
        a,,[ a,,,_\tweak extra-offset #'(-0.9 . -2.4) -4 a,,)] r |
        } \repeat volta 2 { \once \override DynamicLineSpanner.Y-offset = #2.82 r^\tweak extra-offset #'(-0.2 . -0.5) \p a,,^\tweak extra-offset #'(0 . -1.7) -1([ g,,-\tweak extra-offset #'(0.4 . -1.1) -2 fis,,-\tweak extra-offset #'(0 . -1.0) -3] |
        e,,^\tweak extra-offset #'(0 . -1.7) -1[ cis,,^\tweak extra-offset #'(0.4 . -1.8) -2 a,,,^\tweak extra-offset #'(0 . -1.8) -4 cis,,] |
        d,,_\tweak extra-offset #'(0 . -1.0) -1)^.^([ b,,,_\tweak extra-offset #'(0 . -0.7) -3^. e,,_\tweak extra-offset #'(0 . -0.5) -1^. e,,_\tweak extra-offset #'(0 . -0.7) -2^.)] |
        a,,,_\tweak extra-offset #'(0 . -0.5) -5[ b,,,_\tweak extra-offset #'(0 . -0.1) -1_( a,,,_\tweak extra-offset #'(0 . 0.6) -2 g,,,!_\tweak extra-offset #'(0 . 0.7) -3] |
        fis,,,4_\tweak extra-offset #'(0 . 0.2) -4) fis,,,_\tweak extra-offset #'(0 . -0.1) -5_( |
        g,,,_\tweak extra-offset #'(0 . 1.1) -4 gis,,,_\tweak extra-offset #'(0 . 0.6) -3 |
        a,,,4._\tweak extra-offset #'(0 . 0.5) -4 a,,8) |
        \stemDown \stemUp d,,_\tweak extra-offset #'(0.2 . 0.1) -5_([ d, \stemNeutral \stemNeutral d,,)] r |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override Clef.space-alist.key-signature = #'(minimum-space . 3.2) } }
  \midi { }
}
