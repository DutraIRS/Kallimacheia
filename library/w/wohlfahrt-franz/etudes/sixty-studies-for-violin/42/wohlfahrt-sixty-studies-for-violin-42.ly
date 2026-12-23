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


% Page 12 of the scan (book II, plate 17550), upper part: the page number and Study No. 42 in eight lines. Study
% No. 43 and the plate number below it are not part of this file.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 9\mm
  bottom-margin = 8\mm
  left-margin = 15.1\mm
  right-margin = 11\mm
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
  \key c \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.96)) \euterpes-bars "30.7 46.0 68.9 80.7 103.9"
  c''4\downbow_\markup { \dynamic mf \italic "dolce" }( \grace { d''16[ c'' b'] } c''8[ e''^4]) g'8[( e' f' a'_4]) |
  g'4( \grace { a'16[ g' fis'] } g'8[ c'']) e'2 |
  g'4( \grace { a'16_4[ g' fis'] } g'8[ c'']) a'8[_4( g' e' c']) |
  c'2( b4) r |
  f'4\downbow( \grace { g'16[ f' e'] } f'8[ a'_4]) b8[( d' f' a'_4]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.53)) \euterpes-bars "23.8 54.6 75.9 103.8"
  g'8[\<( b' d''^1 f'']) b''2\! |
  d'''4^4\f~ d'''16[ b''( g''^4 f''] d''[ b'_1 g' f'] d'[ b a'_4 g']) |
  f'4~( f'16[\> e' g' f']) e'4\! r |
  c''4\downbow\mf( \grace { d''16[ c'' b'] } c''8[ e''^4]) g'8[( e' f' a'_4]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.55)) \euterpes-bars "23.8 43.2 54.2 70.4 89.1 103.8"
  g'4( \grace { a'16[ g' fis'] } g'8[ c'']) e'2 |
  c'8[\<_\( ^( g c'_1 e']) f'[^(\! e' d' c'])\) |
  \stemUp b'2^>_3_( a'4) r |
  g'4._1_( b'8) \stemNeutral d''8[( f'' b'' d''']) |
  e''4( \grace { f''16[ e'' dis''] } e''8[ g'']) c'''4.( e''8) |
  d''8[( f'' b'' a'']) g''8[( f'' a'^2 b']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.74)) \euterpes-bars "16.1 43.6 60.9 86.4 103.9"
  c''2^4 c'^1 |
  d'4_2( \grace { e'16[ d' cis'] } d'8[ fis']) a'8[( c''! d'' fis'']) |
  g''8[( d'' b'' g'']) d'''2 |
  c'''4( \grace { b''16[ c''' d'''] } c'''8[) a''^(] fis''8[^1 d'' c'' a']) |
  e''4^4( \grace { cis''16[ d'' e''] } d''8[ b']) g'2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.58)) \euterpes-bars "26.5 44.3 63.9 84.0 103.8"
  d'4_4( \grace { b16[ c' d'] } c'8[ a]) c'8[\<( d' fis' e''_4]) |
  d''4( \grace { e''16[ d'' cis''] } d''16[\! b' d''^1 g'']) b''2 |
  c'''4( \grace { b''16[ c''' d'''] } c'''8[ es'']) d''8[( fis'' b'' fis''^1]) |
  g''4( \grace { a''16[ g'' fis''] } g''8[_\markup { \italic "rit." } gis'']) b''8[\>( a'' f''! d''\!]) |
  c''4^\markup { \raise #1.6 \italic "a tempo" }( \grace { d''16[ c'' b'] } c''8[ e''^4]) g'8[( e' f' a'_4]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.78)) \euterpes-bars "28.1 52.3 64.6 88.0 104.1"
  g'4( \grace { a'16[ g' fis'] } g'8[ c'']) e'2 |
  g'4( \grace { a'16[ g' fis'] } g'8[ c'']) a'8[_4( g' e' c']) |
  c'2( b4) r |
  f'4\downbow( \grace { g'16[ f' e'] } f'8[ a'_4]) b8[( d'_0 f' a'_4]) |
  g'8[\<( b' d''^1 f'']) b''2\! |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.58)) \euterpes-bars "29.3 44.9 63.8 83.5 104.1"
  d'''4\f~ d'''16[ b''( g''^4 f''] d''[ b'_1 g' f'] d'[ b a'_4 g']) |
  f'4~( f'16[\> e' g' f']) e'4\! r |
  c''4\mf( \grace { d''16[ c'' b'] } c''8[ e''^4]) g'8[( e' g' c'']) |
  d''4( \grace { e''16[ d'' cis''] } d''8[ f'']) a''8[( gis'' b'' a'']) |
  g''!4( \grace { a''16[ g'' fis''] } g''8[ c'''^4]) g''8[( f''! d'' b']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.03)) \euterpes-bars "24.5 48.2 66.0 90.1 104.3"
  d''2( c''8[) a'_4( g' f']) |
  e'4( \grace { a'16[ g' fis'] } g'8[ e']) c''4( \grace { d''16[ c'' b'] } c''8[ e''^4]) |
  d''4( \grace { e''16[ d'' cis''] } d''8[ a'^0]) a''2^4^0 |
  e''4^2( \grace { f''16[ e'' dis''] } e''8[ g'']) f''4^3( \grace { g''16[ f'' e''] } f''8[ b'']) |
  d'''2( c'''4) r \bar "|."
}

\markup \line { \hspace #0 \bold \fontsize #0.1 "12" } % printed page number
\noPageBreak
\euterpes-space "-1"
\markup \line { \hspace #3.9 \bold \fontsize #0.2 "Nº 42. Andante." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

