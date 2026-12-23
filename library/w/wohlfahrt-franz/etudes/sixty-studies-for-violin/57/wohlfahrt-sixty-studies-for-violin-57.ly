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


% Study No. 57: the upper part of page 26 of the scan (the page number, the heading and nine lines). No. 58, below on
% the same page, is in its own file, with the plate number.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 8\mm
  bottom-margin = 5\mm
  left-margin = 14.6\mm
  right-margin = 11.4\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key f \major
  \time 4/4
  \partial 4.
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.66)) \euterpes-bars "18.9 35.2 49.3 64.8 74.9 89.8 104.2"
  a''8-1[\upbow\f( \slashedGrace c'''8 bes'' a'']) |
  d'''4. d''16 f'' a''4.^0^4 a'16^0 cis''^2 |
  d''2^3~ d''8[ a\p( \slashedGrace c'8 bes a]) |
  a8\<( cis'_1 d' e' f'4\! e'8\> d') |
  bes'2->\!^3_( a'4 gis') |
  a'8\<( d''^1 f'' a'' bes''4 a''8 gis''^1\!) |
  a''4^1( d'''4.-> bes''8\> g''^4 e''\!) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.69)) \euterpes-bars "21.7 34.0 51.1 72.5 89.3 104.1"
  d''8^1 a'^2 bes'4.^3 a'8_( e'^1 f') |
  d'2~ d'8\> bes'( g' e'\!) |
  f'8 d' bes4. a8( cis' e') |
  d'8( f' a' d'') f''[\<( a''^1 \acciaccatura c'''8 bes'' a''\!]) |
  d'''4.\f d''16 f'' a''4.^0^4 a'16^0 cis''^2 |
  d''2^3~ d''8[ a'( \acciaccatura c''8 bes' a']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.95)) \euterpes-bars "23.6 39.3 61.4 82.7 103.8"
  f''4.^3 d''16 f'' a''4. b''!16 cis''' |
  d'''2~ d'''8 c'''!^( bes''! a''^1) |
  a''8^3^\(_( g'' e'' cis'') a'_( g' f' e')\) |
  f'8^\(_( a' d''_3 d''_1) f''_( a'' d''' a''^1)\) |
  a''8^3( g'' e'' cis'' a' g' f' e') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.51)) \euterpes-bars "26.2 45.6 65.1 84.2 103.9"
  f'8^( a' d''_3 d''_1 f'' a'' d''' a'') |
  bes''8^2( bes''^4 g'' e'' c'' bes' a' g') |
  a'8( c'' f'' a''^3 a''^1 d''' c''' a'') |
  bes''8^2( bes''^4 g'' e'' c'' bes' a' g') |
  f'8^( a' c''_2 c''_1 f'' a'' c'''^4 bes''^3) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.45)) \euterpes-bars "26.8 46.0 67.1 85.6 103.8"
  a''8( c''' a'' fis'' d''^2 d''^3 c'' a') |
  g'8( bes' d''^3 d''^1 g'' bes'' d''' bes'') |
  c'''8( a'' fis'' es'' d''^1 d''^3 c'' a') |
  g'8( bes' d''^3 d''^1 g'' bes'' d''' bes'') |
  c'''8( a'' bes'' g'' d''^1 d''^3 bes' g') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.51)) \euterpes-bars "26.2 46.8 66.2 86.6 103.8"
  as'8^( c' es' as'_4 as'^2 c'' d'' es'') |
  d''8( fis'' g'' bes'' d'''[ a'' \acciaccatura c'''8 bes'' a'']) |
  g''8( es'' d''^1 d''^3 c'' bes' a' g') |
  \stemUp d'8_0( e'! fis' g' a' bes' c'' a') |
  g'8( a' bes' c'' d'' bes' a' g') \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.30)) \euterpes-bars "28.1 48.1 66.9 84.4 103.8"
  f'!8^( g' a' bes' c'' d'' es'' c'') |
  d''8^3( d''^1 f'' bes'' d''' bes'' f'' es'') |
  d''8( e''! f'' e'' d'' e'' f'' e'') |
  d''8( e'' f'' e'' d''^1 d''^3 c'' bes') |
  a'8( b'! cis'' d'' e'' f'' g'' e'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.30)) \euterpes-bars "32.0 57.9 80.5 103.8"
  d''8( e'' f'' g'' a''^1 b''! cis''' d''') |
  a'8^0( b'! cis'' d''^1 e'' f'' g'' e'') |
  d''8( e'' f'' g'' a'' b''! cis''' d''') |
  cis'''8( bes''! a'' bes'' a'' g''^4 f'' e'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.61)) \euterpes-bars "30.4 54.2 78.2 87.7 104.0"
  d''8( bes'^1 a' g' e' cis' bes a) |
  d'8_4( a d'_0 f' e' bes a cis') |
  d'8_4( bes a bes a_\markup \translate #'(1 . 3.2) \italic "rit." f'_4 e' cis') |
  d'1~ |
  d'4 r r2 \bar "|."
}

\markup \line { \bold \fontsize #0.1 "26" } % printed page number
\noPageBreak
\euterpes-space "-1.9"
\markup \line { \hspace #8.4 \bold \fontsize #0.2 "Nº57. Moderato assai." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

