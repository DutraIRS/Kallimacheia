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


% Study No. 49: the two small staves of bowing patterns, the heading and the first three lines at the foot of page 18
% of the scan, and page 19 (ten lines). The quavers are triplets throughout; the print numbers none of them.

#(set-global-staff-size 20.6)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 6\mm
  bottom-margin = 5\mm
  two-sided = ##t
  binding-offset = 0\mm
  inner-margin = 11\mm
  outer-margin = 15.4\mm
  indent = 0
  first-page-number = 18
  print-page-number = ##t
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \override #'(baseline-skip . 1.0) \column { \fill-line { \fontsize #-7.5 " " } \unless \on-first-page \fill-line { " " \bold \fontsize #1.8 "19" } } % printed page number
  evenHeaderMarkup = \markup \override #'(baseline-skip . 1.0) \column { \fill-line { \fontsize #-7.5 " " } \unless \on-first-page \fill-line { " " \bold \fontsize #1.8 "19" } } % printed page number
  oddFooterMarkup = \markup \raise #8.35 \with-dimensions #'(0 . 0) #'(-8.35 . 0) \fill-line { \bold \fontsize #-0.1 "17550" " " }
  evenFooterMarkup = \markup \raise #8.35 \with-dimensions #'(0 . 0) #'(-8.35 . 0) \fill-line { \bold \fontsize #-0.1 "17550" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  score-system-spacing = #'((basic-distance . 11) (minimum-distance . 0) (padding . 0))
  score-markup-spacing = #'((basic-distance . 6) (minimum-distance . 0) (padding . 0))
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

% The eight bowings above the heading, on two small staves.
bowings = {
  \override TupletBracket.bracket-visibility = ##f
  \override TupletNumber.stencil = ##f
  \omit Score.BarNumber
  \key c \minor
  \time 4/4
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.44)) \euterpes-bars "45.2 78.2 111.1 143.7"
  \tuplet 3/2 { g'8-. fis'-. g'-. } \tuplet 3/2 { aes'8-. g'-. fis'-. } \tuplet 3/2 { g'8-. ees'-. c'-. } \tuplet 3/2 { g8-. c'-. ees'-. } \bar "||"
  \tuplet 3/2 { g'8_\(^( fis' g') } \tuplet 3/2 { aes'8^( g' fis'\)) } \tuplet 3/2 { g'8_\(^( ees' c') } \tuplet 3/2 { g8^( c' ees'\)) } \bar "||"
  \tuplet 3/2 { g'8 fis'_( g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8) ees'_( c' } \tuplet 3/2 { g8 c' ees') } \bar "||"
  \tuplet 3/2 { g'8_( fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 ees' c' } \tuplet 3/2 { g8 c' ees') } \bar "||"
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.30)) \euterpes-bars "45.2 78.2 111.1 143.7"
  \tuplet 3/2 { g'8:16 fis': g': } \tuplet 3/2 { aes'8: g': fis': } \tuplet 3/2 { g'8: ees': c': } \tuplet 3/2 { g8: c': ees': } \bar "||"
  \tuplet 3/2 { g'8-. fis'-. g'_( } \tuplet 3/2 { aes'8 g') fis'-. } \tuplet 3/2 { g'8-. ees'-. c'_( } \tuplet 3/2 { g8 c') ees'-. } \bar "||"
  \tuplet 3/2 { g'8-. fis'-. g'-. } \tuplet 3/2 { aes'8-. g'_( fis') } \tuplet 3/2 { g'8-. ees'-. c'-. } \tuplet 3/2 { g8-. c'_( ees') } \bar "||"
  \tuplet 3/2 { g'8-. fis'-._( g'-. } \tuplet 3/2 { aes'8-.) g'-._( fis'-. } \tuplet 3/2 { g'8-.) ees'-._( c'-. } \tuplet 3/2 { g8-.) c'-._( ees'-.) } \bar "||"
}

study = {
  \key c \minor
  \time 4/4
  \override Fingering.avoid-slur = #'outside
  \override TupletBracket.bracket-visibility = ##f
  \override TupletNumber.stencil = ##f
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.28)) \euterpes-bars "40.6 72.1 104.0"
  \tuplet 3/2 { g'8_-\f fis'_- g'_- } \tuplet 3/2 { aes'8_- g'_- fis'_- } \tuplet 3/2 { g'8 ees' c' } \tuplet 3/2 { g8 c' ees' } |
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 ees' c' } \tuplet 3/2 { g8 c' ees' } |
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 d'_0 b } \tuplet 3/2 { g8 b d' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.33)) \euterpes-bars "43.5 73.4 104.0"
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 f'! d' } \tuplet 3/2 { f'8 b' d'' } |
  \tuplet 3/2 { c''8 b' c'' } \tuplet 3/2 { ees''8 d'' c'' } \tuplet 3/2 { b'8 d'' f'' } \tuplet 3/2 { aes''8 g'' f'' } |
  \tuplet 3/2 { ees''8 b' c'' } \tuplet 3/2 { ees''8 d'' c'' } \tuplet 3/2 { b'8 d'' f'' } \tuplet 3/2 { aes''8 g'' f'' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.25)) \euterpes-bars "40.1 72.6 104.0"
  \tuplet 3/2 { ees''8 b' c'' } \tuplet 3/2 { ees''8 d'' c'' } \tuplet 3/2 { b'8 c'' d'' } \tuplet 3/2 { ees''8 d'' c'' } |
  \tuplet 3/2 { b'8 g' b' } \tuplet 3/2 { d''8 b' d'' } \tuplet 3/2 { g''8 d'' b' } \tuplet 3/2 { aes'8 g' fis' } |
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 ees' c' } \tuplet 3/2 { g8 c' ees' } |
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.95)) \euterpes-bars "41.2 72.2 104.0"
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 c'' d'' } \tuplet 3/2 { ees''8 d'' c'' } |
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 d' b } \tuplet 3/2 { g8 b d' } |
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8^1 b' d'' } \tuplet 3/2 { f''!8 b'' d''' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.96)) \euterpes-bars "38.5 72.2 104.0"
  \tuplet 3/2 { c'''8 d''' c''' } \tuplet 3/2 { b''8 c''' d''' } \tuplet 3/2 { c'''8 g''^4 f'' } \tuplet 3/2 { ees''8 d'' c''^4 } |
  \tuplet 3/2 { b'8 d'' f'' } \tuplet 3/2 { d''8 f'' d'' } \tuplet 3/2 { f''8 d'' b' } \tuplet 3/2 { aes'8 g' f'_4 } |
  \tuplet 3/2 { ees'8_3 g' c'' } \tuplet 3/2 { ees''8 g'' c''' } \tuplet 3/2 { b''8 d'' ees'' } \tuplet 3/2 { f''8 ees'' d'' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.03)) \euterpes-bars "39.0 72.1 104.0"
  \tuplet 3/2 { c''8_2 aes' g' } \tuplet 3/2 { f'8 ees' d' } \tuplet 3/2 { c'8 g c' } \tuplet 3/2 { ees'8 g' c'' } |
  \tuplet 3/2 { b'8 e''!^4 d'' } \tuplet 3/2 { b'8 e''^4 d'' } \tuplet 3/2 { c''8 d' fis' } \tuplet 3/2 { a'!8 d''^1 fis'' } |
  \tuplet 3/2 { a''!8 d''' c''' } \tuplet 3/2 { a''8 d''' c''' } \tuplet 3/2 { b''8 g'' d'' } \tuplet 3/2 { b'!8_1 g' d' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.01)) \euterpes-bars "42.0 74.2 104.0"
  \tuplet 3/2 { b!8 e'! d' } \tuplet 3/2 { g'8 a'! b' } \tuplet 3/2 { c''8 d' fis' } \tuplet 3/2 { a'8 d''^1 fis'' } |
  \tuplet 3/2 { a''!8 d''' c''' } \tuplet 3/2 { b''8 c''' a'' } \tuplet 3/2 { g''8^4 d'' b'!^3 } \tuplet 3/2 { g'8 a'! b' } |
  \tuplet 3/2 { c''8 g' ees'_3 } \tuplet 3/2 { c'8 d' ees' } \tuplet 3/2 { d'8 g a! } \tuplet 3/2 { b!8 c' d'_4 } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.35)) \euterpes-bars "38.4 72.3 104.0"
  \tuplet 3/2 { c'8 ees' g' } \tuplet 3/2 { c''8 ees'' f'' } \tuplet 3/2 { g''8 d'' b' } \tuplet 3/2 { g'8 a'! b' } |
  \tuplet 3/2 { c''8 g' ees' } \tuplet 3/2 { c'8 d' ees' } \tuplet 3/2 { d'8 g a! } \tuplet 3/2 { b!8 c' d'_4 } |
  \tuplet 3/2 { c'8 ees' g' } \tuplet 3/2 { c''8 ees'' f'' } \tuplet 3/2 { g''8 d'' b' } \tuplet 3/2 { g'8 b' d'' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.45)) \euterpes-bars "41.3 75.0 104.0"
  \tuplet 3/2 { g''8 fis'' g'' } \tuplet 3/2 { aes''8 g'' fis'' } \tuplet 3/2 { g''8 d'' b' } \tuplet 3/2 { g'8 b' d'' } |
  \tuplet 3/2 { g''8 fis'' g'' } \tuplet 3/2 { aes''8 g'' fis'' } \tuplet 3/2 { g''8 d'' b' } \tuplet 3/2 { g'8 d' b! } |
  \tuplet 3/2 { g8 b! d' } \tuplet 3/2 { g'8 ees' c' } \tuplet 3/2 { g8 b d' } \tuplet 3/2 { g'8 ees' c' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.44)) \euterpes-bars "40.2 70.1 104.0"
  \tuplet 3/2 { g8 b! d' } \tuplet 3/2 { g'8 b' d'' } \tuplet 3/2 { g''8 d'' b' } \tuplet 3/2 { aes'8 g' fis' } |
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 ees' c' } \tuplet 3/2 { g8 c' ees' } |
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 c'' d'' } \tuplet 3/2 { ees''8 d'' c'' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.34)) \euterpes-bars "42.0 75.9 104.0"
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8 d' b } \tuplet 3/2 { g8 b d' } |
  \tuplet 3/2 { g'8 fis' g' } \tuplet 3/2 { aes'8 g' fis' } \tuplet 3/2 { g'8^1 b' d'' } \tuplet 3/2 { f''!8 b'' d''' } |
  \tuplet 3/2 { c'''8 d''' c''' } \tuplet 3/2 { b''8 c''' d''' } \tuplet 3/2 { c'''8 g''^4 f'' } \tuplet 3/2 { ees''8 d'' c''^4 } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.60)) \euterpes-bars "40.7 73.4 104.0"
  \tuplet 3/2 { b'8 d'' f'' } \tuplet 3/2 { d''8 f'' d'' } \tuplet 3/2 { f''8 d'' b' } \tuplet 3/2 { aes'8 g' f'_4 } |
  \tuplet 3/2 { ees'8 g' c'' } \tuplet 3/2 { ees''8 g'' c''' } \tuplet 3/2 { b''8 d'' ees'' } \tuplet 3/2 { f''8 ees'' d'' } |
  \tuplet 3/2 { c''8 ees'' g'' } \tuplet 3/2 { c'''8 g'' ees'' } \tuplet 3/2 { c''8_2 aes' g' } \tuplet 3/2 { f'8 ees' d' } |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.47)) \euterpes-bars "35.6 60.4 86.0 104.0"
  \tuplet 3/2 { c'8 ees' g' } \tuplet 3/2 { g8 aes g } \tuplet 3/2 { b!8 d' g' } \tuplet 3/2 { g8 aes g } |
  \tuplet 3/2 { c'8 ees' g' } \tuplet 3/2 { g8 aes g } \tuplet 3/2 { b!8 d' g' } \tuplet 3/2 { g8 aes g } |
  \tuplet 3/2 { c'8 ees' g' } \tuplet 3/2 { aes'8 g' b'! } \tuplet 3/2 { c''8^1 ees''^3 g''^1 } \tuplet 3/2 { aes''8^2 g''^1 b''!^3 } |
  \tuplet 3/2 { c'''8^4 g''^1 ees''^3 } \tuplet 3/2 { c''_1 g'_2 ees'_4 } c'4_2 r4 \bar "|."
}

\score {
  \new Staff \bowings
  \layout { #(layout-set-staff-size 14.8) }
}

\noPageBreak

\markup \line { \hspace #7.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -60.8) \bold \fontsize #0.2 "Nº49. Allegro." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

