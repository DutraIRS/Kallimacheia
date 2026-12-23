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


% Page 2 of the scan (book II, plate 17550): the page number, the heading in both languages with the reviser's name and
% the two bow signs, Study No. 31 in ten lines, the plate number and the copyright line.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 10\mm
  bottom-margin = 0\mm
  left-margin = 16.7\mm
  right-margin = 9.1\mm
  indent = 8.2\mm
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
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.88)) \euterpes-bars "29.9 53.0 76.2 99.4"
  c'8_1[ d'_2 e'_3 f'_4] g'_1[ a'_2 b'_3 c''_4] |
  d''^1[ c''^4 b'^3 a'^2] g'_1[ f'_4 e'_3 d'_2] |
  c'[ d' e' f'] g'[ a' b' c''] |
  d''[ c'' b' a'] g'[ f' e' d'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.10)) \euterpes-bars "29.2 53.6 78.4 103.9"
  c'8_1[ d' e' f'] g'[ a' b' c''] |
  d'_2[ e' f' g'] a'[ b' c'' d''] |
  e'_3[ f' g' a'] b'[ c'' d'' e''] |
  fis''[ e'' d'' c''^4] b'[ c'' a' b'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.33)) \euterpes-bars "29.5 53.7 78.9 104.1"
  g'8_1[ a' b' c''] d''[ e'' fis'' g''] |
  a''[ g''^4 fis'' e''] d''[ c''^4 b' a'] |
  g'_1[ a' b' c''] d''[ e'' fis'' g''] |
  a''[ g''^4 fis'' e''] d''[ c''^4 b' a'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.25)) \euterpes-bars "27.3 53.8 78.8 104.1"
  g'8_1[ a' b' c''] b'[ c'' d'' e''] |
  f''![ e'' d'' c''^4] b'[ a' g' f'_4] |
  e'[ f' g' a'] g'[ a' b' c''] |
  d''[ c'' b' a'] g'[ f'_4 e' d'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.36)) \euterpes-bars "29.3 53.8 78.8 104.2"
  c'8_1[ d' e' f'] e'[ f' g' a'] |
  g'[ a' b' c''] b'[ c'' d'' e''] |
  f''[ g'' f'' e''] d''[ e'' d'' c''] |
  \stemUp b'8[ c'' b' a'] \stemNeutral g'8[ f' e' d'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.31)) \euterpes-bars "29.4 53.9 78.9 104.2"
  c'8[ d' e' f'] e'[ f' g' a'] |
  g'[ a' b' c''] b'[ c'' d'' e''] |
  f''[ g'' f'' e''] d''[ e'' d'' c''] |
  b'[ c'' d'' e''] f''[ g'' a'' b''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.41)) \euterpes-bars "29.5 54.0 79.0 104.2"
  c'''8[ b'' a'' b''] c'''[ b'' a'' b''] |
  c'''[ b'' a'' b''] c'''[ b'' a'' b''] |
  d'''[ c''' b'' c'''] b''[ a'' g'' f''] |
  a''[ g'' f'' e''] g''[ f'' e'' d''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.74)) \euterpes-bars "29.6 54.0 78.9 104.1"
  c''8[ b' a' b'] c''[ b' a' b'] |
  c''[ b' a' b'] c''[ b' a' b'] |
  d''[ c'' b' c''] b'[ a' g' f'] |
  a'[ g' f' e'] g'[ f' e' d'] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.69)) \euterpes-bars "29.3 54.0 78.8 104.0"
  c'8[ d' e' f'] g'[ a' b' c''] |
  d''[ c'' b' a'] g'[ f' e' d'] |
  c'[ d' e' f'] g'[ a' b' c''] |
  b'[ c'' d'' e''] f''[ g'' a'' b''] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.69)) \euterpes-bars "31.0 58.8 86.4 102.3"
  c'''8[ b'' d''' c'''] b''[ g'' a'' b''] |
  c'''[ b'' d''' c'''] b''[ g'' a'' b''] |
  c'''[ a'' g'' e''] c''[ a' g' e'] |
  c'2~ c'4 r4 \bar "|."
}

\markup \line { \hspace #1 \bold \fontsize #0.1 "2" } % printed page number
\euterpes-space "-1.0"
\markup \line { \hspace #26 \fontsize #5.5 "Etuden." \hspace #12 \transparent \draw-line #'(0 . 0) \hspace #12 \fontsize #5.5 "Studies." }
\euterpes-space "0.9"
\markup \line {
  \hspace #1
% facsimile only: begin
  \raise #-1 \center-column { \bold "Revised by" \bold "Theodore John" }
% facsimile only: end
%{ optimized only:
  \raise #-1 \center-column { \line { \bold " " \hspace #14 } \bold " " }
%}
  \hspace #20
  \override #'(baseline-skip . 3.5) \left-column {
    \line { \magnify #0.6 \musicglyph "scripts.udownbow" \hspace #0.3 \bold "Herunterstrich." }
    \line { \magnify #0.6 \musicglyph "scripts.uupbow" \hspace #0.3 \bold "Hinaufstrich." }
  }
  \hspace #2
  \raise #-2 \with-dimensions #'(0 . 0) #'(0 . 0) \draw-line #'(0 . 9)
  \hspace #2
  \override #'(baseline-skip . 3.5) \left-column {
    \line { \magnify #0.6 \musicglyph "scripts.udownbow" \hspace #0.3 \bold "Down-bow." }
    \line { \magnify #0.6 \musicglyph "scripts.uupbow" \hspace #0.3 \bold "Up-bow." }
  }
}
\euterpes-space "0.0"
\markup \line { \hspace #70 \bold \fontsize #-1 "Franz Wohlfahrt. Op. 45, Book II." }
\euterpes-space "-0.6"
\markup \line { \hspace #7 \bold \fontsize #0.6 "Nº 31. Moderato." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

\markup \fill-line {
  \column { \bold \fontsize #-2.8 "17550" }
  \center-column { \bold \italic "Copyright, 1905, by G. Schirmer, Inc." \bold \fontsize #-2 "Printed in the U. S. A." }
  \column { " " }
}
