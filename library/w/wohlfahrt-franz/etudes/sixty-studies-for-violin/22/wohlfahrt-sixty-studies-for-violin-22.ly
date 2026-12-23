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

% Page 17 of the scan: the page number, Study No. 22 with its eleven lines and the plate number at the foot.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 0\mm
  bottom-margin = 0\mm
  left-margin = 10.8\mm
  right-margin = 12.6\mm
  indent = 0
  first-page-number = 17
  print-page-number = ##t
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { " " \bold \fontsize #-0.4 "17" } % printed page number
  evenHeaderMarkup = \markup \fill-line { " " \bold \fontsize #-0.4 "17" } % printed page number
  oddFooterMarkup = \markup \raise #1.02 \with-dimensions #'(0 . 0) #'(-1.02 . 0) \translate #'(-1.5 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  evenFooterMarkup = \markup \raise #1.02 \with-dimensions #'(0 . 0) #'(-1.02 . 0) \translate #'(-1.5 . 0) \fill-line { \bold \fontsize #-3.4 "17549" " " }
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key c \major
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \partial 8*3
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.40)) \euterpes-bars "13.0 30.8 48.4 66.4 83.4 98.5"
  \dynamicUp g8\downbow-\tweak extra-offset #'(-1.8 . -2.7) ^\f^\<_( a b |
  c'\!_>) g^\<_( a b c'\!_>) g^\<_( a b |
  c'\!_>) e'^\<_( g' c'' e''\!^4_>) c''^\<_( g' e' |
  c'\!_>) g^\<_( a b c'\!_>) g^\<_( a b |
  c'\!_>) e'^\<_( g' c'' e''\!_4_>) c''^\<_( g' e' |
  d'\!_0) a^\<_( b cis' d'\!_4) a^\<_( b cis'\! \dynamicNeutral |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.51)) \euterpes-bars "21.2 40.4 59.6 78.7 98.6"
  d'_0) f'^( a'_0 d'' f'') d''^( a'^0 f' |
  d'_0) a_( b cis' d'_4) a_( b cis' |
  d'_0) f'^( a'_0 d'' f'') d''^( a'^0 f' |
  d') g_( b c' d'_4) g_( b c' |
  d'_0) f'^( b' d'' f'') d''^( b' f' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.11)) \euterpes-bars "21.2 40.4 59.6 78.7 98.6"
  d'_0) g_( b c' d'_4) g_( b c' |
  d'_0) f'^( b' d'' f'') d''^( b' g' |
  e') g_( a b c') b_( c' d'_0 |
  e') g'^( c'' e''_0 a'') g''^( fis'' g'' |
  a'') g''^( fis'' e''^0 d'') c''^( b' a'^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.19)) \euterpes-bars "21.3 40.5 59.8 78.8 98.8"
  g') d'_0_( e' fis' g') b'^( a'_0 g' |
  fis') e''^4^( d'' cis'' d'') e''^4^( d'' cis'' |
  d'') fis''^( a'' g'' fis'') e''^0^( d'' c''! |
  b') e''^4^( d'' cis'' d'') e''^4^( d'' cis'' |
  d'') b''^( g'' d'' c''!) b'^( a'_0 g' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.62)) \euterpes-bars "21.3 40.6 59.8 78.9 98.9"
  fis'!) e''^4^( d'' cis''! d'') e''^4^( d'' cis'' |
  d'') fis''!^( a'' g'' fis'') e''^0^( d'' c''! |
  b') e''^4^( d'' cis'' d'') e''^4^( d'' cis'' |
  d'') b''^( g'' d'' c''!) b'_( a'_0 g' |
  fis') g'^( a'_0 b' c'') fis''^( g'' a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.97)) \euterpes-bars "21.4 40.7 59.9 79.0 98.9"
  b'') a''^( g'' fis'' g'') d''^( b' g' |
  fis') g'^( a'_0 b' c'') fis''^( g'' a'' |
  b'') a''^( g'' fis'' g'') d''^( b' g' |
  f'!) g'_( f' e' f') a'_4_( g' f' |
  e') g'^( c'' e''_0 a'') g''^( fis'' e''^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.75)) \euterpes-bars "21.5 40.8 59.9 79.1 99.0"
  d'') b'^( e''^4 d'' c'') d'_0_( e' fis' |
  g') fis'!_( g' a'_4 g') f'!_( e' d'_0 |
  c') g_( a b c') g_( a b |
  c') e'_( g' c'' e''_4) c''_( g' e' |
  c') g_( a b c') g_( a b |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.25)) \euterpes-bars "21.5 40.8 60.0 78.9 99.1"
  c') e'_( g' c'' e''_4) c''_( g' e' |
  d'_0) a_( b cis' d'_4) a_( b cis' |
  d'_0) f'^( a'_0 d'' f'') d''^( a'^0 f' |
  d'_0) a_( b cis' d'_4) a_( b cis' |
  d'_0) f'^( a'_0 d'' f'') d''^( a'^0 f' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.66)) \euterpes-bars "21.6 40.9 60.0 79.3 99.1"
  d'_0) g_( b c'! d'_4) g_( b c' |
  d'_0) f'^( b' d'' f'') d''^( b' f' |
  d'_0) g_( b c' d'_4) b_( d'_0 e' |
  f') b'_( d'' c'' b') a'_0_( g' f' |
  e') g'^( c'' b' a'^0) d''^3^( f'' a'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.95)) \euterpes-bars "20.6 41.0 60.1 79.3 99.2"
  g'') g''^( e''^0 c'' b') g'_( f' d'_0 |
  c') e'^( g' c'' a'^0) d''^( f'' a'' |
  g'') g''^( e''^0 c'' b') g'_( f' d'_0 |
  c') g_( a b c') g_( a b |
  c') e'_( g' c'' e''_4) c''_( g' e' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.43)) \euterpes-bars "20.8 38.1 55.6 73.0 90.4 99.2"
  c') g_( a b c') g_( a b |
  c') e'_( g' c'' e''_4) c''_( g' e' |
  c') g_( a b c') e'_( f' g' |
  a'_4) f'_( g' a'_0 b') g'_( a'_0 b' |
  c'') c''_( g' e' c') g_( a b |
  c'4) r r2 \bar "|."
}

\euterpes-space "4.1"
\markup \line { \hspace #3.6 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -1.1) \bold \fontsize #0.6 "Nº 22. Allegro." }

\score {
  \new Staff \study
  \layout { }
}
