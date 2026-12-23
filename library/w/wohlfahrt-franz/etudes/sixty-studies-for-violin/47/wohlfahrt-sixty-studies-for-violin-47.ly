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


% Study No. 47: page 17 of the scan (the page number, twelve lines and the plate number).

#(set-global-staff-size 20.6)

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
  oddFooterMarkup = \markup \raise #5.44 \with-dimensions #'(0 . 0) #'(-5.44 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #5.44 \with-dimensions #'(0 . 0) #'(-5.44 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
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
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.34)) \euterpes-bars "26.5 36.5 56.9 69.3 87.0 104.0"
  e'4._1_( a'8_2 gis' a' b' a') |
  c''2.^( e'4_1) |
  e'4._( \stemUp b'8_3 \stemNeutral ais' b' c'' gis') |
  b'2_( a'4 f'_2) |
  e'4.^( c''8^4 b' a' gis' a') |
  d''4.^( f''8 e'' d'' c''^4 b') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.12)) \euterpes-bars "35.9 58.9 83.0 104.0"
  a'8_( gis' a' bes' a' f'_4 e' gis_1) |
  a4._( c'8 e'_1 c''_4 b' a') |
  gis'4.^( b'8 d'' f'' b'' d''') |
  c'''4.^( b''8 a'' f'' d'' b'^1) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.09)) \euterpes-bars "35.5 58.9 83.0 104.0"
  d''8_( b' gis' f' e' d' c' b) |
  a4._( c'8 e' c''_4 b' a') |
  gis'4.^( b'8 d'' f'' b'' d''') |
  c'''4.^( b''8 a'' f'' d'' b'^1) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.22)) \euterpes-bars "33.2 57.7 81.1 104.0"
  d''8_( b' gis' f' e' d' c' b) |
  a4_( c'8 e' a'_4 gis' a'_0 b') |
  c''4^( a'8 f' e' d' c' b) |
  a4_( c'8 e' a'_4 gis' a'_0 b') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.44)) \euterpes-bars "26.8 49.3 67.5 84.7 104.0"
  c''4^( a'8 f' e' d' c' b) |
  a4_( c'8 e' a'_4 gis' a'_0 b') |
  c''2^~^( \stemDown c''8 gis' a' b') \stemNeutral |
  c''2^~^( c''8 b' c'' d'') |
  e''4.^4^( b'8 e''^0 gis'' b'' gis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.33)) \euterpes-bars "25.1 45.7 54.4 74.5 85.1 104.0"
  e''4.^4^( b'8 e''^0 gis'' b'' gis'') |
  e''4.^4^( b'8 gis'' e'' b' gis') |
  e'1 |
  e'4._( a'8_2 gis' a' b' a') |
  c''2.^( e'4_1) |
  e'4._( \stemUp b'8^\tweak extra-offset #'(-0.8 . 0) ^3 \stemNeutral ais' b' c'' gis') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.33)) \euterpes-bars "18.0 36.9 55.0 74.1 86.8 104.0"
  b'2_( a'4 f'_2) |
  e'4.^( c''8^4 b' a' gis' a') |
  d''4.^( f''8 a'' d''' a'' f''^3) |
  e''4.^( gis'8_1 \stemUp a'_\markup \italic "rit." c'' b' a') \stemNeutral |
  gis'2._1_( g'!4_3) |
  g'4.^(^\markup { \hspace #-1 \raise #-2.6 \italic "a tempo" } b'8\< d''^1 f'' b'' d'''\!) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.20)) \euterpes-bars "25.0 44.8 56.7 78.1 104.0"
  e'''4.^0^( e''8^0 a''^3\> g'' e'' c''\!) |
  g'4._( b8 d' g' b' d''_1) |
  e''2.^2^( g'4^1) |
  g''4.^4^( d''8 f'' e'' b'^1 c'') |
  d''8^( f''^1 d'''^4 c''' b'' a'' g''^4 f'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.39)) \euterpes-bars "25.1 44.9 64.9 84.7 104.0"
  e''8^( g'' b'^1 c'' e''4.^4 d''8) |
  c''4.^( e''8^4 d'' c'' b' a') |
  g'4.^(\< b'8 d''^1 f'' b'' d'''\!) |
  e'''4.^0^( e''8^0 a''^3\> g'' e'' c''\!) |
  g'4._( b8 d' g' b' d''_1) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.06)) \euterpes-bars "15.2 34.8 59.9 81.1 104.0"
  e''2.^2^( g'4^1) |
  g''4.^4^( d''8 f'' e'' b'^1 c'') |
  d''8^( f''^1 d'''^4 c''' b'' a'' g''^4 f'') |
  e''8^( g'' b'^1 c'' e''4.^4 d''8) |
  c''4.^( a'8_4 gis' e' f' e') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.54)) \euterpes-bars "24.3 34.6 55.2 68.9 87.1 104.0"
  e'4._( a'8_2 gis' a' b' a') |
  c''2.^4^( e'4_1) |
  e'4._( \stemUp b'8_3 \stemNeutral ais' b' c'' gis') |
  \stemUp b'2_( \stemNeutral a'4 f'_2) |
  e'4.^( c''8^4 b' a' gis' a') |
  d''4.^( f''8 e'' d'' c''^4 b') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.02)) \euterpes-bars "29.5 50.9 71.6 88.7 104.0"
  a'8_( gis' a' bes' a'^\> f'_4 e' gis\!) |
  a4_(\< c'8 e' a'_2 gis' a' b'!) |
  c''4^( e''8 a'' c''' b'' c''' d''') |
  e'''4^0\! r4 \stemUp <e' d'' gis''>4^\downbow\f r4 |
  <a e' c'' a''>4^\downbow r4 r2 \bar "|."
}

\markup \fill-line { \null \line { \bold \fontsize #0.1 "17" } } % printed page number
\noPageBreak
\euterpes-space "-1"
\markup \line { \hspace #4 \bold \fontsize #0.2 "Nº47. Andante cantabile." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

