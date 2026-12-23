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

% Study No. 14 runs from page 10 of the scan into page 11: the foot of page 10 (the heading, two lines and the plate
% number) and the upper part of page 11 (the page number and four lines). Nos. 13 and 15, which share these pages, are
% in their own files.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 5.6\mm
  two-sided = ##t
  inner-margin = 13.5\mm
  outer-margin = 11.4\mm
  binding-offset = 0\mm
  first-page-number = 10
  indent = 0
  print-page-number = ##t
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \unless \on-first-page \fill-line { " " \bold \fontsize #-0.4 "11" } % printed page number
  evenHeaderMarkup = \markup \unless \on-first-page \fill-line { " " \bold \fontsize #-0.4 "11" } % printed page number
  oddFooterMarkup = \markup \if \on-first-page \raise #1 \with-dimensions #'(0 . 0) #'(-1 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \if \on-first-page \raise #1 \with-dimensions #'(0 . 0) #'(-1 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key d \major
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.08)) \euterpes-bars "29.0 46.6 64.5 81.5 99.4"
  d'4_\tweak extra-offset #'(0 . 1.2) \f fis''8[ d''] a'_0[ fis' d'_0 fis'] |
  a'4_0 d''8[ a'^0] fis'[ d' a d'_4] |
  cis'4 g''8^2[ e''] cis''[ a'_0 e' a'_0] |
  cis''4 e''8^4[ cis''] a'_0[ e' fis' g'] |
  fis'4 fis''8[ d''] a'^0[ d''^3 fis'' a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.73)) \euterpes-bars "24.9 43.0 61.2 80.3 99.2"
  b''4 g''8[ d''] b'[ d'' g'' b''] |
  a''4 fis''8[ d''] a'^0[ d'' fis'' a''] |
  b''4 g''8[ d''] b'[ d'' g'' b''] |
  a''4 gis''8[ a''] b''[ a'' fis'' d''] |
  cis''4 e'8[ fis'] a'_4[ g' fis' e'] |
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.60)) \euterpes-bars "24.3 42.3 62.0 79.4 97.1"
  fis'4 fis''8[ a''] b''[ a'' fis'' d''] |
  cis''4 e'8[ fis'] a'_4[ g' fis' e'] |
  fis'4 d'8[ fis'] a'[ c''!^0 e''^4 d''] |
  b'4 e'8[ gis'] b'[ d'' fis'' e''^0] |
  cis''!4 fis'8[ ais'_4] cis''[ e''^0 g'' fis''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.59)) \euterpes-bars "24.3 42.3 61.7 79.3 97.0"
  d''4 a'!8^0[ cis''^2] e''^0[ g'' b'' a''] |
  fis''4 a8[ d'_0] fis'[ a'_0] d''[ fis''] |
  g''4 a8[ cis'] e'[ g'] cis''[ e''^0] |
  fis''4 a8[ d'_0] fis'[ a' d'' fis''] |
  g''4 a8[ cis'] e'[ g'] cis''[ e''^0] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.55)) \euterpes-bars "24.4 42.5 61.9 79.3 97.1"
  fis''4 d'8_0[ fis'] a'[ d'' fis'' a''] |
  b''4 d'8[ g'] b'[ d'' g'' b''] |
  a''4 d'8_0[ fis'] a'^0[ d'' fis'' a''] |
  g''4 a'8^0[ cis''] e''^0[ g'' fis'' e''] |
  d''4 a''8[ fis''] d''[ a'_0 fis' a'_4] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.93)) \euterpes-bars "22.3 39.8 56.0 69.2 81.5 91.0 97.1"
  d''4 fis''8[ d''] a'_0[ fis' d'_0 fis'] |
  a'4_4 a8[ d'_0] fis'[ a' d'' fis''] |
  a''4 g''8[ e'' cis'' a'^0] g'[ e'] |
  d'2_0 a8[ d' fis' a'_0] |
  d''2 a8[ d' fis' a'] |
  d''4 r <d' a' fis''>4 r |
  <d' d''>2.\fermata r4 \bar "|."
}

\markup \vspace #0
\euterpes-space "115.5"

\markup \line { \hspace #7.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -102.9) \bold \fontsize #0.6 "Nº 14. Allegro non tanto." }

\score {
  \new Staff \study
  \layout { }
}
