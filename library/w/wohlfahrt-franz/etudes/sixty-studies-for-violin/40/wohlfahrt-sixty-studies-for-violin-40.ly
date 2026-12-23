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


% Page 10 of the scan (book II, plate 17550): the page number, Study No. 40 in twelve lines and the plate number.

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 9\mm
  bottom-margin = 12\mm
  left-margin = 16.6\mm
  right-margin = 8.9\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #1.55 \with-dimensions #'(0 . 0) #'(-1.55 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #1.55 \with-dimensions #'(0 . 0) #'(-1.55 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 2/4
  \numericTimeSignature
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.03)) \euterpes-bars "15.6 33.4 51.3 69.3 87.1 104.6"
  \partial 8 b''16-.\downbow[( b''-.)] |
  b''8-.[ g''16-.( g''-.)] g''8-.[ d''16-.( d''-.)] |
  d''8-.[ b'16-.( b'-.)] b'8-.[ g''16-.( g''-.)] |
  g''8-.[ d''16-.( d''-.)] d''8-.[ b'16-.( b'-.)] |
  b'8-.[ g'16-.( g'-.)] g'8-.[ fis'16-.( e'-.)] |
  d'8-.[ d''16-.( d''-.)] d''8-.[ fis'16-.( e'-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.69)) \euterpes-bars "25.1 43.2 63.9 84.2 104.7"
  d'8-.[ d''16-.( d''-.)] d''8-.[ fis'16-.( e'-.)] |
  d'8-.[ d''16^1-.( d''-.)] d''8-.[ d'''16-.( d'''-.)] |
  d'''8-.[ d''16^1-.( d''-.)] d''8-.[ b''16^2-.( b''-.)] |
  b''8-.[ g''16^2-.( g''-.)] g''8-.[ d''16-.( d''-.)] |
  d''8-.[ b'16-.( b'-.)] b'8-.[ g''16-.( g''-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.34)) \euterpes-bars "25.0 43.2 63.8 84.1 104.5"
  g''8-.[ d''16-.( d''-.)] d''8-.[ b'16-.( b'-.)] |
  b'8-.[ g'16-.( g'-.)] g'8-.[ a'16-.( b'-.)] |
  c''8-.[ e''16-.( e''-.)] e''8-.[ fis''16-.( e''-.)] |
  d''8-.[ d'''16-.( d'''-.)] d'''8-.[ a''16-.( b''-.)] |
  c'''8-.[ d''16-.( d''-.)] d''8-.[ e''16-.( fis''-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.23)) \euterpes-bars "25.2 43.4 63.9 84.2 104.6"
  g''8-.[ g'16^1-.( g'-.)] g'8-.[ a'16-.( b'-.)] |
  c''8-.[ e''16^2-.( e''-.)] e''8-.[ fis''16-.( e''-.)] |
  d''8-.[ d'''16-.( d'''-.)] d'''8-.[ a''16-.( b''-.)] |
  c'''8-.[ a'16^2-.( a'-.)] a'8-.[ a'16-.( b'-.)] |
  c''8_4-.[ d'16_0-.( d'-.)] d'8-.[ b'16_1-.( b'-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.22)) \euterpes-bars "25.1 43.3 63.8 84.2 104.5"
  b'8-.[ g'16_3-.( g'-.)] g'8-.[ d'16_4-.( d'-.)] |
  d'8-.[ b16-.( b-.)] b8-.[ g'16-.( g'-.)] |
  g'8-.[ d'16_4-.( d'-.)] d'8-.[ b16-.( b-.)] |
  b8-.[ g16-.( g-.)] g8-.[ a16-.( b-.)] |
  c'8-.[ fis'16-.( g'-.)] a'8^4-.[ d''16-.( c''-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.94)) \euterpes-bars "25.1 43.4 63.8 84.2 104.6"
  b'8-.[ e''16^4-.( e''-.)] e''8-.[ c''16-.( b'-.)] |
  a'8-.[ d''16-.( d''-.)] d''8-.[ b'16-.( a'-.)] |
  b'8-.[ d'16_4-.( d'-.)] d'8-.[ a16_1-.( b-.)] |
  c'8-.[ fis'16-.( g'-.)] a'8^4-.[ d''16-.( c''-.)] |
  b'8-.[ e''16^4-.( e''-.)] e''8-.[ c''16-.( b'-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.57)) \euterpes-bars "25.0 43.3 63.7 84.2 104.7"
  a'8-.[ d''16-.( d''-.)] d''8-.[ b'16-.( a'^0-.)] |
  g'8-.[ g'16-.( fis'-.)] e'8-.[ g'16-.( a'-.)] |
  b'8-.[ g'16-.( fis'-.)] e'8-.[ g'16-.( a'_0-.)] |
  b'8-.[ g''16-.( fis''-.)] e''8^0-.[ g''16-.( a''-.)] |
  b''8-.[ g''16-.( fis''-.)] e''8^0-.[ g''16-.( a''-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.44)) \euterpes-bars "25.0 43.4 63.8 84.1 104.6"
  b''8-.[ b'16-.( b'-.)] dis''8^3-.[ fis''16-.( fis''-.)] |
  b''8-.[ b'16-.( b'-.)] dis''8-.[ fis''16-.( fis''-.)] |
  b''8-.[ fis''16-.( fis''-.)] b''8-.[ fis''16-.( fis''-.)] |
  b''8-.[ b'16-.( b'-.)] b'8-.[ b''16-.( b''-.)] |
  b''8-.[ g''16-.( g''-.)] g''8-.[ e''16^4-.( e''-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.28)) \euterpes-bars "25.1 43.4 63.9 84.3 104.6"
  e''8-.[ b'16-.( b'-.)] b'8-.[ g''16-.( g''-.)] |
  g''8-.[ e''16^4-.( e''-.)] e''8-.[ b'16-.( b'-.)] |
  b'8-.[ g'16-.( g'-.)] g'8-.[ fis'16-.( e'-.)] |
  d'8-.[ fis'16-.( g'-.)] \stemUp a'8-.[ b'16-._( c''-.)] \stemNeutral |
  d''8-.[ e''16-.( fis''-.)] g''8-.[ fis''16-.( e''-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.18)) \euterpes-bars "23.1 39.9 56.7 72.7 88.6 104.7"
  d''8-.[ c''16-.( b'-.)] a'8_0-.[ b'16-.( a'-.)] |
  g'8-.[ fis'16-.( e'-.)] d'8_\tweak extra-offset #'(0.8 . 3.4) _0-.[ b''16-.( b''-.)] |
  b''8-.[ g''16-.( g''-.)] g''8-.[ d''16-.( d''-.)] |
  d''8-.[ b'16-.( b'-.)] b'8-.[ g''16-.( g''-.)] |
  g''8-.[ d''16-.( d''-.)] d''8-.[ b'16-.( b'-.)] |
  b'8-.[ g'16-.( g'-.)] g'8-.[ fis'16-.( e'-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.97)) \euterpes-bars "23.0 39.9 56.5 72.6 88.6 104.6"
  d'8_0-.[ fis'16-.( g'-.)] \stemUp a'8_0-.[ b'16-._( c''-.)] \stemNeutral |
  d''8-.[ e''16^0-.( fis''-.)] g''8-.[ fis''16-.( e''^4-.)] |
  d''8-.[ c''16-.( b'-.)] a'8-.[ b'16-.( a'-.)] |
  g'8-.[ g16-.( g-.)] g8-.[ g''16-.( g''-.)] |
  g''8-.[ d''16-.( d''-.)] d''8-.[ b'16-.( b'-.)] |
  b'8-.[ g'16-.( g'-.)] g'8-.[ b'16-.( b'-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.42)) \euterpes-bars "23.3 40.3 57.3 73.8 90.9 104.5"
  b'8-.[ g'16-.( g'-.)] g'8-.[ d'16_4-.( d'-.)] |
  d'8-.[ b16-.( b-.)] b8-.[ g'16-.( g'-.)] |
  g'8-.[ d'16_4-.( d'-.)] d'8-.[ b16-.( b-.)] |
  g8-.[ b16-.( b-.)] d'8_4-.[ b16-.( b-.)] |
  g8-.[ b16-.( b-.)] d'8_4-.[ b16-.( b-.)] |
  g8 r <g d' b' g''>^\markup { "pizz." } r \bar "|."
}

\markup \line { \hspace #0 \bold \fontsize #0.2 "10" } % printed page number
\noPageBreak
\euterpes-space "-1.08"
\markup \line { \hspace #6 \bold \fontsize #0.2 "Nº 40. Allegro scherzando." \raise #1.6 \column { \line { \hspace #0.6 \bold \fontsize #-1 "Springender Bogen." } \line { \hspace #0.6 \bold \fontsize #-1 "Springing bow (ricochet)" } } }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

