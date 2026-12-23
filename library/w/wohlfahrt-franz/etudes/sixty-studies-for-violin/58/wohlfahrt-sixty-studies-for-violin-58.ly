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


% Study No. 58: the lower part of page 26 of the scan (the heading, three lines and the plate number). No. 57, above it
% on the same page, is in its own file.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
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
  \key g \major
  \time 3/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.04)) \euterpes-bars "29.0 48.1 65.3 85.5 103.8"
  b''4~_\markup \translate #'(-1.4 . 2.0) \fontsize #-2 \line { \dynamic p \italic \bold "dolce" }( \tuplet 3/2 { b''8 a'' g'' } \tuplet 3/2 { g''^4 fis'' e'') } \omit TupletNumber |
  \tuplet 3/2 { e''^4( d'' b' } d''4 \tuplet 3/2 { d''8^1 g'' b'') } |
  c'''4~( \tuplet 3/2 { c'''8 b'' a'' } \tuplet 3/2 { a''^3 g'' fis'') } |
  \tuplet 3/2 { b''8( a'' g'' } \tuplet 3/2 { g''^4 fis'' e'' } \tuplet 3/2 { e''^4 d'' c'') } |
  \stemUp b'4_~_( \tuplet 3/2 { \stemNeutral b'8^3 a' g' } \tuplet 3/2 { g'^3 fis' e') } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.53)) \euterpes-bars "25.2 47.9 62.8 81.9 103.7"
  \tuplet 3/2 { e'8_3( d' b_2 } d'4_4~ \tuplet 3/2 { d'8_2 g' b') } |
  \tuplet 3/2 { \stemUp c''8_( b' a' \stemNeutral } \tuplet 3/2 { a'_4 g' fis' } \tuplet 3/2 { fis'_4 e' d') } |
  g'4_0 r \tuplet 3/2 { d''8^3(\upbow c'' b') } |
  \stemUp b'4_3_~_( \tuplet 3/2 { \stemNeutral b'8 a' g' } \tuplet 3/2 { g'_3 fis' e') } |
  \tuplet 3/2 { e'8_3^( d' b_2 } \tuplet 3/2 { d'_0 g' b' } \tuplet 3/2 { d'' c'' b') } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.78)) \euterpes-bars "23.4 40.6 54.8 73.5 92.9 103.8"
  \tuplet 3/2 { b'8_3( a' g' } \tuplet 3/2 { g'_3 fis' e' } \tuplet 3/2 { e'_3 d' c') } |
  \tuplet 3/2 { c'8_3^( b a } \tuplet 3/2 { d' g' b' } \tuplet 3/2 { d''^1 g'' b'') } |
  d'''4~( \tuplet 3/2 { d'''8 c''' b'' } \tuplet 3/2 { b''^4 a'' g'') } |
  \tuplet 3/2 { g''8^4( fis'' e'' } \tuplet 3/2 { e''^4 d'' c'' } \tuplet 3/2 { c''^4 b' a') } |
  \tuplet 3/2 { a'8_4( g' fis' } \tuplet 3/2 { fis'_4 e' d' } \tuplet 3/2 { d'_4 c' a) } |
  g4 r r \bar "|."
}

\euterpes-space "40"
\markup \column { \vspace #35 \line { \hspace #5.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -6.1) \bold \fontsize #0.2 "Nº58. Andante." } }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

\euterpes-space "-4.5"
\markup \line { \hspace #0 \bold \fontsize #-2.8 "17550" }