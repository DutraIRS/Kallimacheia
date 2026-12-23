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


% Study No. 43: the lower part of page 12 of the scan (four lines, with the plate number) and page 13 (twelve lines,
% with the page number and the plate number). No. 42 above it on page 12 is in its own file.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  two-sided = ##t
  top-margin = 8\mm
  bottom-margin = 5\mm
  binding-offset = 0\mm
  inner-margin = 12\mm
  outer-margin = 14.9\mm
  indent = 0
  first-page-number = 12
  print-page-number = ##t
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \override #'(baseline-skip . 1.1) \column { \fill-line { \fontsize #-7.1 " " } \unless \on-first-page \fill-line { " " \bold \fontsize #0.1 "13" } } % printed page number
  evenHeaderMarkup = \markup \override #'(baseline-skip . 1.1) \column { \fill-line { \fontsize #-7.1 " " } \unless \on-first-page \fill-line { " " \bold \fontsize #0.1 "13" } } % printed page number
  oddFooterMarkup = \markup \raise #5.3 \with-dimensions #'(0 . 0) #'(-5.3 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  evenFooterMarkup = \markup \raise #5.3 \with-dimensions #'(0 . 0) #'(-5.3 . 0) \fill-line { \bold \fontsize #-2.8 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key es \major
  \time 6/8
  \override Fingering.avoid-slur = #'outside
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.67)) \euterpes-bars "43.0 73.5 104.0"
  es'16\downbow^\(_( bes g bes es' g') bes'\upbow_( es''-4 d'' es'' bes' g')\) |
  es'16^\(_( bes g bes es' g') bes'_( es'' d'' es'' bes' g')\) |
  es'16^\( bes g bes es' g' bes' es''^2 d'' es'' g''^4 es''\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.94)) \euterpes-bars "40.5 72.6 104.0"
  a''!16^\( bes'' es'''_4 a'' c''' bes'' g''^4 es'' bes'^1 g' f' es'\) |
  d'16^\( f' as' d'' f'' as'' g'' es'' bes' g' f' es'\) |
  d'16^\( f' as' d'' f'' as'' g'' es'' bes' g' es' g'\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.98)) \euterpes-bars "40.5 72.6 104.0"
  f'16^\( bes' d''^1 f'' bes'' d''' c''' bes'' a''! g'' f'' es''\) |
  d''16^\( f'' g'' f'' es'' d'' c''_2 bes' as'! g' as' f'\) |
  es'16^\( bes g bes es' g' bes' es'' d'' es'' bes' g'\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.83)) \euterpes-bars "40.6 72.8 104.0"
  es'16^\( bes g bes es' g' bes' es'' d'' es'' bes' g'\) |
  es'16^\( bes g bes es' g' bes' es''^2 d'' es'' g'' es''\) |
  a''!16^\( bes'' es'''_4 a'' c''' bes'' g'' es'' bes'^1 g' f' es'\) |
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.65)) \euterpes-bars "37.9 71.0 104.0"
  f'16^\( a'! c'' f'' g'' a''!^1 bes'' d''' bes'' f''^3 d'' bes'^1\) |
  g'16^\( b'! d'' g'' a''!^1 b''! c''' es'''^4 c''' g''^4 es'' c''^2\) |
  a'!16^\( c'' es''^2 a''!^1 c''' es'''^4 d'''^4 bes'' f''^3 d'' bes'^3 a'\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.23)) \euterpes-bars "39.4 71.3 104.0"
  g'16_\( c'' bes' a'! g' a' bes' d'_0 f' bes' c'' d''_1\) |
  es''16^\( f'' g'' f'' es'' d'' c''^2 d'' es'' d'' c'' bes'\) |
  a'!16_0^\( bes' c'' bes' a' g' f' a' c'' f''^3 bes'' c'''\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.73)) \euterpes-bars "43.7 73.8 104.0"
  d'''16^\( cis''' d''' bes'' a''! c'''! bes'' f''^3 e''! g'' f'' d''\) |
  bes'16_1_\( a'! c'' bes' f' d' bes d' f' bes' c'' d''_1\) |
  es''16^\( f'' g'' f'' es'' d'' c''^2 d'' es'' d'' c'' bes'\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.32)) \euterpes-bars "39.5 74.4 104.0"
  a'!16^\( bes' c'' bes' a' g' f' a' c'' f'' bes''^2 c'''\) |
  d'''16^\( cis''' d''' bes'' a''! c'''! bes'' f''^3 e''! g'' f'' d''\) |
  bes'16_1_\( a'! c'' bes' f' d' bes d' f' bes' d'' f''\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.98)) \euterpes-bars "38.6 69.5 104.0"
  as''!16^\( g'' bes'' as'' e''! f'' as'' g'' bes'' as'' e'' f''\) |
  as''16^\( g'' bes'' as'' f'' d'' bes' c'' bes' as' g' f'\) |
  es'16^\( bes g bes es' g' bes' es'' d'' es'' bes' g'\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.96)) \euterpes-bars "39.7 74.3 104.0"
  es'16^\( g' bes' es'' g'' c'''^3 bes'' a''! c''' bes'' g''^4 es''\) |
  bes'16^1^\( g'' bes'' as''! e''! f'' as'' g'' bes'' as'' e'' f''\) |
  as''16^\( g'' bes'' as'' f'' d'' bes' c'' bes' as' g' f'\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.23)) \euterpes-bars "42.7 73.3 104.0"
  es'16^\( bes g bes es' g' bes' es''^2 d'' es'' g'' bes''\) |
  d'''16^\( c''' f''^1 g'' as'' f'' d'' c'' bes' as' g' f'\) |
  es'16^\( bes g bes es' g' bes' es'' d'' es'' bes' g'\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.28)) \euterpes-bars "41.3 73.3 104.0"
  es'16^\( bes g bes es' g' bes' es'' d'' es'' bes' g'\) |
  es'16^\( bes g bes es' g' bes' es''^2 d'' es'' g'' es''\) |
  a''!16^\( bes'' es'''_4 a'' c''' bes'' g'' es'' bes'^1 g' f' es'\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.26)) \euterpes-bars "39.6 71.7 104.0"
  d'16^\( f' as' d'' f'' as'' g'' es'' bes' g' f' es'\) |
  d'16^\( f' as' d'' f'' as'' g'' es'' bes' g' es' g'\) |
  f'16^\( bes' d''^1 f'' bes'' d''' c''' bes'' a''! g'' f'' es''\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.15)) \euterpes-bars "32.3 56.4 80.4 104.0"
  d''16^\( f'' g'' f'' es'' d'' c''_2 bes' as'! g' as' f'\) |
  es'16^\( bes g bes es' g' bes' es'' d'' es'' bes' g'\) |
  es'16^\( bes g bes es' g' bes' es'' d'' es'' bes' g'\) |
  es'16^\( bes g bes es' g' bes' es''^2 d''^1 as''^4 g''^4 es''\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.54)) \euterpes-bars "32.6 56.5 80.4 104.0"
  d''16^\( as''^4 g''^4 es'' d'' as''^4 g''^4 es'' d'' as''^4 g''^4 es''\) |
  d''16^\( es'' f'' g'' as'' bes'' c''' bes'' as'' g'' f'' es''\) |
  d''16_\( c''_2 bes' as' g' f' es' d' c' bes c' d'\) |
  es'16^\( g' bes' d''^1 es'' g'' bes'' d''^1 es'' g'' a''! bes''\) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.22)) \euterpes-bars "35.2 53.0 70.9 89.3 104.0"
  es'''16^4^\( bes''^2 g''^4 es'' d'' f'' es'' bes'_1 g' es' d' f'\) |
  es'8 r8 <bes' g''>8\downbow^([ <g' es''>)] r8 <bes' g''>8\downbow^( |
  <g' es''>8-.) r8 r8 r4 <bes g'>8\downbow_( |
  <g es'>8) r8 r8 <es' bes' g''>8\downbow r8 r8 |
  <g_~ es'^~>4. <g es'>8 r8 r8 \bar "|."
}

\euterpes-space "31.6"
\markup \column { \vspace #32 \line { \hspace #8.5 \bold \fontsize #0.2 "Nº 43. Moderato." } }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

