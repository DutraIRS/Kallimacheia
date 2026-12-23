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

% Page 12 of the scan, upper part: the page number and Study No. 16 with its five lines. No. 17, which begins lower on
% the same page, is not part of this file. The scan is cut off at its right edge, so the bar lines that end the lines
% (and the closing double bar) cannot be seen there.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 12.3\mm
  right-margin = 12.1\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key c \major
  \time 3/4
  \omit Score.BarNumber
    \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.76)) \euterpes-bars "18.8 24.6 36.3 42.2 54.1 66.5 78.0 88.2 98.9"
  e'8_\mf([  f'_2 fis'_2 g' a'_4 g')] |
  c''2. |
  e'8([  f'_2 fis'_2 g' a'_4 g')] |
  e''2.^4 |
  d''8([  b' c''^2 cis''^2 d'' e''^4)] |
  d''8([  b' c''!^2 cis''^2 d'' e''^4)] |
  d''8([  b' c''!^2 cis''^2 d'' e''^4)] |
  d''8([  c''! b' a'_0 g' f')] |
  e'8([  f'_2 fis'_2 g' a'_4 g')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.58)) \euterpes-bars "9.6 22.3 28.5 41.6 55.1 68.7 81.5 93.7 98.6"
  c''2. |
  e'8([  f'_2 fis'_2 g' a'_4 g')] |
  e''2.^4 |
  b'8([  c''^2 cis''^2 d'' e''^4 b')] |
  d''8([  cis''^2 c''!^2 b' c'' a')] |
  g'8([  a' ais'_1 b'_1 a'!_0 g')] |
  fis'8([  g' a'_4 g' fis' f'!_2)] |
  e'8([  f'_2 fis'_2 g' a'_4 g')] |
  c''2. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.63)) \euterpes-bars "15.5 20.0 31.8 44.4 57.2 61.6 74.9 79.8 93.8 98.6"
  e'8([  f'_2 fis'_2 g' a'_4 g')] |
  e''2.^4 |
  cis''8([  d'' e''^4 d'' c''! b')] |
  ais'8_1([  b'_1 c'' b' a'! g')] |
  fis'8([  a'^0 c'' d'' e''^0 fis'')] |
  g''2. |
  g''8([  fis''^1 eis''^1 fis''^1 a'' fis'')] |
  c''2. |
  e''!8^4([  d'' cis'' d'' fis'' g'')] |
  b''2. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.71)) \euterpes-bars "15.4 28.6 40.4 45.1 57.7 62.3 73.3 77.5 88.2 98.6"
  b'8([  c''^2 cis''^2 d'' e''^4 b'^1)] |
  d''8([  cis''^2 c''!^2 b' c'' a'^0)] |
  g'8([  b' c'' d'' e''^0 fis'')] |
  g''2. |
  a''8^3([  aes''^3 g'' f''! e''^0 f'')] |
  d''2. |
  c''8([  b' c'' d'' ees''^4 c'')] |
  g'2. |
  aes'8_4([  g' f' e' f' d'_0)] |
  g'8([  f' ees' d'_0 ees' c')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.87)) \euterpes-bars "16.9 21.3 33.5 37.9 51.1 55.9 69.3 81.2 93.6 98.4"
  g8([  b c' d'_0 e'! fis')] |
  g'2. |
  e'8([  f'_2 fis'_2 g' a'_4 g')] |
  c''2. |
  a'8([  bes'^1 b'!^1 c'' d'' c'')] |
  a''2. |
  g''8([  fis'' a'' g'' e''^0 c'')] |
  b'8([  g' f' d'_0 b g)] |
  c'8([  e' f' g' a'_0 b')] |
  c''2. \bar "|."
}

\markup \line { \bold \fontsize #-0.4 "12" } % printed page number
\euterpes-space "0.28"
\markup \line { \hspace #5 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 1.4) \bold \fontsize #0 "Nº 16. Moderato." }

\score {
  \new Staff \study
  \layout { }
}
