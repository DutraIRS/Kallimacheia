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

% Page 19 of the scan, upper part: the page number and Study No. 24 with its five lines. No. 25, which begins lower on
% the same page, is in its own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 0\mm
  bottom-margin = 0\mm
  left-margin = 12.6\mm
  right-margin = 14.3\mm
  indent = 0
  first-page-number = 19
  print-page-number = ##t
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \override #'(baseline-skip . 2.3) \column { \fill-line { \fontsize #-0.8 " " } \fill-line { " " \bold \fontsize #-0.4 "19" } } % printed page number
  evenHeaderMarkup = \markup \override #'(baseline-skip . 2.3) \column { \fill-line { \fontsize #-0.8 " " } \fill-line { " " \bold \fontsize #-0.4 "19" } } % printed page number
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key c \major
  \time 3/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \dynamicUp
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.31)) \euterpes-bars "19.4 33.2 46.7 60.7 79.5 96.6"
  g'2 g'16-._([ g'-. g'-. g'-.] |
  g'8-.)[ e''_4_( c'' e')] g'4 |
  g'2 g'16-._([ g'-. g'-. g'-.] |
  g'8-.)[ e''_4_( c'' e')] g'4 |
  f'4 f'16-._([ f'-. f'-. f'-.] f'8-.) r8 |
  e'8[ g'_( a'_4 g' b c')] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.52)) \euterpes-bars "16.5 27.7 40.0 52.6 65.1 79.2 96.8"
  d'2_4 g16-._([ g-. g-. g-.] |
  g8-.) r8 r4 r4 |
  g'2 g'16-._([ g'-. g'-. g'-.] |
  g'8-.)[ e''_4_( c'' e')] g'4 |
  a'2_4 a'16-._0_([ a'-. a'-. a'-.] |
  a'8-.) cis''8^([ d'' e''^0)] f''4 |
  a''4 a''16-.^([ a''-. a''-. a''-.] a''8-.)[ b'^(] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.18)) \euterpes-bars "21.3 39.5 50.9 65.3 83.3 96.6"
  d''8[ c'' e''_4) e'_( f' g')] |
  b'8._([ a'16_0)] g'8[ f'] a8_([ b)] |
  c'4 r4 r4 |
  a''2 a''16-.^([ a''-. a''-. a''-.] |
  a''8-.)[ gis''^( b'' a'' f'' d'')] |
  b'2~^( b'16[ d'' c'' e''^4)] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.86)) \euterpes-bars "19.0 34.5 53.2 67.0 81.7 96.5"
  d''4. b'8^([ d'' f'')] |
  a''2 a''16-.^([ a''-. a''-. a''-.] |
  a''8-.)[ gis''^( b'' a'' f'' d'')] |
  cis''2~^( cis''8[ d''16 e''^4)] |
  d''4. \stemUp b'8_( \stemNeutral a'8._0[ g'16)] |
  g'2 g'16-._([ g'-. g'-. g'-.] |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.51)) \euterpes-bars "17.5 30.1 43.2 60.3 78.8 85.4 96.3"
  g'8-.)[ e''_4_( c'' e')] g'4 |
  a'2_4 a'16-._4_([ a'-. a'-. a'-.] |
  a'8-.)[ g'_( f' a)] d'4_4 |
  g4 g16-._([ g-. g-. g-.] g8-.) r8 |
  r8 g8_([ aes\<^1 a!^1 bes^2 b!\!^2)] |
  d'2.^4_(\> |
  c'4)\! r4 r4 \bar "|."
}

\euterpes-space "4.7"
\markup \line { \hspace #3.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -2.4) \bold \fontsize #0.6 "Nº 24. Moderato assai." }

\score {
  \new Staff \study
  \layout { }
}
