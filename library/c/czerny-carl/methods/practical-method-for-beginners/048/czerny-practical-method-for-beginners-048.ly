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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 48, page 25 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.63)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 25
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.65\mm
  paper-height = 293.18\mm
  top-margin = 6.09\mm
  bottom-margin = 3\mm
  left-margin = 11.86\mm
  right-margin = 12.08\mm
  indent = 12.96\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "48." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 2/4 \clef treble \key bes \major \once \override Score.MetronomeMark.font-size = #0.46 \once \override Score.MetronomeMark.extra-offset = #'(0.80 . 1.90) \tempo "Allegretto." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.34) (alignment-distances . (11.15))) \euterpes-bars "23.10 35.47 47.97 58.75 70.39 81.13 92.87 102.53" \euterpes-places "12.9 15.5 17.9 20.6 | 25.5 28 30.5 33.1 | 38 40.5 43 45.5 | 50.6 53 55.6 | 61.4 63.8 66.2 68.1 | 72.5 74.9 77.2 79 | 83.4 85.8 88.3 90.8 | 95.25 97.6 100.1" \autoBeamOff \once \override DynamicLineSpanner.Y-offset = #-4.95 <f'-\tweak extra-offset #'(0 . 1.4) -5 d'-\tweak extra-offset #'(0 . 8.2) -3>8([-\tweak extra-offset #'(-1.7 . 1.1) \p <d'-\tweak extra-offset #'(0 . 1.7) -4 bes-\tweak extra-offset #'(0 . 8) -2>) <d' bes>-. <d' bes>]-. |
        <f'-\tweak extra-offset #'(0 . 1.4) -5 d'-\tweak extra-offset #'(0 . 8.1) -3>([ <d'-\tweak extra-offset #'(0 . 1.6) -4 bes-\tweak extra-offset #'(0 . 7.9) -2>) <d' bes>-. <d' bes>]-. |
        <f'-\tweak extra-offset #'(0 . 1.7) -5 d'-\tweak extra-offset #'(0 . 8.6) -3>[-\tweak extra-offset #'(0 . 0.5) \staccato <d'-\tweak extra-offset #'(0 . 1.5) -4 bes-\tweak extra-offset #'(0 . 8) -2>-. <f'-\tweak extra-offset #'(0 . 1.9) -5 d'-\tweak extra-offset #'(0 . 8.8) -3>-\tweak extra-offset #'(0 . 0.7) \staccato <d'^4 bes^2>]-. |
        <f'-\tweak extra-offset #'(0 . 1.7) -4 c'-\tweak extra-offset #'(0 . 8.3) -1>([ es'-3)] <es'-\tweak extra-offset #'(0 . 1.6) -2 c'-\tweak extra-offset #'(0 . 6.9) -1>4^- |
        <es'-\tweak extra-offset #'(0 . 9.4) -1 c''-\tweak extra-offset #'(0 . 1.6) -5>8[-\tweak extra-offset #'(0 . 0.4) \staccato <es' c''>]-\tweak extra-offset #'(0 . 0.5) \staccato <es' c''>4 |
        <d'^\tweak extra-offset #'(-0.4 . 0.2) -1 bes'^\tweak extra-offset #'(-0.4 . 0.0) -4>8[-\tweak extra-offset #'(0 . 0.5) \staccato <d' bes'>]-\tweak extra-offset #'(0 . 0.6) \staccato <d' bes'>4 |
        <c'-\tweak extra-offset #'(0 . 9.4) -1 a'-\tweak extra-offset #'(0 . 1.7) -5>8[-\tweak extra-offset #'(0 . 0.4) \staccato <f'-\tweak extra-offset #'(0 . 1.7) -2 c'-\tweak extra-offset #'(0 . 8.5) -1>-\tweak extra-offset #'(0 . 0.6) \staccato <g'-\tweak extra-offset #'(0 . 0.5) -3 c'>-\tweak extra-offset #'(0 . 0.7) \staccato <c' a'^4>]-\tweak extra-offset #'(0 . 0.5) \staccato |
        <d'^\tweak extra-offset #'(0 . 0.5) -1 bes'^\tweak extra-offset #'(0 . 0.5) -5>[-\tweak extra-offset #'(0 . 0.7) \staccato bes-2]-. bes4^\tweak extra-offset #'(0 . -0.9) -1 |
        } \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.73) (alignment-distances . (10.02))) \euterpes-bars "19.72 32.74 46.51 58.92 72.14 84.69 98.03 111.18" \euterpes-places "8.75 11.57 14.42 16.98 | 22.8 25.25 28.22 29.96 | 35.71 38.24 41.04 43.81 | 49.08 51.97 54.59 56.43 | 61.47 64.07 66.83 69.6 | 75.26 78.02 80.78 82.42 | 87.49 90.06 92.97 95.53 | 100.03 102.74 106.04 108.75" <c'-\tweak extra-offset #'(0 . 1.4) -2 a-\tweak extra-offset #'(0 . 7.9) -1>8([ f'-4) <f' c'>( a')] |
        <e' c' bes'>4. <g' e' c'>8-\tweak extra-offset #'(0 . 0.6) \staccato |
        <e'-\tweak extra-offset #'(0 . 1.4) -2 c'-\tweak extra-offset #'(0 . 7.4) -1>([ g'-\tweak extra-offset #'(0 . 0.4) -3) <g' e'>( c'')] |
        <c''-\tweak extra-offset #'(0 . 1.3) -5 a'-\tweak extra-offset #'(0 . 8.5) -3>4. <f'^2 a'^4>8-\tweak extra-offset #'(0 . 0.5) \staccato |
        <c' a>([ f') <f' c'>( a')] |
        <e' c' bes'>4. <g' e' c'>8-\tweak extra-offset #'(0 . 0.6) \staccato |
        e'([ c''-4) c''-5-. e']-. |
        g'-\tweak extra-offset #'(0 . 0.4) -4-.[\> f'-3( es'! c')]\! |
        \bar "||"
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \key bes \major \repeat volta 2 { <f_\tweak extra-offset #'(-0.5 . 0.9) -1 bes,_\tweak extra-offset #'(0 . 1.3) -4>4. <f bes,>8-\tweak extra-offset #'(0 . 0.7) \staccato |
        <f bes,>4. <f bes,>8-\tweak extra-offset #'(0 . 0.4) \staccato |
        <f bes,>4-\tweak extra-offset #'(0 . 0.6) \staccato <f bes,>-\tweak extra-offset #'(0 . 0.6) \staccato |
        <f a,>-. <f a,>-\tweak extra-offset #'(0 . 0.6) \tenuto |
        <f a,>4. <f a,>8-\tweak extra-offset #'(0 . 0.4) \staccato |
        <f bes,>4. <f bes,>8-. |
        <f, es c>4 <f, es c>-. |
        <d bes,>-- r-\tweak extra-offset #'(-1.0 . 0.1) _\markup { \fontsize #2.02 \italic "Fine." } |
        } \once \override DynamicLineSpanner.Y-offset = #4.42 <f,_4 c a,>^\tweak extra-offset #'(-2.3 . -0.6) \f <f, c a,> |
        <g, c, bes,>8-. <g, c, bes,>-. <g, c, bes,>4 |
        <g, c, bes,> <g, c, bes,> |
        <f,^3 a,^1>8-\tweak extra-offset #'(0 . 0.4) \staccato <f, a,>-\tweak extra-offset #'(0 . 0.4) \staccato <f, a,>4 |
        <f, c a,> <f, c a,> |
        <g, c, bes,>8-\tweak extra-offset #'(0 . 0.5) \staccato <g, c, bes,>-\tweak extra-offset #'(0 . 0.5) \staccato <g, c, bes,>4 |
        <g, c, bes,> <g, c, bes,> |
        <f,^3 a,^1>-\tweak extra-offset #'(-2.10 . 0.05) _\markup { \fontsize #1.17 \italic "D. C. al Fine." } r |
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
