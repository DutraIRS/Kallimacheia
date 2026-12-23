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

% Page 18 of the scan: the page number, Study No. 23 with its twelve lines and the plate number at the foot.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 0\mm
  bottom-margin = 7\mm
  left-margin = 12.7\mm
  right-margin = 13.2\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.3 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key f \major
  \time 3/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.47)) \euterpes-bars "28.2 45.3 65.1 80.9 97.9"
  c''8_\f[ b'] c''[ a'^0] bes'^1^([ b'] |
  c'')[ a''] g''[ f''] e''^0[ d''] |
  c''[ b'] c''[ a'] bes'^1^([ b'^1] |
  c'')[ a''] g''[ f''] e''^0[ d''] |
  c''[ b'] d''[ c''^0] a'_4_([ f'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.57)) \euterpes-bars "23.4 42.5 60.8 80.6 97.9"
  e')[ d'_0] c'[ d'_0] e'[ f'] |
  g'[ a'_0] bes'[ c''] e''^4^([ d''] |
  c'')[ bes''] g''[ f''] e''^0[ d''] |
  c''[ b'] c''[ a'] bes'^1^([ b'] |
  c'')[ a''] g''[ f''] e''^0[ f''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.33)) \euterpes-bars "25.3 42.6 59.8 78.3 97.6"
  d''[ cis''] d''[ bes'] c''^2^([ cis''] |
  d'')[ bes''^4] a''[ g''] f''[ d''^3] |
  c''[ a''] g''[ f''] e''^0[ d''] |
  c''[ bes'] g'[ e'] c'[ e'] |
  f'[ c'] a[ c'] f'[ a'_4] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.22)) \euterpes-bars "24.1 41.2 59.2 79.5 97.7"
  f'[ c'] b[ c'] bes[ c'] |
  a[ a'_4] g'_3[ a'_4] f'[ a'_4] |
  e'[ a'_4] cis'[ a'_4] d'_0[ a'_4] |
  f'[ d''] cis''[ d''] bes'[ d''] |
  a'^0[ d''] fis'[ d''] \stemUp g'[ d''] \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.69)) \euterpes-bars "24.1 42.0 60.3 79.2 97.6"
  bes'[ a'_0] g'[ bes''] a''[ g''] |
  f''[ e''^0] d''[ a''] f''[ d''] |
  cis''[ bes'] a'_0[ g'] f'[ e'] |
  d'_0[ f'] bes'[ a'_0] f'[ e'] |
  d'_0[ f'] bes'[ a'_0] f'[ d'_0] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.15)) \euterpes-bars "24.7 43.0 61.4 79.9 97.6"
  cis'[ a'_4] d'_0[ a'_4] e'[ a'_4] |
  g'[ a'_4] f'[ a'_4] e'[ a'_4] |
  d'_0[ d''_3] c''[ d''] bes'[ d''] |
  a'^0[ d''] fis'[ d''] g'[ d''] |
  bes'[ a'_0] bes'[ g'] bes'[ cis''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.68)) \euterpes-bars "24.8 43.0 60.7 80.1 97.8"
  bes''[ cis''^2] a''[ cis''^2] g''^1[ cis''^2] |
  d''[ f''] bes''[ a''] f''[ e''^0] |
  d''[ f''] bes''[ a''] f''[ d''] |
  cis''[ a''] g''[ a''] f''[ a''] |
  e''^0[ a''] f''[ a''] g''[ a''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.59)) \euterpes-bars "23.0 41.2 59.8 78.4 97.9"
  d''[ f''] bes''[ a''] f''[ e''^0] |
  d''[ f''] bes''[ a''] f''[ d''] |
  cis''[ a''] g''[ a''] f''[ a''] |
  e''[ a''] f''[ a''] g''[ a''] |
  d''[ f''] bes''[ a''] f''[ e''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.97)) \euterpes-bars "23.6 42.1 60.3 78.6 97.6"
  d''[ f''] bes''[ a''] f''[ d''] |
  c''[ a''] g''[ f''] e''^0[ f''] |
  c''[ a''] g''[ f''] e''^0[ f''] |
  bes'[ e''^0] a''[ g''] e''^0[ c''] |
  bes'[ e''^0] a''[ g''] e''[ bes'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.64)) \euterpes-bars "21.2 36.7 52.3 68.2 83.4 97.6"
  a'^0[ a''] f''[ d''] c''[ bes'] |
  a'^0[ a''] f''[ d''] c''[ bes'] |
  a'^0[ a''] g''[ f''] e''^0[ d''] |
  c''[ f''] e''^0[ d''] c''[ bes'] |
  a'^0[ c''] f''[ e''^0] d''[ c''] |
  d''[ c''] bes'[ a'_0] g'[ f'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.02)) \euterpes-bars "20.7 35.5 51.2 67.0 83.3 97.4"
  e'[ d'_0] c'[ d'_0] e'[ f'] |
  g'[ f'] e'[ f'] g'[ a'_0] |
  bes'[ a'_0] g'[ a'_0] bes'[ c''] |
  d''[ c''] bes'[ c''] d''[ e''^0] |
  f''[ e''] f''[ a'] bes'^1^([ b'] |
  c'')[ a''] g''[ f''] e''^0[ f''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.24)) \euterpes-bars "22.0 37.5 51.7 66.6 84.1 97.6"
  g''[ fis''] g''[ bes'] c''^2^([ cis''] |
  d'')[ bes''] a''[ g''] f''![ d''] |
  c''[ a''] g''[ f''] e''^0[ d''] |
  c''[ bes'] g'[ e'] c'[ bes] |
  a[ c'] f'[ a'_0] c''[ a''] |
  f''4 r r \bar "|."
}

\euterpes-space "2.60"
\markup \line { \hspace #-0.5 \with-dimensions #'(0 . 2.2) #'(0 . 1.5) \raise #1.4 \bold \fontsize #-0.4 "18" \hspace #1.4 \bold \fontsize #0.6 "Nº 23. Moderato." } % printed page number

\score {
  \new Staff \study
  \layout { }
}
