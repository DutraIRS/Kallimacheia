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

% Page 10 of the scan, upper part: the page number and Study No. 13 with its nine lines. No. 14, which begins lower on
% the same page, is not part of this file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 10.9\mm
  right-margin = 12.3\mm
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
  \key g \major
  \time 4/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.42)) \euterpes-bars "22.9 36.6 52.1 67.8 82.9 99.3"
  << { \voiceOne g''2. \oneVoice a''16 g'' fis'' g'' } \new Voice { \voiceOne \once \override NoteColumn.ignore-collision = ##t <g d' b'>4_\tweak extra-offset #'(-2 . 4.3) \f s4 s2 } >> |
  b''2. a''16 g'' fis'' g'' | d''2. e''16^4 d'' cis'' d'' |
  g''2. e''16^4 d'' cis'' d'' | b'2. c''!16 b' d''^3 c''^2 | e''2.^4 d''16 b' g' a'^4 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.34)) \euterpes-bars "22.2 28.6 45.8 63.1 80.7 99.3"
  fis'2._2 fis'16 d'_0 fis' a'_0 | d''1 | c''2. d''16 c'' b' c'' |
  e''2.^4 d''16 c'' b' c'' | a'2._0 g''16 fis'' e''^0 fis'' | a''2. c''16 b' a'_0 g' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.7)) \euterpes-bars "21.2 37.7 53.7 69.4 85.6 99.3"
  fis'2. a'16^0 b' c'' d'' | fis''2. a''16 fis'' d'' c'' | b'2. cis''16 e''^4 d'' b' |
  g'2. a'16 b' c''! d'' | e''2.^0 a''16 g'' fis'' e''^0 | d''2. a'16_4 g' fis' g' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.71)) \euterpes-bars "21.2 37.8 53.8 69.4 85.7 99.3"
  e'2. a'16_4 g' fis' e' | d'2._0 e''16^4 d'' cis'' d'' | c''!2. c''16 a'^0 d'' c'' |
  b'2. g''16 d'' c'' b' | a'2._0 cis''16 d'' e''^4 d'' | d'2._0 d'16_4 c' b a |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.72)) \euterpes-bars "21.2 37.7 53.7 69.4 85.7 99.3"
  g2. g'16 fis' a'_4 g' | e'2. e'16 d' c' b | a2. g'16 e' a'_4 g' |
  fis'2. fis'16 e' d'_0 c' | b2. \stemUp b'16 c'' b' a' \stemNeutral | g'2. g'16 fis' e' d' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.12)) \euterpes-bars "21.2 37.7 53.8 69.5 85.7 99.3"
  c'2. c''16 b' d'' c'' | a'2._0 fis'16 a' c'' d'' | e''2.^4 d''16 fis'' g'' a'' |
  b''2. g'16^3 b' c'' d'' | e''2.^4 d''16 fis'' g'' a'' | b''2. a''16 g'' fis'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.74)) \euterpes-bars "21.2 37.7 53.7 69.5 85.6 99.3"
  e''2.^0 a''16 g'' fis'' e''^0 | d''2. e''16^4 d'' c'' b' | a'2._0 d''16 c'' b' a'^0 |
  g'2. a'16_4 g' fis' e' | d'2. e'16 fis' g' a'_0 | b'2. a''16 g'' fis'' e'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.61)) \euterpes-bars "20.7 35.5 50.0 66.4 73.3 83.4 99.3"
  d''2. e''16^0 fis'' g'' a'' | b''2. a''16 g'' fis'' g'' | a''2. a'16^0 b' c'' d'' |
  e''2.^4 cis''16 d'' fis'' g'' | b''1 | a''2.( g''4) |
  << { \voiceOne g''2. \oneVoice a''16 g'' fis'' g'' } \new Voice { \voiceOne \once \override NoteColumn.ignore-collision = ##t <g d' b'>4 s4 s2 } >> |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.62)) \euterpes-bars "20.7 36.7 51.3 66.4 81.4 87.3 99.3"
  b''2. a''16 g'' fis'' g'' | d''2. e''16^4 d'' cis'' d'' | g''2. a''16 g'' fis'' g'' |
  b'2. c''16 b' a'^0 b' | d''2. b'16 g' d'_0 b | g1~ | g4 r r2 \bar "|."
}

\markup \line { \bold \fontsize #-0.4 "10" } % printed page number
\euterpes-space "1.26"
\markup \line { \hspace #6.4 \bold \fontsize #0 "Nº 13. Moderato." }

\score {
  \new Staff \study
  \layout { }
}
