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

% Page 7 of the scan, lower part: Study No. 9 with its five lines and the plate number at the foot of the page. Nos. 7
% and 8 on the same page are in their own files.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 14.7\mm
  right-margin = 13.4\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #3.9 \with-dimensions #'(0 . 0) #'(-3.9 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #3.9 \with-dimensions #'(0 . 0) #'(-3.9 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key d \major
  \time 6/8
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.45)) \euterpes-bars "26.1 39.9 56.2 70.4 84.6 97.7"
  \slurDown
  a8( b cis' d'_0 e' fis') |
  g'4.( fis'8 g' a'_0) |
  \slurUp
  b'8( cis'' d'' e''^4 d'' b') |
  d''4.( fis''8 b'' a'') |
  a''4.( e''8^0 g'' b'') |
  a''4.( a'8^0 d'' cis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.01)) \euterpes-bars "20.2 34.2 48.3 59.9 73.7 84.7 97.7"
  b'8( e''^4 d'' cis'' b' cis'') |
  d''8( b' a'^0 fis' d'_0 b) |
  \slurDown
  a8( b cis' d'_0 e' fis') |
  g'4.( fis'8 g' a'_0) |
  \slurUp
  b'8( cis'' d'' e''^4 d'' b') |
  d''4.( fis''8 b'' a'') |
  gis''8( fis'' gis'' e''^0 fis'' gis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.05)) \euterpes-bars "20.9 36.6 52.1 67.5 81.6 97.7"
  a''8( e''^0 cis'' a'^0 b' cis'') |
  b'8( cis'' d'' e' fis' gis') |
  a'8^0( cis'' e''^0 a'' gis'' a'') |
  b''8( ais'' b'' g''! fis'' g'') |
  e''8^0( cis'' b' a' gis'' a'') |
  b''8( ais'' b'' g''! fis'' g'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.15)) \euterpes-bars "21.3 36.7 51.3 66.6 81.7 97.7"
  e''8^0( cis'' b' a'_0 g' e') |
  d'8_0( fis' a'_0 d'' cis'' d'') |
  b'8( e''^0 g'' b'' g'' e''^0) |
  a''8( fis'' d'' a'^0 b' cis'') |
  \slurDown
  d''8( a'_0 fis' d'_0 cis' b) |
  a8( cis'_3 e' g'_3 a'_0 cis'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.07)) \euterpes-bars "19.9 33.5 47.0 60.3 73.0 85.6 97.7"
  \slurUp
  dis''8( e''^4 cis'' a'_0 e' cis') |
  \slurDown
  a8( cis' e' g' a'_0 cis'') |
  \slurUp
  dis''8( e''^4 cis'' a'_0 g' e') |
  d'8_0( fis' a'_0 d'' fis'' a'') |
  b''8( g'' e''^0 b' g' e') |
  \slurDown
  a'8_4( a a'_4 a b cis') |
  d'4._4~ d'8 r r \bar "|."
}

\markup \vspace #30
\noPageBreak
\euterpes-space "23"

\markup \line { \hspace #6.7 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 6.6) \bold \fontsize #0.6 "Nº 9. Allegretto." }

\noPageBreak
\score {
  \new Staff \study
  \layout { }
}
