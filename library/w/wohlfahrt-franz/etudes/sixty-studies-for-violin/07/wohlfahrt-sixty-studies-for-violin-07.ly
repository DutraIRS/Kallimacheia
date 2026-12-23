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

% Study No. 7 runs from page 6 of the scan into page 7: the lower part of page 6 (the heading, four lines and the
% plate number at the foot) and the upper part of page 7 (the page number and four lines). Nos. 6, 8 and 9, which share
% these pages, are in their own files.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  two-sided = ##t
  inner-margin = 12.8\mm
  outer-margin = 11.3\mm
  binding-offset = 0\mm
  first-page-number = 6
  indent = 0
  print-page-number = ##t
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \unless \on-first-page \fill-line { " " \bold \fontsize #-0.4 "7" } % printed page number
  evenHeaderMarkup = \markup \unless \on-first-page \fill-line { " " \bold \fontsize #-0.4 "7" } % printed page number
  oddFooterMarkup = \markup \raise #1.02 \if \on-first-page \with-dimensions #'(0 . 0) #'(-1.02 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #1.02 \if \on-first-page \with-dimensions #'(0 . 0) #'(-1.02 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key g \minor
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.24)) \euterpes-bars "28.1 46.4 64.4 81.9 101.2"
  bes'8_\tweak extra-offset #'(-0.6 . 0.5) \f a'^0 bes' c'' d'' c'' bes' a'^0 |
  g'8 fis' g' a'_0 bes' a'_0 g' f'! |
  ees'8 d'_0 c' bes a c' f' ees' |
  d'8_0 ees' f' d'_0 bes d'_0 f' bes' |
  d''8 cis'' d'' ees''^4 d'' bes' g' f' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.56)) \euterpes-bars "26.9 47.5 66.6 83.4 101.2"
  e'!8 f' g' bes' e''!^0 f'' g'' bes'' |
  a''8 gis'' a'' f'' g''! fis'' g'' e''!^0 |
  f''!8 e''!^0 f'' c'' a' f' g' a'_0 |
  bes'8 a'^0 bes' c'' d'' c'' bes' a'^0 |
  g'8 fis' g' a'_0 bes' a'_0 g' f'! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.41)) \euterpes-bars "25.4 43.3 63.4 83.1 101.2"
  ees'8 d'_0 c' bes a c' f' ees' |
  d'8_0 ees' f' d'_0 bes d'_0 ees' f' |
  g'8 fis' g' bes' ees''^4 g'' bes''^4 g'' |
  f''8 e''!^0 f'' d'' a'^0 bes' c'' d'' |
  ees''!8^4 d'' ees'' c'' a'_0 f' ees' c' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.46)) \euterpes-bars "26.1 46.3 65.1 83.2 101.2"
  a8 bes d'_0 f' bes' d'' f'' bes'' |
  a''8 gis'' a'' f'' e''!^0 c'' bes' g'! |
  f'8 e'! f' a'_4 c' f' a'_0 c'' |
  bes'8 a'^0 bes' g'' f'' c'' a'^0 f' |
  e'!8 f' g' a'_0 bes' c'' d'' e''! |
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.20)) \euterpes-bars "24.6 42.6 61.8 81 101.2"
  f''8 e''!^0 f'' g'' a'' f'' g'' a'' |
  bes''8 a'' bes'' f'' d'' bes' c'' d'' |
  c''8 b'! c'' f'' a'' c'' bes'! g'' |
  f''8 e''!^0 f'' c'' a'_0 f' g' a'_0 |
  bes'8 a'^0 bes' c'' d'' c'' bes' a'^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.39)) \euterpes-bars "26.3 43.8 61.9 82.5 101.2"
  g'8 fis' g' a'_0 bes' a'_0 g' f'! |
  ees'8 d'_0 c' bes a c' f' ees' |
  d'8_0 ees' f' d'_0 bes d'_0 f' bes' |
  d''8 cis'' d'' ees''^4 d'' bes' g' f' |
  e'!8 f' g' bes'_1 e''!^0 f'' g'' bes'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.39)) \euterpes-bars "28.5 47.7 65.2 84.3 101.2"
  a''8 gis'' a'' f'' g''! fis'' g'' e''!^0 |
  f''!8 e''!^0 f'' c'' a'_0 f' g' a'_0 |
  bes'8 a'^0 bes' c'' d'' c'' bes' a'^0 |
  g'8 fis' g' a'_0 bes' a'_0 g' f'! |
  ees'8 d'_0 c' bes a c' f' ees' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.93)) \euterpes-bars "27.2 48.4 67.9 86.8 101.2"
  d'8_0 ees' f' d'_0 bes d'_0 ees' f' |
  g'8 fis' g' bes' ees''^4 g'' bes''^4 g'' |
  f''8 e''!^0 f'' d'' a'^0 bes' c'' d'' |
  ees''!8 d'' ees'' c'' a'_0 f' ees' c' |
  a8 bes d'_0 f' \once \stemUp bes'4 r \bar "|."
}

\markup \vspace #43
\noPageBreak
\euterpes-space "10"

\markup \line { \hspace #7.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 29.0) \bold \fontsize #0.6 "Nº 7. Allegro moderato." }

\noPageBreak
\score {
  \new Staff \study
  \layout { }
}
