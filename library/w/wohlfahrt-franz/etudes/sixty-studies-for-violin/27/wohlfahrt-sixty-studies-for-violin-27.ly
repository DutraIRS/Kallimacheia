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


% Study No. 27: the lower part of page 20 (six lines, with the plate number at the foot) and the upper part of page 21
% (eight lines). No. 26 above it on page 20 and No. 28 below it on page 21 are in their own files.

#(set-default-paper-size "letter")
#(set-global-staff-size 21.5)

\paper {
  top-margin = 1.6\mm
  bottom-margin = 0\mm
  two-sided = ##t
  inner-margin = 15.7\mm
  outer-margin = 13.9\mm
  binding-offset = 0\mm
  indent = 0
  first-page-number = 20
  print-page-number = ##t
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \override #'(baseline-skip . 1.1) \column { \fill-line { \fontsize #-7.1 " " } \unless \on-first-page \fill-line { " " \bold \fontsize #-0.2 "21" } } % printed page number
  evenHeaderMarkup = \markup \override #'(baseline-skip . 1.1) \column { \fill-line { \fontsize #-7.1 " " } \unless \on-first-page \fill-line { " " \bold \fontsize #-0.2 "21" } } % printed page number
  oddFooterMarkup = \markup \raise #4.03 \if \on-first-page \with-dimensions #'(0 . 0) #'(-4.03 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-3.2 "17549" " " }
  evenFooterMarkup = \markup \raise #4.03 \if \on-first-page \with-dimensions #'(0 . 0) #'(-4.03 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-3.2 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 3/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.88)) \euterpes-bars "25.7 42.8 61.8 79.2 98.5"
  g''8\upbow^([ fis''] g'')[ g'] e''_4[ e'_1] |
  d''8_3[ d'] b'_1[ b] g'[ g] |
  e''8^4^([ dis''] e''_4)[ e'] c''[ c'_3] |
  a'8_4[ a] c''_2[ c'] e''_4[ e'] |
  d''8^([ cis''] e''_4)[ e'_1] d''_3[ d'_0] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.22)) \euterpes-bars "24.2 43.6 61.8 80.0 98.8"
  c''8[ d'] <c'' a''>[ d'] <c'' a''>[ d'] |
  d''8^([ cis''] e''_4)[ e'_1] d''[ d'] |
  b'8[ g] <b'_1 b''>[ g] <b' b''>[ g] |
  b''8^([ a''] g'')[ g'^3] e''_4[ e'_1] |
  d''8_3[ d'_0] b'_1[ b] g'[ g] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.61)) \euterpes-bars "23.9 42.0 60.5 80.8 98.5"
  e''8^4^([ dis''] e''_4)[ e'_1] c''[ c'] |
  a'8_4[ a] c''_2[ c'_3] e''_4[ e'_1] |
  d''8^([ cis''] e''_4)[ e'] d''[ d'_0] |
  a''8^([ gis''] b'')[ c''!] a''[ c''] |
  g''8^([ fis''] g'')[ b'] d''[ d'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.21)) \euterpes-bars "20.8 41.0 61.3 78.9 98.2"
  g'8 r \once \stemUp <g d' b' g''>8 \stemNeutral r r4 |
  g''8\upbow^([ fis''] g'')[ g'^3] e''_4[ e'] |
  b'8_1[ b_2] e''_4[ e'] g''[ g'^3] |
  fis''8^([ g''] a'')[ a'^0] fis''[ fis'^2] |
  a''8[ a'^0] g''[ g'^3] g''[ g'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.15)) \euterpes-bars "24.3 43.4 62.4 80.6 98.4"
  e''8^4^([ dis''] e''^4)[ e'_1] b'[ b] |
  g'8_3[ g] b'_1[ b] e''_4[ e'] |
  c''8^([ d''] e''_4)[ e'_1] c''[ c'_3] |
  c''8_2[ c'] b'[ b_2] b'[ b] |
  b'8[ b] e''_4[ e'] g''[ g'^3] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.76)) \euterpes-bars "23.1 41.9 61.0 78.7 97.7"
  fis''8^1[ fis'^2] e''_4[ e'] e''[ e'] |
  d''8^([ fis''] b'')[ b'] a''[ a'] |
  a''8[ a'^0] g''^2[ g'^3] g''^2[ g'] |
  b'8[ b_2] e''_4[ e'] g''[ g'] |
  fis''8[ fis'] e''_4[ e'_1] e''[ e'] |
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.15)) \euterpes-bars "20.1 36.3 52.2 67.6 82.8 96.9"
  d''8^([ fis''] b'')[ b'] a''[ a'] |
  a''8[ a'^0] g''[ g'^3] g''^2[ g'] |
  b''8^4[ b'^1] a''[ a'^0] g''[ g'^3] |
  fis''8[ fis'] e''_4[ e'] d''[ d'_0] |
  a''8^3[ a'^0] g''[ g'] fis''[ fis'] |
  e''8[ e'] d''[ d'_0] c''_2[ c'_3] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.26)) \euterpes-bars "20.0 36.0 51.9 67.3 82.7 96.7"
  g''8[ g'] fis''[ fis'] e''_4[ e'] |
  d''8[ d'_0] c''[ c'] b'[ b_2] |
  e''8_4[ e'] d''[ d'_0] c''[ c'_(] |
  b8)[ b'_1] c'[ c''_2] b[ b'_1] |
  g8_0[ b''^4] g''[ b''] fis''[ b''] |
  e''8[ b''] d''[ b''] d''[ b''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.41)) \euterpes-bars "20.9 37.0 53.1 68.3 83.7 97.6"
  g8_0[ b''^4] g'^3[ b''] fis'^2[ b''] |
  e'8^1[ b''] d'^0[ b''] d'[ b''^(] |
  a''8[ g''] fis'')[ fis'^2] e''_4[ e'_1] |
  d''8_3[ d'_0] fis''^1[ fis'] a''[ a'] |
  a''8^([ g''] fis'')[ fis'^2] e''_4[ e'_1] |
  d''8_3[ d'_0] fis''^1[ fis'^2] a''^3[ a_1_(] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.37)) \euterpes-bars "21.2 37.3 53.2 68.5 83.9 97.8"
  g8)[ b''] g''[ b''] fis''[ b''] |
  e''8[ b''] d''[ b''] d''[ b''] |
  g8[ b''] g'^3[ b''] fis'^3[ b''] |
  e'8^1[ b''] d'^0[ b''] d'[ b''^(] |
  a''8[ g''] fis'')[ fis'] e''[ e'] |
  d''8_3[ d'_0] fis''[ fis'^2] a''[ a'^0] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.25)) \euterpes-bars "20.9 36.8 52.8 68.2 82.9 97.4"
  a''8^([ g''] fis'')[ fis'^2] e''_4[ e'] |
  d''8[ d'_0] fis''[ fis'] a''[ a'] |
  a''8^([ g''] fis'')[ fis'] fis''[ fis'] |
  a''8\p^([ g''] fis'')[ fis'] fis''[ fis'] |
  a''8^([ g''] fis'')[ d'] \stemUp g''\<[ d'] |
  gis''8_2[ d'] a''_3[ d'] ais''_3[ d'\!] \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.20)) \euterpes-bars "23.8 41.6 60.2 77.6 97.8"
  b''8-\tweak extra-offset #'(-1.2 . 1) \f^([ a''!] g'')[ g'^3] e''_4[ e'] |
  d''8[ d'] b'[ b] g'[ g] |
  e''8^4^([ dis''] e'')[ e'] c''[ c'] |
  a'8_4[ a] c''[ c'_3] e''_4[ e'] |
  d''8^([ cis''] e''_4)[ e'] d''[ d'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.59)) \euterpes-bars "24.2 43.3 61.2 78.9 97.9"
  c''8_2[ d'_0] <c'' a''>[ d'] <c'' a''>[ d'] |
  d''8^([ cis''] e'')[ e'] d''[ d'] |
  b'8[ g] <b'_1 b''>[ g] <b'_1 b''>[ g] |
  b''8^([ a''] g'')[ g'] e''[ e'] |
  d''8[ d'] b'[ b] g'[ g] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.96)) \euterpes-bars "21.8 37.1 52.9 70.3 84.9 98.0"
  e''8^([ dis''] e'')[ e'] c''[ c'^3] |
  a'8^4[ a^1] c''^2[ c'] e''[ e'] |
  d''8^([ cis''] e''^4)[ e'] d''[ d'] |
  a''8^([ gis''] b'')[ c''!^2] a''[ c''] |
  g''8^([ fis''] g'')[ b'] d''[ d'] |
  g'8 r \once \stemUp <g d' b' g''>8 \stemNeutral r r4 \bar "|."
}

\markup \vspace #23.5
\noPageBreak
\euterpes-space "24.9"
\markup \line { \hspace #5.3 \bold \fontsize #0.6 "Nº 27. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}
