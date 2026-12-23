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


% Study No. 45: the lower part of page 15 of the scan (six lines, with the plate number). No. 44 above it is in its
% own file. The groups of three quavers from line 4 on are triplets that the print does not number.

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  left-margin = 10\mm
  right-margin = 17.8\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #6.58 \with-dimensions #'(0 . 0) #'(-6.58 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #6.58 \with-dimensions #'(0 . 0) #'(-6.58 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key c \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \override TupletBracket.bracket-visibility = ##f
  \override TupletNumber.stencil = ##f
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.80)) \euterpes-bars "24.2 41.5 59.0 81.4 104.0"
  c''4->\f b'16-._( a'-. g'-. f'-. e'2) |
  a'4^4_> g'16-._( f'-. e'-. d'-. c'2) |
  e'4_> d'16-._4_( c'-. b-. a-. g2) |
  c'8_>[ d'16-._0^( e'-.] f'-.[ g'-. a'-. b'-.] c''2) |
  f''16^([ g'')] a''-.^( g''-. f''-. e''-. d''-. c''-. b'2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.50)) \euterpes-bars "25.2 59.3 79.7 104.0"
  c''16^([ d'') e''-.^4^( d''-.] c''-. g'-. e'-. c'-. g2) |
  b16_([ a) g-._( a-.] b-. c'-. d'-. e'-.) f'_([ e') d'-._( e'-.] f'-. g'-. a'-. b'-.) |
  \stemUp c''8[ b'16-._( a'-.] \stemNeutral g'-. f'-. e'-. d'-. c'2) |
  e'8 fis'16-.^( gis'-. a'-. b'-. c''-. d''-. e''2^4) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.76)) \euterpes-bars "30.6 55.6 82.0 104.0"
  c''16^([ a') b'-.^( c''-.] d''-. e''-. fis''-. gis''-. a''2) |
  d'8 e'16-.^( fis'-. g'-. a'-. b'-. c''-. d''2) |
  b'16_([ g') a'-.^( b'-.] c''-. d''-. e''-. fis''-. g''2) |
  g8_>[ a16-._( b-.] c'-. d'-. e'-. f'!-. g'2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.12)) \euterpes-bars "26.1 62.1 82.0 104.0"
  e'8 f'16-.^( g'-. a'-. b'-. c''-. d''-. e''2^4) |
  a''16^([ g'') f''-.^( e''-.] d''-. c''-. b'-. a'-. g'-. f'-. e'-. d'-. c'-. b-. a-. g-.) |
  \tuplet 3/2 { c'8_>[ e'-.^( g'-.] } \tuplet 3/2 { c''-.[ e''-. g''-.] } c'''2^4) |
  \tuplet 3/2 { a8_>[ cis'-.^( e'-.] } \tuplet 3/2 { a'-.[ cis''-. e''-.^0] } g''2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.69)) \euterpes-bars "29.5 54.6 79.0 104.0"
  \tuplet 3/2 { f''8->[ a''-.^( f''-.] } \tuplet 3/2 { d''-.[ a'-. f'-.] } d'2) |
  \tuplet 3/2 { g8_>[ b-.^( d'-.] } \tuplet 3/2 { g'-.[ b'-. d''-.] } f''2) |
  \tuplet 3/2 { e''8->[ g''-.^( e''-.] } \tuplet 3/2 { c''-.[ g'-. e'-.] } c'2) |
  \tuplet 3/2 { bes8_>[ e'-.^( g'-.] } \tuplet 3/2 { bes'-.[ e''-.^0 g''-.] } bes''2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.75)) \euterpes-bars "31.9 74.7 104.0"
  \tuplet 3/2 { a''8->[ c'''-.^4^( a''-.] } \tuplet 3/2 { f''-.[ c''-. a'-.] } f'2) |
  e'16_([ g') c''-._( b'!-.] a'-. g'-. f'-. e'-.) d'_([ f') b'-._( a'-.] g'-. f'-. e'-. d'-.) |
  c'8_>[ d'16-.^( e'-.] f'-.[ g'-. a'-. b'-.] c''2) \bar "|."
}

\euterpes-space "22.6"
\markup \column { \vspace #23 \line { \hspace #4.3 \bold \fontsize #0.2 "Nº45. Moderato." } }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

