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

% Page 4 of the scan, the part that belongs to No. 2: the page number, the note on the bowings of Etudes 2, 3 and 7
% (German and English), and Study No. 2 with its five lines. The lower half of the page is No. 3, in its own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 21)

\paper {
  top-margin = 4\mm
  bottom-margin = 2\mm
  left-margin = 11.9\mm
  right-margin = 9.8\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 12.4) (minimum-distance . 8) (padding . 1) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  score-markup-spacing.basic-distance = 4
}

\header { tagline = ##f }

\markup \line { \hspace #0.6 \bold \fontsize #-0 "4" } % printed page number
\euterpes-space "-0.7"
\markup \line {
  \hspace #0.8
  \override #'(baseline-skip . 2.3) \fontsize #-1.1 \left-column { \line { \hspace #1 "Auch bei der zweiten, dritten und siebenten Etude be-" } "nutze man die vor Etude I stehenden Stricharten." }
  \hspace #2
  \override #'(baseline-skip . 2.3) \fontsize #-1.1 \left-column { \line { \hspace #1 "In the second, third and seventh Études the same bow-" } "ings that were given for the first Étude are to be used." }
}

\euterpes-space "-0.3"

\markup \line { \hspace #3.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 0.9) \bold \large "Nº 2. Allegro moderato." }

study = {
  \time 4/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.46)) \euterpes-bars "25.43 45.38 65.43 85.52 104.69"
  c'8_\tweak extra-offset #'(-1.8 . 3.3) \f e' a'_4 g' f' e' d'_0 c' |
  b8 c' d'_4 c' b g a b |
  c'8 e' a'_4 g' f' e' d'_0 c' |
  b8 c' d'_4 c' b g a b |
  c'8 e' a'_4 g' f' e' d'_0 e' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.64)) \euterpes-bars "24.23 43.88 65.1 85.4 105.48"
  f'8 a'_0 d'' c'' b' a'_0 g' f' |
  e'8 g' f' e' d'_0 f' e' d'_0 |
  c'8 g a b c' d' e' fis' |
  g'8 b' e''^4 d'' c'' b' a'_0 g' |
  fis'8 g' a'_4 g' fis' d'_0 e' fis' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.33)) \euterpes-bars "24.4 44.89 64.82 85.81 104.8"
  g'8 b' e''^4 d'' c'' b' a'_0 g' |
  fis'8 g' a'_4 g' fis' d'_0 e' fis' |
  g'8 b' e''^4 d'' c'' b' a'^0 b' |
  c''8 e''^0 a'' g'' fis'' e''^0 d'' c'' |
  b'8 d'' c'' b' a'^0 c'' b' a'^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.33)) \euterpes-bars "20.77 36.5 52.36 68.36 85.73 104.8"
  g'8 b' e''^4 d'' c'' b' a'_0 g' |
  f'8 b' d'' c'' b' a'_0 g' f' |
  e'8 g' c'' b' a'_0 g' f' e' |
  d'8_0 f' b' a'_0 g' f' e' d'_0 |
  c'8 e' a'_4 g' f' e' d'_0 c' |
  b8 c' d'_4 c' b g a b |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.81)) \euterpes-bars "21.83 38.75 55.58 72.51 89.1 105.3"
  c'8 e' a'_4 g' f' e' d'_0 c' |
  b8 c' d'_4 c' b g a b |
  c'8 e' a'_4 g' f' e' d'_0 e' |
  f'8 a'_0 d'' c'' b' a'_0 g' f' |
  e'8 g' f' e' d'_0 f' e' d'_0 |
  c'8 e' g' e' c' r r4 \bar "|."
}

\score {
  \new Staff \study
  \layout { }
}
