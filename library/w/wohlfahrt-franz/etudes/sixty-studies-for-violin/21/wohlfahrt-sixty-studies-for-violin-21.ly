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

% Page 16 of the scan: the page number, Study No. 21 with its eleven lines and the plate number at the foot.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 11.8\mm
  right-margin = 13.1\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #2.97 \with-dimensions #'(0 . 0) #'(-2.97 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #2.97 \with-dimensions #'(0 . 0) #'(-2.97 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 3/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \slurUp
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.93)) \euterpes-bars "26.7 44.7 62.7 80.4 98.2"
  g'8-.-3\upbow-> g-. g'-.-> g-. g'-.-> g-. |
  \slurDown g'8->( fis' e') d'-._0 e'( fis' |
  g'-.->) g-. g'-.-> g-. g'-.-> g-. |
  g'8->( fis' e') d'-._0 e'( fis' |
  g'-.) d'-. b'-._1 d'-. d''-._3 d'-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.74)) \euterpes-bars "21.5 36.5 52.0 67.7 82.9 98.2"
  \slurUp g''8( fis'' g'') a''-. b''( g'' |
  d''-.) d'-._0 e''-.^4 d'-. c''-. d'-. |
  b'8( e''^4 d'') c''-. b'( a'^0 |
  g'-.) d'-._0 b'-._1 d'-. d''-._3 d'-. |
  g''8( fis'' g'') a''-. b''( g'' |
  d''-.) b'-. e''-.^4 c''-. fis''-. a'-.^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.43)) \euterpes-bars "21.4 36.4 51.9 67.6 82.9 98.3"
  g''8( b' c'') d''-. e''^0( fis'' |
  g'') b'-. c''( d'' e''^0) fis''-. |
  g''8( d''^3 e''^0) fis''-. g''( a'' |
  b''-.) b'-.^1 a''-. b'-. g''-. b'-. |
  a''-. c''-.^2 g''-. b'-. fis''-. a'-.^0 |
  \stemDown e''-.^4 g'-. e''-.^4 fis'-. e''-.^4 e'-. \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.43)) \euterpes-bars "24.8 42.8 62.2 79.9 98.3"
  e''8^4->( dis'' cis'') b'-. cis''( dis'' |
  \stemDown e''-.^4) g'-. e''-.^4 fis'-. e''-.^4 e'-. \stemNeutral |
  e''8^4->( dis'' cis'') b'-. cis''( dis'' |
  e''-.^4) b'-.^1 g''-.^2 b'-. b''-.^4 b'-. |
  a''-.^3 b'-. b''-. b'-. a''-. b'-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.46)) \euterpes-bars "23.6 43.9 62.3 80.3 98.3"
  g''8-. b'-. a''-. b'-. g''-. b'-. |
  e''8^4->( dis'' cis'') b'-. cis''( dis'' |
  e''^4) b'-.^1 g''-. b'-. b''-. b'-. |
  a''-. b'-. b''-. b'-. a''-. b'-. |
  g''-. b'-. a''-. b'-. g''-. b'-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.42)) \euterpes-bars "25.3 44.9 63.9 81.2 98.3"
  e''8^4->( dis'' cis'') b'-. cis''( dis'' |
  e''^4) e'-. d''!-. e'-. c''!-. e'-. |
  b'8( g' a'^0) b'-. c''( d'' |
  e''-._4) e'-. d''-. e'-. c''-. e'-. |
  b'8( g' a'^0) b'-. c''( d'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.98)) \euterpes-bars "24.9 44.6 63.9 81.2 98.3"
  e''-._4) e'-. c''-. a'-._0 cis''-. g'-._3 |
  e''8^4( d'' cis'') d''-. e''^4( d'' |
  c''!) b'-. e''^4( d'' c'') b'-. |
  \slurDown a'8_0( e' g') fis'-. e'( fis' |
  g'-._3) g-._0 g'-. g-. g'-. g-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.53)) \euterpes-bars "24.0 42.7 61.3 78.9 98.3"
  g'8( fis' e') d'_0 e'( fis' |
  g'-.) g-. e'-. c'-._3 a'-._4 a-. |
  g'8( fis' e') d'-._0 e'( fis' |
  g') g-. b( d'_0 g') b'-. |
  \slurUp e''8^4( d'' cis'') d''-. c''!( a'^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.92)) \euterpes-bars "24.3 43.5 62.1 80.5 98.1"
  g') g \slurDown b( d'_0 g') b'-. |
  \slurUp e''8^4( d'' cis'') d''-. e''^0( fis'' |
  g'') fis''-. g''( a'' b'') d''-. |
  g''8( fis'' g'') a''-. b''( d''^3 |
  b'') a''-. g''( fis'' g'') b'-. |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.57)) \euterpes-bars "24.8 41.2 61.1 77.4 98.1"
  e''8^4( d'' cis'') d''-. c''!( a'^0 |
  g'-.^3) g-. g'-. g-. g'-. g-. |
  \slurDown g'8( d' ees'_1) e'!-._1 f'!_2( fis'_2 |
  g'-.) g-. g'-. g-. g'-. g-. |
  g'8( d' ees'_1) e'!-._1 f'!_2( fis'_2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.30)) \euterpes-bars "24.0 42.2 56.3 70.5 81.5 92.0 98.3"
  g') d'-. ees'_1( e'! f'!_2) fis'-._2 |
  g'8( d' ees'_1) e'!-._1 f'!_2( fis' |
  g') g-. b( d'_0 g') b'-. |
  \slurUp d''8^3( fis'^2 g'^3) b'-. d''( g'' |
  b'') r r4 r |
  <g d' b' g''>8-. r r4 r |
  <g g'>2.\fermata \bar "|."
}

\euterpes-space "1.6"
\markup \line { \hspace #0.6 \bold \fontsize #-0.4 "16" } % printed page number
\euterpes-space "-1.6"

\markup \vspace #0
\euterpes-space "1.50"
\markup \line { \hspace #6.4 \with-dimensions #'(0 . 20) #'(0 . 1.5) \translate #'(0 . 2) \bold \fontsize #0.6 "Nº 21. Allegro." }

\score {
  \new Staff \study
  \layout { }
}
