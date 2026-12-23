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


% Page 9 of the scan (book II, plate 17550): the page number, Study No. 39 in twelve lines and the plate number.

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 9.4\mm
  bottom-margin = 14\mm
  left-margin = 12.3\mm
  right-margin = 15.7\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \raise #2.55 \with-dimensions #'(0 . 0) #'(-2.55 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #2.55 \with-dimensions #'(0 . 0) #'(-2.55 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key c \major
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.32)) \euterpes-bars "29.7 46.5 67.7 83.4 103.7"
  g4\downbow_( a8[ b]) c'8[\upbow_( e' g' c'']) |
  b'8[\downbow^( d''-1 f'' b'']) d'''2\upbow |
  d'''4^( b''8[ g''^4] f''[ d''^3 b' f']) |
  a'8[_4_( g' e' c'] g2) |
  g4_( a8[ b] c'[ e' g' c'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.20)) \euterpes-bars "22.4 46.1 67.5 87.3 103.6"
  a'8[^( d'' f'' a''^1] d'''2) |
  b''8[^( g''^4 f'' d''] e''[ c''_2 g' e']) |
  d'8[_( g' b' a'] g'[ d'_0 b a]) |
  g4_( a8[ b] c'[ e' g' c'']) |
  b'8[^( d''^1 f'' b''] d'''2) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.21)) \euterpes-bars "24.7 40.3 61.3 82.4 103.6"
  d'''4^( b''8[ g''] f''[ d''^3 b' f']) |
  a'8[_4_( g' e' c'] g2) |
  a4_( b8[ cis'] d'[ f' a' d'']) |
  b'8[^( g' a' b'] c''[ e'' g'' c'''^3]) |
  b''8[^( d''' c''' b''] a''[ c''' b'' a'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.75)) \euterpes-bars "24.3 44.7 63.9 83.4 103.6"
  g''8[^4^( e'' d'' b'^1] g'[ b e' d']) |
  c'8[^( a'_4 fis' e''_4] d''[ fis'' a'' c'''_4]) |
  b''8[^4^( g'' d'' b'] g'[ b e' d']) |
  c'8[^( a'_4 fis' e''_4] d''[ fis'' a''^3 c'''^4]) |
  b''8[^4^( g'' d'' b'] g'[ d' e' f'!]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.03)) \euterpes-bars "29.3 54.8 81.5 103.7"
  e'8[^( gis' b' d''] c''[ e'' a'' c'''^4]) |
  a''8[^3^( fis'' d'' c''] b'[ d'' g'' b''^2]) |
  a''8[^( d''' cis''' b''] a''[ e''^2 g'' fis'']) |
  d''8[^( d''' a'' fis''] d''[ a'_0 fis' a'_4]) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.58)) \euterpes-bars "29.6 54.1 80.0 103.7"
  d'8[^( e''_4 d'' cis''] c''![ b'' a'' c'']) |
  b'8[_( e''_4 d'' d'_0] g'[ b' d'' es']) |
  d'8[^( e''_4 d'' cis''] c''![ b'' a'' c'']) |
  b'8[^( e''_4 d'' d'] g'[ b' e''^4 d'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.07)) \euterpes-bars "30.2 53.9 80.0 103.7"
  b'8[^( d''^1 g''^4 f''!] e''[ g'' f'' g'^1]) |
  c''8[^4^( e'' g'' c'''] b''[ d''' c''' e''^2]) |
  d''8[^( g'' b'' d'''] c'''[ a'' fis'' d'']) |
  b''8[^( g''^4 d'' b'^3] g'_1[ g b e']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.01)) \euterpes-bars "29.3 54.1 80.0 103.6"
  d'8[^( e''_4 d'' cis''] c''![ b'' a'' c'']) |
  b'8[_( e''_4 d'' d'] g'[ b' d'' es']) |
  d'8[^( e''_4 d'' cis''] c''![ b'' a'' c'']) |
  b'8[^( e''_4 d'' d'] g'[ b' e''^4 d'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.45)) \euterpes-bars "27.9 49.7 69.9 84.5 103.5"
  b'8[^( d''^1 g'' f''!] e''[ g'' f'' g'^1]) |
  c''8[^( e'' g'' c'''] b''[ d''' c''' e''^2]) |
  d''8[^( g'' b'' d'''] c'''[ a'' fis'' d'']) |
  b''8[^( g''^4 d'' b'^3] g'2) |
  g4_( a8[ b] c'[ e' g' c'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.57)) \euterpes-bars "21.9 43.1 60.0 82.7 103.5"
  b'8[^( d''^1 f'' b''] d'''2) |
  d'''4^( b''8[ g''] f''[ d''^3 b' f']) |
  a'8[_4_( g' e' c'] g2) |
  g4_( a8[ b] c'[ e' g' c'']) |
  a'8[^( d'' f'' a''^1] d'''4. c'''8) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.86)) \euterpes-bars "24.8 44.6 64.1 84.0 103.5"
  b''8[^( g''^4 f'' d''] b'_1[ g' f' d']) |
  b8[_( g b d'] f'[ a'_4 g' b]) |
  c'8[^( e' g'_1 c''] e''[ g'' c''' b'']) |
  a''8[^( f'' d'' e''] f''[ d'' b'_3 g_0]) |
  c'8[_1^( e' g' c''] e''[ g'' c''' b'']) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.60)) \euterpes-bars "27.2 48.7 70.7 92.5 103.4"
  a''8[^( f'' d'' e''] f''[ d'' b'_3 g_0]) |
  c'8[_3_( g c' e'] g'[ e' g' c'']) |
  e''8[^4^( g' c'' e''^0] g''[ e'' g'' c'''^3]) |
  d'''8[^4^( c''' g''^4 e''] c''[_2 g' e' g]) |
  c'2_~ c'4 r \bar "|."
}

\markup \line { \hspace #103 \bold \fontsize #0.2 "9" } % printed page number
\noPageBreak
\euterpes-space "-0.08"
\markup \line { \hspace #4.3 \bold \fontsize #0.2 "Nº 39. Moderato." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

