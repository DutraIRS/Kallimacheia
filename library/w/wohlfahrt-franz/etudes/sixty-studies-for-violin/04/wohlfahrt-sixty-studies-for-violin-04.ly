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

% Page 5 of the scan, the part that belongs to No. 4: the page number, Study No. 4 with its seven lines. The
% bowing exercises and No. 5 below it are in their own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 10.3\mm
  right-margin = 11.3\mm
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

\euterpes-space "-0.6"
\markup \fill-line { \null \bold \fontsize #-0.4 "5" } % printed page number
\euterpes-space "-2.50"
\markup \line { \hspace #5.4 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 4.2) \bold \fontsize #0.6 "Nº 4. Allegretto." }

study = {
  \key g \major
  \time 2/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.37)) \euterpes-bars "24 40.3 56.2 67.8 84.6 101.2"
  d''8_\tweak extra-offset #'(-0.3 . 1) \mf b'16 c'' d''8 g''16 a'' |
  b''8 b'16 c'' d''8 e''16^4 d'' |
  \stemUp c''8 a'16_0 b' \stemNeutral c''8 b''16 a'' |
  g''8 b'16 c'' d''4 |
  d''8 b'16 c'' d''8 g''16 a'' |
  b''8 b'16 c'' d''8 e''16^4 d'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.88)) \euterpes-bars "21.8 37.9 54 69.9 85.9 101.2"
  cis''8 b''16 a'' g''8 b'16 cis'' |
  d''8 a'16_0 fis' d'8_0 e''16_4 d'' |
  c''!8 fis''16 g'' a''8 b''16 a'' |
  g''8 b'16 c'' d''8 e''16^4 d'' |
  c''8 fis''16 g'' a''8 b''16 a'' |
  g''8 b'16 c'' d''8 g''16 a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.87)) \euterpes-bars "22 38.1 54.2 70.1 86.1 101.2"
  b''8 fis''16 dis''^3 b'8 dis''16 fis'' |
  a''8 g''16 fis'' g''8 fis''16 e''^0 |
  d''8 cis''16 b' a'8^0 d''16 fis'' |
  b''8 b'16 cis'' d''8 cis''16 d'' |
  e''8^4 a'16^0 a' a'8 fis''16 g'' |
  b''8 a''16 a'' a''8 b''16 a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.44)) \euterpes-bars "21.9 38 54.1 70 86.1 101.2"
  g''8 a'16^0 a' a'8 a''16 g'' |
  fis''8 d''16 d'' d''8 cis''16 d'' |
  e''8^4 a'16^0 a' a'8 fis''16 g'' |
  b''8 a''16 a'' a''8 cis''16 d'' |
  e''8^0 g''16 b'' a''8 b'16 cis'' |
  d''8 cis''16 d'' e''8^4 d''16 cis'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.17)) \euterpes-bars "22.1 38 54.1 70.1 86.2 101.2"
  d''8 cis''16 d'' e''8^4 d''16 cis'' |
  d''8 a'16^0 a' a'8 e''16^4 d'' |
  d''8 b'16 b' b'8 e''16^4 d'' |
  d''8 c''!16 c'' c''8 fis''16 g'' |
  b''8 a''16 gis'' a''8 b'16 c'' |
  d''8 b'16 c'' d''8 g''16 a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.74)) \euterpes-bars "22.1 38 51.1 69.7 86.1 101.2"
  b''8 b'16 c'' d''8 e''16^4 d'' |
  c''8 a'16^0 b' c''8 b''16 a'' |
  g''8 b'16 c'' d''4 |
  d''8 b'16 c'' d''8 g''16 a'' |
  b''8 b'16 c'' d''8 g''16 fis'' |
  e''8^0 a''16 g'' fis''8 b''16 a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.15)) \euterpes-bars "21.9 38.9 55.4 72 88.8 101.2"
  g''8 b''16 g'' d''8 e''16^0 fis'' |
  g''8 b''16 g'' d''8 e''16^0 fis'' |
  g''8 b''16 g'' d''8^3 g''16 d'' |
  b'8^1 d''16^3 b' g'8 b'16 g' |
  d'8_0 g'16 d'_0 b8 d'16_4 b |
  g8 r r4 \bar "|."
}

\score {
  \new Staff \study
  \layout { }
}
