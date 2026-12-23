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

% The lower part of page 11 of the scan: Study No. 15 with its eight lines and the plate number at the foot. No. 14, above
% it on the same page, is not part of this file. Every eighth under a beam has the one tremolo stroke of the scan.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 5.6\mm
  left-margin = 14.9\mm
  right-margin = 12.4\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #1 \with-dimensions #'(0 . 0) #'(-1 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #1 \with-dimensions #'(0 . 0) #'(-1 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key c \major
  \time 4/4
  \omit Score.BarNumber
    \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.16)) \euterpes-bars "28.9 51.7 74.5 97.1"
  c'8:16[ b8:16 a8:16 g8:16] c'8:16[ e'8:16 g'8:16 a'8:16_4] |
  g'8:16[ e'8:16 c'8:16 d'8:16_0] e'8:16[ c'8:16 b8:16 a8:16] |
  g8:16[ b8:16 d'8:16_4 c'8:16] b8:16[ d'8:16_0 f'8:16 e'8:16] |
  d'8:16_0[ f'8:16 b'8:16 a'8:16_0] g'8:16[ f'8:16 e'8:16 d'8:16_0] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.84)) \euterpes-bars "26.5 49.9 73.6 97.0"
  c'8:16[ e'8:16 g'8:16 a'8:16_4] g'8:16^3[ c''8:16^2 e''8:16^0 a''8:16] |
  g''8:16[ e''8:16^0 c''8:16 d''8:16] e''8:16^4[ c''8:16 b'8:16 a'8:16^0] |
  g'8:16[ b'8:16 d''8:16 c''8:16] b'8:16[ d''8:16 f''8:16 e''8:16^0] |
  d''8:16[ f''8:16 b''8:16 a''8:16] g''8:16[ f''8:16 e''8:16^0 d''8:16] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.96)) \euterpes-bars "26.5 49.8 73.5 96.9"
  c''8:16[ e''8:16^0 g''8:16 a''8:16] g''8:16[ e''8:16 c''8:16 d''8:16] |
  e''8:16^4[ d''8:16 c''8:16 b'8:16] a'8:16_0[ g'8:16 f'8:16 e'8:16] |
  a'8:16^0[ c''8:16 e''8:16^0 f''8:16] e''8:16^0[ c''8:16 a'8:16^0 b'8:16] |
  c''8:16[ a'8:16_0 f'8:16 e'8:16] d'8:16_0[ c'8:16 b8:16 a8:16] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.83)) \euterpes-bars "26.4 49.8 73.4 96.9"
  a'8:16_4[ f'8:16 e'8:16 d'8:16] d''8:16[ e''8:16^0 f''8:16 d''8:16] |
  a'8:16_0[ f'8:16 e'8:16 d'8:16_0] d''8:16[ e''8:16^0 f''8:16 d''8:16] |
  a'8:16_0[ f'8:16 e'8:16 d'8:16_0] a'8:16_4[ f'8:16 e'8:16 d'8:16_0] |
  b'8:16[ f'8:16_2 e'8:16 d'8:16] b'8:16[ g'8:16_3 f'8:16 d'8:16] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.96)) \euterpes-bars "26.4 49.9 73.5 96.9"
  c'8:16_3[ b8:16 a8:16 g8:16] a8:16[ b8:16 c'8:16 d'8:16_0] |
  e'8:16[ d'8:16_0 c'8:16 b8:16] c'8:16[ d'8:16_0 e'8:16 f'8:16] |
  g'8:16[ a'8:16_0 b'8:16 c''8:16] d''8:16[ e''8:16^0 f''8:16 g''8:16] |
  a''8:16[ f''8:16 d''8:16^3 b'8:16] g'8:16_3[ f'8:16 a8:16_1 b8:16_2] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.08)) \euterpes-bars "26.4 49.7 73.5 96.9"
  c'8:16[ b8:16 a8:16 g8:16] a8:16[ b8:16 c'8:16 d'8:16_0] |
  e'8:16[ d'8:16_0 c'8:16 b8:16] c'8:16[ d'8:16_0 e'8:16 f'8:16] |
  g'8:16[ a'8:16_0 b'8:16 c''8:16] d''8:16[ e''8:16^0 f''8:16 g''8:16] |
  a''8:16[ f''8:16 d''8:16^3 b'8:16^1] b''8:16^4[ g''8:16^2 f''8:16 d''8:16^3] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.99)) \euterpes-bars "26.3 49.5 73.3 96.8"
  c''8:16_2[ b'8:16 a'8:16 g'8:16] c''8:16[ e''8:16^0 g''8:16 f''8:16] |
  e''8:16^0[ f''8:16 d''8:16 e''8:16^4] c''8:16[ d''8:16 b'8:16 g'8:16] |
  c''8:16[ b'8:16 a'8:16_0 g'8:16] c''8:16[ e''8:16^0 g''8:16 f''8:16] |
  e''8:16^0[ f''8:16 d''8:16 e''8:16^4] c''8:16[ d''8:16 b'8:16 g'8:16] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.03)) \euterpes-bars "26.3 49.3 73.2 96.8"
  c''8:16[ d''8:16 e''8:16^4 d''8:16] c''8:16[ b'8:16 a'8:16_0 g'8:16] |
  f'8:16[ g'8:16 a'8:16_4 g'8:16] f'8:16[ e'8:16 d'8:16_0 c'8:16] |
  b8:16[ c'8:16 d'8:16_4 c'8:16] b8:16[ g8:16 a8:16 b8:16] |
  c'8:16[ g8:16 b8:16_2 g8:16] c'8 r r4 \bar "|."
}

\markup \vspace #0
\euterpes-space "50.5"

\markup \line { \hspace #3 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -46.8) \bold \fontsize #0.6 "Nº 15. Allegro." }

\score {
  \new Staff \study
  \layout { }
}
