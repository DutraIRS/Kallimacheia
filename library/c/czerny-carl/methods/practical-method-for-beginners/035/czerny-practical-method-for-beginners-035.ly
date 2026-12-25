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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 35, page 18 of the print, 2 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.55)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 18
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.62\mm
  paper-height = 293.13\mm
  top-margin = 10\mm
  bottom-margin = 3\mm
  left-margin = 15.33\mm
  right-margin = 13.64\mm
  indent = 11.86\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "35." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.67) (alignment-distances . (8.12))) \euterpes-bars "19.94 31.92 43.91 56.07 68.09 79.78 91.63 102.38" \euterpes-places "9.7 12.5 15 17.6 | 22 24.5 27.2 29.8 | 33.8 36.5 39.1 41.7 | 46.1 48.7 51.3 53.7 | 58 60.6 63.2 65.8 | 70 72.7 75.4 77.7 | 81.8 84.6 86.9 89.5 | 93.6 96.4 98.8" <g e c'-\tweak extra-offset #'(0 . 1.1) -4>4 <g e c'>-. <g e c'>-\tweak extra-offset #'(0 . -0.5) \staccato <g e'-\tweak extra-offset #'(0 . 0.1) -5 c'>-. |
        <g e' c'>-. <g d'^4 b>-. <g d' b>2^- |
        <g d'-\tweak extra-offset #'(0 . 0.1) -4 b>4-. <g d' b>-. <g d' b>-. <g f'-\tweak extra-offset #'(0 . 0.3) -5 d'>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <g f' d'>-. <g e'^4 c'>-. <g e' c'>2^- |
        <e' c'>4-. <e' c'>-. <e' c'>-. <e' c' a'>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <g' d' b>-. <d'^4 b^2>-. \stemUp <g^\tweak extra-offset #'(0 . 0.5) -1 b^\tweak extra-offset #'(0 . 0.4) -3>2_- \stemNeutral |
        <d'-\tweak extra-offset #'(0 . 1.6) -5 b-\tweak extra-offset #'(0 . 6.8) -3>4-. <c'^\tweak extra-offset #'(0 . -0.3) -4 a^\tweak extra-offset #'(0 . -0.3) -2>-. <g-\tweak extra-offset #'(0 . 7.2) -1 b-\tweak extra-offset #'(0 . 1.9) -3>-. <d-\tweak extra-offset #'(0 . 7.8) -2 a-\tweak extra-offset #'(0 . 1.7) -5>-. |
        <g^\tweak extra-offset #'(0 . -1.0) -4 b,^\tweak extra-offset #'(0 . -1.1) -1>1^- |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.02) (alignment-distances . (7.74))) \euterpes-bars "19.78 31.54 46.89 59.61 71.73 84.38 97.27 109.31" \euterpes-places "9.9 12.5 15.1 17.6 | 21.7 24.3 26.8 29.4 | 33.7 36.9 40.5 43.8 | 49 52.4 54.9 57.3 | 61.6 64.2 66.9 69.5 | 73.8 76.5 79.3 81.9 | 86.7 89.5 92.2 94.8 | 99.5 102.4 105.4" <g f'^\tweak extra-offset #'(0 . 0.4) -5 d'>4-\tweak extra-offset #'(0 . 0.5) \staccato <g f' d'>-\tweak extra-offset #'(0 . 0.5) \staccato <g f' d'>-\tweak extra-offset #'(0 . 0.4) \staccato <g f' d'>-\tweak extra-offset #'(0 . 0.4) \staccato |
        <g f' d'>-. <g e'^4 c'>-. <g e'^\tweak extra-offset #'(0 . 0) -5 c'>2^- |
        <g f d'-\tweak extra-offset #'(0 . 1.6) -5 b>4-. <g f d' b>-. <g f d' b>-. <g f d' b>-. |
        <g f d' b>-. <g e c'^\tweak extra-offset #'(0 . 0.9) -4>-. <g e c'^5>2^- |
        <f-\tweak extra-offset #'(-0.4 . 6.9) -1 a-\tweak extra-offset #'(0 . 1.6) -2>4-._\tweak extra-offset #'(-0.3 . 1.3) \f <f c'^\tweak extra-offset #'(0 . 1.2) -4 a>-. <f'-\tweak extra-offset #'(0 . 0.5) -5 c' a>-\tweak extra-offset #'(0 . 0.5) \staccato <f' c' a'-\tweak extra-offset #'(0 . 0.4) -5>-. |
        <g'^4 e' c'>-. <g' e' c'>-. <g' e' c''>2^- |
        <g'-\tweak extra-offset #'(0 . 1.6) -5 e'-\tweak extra-offset #'(0 . 7.7) -3>4-. <f'^\tweak extra-offset #'(0 . 0.8) -4 d'^\tweak extra-offset #'(0 . 0.7) -2>-\tweak extra-offset #'(0 . 0.5) \staccato <e'-\tweak extra-offset #'(0 . 1.6) -3 c'-\tweak extra-offset #'(-0.4 . 6.9) -1>-. <g-\tweak extra-offset #'(0 . 6.7) -2 d'-\tweak extra-offset #'(0 . 1.5) -5>-. |
        <e^1 c'^4>1 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \clef bass \repeat volta 2 { \once \override DynamicLineSpanner.Y-offset = #3.65 c,,4-.^\tweak extra-offset #'(-1.63 . 0) \f c,_\tweak extra-offset #'(0 . 0.0) -1-. c,_\tweak extra-offset #'(0 . -0.2) -2-. c,_\tweak extra-offset #'(0 . -0.1) -1-. |
        g,,,-\tweak extra-offset #'(0 . -0.5) \staccato g,,_\tweak extra-offset #'(0 . -0.5) -1-. g,,_\tweak extra-offset #'(0 . -0.7) -2-. g,,_\tweak extra-offset #'(-0.4 . -0.6) -1-. |
        g,,,-. g,,_1-. g,,_2-. g,,_1-. |
        c,,-\tweak extra-offset #'(0 . -0.5) \staccato c,_\tweak extra-offset #'(0 . 0.0) -1-. c,_\tweak extra-offset #'(0 . 0) -2-. c,_\tweak extra-offset #'(0 . 0.0) -1-. |
        a,,,-. a,,_1-. a,,_2-. a,,_1-. |
        d,,-. d,_\tweak extra-offset #'(-0.5 . -0.7) -1-. d,_\tweak extra-offset #'(-0.7 . -0.7) -2-. d,_\tweak extra-offset #'(-0.7 . -0.7) -1-. |
        d,,-. d,_\tweak extra-offset #'(-0.7 . -0.8) -1-. d,_\tweak extra-offset #'(-0.8 . -0.9) -2-. d,_\tweak extra-offset #'(-0.5 . -0.9) -1-. |
        g,,^\tweak extra-offset #'(0 . -1.2) -5-\tweak extra-offset #'(0 . -0.5) \staccato g,-. g,,2 |
        } \repeat volta 2 { b,,,4-.^\p b,,_1-. b,,_\tweak extra-offset #'(0 . -0.4) -2-. b,,_\tweak extra-offset #'(0 . -0.4) -1-. |
        c,,-\tweak extra-offset #'(0 . -0.4) \staccato c,_\tweak extra-offset #'(0 . -0.1) -1-. c,_\tweak extra-offset #'(0 . -0.2) -2-. c,_1-. |
        g,,,-. g,,_\tweak extra-offset #'(0 . -0.6) -1-. g,,_\tweak extra-offset #'(0 . -0.6) -2-. g,,_\tweak extra-offset #'(0 . -0.5) -1-. |
        c,,-. c,_\tweak extra-offset #'(0 . 0) -1-. c,_2-. c,_1-. |
        f,,, f,,_\tweak extra-offset #'(0 . -0.5) -1-. f,,_\tweak extra-offset #'(0 . -0.4) -2-. f,,_\tweak extra-offset #'(0 . -0.5) -1-. |
        g,,,-\tweak extra-offset #'(0 . -0.6) \staccato g,,_\tweak extra-offset #'(0 . -0.5) -1-. g,,_\tweak extra-offset #'(0 . -0.6) -2-\tweak extra-offset #'(0 . -0.4) \staccato g,,_\tweak extra-offset #'(0 . -0.3) -1-. |
        g,,,-\tweak extra-offset #'(0 . -0.5) \staccato g,,_\tweak extra-offset #'(0 . -0.4) -1-. g,,_\tweak extra-offset #'(0 . -0.6) -2-. g,,_\tweak extra-offset #'(0 . -0.4) -1-. |
        c,,_5-. c,-. c,,2 |
        }
      }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
