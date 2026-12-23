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


% Page 11 of the scan (book II, plate 17550): the page number, Study No. 41 in twelve lines and the plate number.

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 9\mm
  bottom-margin = 12\mm
  left-margin = 11.6\mm
  right-margin = 16.1\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #2.6 \with-dimensions #'(0 . 0) #'(-2.6 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #2.6 \with-dimensions #'(0 . 0) #'(-2.6 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key d \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.99)) \euterpes-bars "14.9 32.2 50.3 67.5 86.2 103.8"
  \partial 4 a''4\downbow^(_3 |
  b''8[ a'' fis'' d''] a'[ fis' d') a]^( |
  d'8[ fis' a' d''] fis''[ a''^1 d''') a'']^( |
  b''8[ a'' fis''^3 d''] a'[_0 fis' d') a]^( |
  d'8[ fis' a' d''] fis''[ a''^1 d''') a'']^( |
  b''8[ a'' g''^4 e''] cis''[_2 a' g') a]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.97)) \euterpes-bars "27.2 45.5 64.6 83.5 103.6"
  cis'8[ e' g' a'] cis''[ e'' a'') a'']^( |
  b''8[ a'' g'' e''] cis''[ a' g') a]^( |
  cis'8[ e' g' b'] a'[ cis'' e'') g'']^( |
  b''8[ a'' fis'' d''] a'[ fis' d') a]^( |
  d'8[ fis' a' d''] fis''[ a''^1 d''') c'''!]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.63)) \euterpes-bars "28.4 47.8 66.5 85.8 103.6"
  b''8[ fis'' dis'' b'^1] a'[ fis' dis'_4) a]^( |
  g8[ b e' g'] b'[ e'' g'') b''^2]^( |
  a''8[ d''' a'' fis''] d''[ a'_0 fis') d']^( |
  cis'8[ e' g' b'] a'[ g'' fis'') e'']^( |
  fis''8[ b'' a'' fis''] d''[ a' fis') d']^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.79)) \euterpes-bars "27.1 45.3 65.0 83.9 103.6"
  a8[ cis' e' a'] cis''[ e'' a'') a'']^( |
  b''8[ a'' fis'' d''] a'[ fis' d') a]^( |
  d'8[ fis' a' d''] fis''[ a''^1 d''') a'']^( |
  b''8[ a'' fis'' d''] a'[_0 fis' d') a]^( |
  d'8[ fis' a' d''] fis''[ a''^1 d''') a'']^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.19)) \euterpes-bars "26.6 45.6 63.5 84.0 103.6"
  b''8[ a'' g''^4 e''] cis''[^2 a' g') a]^( |
  cis'8[ e' g' a'] cis''[ e'' a'') a'']^( |
  b''8[ a'' g'' e''] cis''[ a' g') a]^( |
  cis'8[ e' g' b'] a'[ cis'' e'') g'']^( |
  b''8[ a'' fis'' d''] a'[ fis' d') a]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.10)) \euterpes-bars "27.8 47.6 66.8 85.5 103.6"
  d'8[ fis' a' d''] fis''[ a''^1 d''') cis''']^( |
  b''8[ g'' d'' b'^1] g'[ d' b) g]^( |
  b8[ d' g' b'] d''[ g'' b''^2) cis''']^( |
  d'''8[ a'' fis'' d''] a'[_0 fis' d') a]^( |
  cis'8[ e' g' b'] a'[ cis'' fis''^3) e'']^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.12)) \euterpes-bars "26.8 46.0 64.7 85.0 103.6"
  d''8[ b'' a'' fis''] d''[ b'_1 a') fis']^( |
  d'8[ fis' a' fis''] b''[ a'' fis'') d'']^( |
  cis''8[ e'' a''^1 b''] cis'''[ b'' a'') e''^0]^( |
  d'''8[^4 b'' gis''^2 e''] d''[ b' gis') e']^( |
  cis'8[ e' a' b'] cis''[ b' a') fis'']^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.61)) \euterpes-bars "28.0 46.9 66.6 86.1 103.5"
  e''8[ d'' b' gis'] e'[ d' cis') b]_( |
  a8[ cis' e' a'] cis''[ b' a') a]^( |
  d'8[ fis' a' d''_1] fis''[ e'' d'') fis'']^( |
  e''8[ cis''' a'' e''^0] d''[_3 b' gis') e']_( |
  cis''8[ a' e' cis'] a8) r r e''8\downbow^(^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.13)) \euterpes-bars "24.4 39.8 57.1 72.1 87.6 103.5"
  d'''8[^4 b'' gis''^2 e''] d''[ b' gis') e']^( |
  cis'8[ e' a' b'] cis''[ b' a') e''^0]^( |
  d'''8[^4 b'' gis''^2 e''] d''[ b' gis') e']_( |
  cis'8[ e' a' b'] cis''[ b' a') e']_( |
  cis'8[ e' a' b'] cis''[ b' a') a]^( |
  d'8[ fis' a' d''_1] fis''[ e'' d'') fis'']^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.74)) \euterpes-bars "24.7 41.3 57.4 72.0 87.2 103.6"
  e''8[ cis''' a'' e''^0] d''[_3 b' gis') e']^( |
  cis'8[ e' a' b'] cis''[ b' a') a'']^( |
  b''8[ a'' fis'' d''] a'[ fis' d') a]^( |
  d'8[ fis' a' d''] fis''[ a''^1 d''') a'']^( |
  b''8[ a'' fis'' d''] a'[_0 fis' d') a]^( |
  d'8[ fis' a' d''] fis''[ a''^1 d''') a'']^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.57)) \euterpes-bars "23.8 40.6 56.1 72.4 87.7 103.6"
  b''8[ a'' g''^4 e''] cis''[^2 a' g') a]^( |
  cis'8[ e' g' a'] cis''[ e'' a'') a'']^( |
  b''8[ a'' g'' e''] cis''[ a' g') a]^( |
  cis'8[ e' g' b'] a'[ cis'' e'') g'']^( |
  b''8[ a'' fis'' d''] a'[ fis' d') a]^( |
  d'8[ fis' a' d''] fis''[ a''^1 d''') d''^1]^( |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.35)) \euterpes-bars "23.2 43.1 59.4 75.0 90.0 103.5"
  b''8[ g'' d'' b'^1] g'[ d' b) g]^( |
  b8[ d' f'! gis'^3_4] b'[ d'' f''!) gis'']^( |
  b''8[ a'' fis''! d''] a'[ fis' d') a]^( |
  cis'8[ e' g' b'] a'[ cis'' fis''^3) e'']^( |
  d''8[ d''' a'' fis''] d''[ b'_1 a') fis']^( |
  d'8[ d''^1 fis'' a''] d'''8) r r4 \bar "|."
}

\markup \line { \hspace #102.3 \bold \fontsize #0.2 "11" } % printed page number
\noPageBreak
\euterpes-space "-1.68"
\markup \line { \hspace #10.3 \bold \fontsize #0.2 "Nº 41. Allegro moderato." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

