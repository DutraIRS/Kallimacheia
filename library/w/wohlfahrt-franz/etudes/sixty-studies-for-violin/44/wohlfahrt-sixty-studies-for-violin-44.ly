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


% Study No. 44: page 14 of the scan (the page number, the small staff with the other rhythm above the heading, ten
% lines and the plate number) and the upper part of page 15 (the page number and five lines). No. 45 below it on
% page 15, with that page's plate number, is in its own file.

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  two-sided = ##t
  top-margin = 6\mm
  bottom-margin = 5\mm
  binding-offset = 0\mm
  inner-margin = 10.8\mm
  outer-margin = 16.4\mm
  indent = 0
  first-page-number = 14
  print-page-number = ##t
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \override #'(baseline-skip . 1.3) \column { \fill-line { \fontsize #-5.9 " " } \if \on-first-page \fill-line { \bold \fontsize #1.9 "14" " " } \unless \on-first-page \fill-line { " " \bold \fontsize #1.9 "15" } } % printed page number
  evenHeaderMarkup = \markup \override #'(baseline-skip . 1.3) \column { \fill-line { \fontsize #-5.9 " " } \if \on-first-page \fill-line { \bold \fontsize #1.9 "14" " " } \unless \on-first-page \fill-line { " " \bold \fontsize #1.9 "15" } } % printed page number
  oddFooterMarkup = \markup \raise #10.4 \if \on-first-page \with-dimensions #'(0 . 0) #'(-10.4 . 0) \fill-line { \bold \fontsize #0.2 "17550" " " }
  evenFooterMarkup = \markup \raise #10.4 \if \on-first-page \with-dimensions #'(0 . 0) #'(-10.4 . 0) \fill-line { \bold \fontsize #0.2 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

% A sixteenth rest under or over a beam, clear of it as in the print.
low = { \voiceTwo r16 \oneVoice }
high = { \voiceOne r16 \oneVoice }

rhythm = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.54)) \euterpes-bars "45.6 96"
  a8._( a16-.) a8._( a16-.) a8._( a16-.) a16_( b c' b) \bar "|"
  \stopStaff s1 \bar ""
}

study = {
  \key c \major
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \set fingeringOrientations = #'(left)
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.76)) \euterpes-bars "39.8 72.0 104.0"
  a8-.\f\downbow_([ \low a16-.)] a8-._([ \low a16-.)] a8-._([ \low a16-.)] a16_([ b c' b)] |
  a8-._([ \low a16-.)] a8-._([ \low a16-.)] a8-._([ \low a16-.)] a16_([ b c' b)] |
  a8-._([ \low a16-.)] a16_([ b c' b)] a8-._([ \low b16-.)] c'8-._([ \low d'16-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.96)) \euterpes-bars "39.8 72.0 104.0"
  e'8-._([ \low e'16-.)] e'16_([ fis' gis' fis')] e'8-._([ \low d'16-.)] c'8-._([ \low b16-.)] |
  a8-._([ \low a16-.)] a8-._([ \low a16-.)] a8-._([ \low a16-.)] a16_([ b c' a)] |
  d'8-.^4_([ \low d'16-.^2)] d'8-._([ \low d'16-.)] d'8-._([ \low d'16-.)] d'16_([ e' f' d')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.54)) \euterpes-bars "33.6 68.9 104.0"
  e'4 a'16^([ b' c'' a')] e'4_3 gis'16_([ a' b' gis')] |
  a'8-._([ r16 a'16-.)] f'8-._2_([ \low d'16-.)] e'8-._([ \low d'16-.)] c'8-._([ \low b16-.)] |
  a8-._([ \low a16-.)] a8-._([ \low a16-.)] a8-._([ \low a16-.)] a16_([ b c' b)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.05)) \euterpes-bars "40.9 72.0 104.0"
  a8-._([ \low a16-.)] a8-._([ \low a16-.)] a8-._([ \low a16-.)] a16_([ b c' b)] |
  a8-._([ \low a16-.)] a16_([ b c' b)] a8-._([ \low b16-.)] c'8-._([ \low d'16-.)] |
  e'8-._([ \low e'16-.)] e'8-._([ \low e'16-.)] e'8-._([ \low e'16-.)] e'16_([ fis' gis' e')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.68)) \euterpes-bars "40.7 71.9 104.0"
  a'8-._4_([ r16 a'16-._2)] a'8-._([ r16 a'16-.)] a'8-._([ r16 a'16-.)] \stemUp a'16_([ b' cis'' a')] \stemNeutral |
  d''8-.^([ \high d''16-.)] f''8-.^([ \high f''16-.)] a''8-.^([ \high a''16-.)] d'''4 |
  e''4^2 a''16^([ b'' c''' a'')] e''4^2 gis'16_1_([ a' b' gis')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.43)) \euterpes-bars "29.9 53.1 76.5 104.0"
  a'4 <a'-0 a''-1>8-.^([ r16 <a' a''>16-.)] <a' a''>8 r8 a''16^3^([ g'' f'' e'')] |
  f''4 <d' d''>8-._([ r16 <d' d''>16-.)] <d' d''>8 r8 g''16^([ f'' e'' d'')] |
  cis''4 <a' a''>8-.^([ r16 <a' a''>16-.)] <a' a''>8 r8 \stemUp a'16_([ b' cis'' a')] \stemNeutral |
  d''8-.^([ \high d''16-.)] a'8-._([ r16 a'16-.)] f'8-._([ \low f'16-.)] d'8-._([ \low d'16-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.93)) \euterpes-bars "30.0 53.2 76.5 104.0"
  a'4^4 <a a'>8-._([ r16 <a a'>16-.)] <a a'>8 r8 a''16^([ g'' f'' e'')] |
  f''4 <d' d''>8-._([ r16 <d' d''>16-.)] <d' d''>8 r8 g''16^([ f'' e'' d'')] |
  cis''4 <a' a''>8-.^([ r16 <a' a''>16-.)] <a' a''>8 r8 \stemUp a'16_([ b' cis'' a')] \stemNeutral |
  d''8-.^([ \high d''16-.)] a'8-._([ r16 a'16-.)] f'8-._([ \low f'16-.)] d'8-._([ \low d'16-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.23)) \euterpes-bars "38.0 71.5 104.0"
  a4 <a' a''>8-.^([ r16 <a' a''>16-.)] <a' a''>8-.^([ r16 a''16-.)] a''8-.^([ \high a''16-.)] |
  a''8-.^1^([ \high a''16-.)] a''8-.^([ \high a''16-.)] a''8-.^([ \high bes''16-.)] c'''8-.^([ \high d'''16-.)] |
  c'''8-.^([ \high c'''16-.)] g''8-.^4^([ \high g''16-.)] e''8-.^([ \high e''16-.)] c''8-.^2^([ r16 bes'16-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.31)) \euterpes-bars "37.6 70.9 104.0"
  a'8-._([ r16 a'16-.)] c''8-.^([ r16 c''16-.)] f''8-.^([ \high f''16-.)] a''8-.^([ \high a''16-.)] |
  g''8-.^([ \high g''16-.)] e''8-.^([ \high e''16-.)] c''8-._([ r16 g'16-.)] f'8-._([ \low e'16-.)] |
  d'8-._([ \low g'16-.)] b'8-.^([ r16 d''16-.^1)] f''8-.^([ \high b''16-.)] d'''8-.^([ \high f''16-.^3)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.16)) \euterpes-bars "39.1 70.4 104.0"
  e''8-.^([ \high g''16-.)] c'''8-.^([ \high e''16-.)] d''8-.^([ \high f''16-.)] b''8-.^([ \high a''16-.)] |
  g''4^2 b'16^1^([ c'' d'' e'')] f''4 fis'16_([ g' a' b')] |
  c''4 c'16_([ b c' b)] c'8-._([ \low e'16-.)] f'8-._([ r16 g'16-.)] |
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.42)) \euterpes-bars "38.2 69.2 104.0"
  a'8-._([ r16 a'16-.)] a'8-._([ r16 a'16-.)] a'8-._([ r16 b'16-.)] c''8-.^([ \high d''16-.^1)] |
  e''8-.^([ \high c'''16-.)] g''8-.^4^([ \high e''16-.)] c''4^2 b'16^([ c'' d'' e'')] |
  f''8-.^([ \high g''16-.)] a''8-.^1^([ \high b''16-.)] d'''8-.^([ \high c'''16-.)] b''8-.^([ \high a''16-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.32)) \euterpes-bars "35.4 69.6 104.0"
  g''8-.^2^([ \high e''16-.)] c''8-.^([ \high e''16-.^4)] g'4 b16_([ c' d' e')] |
  f'8-._([ r16 b'16-.)] d''8-.^([ \high f''16-.)] b''4 f''16^([ d'' b' f')] |
  e'8-._([ r16 c''16-.)] e''8-.^([ \high g''16-.)] c'''4^3 c'''16^3^([ b'' d''' c''')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.14)) \euterpes-bars "37.6 70.9 104.0"
  a''8-.^([ \high a''16-.)] f''8-.^3^([ \high d''16-.)] b'8-._3_([ r16 g'16-.)] a'8-._([ r16 b'16-.)] |
  c''8-._([ r16 c'16-._1)] c'8-._([ \low c'16-.)] c'8-._3_([ \low c'16-.)] c'8-._([ \low b16-.)] |
  a8-._([ \low a16-.)] a8-._([ \low a16-.)] a8-._([ \low a16-.)] a16_([ b c' b)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.53)) \euterpes-bars "38.9 71.5 104.0"
  a8-._([ \low a16-.)] a8-._([ \low a16-.)] a8-._([ \low a16-.)] a16_([ b c' b)] |
  a8-._([ \low a16-.)] a16_([ b c' b)] a8-._([ \low b16-.)] c'8-._([ \low d'16-.)] |
  e'8-._([ \low e'16-.)] e'16_([ fis' gis' fis')] e'8-._([ \low d'16-.)] c'8-._([ \low b16-.)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.06)) \euterpes-bars "32.5 59.5 84.2 104.0"
  a8-._([ \low a16-.)] a8-._([ \low a16-.)] a8-._([ \low a16-.)] a16_([ b c' a)] |
  d'8-._4_([ \low d'16-._2)] d'8-._([ \low d'16-.)] d'8-._([ \low d'16-.)] d'16_([ e' f' d')] |
  e'4 \stemUp a'16_([ b' c'' a')] \stemNeutral e'4 gis'16_([ a' b' gis')] |
  a'4 <a'-0 a''-3>8-.^([ r16 <a' a''>16-.)] <a' a''>8 r8 r4 \bar "|."
}

\score {
  \new Staff \rhythm
  \layout { #(layout-set-staff-size 14.6) indent = 64.4\mm }
}

\noPageBreak

\markup \line { \hspace #4 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 5.4) \raise #2.9 \bold \fontsize #0.2 "Nº 44. Tempo di marcia." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

