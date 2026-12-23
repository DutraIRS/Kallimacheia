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

% Page 19 of the scan, lower part: Study No. 25 with its seven lines and the plate number at the foot. The page number
% and No. 24 above it are in their own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 0\mm
  bottom-margin = 0\mm
  left-margin = 12.6\mm
  right-margin = 14.3\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #2.68 \with-dimensions #'(0 . 0) #'(-2.68 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #2.68 \with-dimensions #'(0 . 0) #'(-2.68 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key d \major
  \time 3/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \partial 4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.75)) \euterpes-bars "12.8 33.8 55.0 75.9 96.6"
  a'4_4^\upbow |
  a'16^>-._4[ fis'_( d'_0 fis')] a16-.[ fis'_( d'_0 fis')] a'16^>-._4[ fis'_( d'_0 fis')] |
  b'16^>-.[ fis'_( d'_0 fis')] a16-.[ fis'_( d'_0 fis')] a'16^>-._4[ fis'_( d'_0 fis')] |
  a'16^>-._4[ fis'_( d'_0 fis')] a16-.[ fis'_( d'_0 fis')] d''16^>-._3[ fis'_( d'_0 fis')] |
  a'16^>-._4[ fis'_( d'_0 fis')] a16-.[ fis'_( d'_0 fis')] a'16^>-._4[ fis'_( d'_0 fis')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.25)) \euterpes-bars "29.1 51.3 73.1 96.6"
  a'16^>-._4[ g'_( e' g')] a16-.[ g'_( e' g')] a'16^>-._4[ g'_( e' g')] |
  cis''16^>-._2[ g'_( e' g')] a16-.[ g'_( e' g')] b'16^>-.[ g'_( e' g')] |
  a'16^>-._4[ g'_( e' g')] a16-.[ g'_( e' g')] e''16-._4[ g'_( e' g')] |
  a'16^>-._4[ g'_( e' g')] a16-.[ g'_( e' g')] a'16^>-._4[ g'_( e' g')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.65)) \euterpes-bars "29.0 51.3 73.1 96.6"
  \once \set fingeringOrientations = #'(left) <fis''-1>16^>-.[ a'^4^( fis' a')] d'16-._0[ a'_4_( fis' a'_4)] d''16^>-._3[ a'_4_( fis' a'_4)] |
  d''16^>-.[ a'_4_( fis' a'_4)] d'16-.[ a'_4_( fis' a'_4)] cis''16^>-._2[ a'_4_( fis' a'_4)] |
  cis''16^>-.[ g'_( e' g')] b16-.[ g'_( e' g')] b'16^>-.[ g'_( e' g')] |
  b'16^>-.[ g'_( d'_0 g')] g16-.[ g'_( d'_0 g')] b'16^>-.[ g'_( d'_0 g')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.29)) \euterpes-bars "28.8 51.5 73.0 96.6"
  a'16^>-._4[ fis'_( d'_0 fis')] a16-.[ fis'_( d'_0 fis')] d''16^>-.[ fis'_( d'_0 fis')] |
  cis''16^>-.[ g'_( e' g')] a16-.[ g'_( e' g')] e''16^>-._4[ g'_( e' g')] |
  d''16^>-.[ fis'_( d' fis')] a16-.[ fis'_( d' fis')] b'16^>-.[ fis'_( d' fis')] |
  a'16^>-._4[ fis'_( d'_0 fis')] a16-.[ fis'_( d'_0 fis')] a'16^>-._4[ fis'_( d' fis')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.80)) \euterpes-bars "28.6 51.2 72.7 96.5"
  \once \set fingeringOrientations = #'(left) <fis''-1>16^>-.[ a'^4^( fis' a'^4)] d'16-._0[ a'_4_( fis' a'_4)] d''16^>-.[ a'_4_( fis' a'_4)] |
  d''16^>-.[ a'_4_( fis' a'_4)] d'16-._0[ a'_4_( fis' a'_4)] cis''16^>-.[ a'_4_( fis' a'_4)] |
  cis''16^>-.[ g'_( e' g')] b16-.[ g'_( e' g')] b'16^>-.[ g'_( e' g')] |
  b'16^>-.[ g'_( d'_0 g')] g16-.[ g'_( d' g')] b'16^>-.[ g'_( d' g')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.98)) \euterpes-bars "27.6 49.2 73.2 96.6"
  a'16^>-._4[ fis'_( d'_0 fis')] a16-.[ fis'_( d'_0 fis')] a'16^>-._4[ fis'_( d'_0 fis')] |
  a'16^>-._4[ f'_( d'_0 f')] a16-.[ f'_( d'_0 f')] a'16^>-._4[ f'_( d'_0 f')] |
  b'16^>-.[ f'_( d'_0 f')] gis16-.[ f'_( d'_0 f')] b'16^>-.[ f'_( d'_0 f')] |
  b'16^>-.[ f'_( d'_0 f')] gis16-._1[ f'_( d'_0 f')] b'16^>-.[ f'_( d' f')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.72)) \euterpes-bars "33.8 60.3 86.4 96.5"
  a'16^>-._4[ fis'!_( d'_0 fis')] a16-.[ fis'_( d'_0 fis')] d''16^>-.[ fis'_( d'_0 fis')] |
  cis''16^>-.[ g'_( e' g')] a16-.[ g'_( e' g')] e''16^>-._4[ g'_( e' cis'')] |
  d''16^>-.[ fis''^( a'' fis'')] d''16-.[ a'_0_( fis' a'_4)] g'16-.[ e'_( cis' a)] |
  d'4 r r \bar "|."
}

\markup \vspace #19
\noPageBreak
\euterpes-space "23.7"
\markup \line { \hspace #7.4 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -4.0) \bold \fontsize #0.6 "Nº 25. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}
