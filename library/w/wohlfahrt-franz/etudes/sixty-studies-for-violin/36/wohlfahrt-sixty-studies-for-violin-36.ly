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


% Page 7 of the scan (book II, plate 17550), upper part: the page number and Study No. 36 in seven lines. Study
% No. 37 and the plate number below it are in their own file.

#(set-global-staff-size 20.3)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 10.6\mm
  bottom-margin = 14\mm
  left-margin = 12.3\mm
  right-margin = 15.7\mm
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
  \key d \major
  \time 3/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.62)) \euterpes-bars "25.0 38.7 52.0 64.9 78.2 91.3 104.5"
  d'8[_0_\f fis' a'_0 d''_1] fis''[ a''] |
  d'''8[ a'' fis'' d''] a'[_0 fis'_2] |
  d'8[ g'_1 b' d''] g''[ b''] |
  d'''8[ a'' fis'' d''] a'[_0 fis'_2] |
  e'8[ g' b' e''] g''[ b''] |
  a''8[ fis'' d'' a'] fis'[ d'] |
  a8[ b cis' d' e' fis'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.08)) \euterpes-bars "21.3 34.7 48.3 62.0 75.6 89.0 104.6"
  g'8[ a' cis'' e'' a'' g''] |
  fis''8[ g'' a''^1 b'' cis''' d'''] |
  e''8[^2 fis'' g'' a'' b'' cis'''] |
  d''8[^1 e'' fis'' g'' a'' b''] |
  a''8[ fis'' d'' a'^0] fis'[_2 d'] |
  e'8[ fis' g' a' b' cis''] |
  d''8[ e'' fis'' g'' a''^1 b''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.82)) \euterpes-bars "21.1 34.7 48.2 61.9 75.5 89.0 104.4"
  cis'''8[^3 d'''^4 cis''' b'' a'' g''^2] |
  fis''8[ a' b' cis'' d'' e''] |
  fis''8[ g'' a''^1 b'' cis''' d'''] |
  e''8[^2 fis'' g'' a'' b'' cis'''] |
  d''8[^1 e'' fis'' g'' a'' b''] |
  a''8[ fis'' d'' a'^0] fis'[_2 d'] |
  b8[ cis' d' e' fis' gis'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.87)) \euterpes-bars "21.7 36.2 53.0 70.7 87.2 104.3"
  a'8[ b' cis'' d'' e'' fis''] |
  gis''8[ a''^1 b'' cis''' d''' b''] |
  a''8[ e''^0 cis'' a'] gis'[ fis'] |
  e'8[ gis' b' d''] gis''[ b''] |
  a''8[ e'' cis'' a'] gis'[ fis'] |
  e'8[ gis' b' d''] gis''[ b''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.37)) \euterpes-bars "22.2 35.9 50.1 64.7 79.2 91.6 104.3"
  a''8[ e'' cis'' a'] gis'[ fis'] |
  e'8[ fis' e' d' cis' b] |
  a8[ cis' e' a'_4 gis' fis'] |
  e'8[ gis' b' d'' cis'' b'] |
  a'8[ b' a' g'! fis' e'] |
  d'8[ fis' a' d''_1] fis''[ a''] |
  d'''8[ a'' fis'' d''] a'[_0 fis'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.80)) \euterpes-bars "20.6 33.7 47.3 60.6 73.1 88.5 104.3"
  d'8[_0 g'_1 b' d''] g''[ b''] |
  d'''8[ a'' fis'' d''] a'[_0 fis'_2] |
  e'8[ g' b' e''_0] g''[ b''] |
  a''8[ fis'' d'' a'] fis'[ d'] |
  a8[ b cis' d' e' fis'] |
  g'8[ a' cis'' e'' a'' g''] |
  fis''8[ g'' a''^1 b'' cis''' d'''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.60)) \euterpes-bars "22.6 37.4 52.4 66.7 80.7 94.2 104.3"
  e''8[^2 fis'' g'' a'' b'' cis'''] |
  d''8[^1 e'' fis'' g'' a'' b''] |
  a''8[ fis'' d'' a'^0] fis'[_2 d'] |
  g8[ b e' g' b' e''_4] |
  a8[ cis' e' a' cis'' a''] |
  d'8[ fis' a'_0 d''_1] fis''[ a''] |
  d'''4 r r \bar "|."
}

\markup \line { \hspace #103 \bold \fontsize #0.3 "7" } % printed page number
\euterpes-space "-0.92"
\markup \line { \hspace #6.5 \bold \fontsize #0.6 "Nº 36. Moderato." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

