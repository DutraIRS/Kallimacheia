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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 10, page 5 of the print, 1 system.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.21)

\paper {
  oddFooterMarkup = \markup \raise #11.26 \with-dimensions #'(0 . 0) #'(-11.26 . 0) \fill-line { \line { \hspace #0.0 \bold \fontsize #-2.5 "11038" } "" }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 5
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.39\mm
  paper-height = 292.83\mm
  indent = 10.15\mm
  top-margin = 9.99\mm
  bottom-margin = 3\mm
  left-margin = 12.36\mm
  right-margin = 16.08\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "10." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice {
          \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.79) (alignment-distances . (10.90))) \euterpes-bars "15.06 23.89 32.49 39.95 51.05 57.45 65.81 72.58 80.54 89.00 97.91 105.43" \euterpes-places "9 12.1 | 17.6 20.5 | 26.1 29.4 | 35.8 | 44.9 48.1 | 53.8 | 59.6 62.8 | 68.8 | 74.7 77.7 | 82.5 85.7 | 91.6 94.6 | 101.3" <c''^\tweak extra-offset #'(-0.5 . -0.3) -5 g'^2 e'^\tweak extra-offset #'(-0.5 . 0.0) -1>2 <g' e' c''> |
          <g'^\tweak extra-offset #'(0 . -0.5) -4 e'^\tweak extra-offset #'(0 . -0.5) -2 c'^\tweak extra-offset #'(0 . -0.4) -1> <g' e' c'> |
          <b'^5 g'^3 d'^1> <g' d' b'> |
          <c''^5 g'^2 e'^1>1 |
          } \repeat volta 2 { <a'^5 f'^3 c'^1>2 <f' c' a'> |
          <g'^\tweak extra-offset #'(0 . -0.5) -4 e'^\tweak extra-offset #'(0.1 . -0.4) -2 c'^\tweak extra-offset #'(-0.1 . -0.3) -1>1 |
          <f'^5 d'^4 b^2>2 <f'^\tweak extra-offset #'(-0.4 . -0.2) -5 d'^4 b^2> |
          <e'^\tweak extra-offset #'(0 . -0.4) -5 c'^\tweak extra-offset #'(0 . -0.4) -3 g^1>1 |
          <d'^\tweak extra-offset #'(0 . -0.7) -4 b^\tweak extra-offset #'(0 . -0.6) -2 g^\tweak extra-offset #'(0 . -0.5) -1>2 <g d' b> |
          <e'^\tweak extra-offset #'(0 . -0.5) -5 c'^\tweak extra-offset #'(0 . -0.5) -3 g^\tweak extra-offset #'(0 . -0.4) -1> <g e' c'> |
          <f'-\tweak extra-offset #'(-0.4 . 1.1) -5 d'-\tweak extra-offset #'(0 . 6.3) -3> <d'-\tweak extra-offset #'(0 . 1.0) -4 b-\tweak extra-offset #'(0 . 5.6) -2> |
          c'1-\tweak extra-offset #'(0 . -0.6) -1 |
          }
        }
      >>
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef treble \repeat volta 2 { <g-\tweak extra-offset #'(-0.6 . 0.4) -1 e-\tweak extra-offset #'(0 . 0.5) -2 c-\tweak extra-offset #'(0 . 6.9) -4>2 <g e c> |
        <g e c> <g e c> |
        <g,^\tweak extra-offset #'(0 . -0.5) -5 f^\tweak extra-offset #'(-0.4 . -0.9) -1 d^\tweak extra-offset #'(0 . -0.8) -2> <g, f d> |
        <e-\tweak extra-offset #'(-0.4 . 0.7) -1 c-\tweak extra-offset #'(0 . 6.9) -3>1 |
        } \repeat volta 2 { <f-\tweak extra-offset #'(0 . 0.8) -2 c-\tweak extra-offset #'(0 . 7.1) -5 a-\tweak extra-offset #'(-0.4 . 0.7) -1>2 <f c a> |
        <g^\tweak extra-offset #'(-0.4 . -0.7) -1 e^\tweak extra-offset #'(-0.3 . -0.6) -3 c^\tweak extra-offset #'(-0.2 . -0.5) -5>1 |
        <g,-\tweak extra-offset #'(0 . 8.6) -5 f-\tweak extra-offset #'(-0.4 . 0.8) -1 d-\tweak extra-offset #'(0 . 0.9) -2>2 <g, f d> |
        <e^\tweak extra-offset #'(-0.5 . -0.6) -1 c^\tweak extra-offset #'(0 . -0.5) -3>1 |
        <g,^\tweak extra-offset #'(0 . -0.5) -5 d^\tweak extra-offset #'(0 . -0.6) -2>2 <g,^\tweak extra-offset #'(0 . -0.5) -5 d^\tweak extra-offset #'(0 . -0.6) -2> |
        <e-\tweak extra-offset #'(-0.4 . 0.8) -1 c-\tweak extra-offset #'(0 . 6.9) -3> <e-\tweak extra-offset #'(-0.4 . 0.8) -1 c-\tweak extra-offset #'(0 . 7.0) -3> |
        <g,^\tweak extra-offset #'(-0.4 . -0.6) -5 b,^\tweak extra-offset #'(-0.4 . -0.8) -3 d^\tweak extra-offset #'(-0.6 . -0.9) -1> <g,^\tweak extra-offset #'(-0.4 . -0.6) -5 d^\tweak extra-offset #'(0 . -0.9) -2 f^\tweak extra-offset #'(-0.4 . -0.9) -1> |
        <e-\tweak extra-offset #'(0 . 0.9) -1 c-\tweak extra-offset #'(0 . 7.0) -3>1 |
        }
      }
    >>
  >>
  \layout { }
  \midi { }
}
