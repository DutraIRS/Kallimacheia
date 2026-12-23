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


% Study No. 60: pages 28 and 29 of the scan (the page numbers, the heading, eleven lines on each page and the plate
% number on each).

#(set-global-staff-size 20.4)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 7.3\mm
  bottom-margin = 5\mm
  two-sided = ##t
  binding-offset = 0\mm
  inner-margin = 11.1\mm
  outer-margin = 15.9\mm
  indent = 0
  first-page-number = 28
  print-first-page-number = ##t
  print-page-number = ##t
  oddHeaderMarkup = \markup \column { \if \on-first-page \fill-line { \bold \fontsize #0.2 "28" " " } \unless \on-first-page \fill-line { " " \bold \fontsize #0.2 "29" } } % printed page number
  evenHeaderMarkup = \markup \column { \if \on-first-page \fill-line { \bold \fontsize #0.2 "28" " " } \unless \on-first-page \fill-line { " " \bold \fontsize #0.2 "29" } } % printed page number
  oddFooterMarkup = \markup \raise #8.38 \with-dimensions #'(0 . 0) #'(-8.38 . 0) \fill-line { \bold \fontsize #-2.7 "17550" " " }
  evenFooterMarkup = \markup \raise #8.38 \with-dimensions #'(0 . 0) #'(-8.38 . 0) \fill-line { \bold \fontsize #-2.7 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.09)) \euterpes-bars "14.5 44.0 71.9 104.0"
  \partial 8 \set fingeringOrientations = #'(left) <d''-1 d'''-4>8^(\downbow_\markup \translate #'(-0.5 . 1.6) \fontsize #-0.5 \line { \dynamic f "Am Frosche." }_\markup \translate #'(2.1 . 1.7) \fontsize #-0.5 "At the nut." \set fingeringOrientations = #'(up down) |
  \set fingeringOrientations = #'(left) <cis''-1 cis'''-4>8[ \set fingeringOrientations = #'(up down) \set fingeringOrientations = #'(left) <d''-1 d'''-4>8]) \set fingeringOrientations = #'(up down) <d'' d'''>16[ r16 <b' b''>8]-1-4^( \set fingeringOrientations = #'(left) <ais'-1 ais''-4>8[ \set fingeringOrientations = #'(up down) \set fingeringOrientations = #'(left) <b'-1 b''-4>8]) \set fingeringOrientations = #'(up down) <b' b''>16[ r16 <g' g''>8]-1-4^( |
  \set fingeringOrientations = #'(left) <fis'-1 fis''-4>8[ \set fingeringOrientations = #'(up down) \set fingeringOrientations = #'(left) <g'-1 g''-4>8]) \set fingeringOrientations = #'(up down) <g' g''>16[ r16 <d' d''>8]-0-3_( <e' e''>8[ <d' d''>8]) <d' d''>16[ r16 <d'' d'''>8]^( |
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <b' b''>8]^( <ais' ais''>8[ <b' b''>8]) <b' b''>16[ r16 <g' g''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.50)) \euterpes-bars "36.0 69.8 104.0"
  <fis' fis''>8[ <g' g''>8]) <g' g''>16[ r16 <d' d''>8]_( <e' e''>8[ <d' d''>8]) <d' d''>16[ r16 <b' b''>8]^( |
  <a' a''>8[ <d' d''>8]) <d' d''>16[ r16 <d'' d'''>8]^( <e'' e'''>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <bes' bes''>8]^( |
  <a' a''>8[ <d' d''>8]) <d' d''>16[ r16 <d'' d'''>8]^( <ees'' ees'''>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <d'' d'''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.70)) \euterpes-bars "38.4 66.7 104.0"
  <c'' c'''>8[ <a' a''>8]-0-2) <a' a''>16[ r16 <fis' fis''>8]-1-4_( <g' g''>8[ <g g'>8]) <g g'>16[ r16 <g g'>8]^( |
  <d' d''>8[ <d'' d'''>8) <d'' d'''>8 <d'' d'''>8] <d'' d'''>8 r8 r8 <d'' d'''>8^( |
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <bes' bes''>8]^( <a' a''>8[ <bes' bes''>8]) <bes' bes''>16[ r16 <g' g''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.60)) \euterpes-bars "40.9 73.4 104.0"
  <fis' fis''>8[ <g' g''>8]) <g' g''>16[ r16 <d' d''>8]_( <ees' ees''>8[ <d' d''>8]) <d' d''>16[ r16 <d'' d'''>8]^( |
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <bes' bes''>8]^( <a' a''>8[ <bes' bes''>8]) <bes' bes''>16[ r16 <g' g''>8]^( |
  <fis' fis''>8[ <g' g''>8]) <g' g''>16[ r16 <d' d''>8]_( <ees' ees''>8[ <d' d''>8]) <d' d''>16[ r16 <bes' bes''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.15)) \euterpes-bars "38.6 69.5 104.0"
  <a' a''>8[ <d' d''>8]) <d' d''>16[ r16 <d'' d'''>8]^( <ees'' ees'''>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <bes' bes''>8]^( |
  <a' a''>8[ <d' d''>8]) <d' d''>16[ r16 <d'' d'''>8]^( <e''! e'''!>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <d'' d'''>8]^( |
  \set fingeringOrientations = #'(left) <c''-1 c'''-4>8[ \set fingeringOrientations = #'(up down) <a' a''>8]_0-2) <fis' fis''>16[-1-4 r16 <d' d''>8]_0-2( <bes bes'>8[_1-4 <g g'>8]_0-2) <g g'>16[ r16 \set fingeringOrientations = #'(right) <bes-1 bes'-4>8]^( \set fingeringOrientations = #'(up down) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.79)) \euterpes-bars "36.2 68.8 104.0"
  <d' d''>8[-2 <fis' fis''>8) <a' a''>8-2 <fis' fis''>8] <d' d''>8-2 r8 r8 <d'_~ d''>8-2^( |
  <d' c''>8[-1 <d'' c'''>8]_2-4) <d'' c'''>16[ r16 <d'_~ d''>8]^( <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d'_~ d''>8]^( |
  <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d' d''>8]( <b b'>8[ <g g'>8]-2) <g g'>16[ r16 <d'_~ d''>8]-2^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.93)) \euterpes-bars "40.0 73.8 104.0"
  <d' c''>8[-1 <d'' c'''>8]) <d'' c'''>16[ r16 <d'_~ d''>8]^( <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d'_~ d''>8]^( |
  <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d' d''>8]( <b b'>8[ <g g'>8]-2) <g g'>16[ r16 <b b'>8]^( |
  <d' d''>8[-2 <fis' fis''>8]) <fis' fis''>16[ r16 <fis' fis''>8]^( <a' a''>8[-2 <c'' c'''>8]) <c'' c'''>16[ r16 <c'' c'''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.29)) \euterpes-bars "38.1 70.5 104.0"
  <a' a''>8[-2 <fis' fis''>8]) <fis' fis''>16[ r16 <a' a''>8]-2^( <fis' fis''>8[ <d' d''>8]-2) <d' d''>16[ r16 <d'_~ d''>8]^( |
  <d' c''>8[-1 <d'' c'''>8]) <d'' c'''>16[ r16 <d'_~ d''>8]^( <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d'_~ d''>8]^( |
  <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d' d''>8]( <bes bes'>8[-1-4 <g g'>8]-2) <g g'>16[ r16 <d'_~ d''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.30)) \euterpes-bars "38.8 71.6 104.0"
  <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d'_~ d''>8]^( <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d'_~ d''>8]^( |
  <d' c''>8[ <d'' c'''>8]) <d'' c'''>16[ r16 <d' d''>8]( <bes bes'>8[ <g g'>8]-2) <g g'>16[ r16 <bes bes'>8]^( |
  <d' d''>8[-2 <fis' fis''>8]) \stemDown <fis' fis''>16[ r16 <d' d''>8]-2^( \stemNeutral <fis' fis''>8[ <a' a''>8]-2) <a' a''>16[ r16 <d' d''>8]-2^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.12)) \euterpes-bars "38.6 71.2 104.0"
  <fis' fis''>8[ <a' a''>8]-2) <a' a''>16[ r16 <fis' fis''>8]^( <a' a''>8[ <c'' c'''>8]) <c'' c'''>16[ r16 <d'' d'''>8]^( |
  <e'' e'''>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <d'' d'''>8]^( <e'' e'''>8[ <d'' d'''>8]) <d'' d'''>16[ r16 <d' d''>8]-0-3_( |
  <e' e''>8[ <d' d''>8]) <d' d''>16[ r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[ r16 <d'_~ d''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.60)) \euterpes-bars "38.4 71.0 104.0"
  \stemDown <d' c''>8[ <c'' fis''>8]) <c'' fis''>16[ r16 <d' c''>8]^( \stemNeutral <c''_~ fis''>8[ <c'' a''>8]) <c'' a''>16[ r16 <d' c''>8]^( |
  <g' b'>8[ <b' b''>8]) <b' b''>16[ r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[ r16 <d'_~ d''>8]^( |
  \stemDown <d' c''>8[ <c'' fis''>8]) <c'' fis''>16[ r16 <d' c''>8]^( \stemNeutral <c''_~ fis''>8[ <c'' a''>8]) <c'' a''>16[ r16 <d' c''>8]^( |
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.15)) \euterpes-bars "35.6 68.5 104.0"
  <g' b'>8[ <b' b''>8]) <b' b''>16[ r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[ r16 <f'!_~ d''>8]^( |
  <f'! ees''>8[ <ees'' a''>8]-4-3) <ees'' a''>16[ r16 <ees'' g''>8]^( <d''_~ f''!>8[ <d'' bes''>8]) <d'' bes''>16[ r16 <f'!_~ d''>8]^( |
  <f'! ees''>8[ <ees'' a''>8]) <ees'' a''>16[ r16 <ees'' g''>8]^( <d''_~ f''!>8[ <d'' bes''>8]) <d'' bes''>16[ r16 <d' bes'>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.37)) \euterpes-bars "42.0 74.8 104.0"
  <f'! d''>8[ <d'' f''!>8]) <d'' f''>16[ r16 <f' d''>8]^( <d''_~ f''>8[ <d'' bes''>8]) <d'' bes''>16[ r16 <d' bes'>8]^( |
  <f'! d''>8[ <d'' f''!>8]) <d'' f''>16[ r16 <f' d''>8]^( <d''_~ f''>8[ <d'' bes''>8]) <d'' bes''>16[ r16 <d'_~ d''>8]^( |
  \stemDown <d' c''>8[ <a' fis''!>8]) <a' fis''>16[ r16 <d' c''>8]^( \stemNeutral <a' fis''>8[ <c'' a''>8]) <c'' a''>16[ r16 <d' c''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.49)) \euterpes-bars "36.0 70.7 104.0"
  <g' b'>8[ <b' b''>8]) <b' b''>16[-. r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <d'_~ d''>8]^( |
  <d' c''>8[ <a' fis''>8]) <a' fis''>16[-. r16 <d' c''>8]^( <a' fis''>8[ <c'' a''>8]) <c'' a''>16[-. r16 <d' c''>8]^( |
  <g' b'>8[ <b' b''>8]) <b' b''>16[-. r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <d' d''>8]_( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.34)) \euterpes-bars "39.7 71.3 104.0"
  <a' c''>8[ <g' b'>8]) <d' a'>16[-. r16 <a' c''>8]_( <g' b'>8[ <d' a'>8]) <b g'>16[-. r16 <d' d''>8]_( |
  <a' c''>8[ <g' bes'>8]) <d' a'>16[-. r16 <a' c''>8]_( <g' bes'>8[ <d' a'>8]) <bes g'>16[-. r16 <d' d''>8]_( |
  <ees' ees''>8[ <d' d''>8]) <d' d''>16[-. r16 <d' d''>8]_( <ees' ees''>8[ <d' d''>8]) <d' d''>16[-. r16 <a' a''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.67)) \euterpes-bars "41.6 73.6 104.0"
  <bes' bes''>8[ <a' a''>8]) <a' a''>16[-. r16 <d'' d'''>8]^( <ees'' ees'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <d'' d'''>8]^( |
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <d'' d'''>8]^( <ees'' ees'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <d'' d'''>8]^( |
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <d'' d'''>8]^( <ees'' ees'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <d' d''>8]-0-3_( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.58)) \euterpes-bars "37.3 70.4 104.0"
  <e'! e''!>8[ <d' d''>8]) <e' e''>16[-. r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <d' d''>8]^( |
  <e' e''>8[ <d' d''>8]) <e' e''>16[-. r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <d'' d'''>8]^( |
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <b' b''>8]^( <ais' ais''>8[ <b' b''>8]) <b' b''>16[-. r16 <g' g''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.33)) \euterpes-bars "37.6 72.2 104.0"
  <fis' fis''>8[ <g' g''>8]) <g' g''>16[-. r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <d'' d'''>8]^( |
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <b' b''>8]^( <ais' ais''>8[ <b' b''>8]) <b' b''>16[-. r16 <g' g''>8]^( |
  <fis' fis''>8[ <g' g''>8]) <g' g''>16[-. r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <b' b''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.64)) \euterpes-bars "38.8 71.9 104.0"
  <a' a''>8[ <d' d''>8]) <d' d''>16[-. r16 <d'' d'''>8]^( <e'' e'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <bes' bes''>8]^( |
  <a' a''>8[ <d' d''>8]) <d' d''>16[-. r16 <d'' d'''>8]^( <ees'' ees'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <d'' d'''>8]^( |
  <c'' c'''>8[ <a' a''>8]_0) \stemDown <fis' fis''>16[-. r16 <d' d''>8]-2^( \stemNeutral <bes bes'>8[ <g g'>8]-2) <g g'>16[-. r16 <bes bes'>8]_( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.42)) \euterpes-bars "33.9 70.5 104.0"
  <a a'>8[ <d' d''>8) <d' d''>8 <d' d''>8] <d' d''>8 r8 r8 <d'' d'''>8^( |
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <b' b''>8]^( <ais' ais''>8[ <b' b''>8]) <b' b''>16[-. r16 <g' g''>8]^( |
  <fis' fis''>8[ <g' g''>8]) <g' g''>16[-. r16 <d' d''>8]^( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <d'' d'''>8]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.29)) \euterpes-bars "41.2 74.6 104.0"
  <cis'' cis'''>8[ <d'' d'''>8]) <d'' d'''>16[-. r16 <b' b''>8]^( <ais' ais''>8[ <b' b''>8]) <b' b''>16[-. r16 <g' g''>8]^( |
  <fis' fis''>8[ <g' g''>8]) <g' g''>16[-. r16 <d' d''>8]_( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <d' d''>8]_( |
  <e' e''>8[ <d' d''>8]) <e' e''>16[-. r16 <d' d''>8]_( <e' e''>8[ <d' d''>8]) <d' d''>16[-. r16 <d' d''>8]_( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.69)) \euterpes-bars "49.0 73.7 104.0"
  <e' e''>8[ <d' d''>8]) <e' e''>16[-. r16 <d' d''>8]_( <e' e''>8[ <d' d''>8]) <d' d''>8-. r8 |
  <g g'>2-\tweak extra-offset #'(-1.5 . 1.8) \ff <g g'>4. <g g'>8( |
  <a a'>8[-> <g g'>]) <g g'>8 r r2 \bar "|."
}

\markup \line { \hspace #7.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 1.8) \translate #'(0 . -1.6) \bold \fontsize #0.2 "Nº60. Allegro con fuoco." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}
