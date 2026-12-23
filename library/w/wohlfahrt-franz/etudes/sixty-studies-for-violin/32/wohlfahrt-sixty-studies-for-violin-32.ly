\version "2.26.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (bars) (string?)
   "Euterpes' own: where each bar line of this line stands, in staff spaces from the staff's left end. LilyPond does nothing."
   #t)
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end


% Page 3 of the scan (book II, plate 17550): the page number, Study No. 32 in eleven lines and the plate number.

#(set-global-staff-size 20.4)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 9\mm
  bottom-margin = 17\mm
  left-margin = 12\mm
  right-margin = 15.8\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \fill-line { \bold \fontsize #-2.7 "17550" " " }
  evenFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \fill-line { \bold \fontsize #-2.7 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.23)) \euterpes-bars "16.1 25.3 34.4 42.9 53.0 66.9 83.0 89.5 103.9"
  \partial 4. g8_\f[^\upbow a b] |
  c'2 g |
  c'2 g |
  c'2_1 e'_3 |
  g'2_1 c''^4 |
  c'4_1 e'_3 g'_1 c''^4 |
  e''4^2 g''^4 c'''8^3[^( b''^2) c'''^3 d'''^4] |
  c'''1^3 |
  c'2_1~ c'8[ g a b] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.82)) \euterpes-bars "13.6 23.1 32.6 43.4 56.3 72.6 86.1 103.9"
  c'2 g |
  c'2 g |
  c'2_1 e'_3 |
  g'2_1 c''^4 |
  e'4_3 g'_1 c''^4 e''^2 |
  d''4^1 fis''^3 a''^1 d'''^4 |
  b''4^2 g''^4 d''^1 b'^3 |
  g'2_1~ g'8[ d'_0 e'_1 fis'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.48)) \euterpes-bars "12.9 21.7 31.4 40.2 54.5 69.0 77.5 88.9 96.9 104.0"
  g'2 d' |
  g'2 d' |
  g'2_1 b'^3 |
  d''2^1 g''^4 |
  g'4_1 b'^3 d''^1 g''^4 |
  b''4^2 d'''^4 f''8^3[( e'') f'' g''] |
  e''1 |
  g4( c'_1) e' g' |
  c''1^4 |
  c'1_1 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.53)) \euterpes-bars "11.9 19.5 27.0 34.7 50.0 62.7 75.7 88.1 104.0"
  e''1^2 |
  c'1_1 |
  g''1^4 |
  c'1_1 |
  c'''2^3 bes''8[( a'' bes'' c'''] |
  a''4) f'' d'' a'_0 |
  d''4^1 f'' a'' d''' |
  b''!4 f'' d'' b' |
  g'4_1 d'_0 f'8_2[( e' f' g'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.58)) \euterpes-bars "18.8 38.0 52.5 69.6 76.9 85.7 94.7 103.9"
  e'4) g c'_1 e' |
  g'4 c'' bes'8[( a' bes' c''] |
  a'4) f'_4 a' c'' |
  f''8^3[( e'') f'' g''] f''4 b'' |
  c'''1 |
  c'2_1 c''^4 |
  c'2_1 e''^2 |
  c'2_1 g''^4 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.77)) \euterpes-bars "15.0 29.6 42.9 58.9 72.6 90.0 104.1"
  c'2_1 c'''^3 |
  d'4_0 fis'_2 a'_0 d''^1 |
  fis''4 a'' d''' c''' |
  b''8[( a'') b'' c'''] d'''4 g( |
  b4) d' g' f'! |
  e'8[( d') e' f'] g'4 e''^4( |
  d''4) fis'' b'' a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.84)) \euterpes-bars "20.6 36.9 50.1 62.6 75.1 81.0 96.2 104.2"
  g''2~ \stemUp g''8[ d' e' fis'] \stemNeutral |
  g'2~ g'8[ d' e' fis'] |
  g'4 b' d'' g'' |
  b''4 d'_0 g'_1 b' |
  d''4 f'' b'' c''' |
  d'''1~ |
  d'''4 r r8 g[^\upbow a b] |
  c'2 g |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.55)) \euterpes-bars "14.1 23.7 34.0 49.5 66.5 73.4 88.8 95.4 104.1"
  c'2 g |
  c'2_1 e' |
  g'2 c'' |
  c'4 e' g' c'' |
  e''4 g'' c'''8[( b'') c''' d'''] |
  c'''1 |
  c'2_1~ c'8[ c' d' e'] |
  f'2 c' |
  f'2 c' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.92)) \euterpes-bars "13.7 23.4 37.6 50.8 56.8 70.9 78.7 86.8 94.7 104.2"
  f'2 a' |
  c''2 f'' |
  f'4_4 a' d'' f'' |
  g4( b) d' g' |
  e'1 |
  c'2~ c'8[ g a b] |
  c'2 g |
  c'2 g |
  c'2_1 e' |
  g'2 c'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.75)) \euterpes-bars "19.0 34.8 47.5 60.8 74.0 88.3 104.2"
  c'4 e' g' c'' |
  e'4_3 g' c'' e'' |
  f''8[( e'') f'' g''] f''2 |
  a''4 c''' b'' a'' |
  g''4 g c'_1 e' |
  g'4 e'' c'' a' |
  g'4 f'_4 \stemUp b' \stemNeutral a' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.21)) \euterpes-bars "18.2 26.7 36.3 46.1 56.6 72.2 86.8 93.0 104.1"
  g'4 g e'_3 d' |
  c'2 g |
  c'2 g |
  c'2_1 e'_3 |
  g'2_1 c''^4 |
  c'4 e' g' c'' |
  e''4 g'' c'''8[( b'') c''' d'''] |
  c'''1~ |
  c'''4 r r2 \bar "|."
}

\markup \line { \hspace #102.6 \bold \fontsize #0.2 "3" } % printed page number
\euterpes-space "1.72"
\markup \line { \hspace #5 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -4.1) \bold \fontsize #0.6 "Nº 32. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

