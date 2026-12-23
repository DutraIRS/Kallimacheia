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

% Study No. 17 runs from page 12 of the scan into page 13: the lower part of page 12 (the heading, eight lines and the
% plate number) and the upper part of page 13 (the page number and three lines). Nos. 16 and 18, which share these
% pages, are in their own files. The scan of page 12 is cut off at its right edge, so the bar lines that end its lines
% cannot be seen there.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 3.4\mm
  two-sided = ##t
  inner-margin = 11.2\mm
  outer-margin = 12.5\mm
  binding-offset = 0\mm
  first-page-number = 12
  indent = 0
  print-page-number = ##t
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \unless \on-first-page \fill-line { " " \bold \fontsize #-0.4 "13" } % printed page number
  evenHeaderMarkup = \markup \unless \on-first-page \fill-line { " " \bold \fontsize #-0.4 "13" } % printed page number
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
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.05)) \euterpes-bars "27.7 46.1 64.3 82.4 98.4"
  d'8_\tweak extra-offset #'(0 . 1.4) \f[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  d'8[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  d'8[ g'16 b'] d''[ b' d'' g''] b''2 |
  d'8[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  a8[ cis'16 e'] g'[ e' g' cis''] e''2^4 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.40)) \euterpes-bars "24.5 54.8 83.9 98.4"
  b8[ d'16_0 fis'] b'[ fis' b' d''] fis''2 |
  e'8[ a'16_0 cis''] e''^4[ cis'' e''^0 a''] gis''8[ d''16 b'] gis'[ e' d'_0 b] |
  a8[ cis'16 e'] a'^4[ a'^0 cis'' e''^0] a''8[ e''16^0 cis''] a'_0[ g'! fis' e'] |
  d'8[ fis'16 a'] d''[ fis' a' d''] fis''2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.79)) \euterpes-bars "25.2 44.0 62.3 81.2 98.4"
  d'8[ fis'16 a'] d''[ fis' a' d''] fis''2 |
  d'8[ g'16 b'] d''[ b' d'' g''] b''2 |
  d'8[ fis'16 a'] d''[ fis' a' d''] fis''2 |
  c'!8[ fis'16 a'] c''![ a' c'' fis''] a''2 |
  b8[ d'16 g'] b'[ g' b' d''] b''2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.10)) \euterpes-bars "35.6 54.3 74.3 98.3"
  a8[ d'16_0 fis'] a'^0[ d'' fis'' b''] a''8[ g''16 e''^0] cis''[ a'_0 g' e'] |
  d'8[ fis'16 a'_0] d''[ fis'' a'' fis''] d''2 |
  g''8[ e''16^0 cis''] a'_0[ g' e' cis'] a4( g') |
  fis'8[ a16 d'_0] fis'[ a'^0 d'' fis''] b''4( a'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.85)) \euterpes-bars "27.2 48.3 75.7 98.3"
  g''8[ e''16^0 cis''] a'_0[ g' e' cis'] a4( g') |
  fis'8[ a16 d'] fis'[ a' d'' fis''] a''4( fis'') |
  b''8[ fis''16 dis''] b'[ a'_0 fis' dis'_4] b4 a16[ b dis'_4 fis'] |
  a'8_4[ g'16 fis'] g'[ b' dis'' e''^0] g''4( b'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.81)) \euterpes-bars "35.7 61.1 80.4 98.2"
  a''8[ fis''16 d''] a'^0[ d'' fis'' b''] a''8[ g''16 e''^0] cis''[ a'^0 b' cis''] |
  d''8[ a'16_0 fis'] d'[ a d' fis'] a'_4[ d' fis' a'_0] d''4 |
  g''8[ e''16^0 cis''] a'[ g' e' cis'] a4( g') |
  fis'8[ a16 d'] fis'[ a' d'' fis''] b''4( a'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.64)) \euterpes-bars "26.5 47.6 74.1 98.3"
  g''8^2[ e''16 cis''] a'_0[ g' e' cis'] a4( g') |
  fis'8[ a16 d'_0] fis'[ a'^0 d'' fis''] a''4( fis'') |
  b''8[ fis''16 dis''] b'[ a'_0 fis' dis'_4] b4 a16[ b dis'_4 fis'] |
  a'8_4[ g'16 fis'] g'[ b' dis'' e''^0] g''4( b'') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.45)) \euterpes-bars "35.5 63.4 81.6 98.2"
  a''8[ fis''16 d''] a'^0[ a' d'' fis''] a''8[ f''!16 d''] a'[ a' d'' f''] |
  a''8[ e''16^0 cis''] a'_0[ a' e' cis'] a8[ cis'16 e'] a'_4[ g' fis' e'] |
  d'8[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  d'8[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.11)) \euterpes-bars "22.1 37.4 52.7 70.7 99.7"
  d'8[ g'16 b'] d''[ b' d'' g''] b''2 |
  d'8[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  a8[ cis'16 e'] g'[ e' g' cis''] e''2^4 |
  b8[ d'16_0 fis'] b'[ fis' b' d''] fis''2 |
  e'8[ a'16_0 cis''] e''^4[ cis'' e''^0 a''] gis''8[ d''16 b'] gis'[ e' d'_0 b] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.59)) \euterpes-bars "37.5 57.5 77.3 99.4"
  a8[ cis'16 e'] a'^4[ a'^0 cis'' e''] a''8[ e''16^0 cis''] a'[ g'! fis' e'] |
  d'8[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  d'8[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  d'8[ g'16 b'] d''[ b' d'' g''] b''2 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.00)) \euterpes-bars "23.2 42.4 58.3 81.0 99.1"
  d'8[ fis'16 a'_0] d''[ fis' a'_0 d''] fis''2 |
  c'!8[ fis'16 a'] c''![ a'^0 c'' fis''] a''2 |
  b8[ d'16_0 g'] b'^1[ g' b' d''^3] b''2 |
  a8[ d'16_0 fis'] a'[ d'' fis'' b''] a''8[ g''16 e''^0] cis''[ a'_0 g' e'] |
  d'8_0[ fis'16 a'] d''[ fis'' a'' fis''] d''8 r r4 \bar "|."
}

\markup \vspace #0
\euterpes-space "57.5"

\markup \line { \hspace #6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -50.4) \bold \fontsize #0.6 "Nº 17. Moderato assai." }

\score {
  \new Staff \study
  \layout { }
}
