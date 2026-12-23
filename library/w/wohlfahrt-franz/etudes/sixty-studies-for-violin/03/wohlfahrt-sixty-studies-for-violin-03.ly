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

% Page 4 of the scan, the part that belongs to No. 3: Study No. 3 with its six lines and the plate number at the
% foot. The upper half of the page is No. 2, in its own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 21)

\paper {
  top-margin = 4\mm
  bottom-margin = 0\mm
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

\euterpes-space "70.6"

\markup \line { \hspace #6.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -68.4) \bold \large "Nº 3. Moderato." }

study = {
  \key g \major
  \time 2/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.30)) \euterpes-bars "29.15 47.82 66.9 85.84 104.83"
  e''16_\tweak extra-offset #'(-0.3 . 1) \f ^4 d'' c'' b' a'^0 b' c'' a'^0 |
  d''16 c'' b' a'^4 g' a'_0 b' g' |
  c''16 b' a'_0 g' fis' d'_0 e' fis' |
  g'16 b' d'' g'' b'' a'' g'' fis'' |
  e''16^0 d'' c'' b' a'^0 b' c'' a'^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.78)) \euterpes-bars "26.8 46.53 66.39 86.02 104.97"
  d''16 c'' b' a'^4 g' a'_0 b' g' |
  fis'16 e' d'_0 c' b d'_0 g' b' |
  c''16 d'' e''^0 fis'' g'' b' c'' d'' |
  e''16^0 g'' fis'' g'' a'' g'' fis'' e''^0 |
  d''16^3 b' g'^3 b' d'' g'' fis'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.88)) \euterpes-bars "26.39 46.21 66.02 85.84 104.78"
  e''16^0 g'' fis'' g'' a'' g'' fis'' e''^0 |
  d''16 b' g' b' d'' b' e''^4 d'' |
  c''16 a'^0 d'' c'' b' g' c'' b' |
  a'16_0 g' fis' e' d'_0 d'' e''_4 d'' |
  c''16 a'^0 d'' c'' \stemDown b' g'^3 c'' b' \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.12)) \euterpes-bars "25.89 45.21 64.67 84.09 104.9"
  a'16_0 g' fis' e' d'_0 c' b a |
  g16 a b c' d'_0 e' fis' g' |
  a'16^0 b' c'' d'' e''^4 a'^0 b' c'' |
  e''16^4 d'' c'' b' c'' d'' e''^0 fis'' |
  a''16 g'' d''^3 b' g' b' c'' d'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.33)) \euterpes-bars "26.36 45.91 65.73 85.14 104.9"
  e''16^4 d'' c'' b' a'^0 b' c'' a'^0 |
  d''16 c'' b' a'^4 g' a'_0 b' g' |
  c''16 b' a'_0 g' fis' d' e' fis' |
  g'16 b' d'' g'' b'' b' c'' d'' |
  e''16^4 d'' c'' b' a'^0 b' c'' a'^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.62)) \euterpes-bars "27.54 47.95 68.46 88.83 105.3"
  d''16 c'' b' a'^4 g' a'_0 b' g' |
  fis'16 e' d'_0 c' b d'_0 g' b' |
  c''16 d'' e''^0 fis'' g'' b'' a'' g'' |
  fis''16 e''^0 d'' c'' b' g'_3 fis' e' |
  d'16_0 c' b a g4 \bar "|."
}

\score {
  \new Staff \study
  \layout { }
}

\euterpes-space "-2"

\markup \line { \hspace #0 \bold \abs-fontsize #8.2 "17549" }
