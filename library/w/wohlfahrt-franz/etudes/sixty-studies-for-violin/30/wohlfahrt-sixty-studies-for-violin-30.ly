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


% Page 23 of the scan: the page number, Study No. 30 with its thirteen lines and the plate number. A study in slurred
% eighths, a bar to the bow, ending in two four-note chords and a tied octave.

#(set-default-paper-size "letter")
#(set-global-staff-size 20.5)

\paper {
  top-margin = 1.0\mm
  bottom-margin = 0\mm
  left-margin = 15.7\mm
  right-margin = 14\mm
  indent = 0
  first-page-number = 23
  print-page-number = ##t
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \override #'(baseline-skip . 2.1) \column { \fill-line { \fontsize #-1.7 " " } \fill-line { " " \bold \fontsize #0.2 "23" } } % printed page number
  evenHeaderMarkup = \markup \override #'(baseline-skip . 2.1) \column { \fill-line { \fontsize #-1.7 " " } \fill-line { " " \bold \fontsize #0.2 "23" } } % printed page number
  oddFooterMarkup = \markup \raise #6.27 \with-dimensions #'(0 . 0) #'(-6.27 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-2.8 "17549" " " }
  evenFooterMarkup = \markup \raise #6.27 \with-dimensions #'(0 . 0) #'(-6.27 . 0) \translate #'(-0.5 . 0) \fill-line { \bold \fontsize #-2.8 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  bottom-margin = -2\mm
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.58)) \euterpes-bars "17.7 35.1 51.4 68.4 85.0 103.1"
  \partial 4. b8-\tweak extra-offset #'(-2.6 . 2.5) _\mf[^\upbow_( c'^3 cis'^3]) |
  d'8_0^([ fis' a' c''] fis''^1[ c'''^4 a''^3 fis'')] |
  g''8^([ fis'' g'' a''] b''[ b' e''^4 d'')] |
  c''8^([ b' c'' d''] e''^4[ fis' b' a'^0)] |
  g'8_([ fis' g' a'_0] b'[ g' fis' e')] |
  d'8^([ fis' a' c''] fis''^1[ c'''^4 b''^4 a'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.30)) \euterpes-bars "22.5 37.7 51.8 67.7 85.1 102.9"
  g''8^([ fis'' g'' a''] b''[ b'^1 f''!^4 e''^4)] |
  d''8^([ c'' b' a'^0] g'[ fis' e' fis')] |
  a'8_4_([ g' d'_0 b] g) r r4 |
  cis''8^([ e''^0 g'' a''] b''[ a'' g'' e'')] |
  cis''8^([ e''^0 g'' a''] b''[ a'' g'' e'')] |
  d''8^([ fis'' gis'' a''] b''[ a'' fis'' d'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.73)) \euterpes-bars "26.2 46.2 65.5 84.7 102.9"
  cis''8^([ d'' e''^4 d''] b'[ a'_0 fis' d'_0)] |
  cis''8^([ e'' g'' a''] b''[ a'' g'' e'')] |
  cis''8^([ e'' g'' a''] b''[ a'' g'' e'')] |
  d''8^([ fis'' gis'' a''] b''[ a'' fis'' d'')] |
  cis''8^([ d'' e''^4 d''] b'[ a' fis' d'_0)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.06)) \euterpes-bars "24.0 42.1 62.7 83.1 102.9"
  c'''!8^4^([ a''^3 fis'' d''] c''[ a'_0 fis' d')] |
  c'''8^4^([ a''^3 fis'' d''] c''[ a' fis' d')] |
  b''8^([ a'' g'' fis''] g''[ fis'' e'' dis'')] |
  e''8^4^([ d''! c'' b'] a'_0[ g' fis' e')] |
  d'8^([ fis' g' a'_0] b'[ d'' e''^4 d'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.66)) \euterpes-bars "25.4 44.6 61.9 82.1 102.7"
  c''8^([ a'^0 c'' fis''] a''[ b''_4 c'''_4 a''_3)] |
  g''8^([ b'' g'' d''] b'[ g' d'_0 b)] |
  g8_([ b d'_4 b] g) r r4 |
  \stemUp g8_([ d' b'_2 f''!_1] g''[_2^3 f''_1 b'_2 d')] \stemNeutral |
  \stemUp g8_([ d' b'_2 f''!_1] g''[_2^3 f''_1 b'_2 d')] \stemNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.70)) \euterpes-bars "25.5 44.7 65.1 85.6 102.9"
  g8^([ c' e' g'] c''[ b' c'' d'')] |
  e''8^4^([ d'' c'' b'] c''[ b' a' g')] |
  g8_([ e'_2 bes'_1 cis'']_2^3 e''^0[ cis'' bes' e'_2)] |
  g8_([ e'_2 bes'_1 cis'']_2^3 e''^0[ cis'' bes' e'_2)] |
  g8^([ b d' g'] b'[ d'' b'' a'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.21)) \euterpes-bars "25.8 46.4 65.7 84.6 102.9"
  g''8^([ fis'' e'' d''] c''[ b' a' g')] |
  \stemUp g8_([ d' b'_2 f''!_1] g''[_2^3 f''_1 b'_2 d')] \stemNeutral |
  \stemUp g8_([ d' b'_2 f''!_1] g''[_2^3 f''_1 b'_2 d')] \stemNeutral |
  g8^([ c' e' g'] c''[ b' c'' d'')] |
  e''8^([ d'' c'' b'] c''[ b' a' g')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.90)) \euterpes-bars "25.3 45.0 63.8 82.6 102.9"
  g8_([ e'_2 bes'_1 cis''_3] e''_0[ cis'' bes' e'_2)] |
  g8_([ e'_2 bes'_1 cis''_3] e''_0[ cis'' bes' e'_2)] |
  g8^([ b d' g'] b'[ d'' g'' fis'')] |
  e''8^([ d'' c'' b'] a'[ g' fis' e')] |
  d'8^([ fis' a' c''] fis''[ c'''^4 a''^3 fis'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.55)) \euterpes-bars "26.0 44.9 63.8 83.0 103.0"
  g''8^([ fis'' g'' a''] b''[ b' e''^4 d'')] |
  c''8^([ b' c'' d''] e''^4[ fis' b' a'^0)] |
  g'8_([ fis' g' a'] b'[ g' fis' e')] |
  d'8^([ fis' a' c''] fis''[ c'''_4 b''_4 a'')] |
  g''8^([ fis'' g'' a''] b''[ a'' g'' fis'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.56)) \euterpes-bars "25.9 44.6 63.5 82.8 102.6"
  e''8^([ d'' cis'' b'] a'[ g' fis' e')] |
  d'8_([ e' fis' e'] d'[ c'! b a)] |
  g8_([ b e' d'] c'[ fis' b' a')] |
  g'8^([ b' e''^4 d''] c''[ fis'' b'' a'')] |
  g''8^([ fis'' e'' d''] e''^4[ d'' c'' b')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.76)) \euterpes-bars "25.9 44.7 63.7 83.0 102.7"
  a'8_([ g' fis' e'] d'[ c' b a)] |
  g8_([ b e' d'] c'[ fis' b' a')] |
  g'8^([ b' e''^4 d''] c''[ fis'' b'' a'')] |
  g''8^([ fis'' e'' d''] e''[ d'' c'' b')] |
  a'8_([ g' fis' e'] d'[ c' b a)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.54)) \euterpes-bars "28.4 48.0 67.4 84.4 102.9"
  g8^([ bes cis' e'] g'[ bes' cis'' e'')] |
  g''8^([ fis'' g'' a''] bes''[ a'' bes'' cis'')] |
  d''8^([ b''! a'' g''] fis''[ c'''!^4 a''^3 fis'')] |
  g''8^([ d'' b' g'] fis'[ d'_0 e' fis')] |
  g'8^([ b' d'' g''] fis''[ c'''_4 a''_3 fis'')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.03)) \euterpes-bars "23.6 43.1 61.7 73.2 85.9 91.3 101.3"
  g''8^([ d'' b' g'] fis'[ d'_0 e' fis')] |
  g'8^([ d' e' fis'] g'[ b' c'' d'')] |
  e''8^4^([ d'' e''^0 fis''] g''[ fis'' g'' a'')] |
  b''8 r r4 r2 |
  <g d' b' g''>4-\tweak extra-offset #'(-2.7 . 3.8) \ff r <g d' b' b''> r |
  <g_~ g'^~>1 |
  <g g'>4 r r2 \bar "|."
}

\euterpes-space "4.1"
\markup \line { \hspace #6.3 \bold \fontsize #0.6 "Nº 30. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}
