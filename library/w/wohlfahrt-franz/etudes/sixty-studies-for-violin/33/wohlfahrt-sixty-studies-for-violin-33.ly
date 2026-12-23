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


% Page 4 of the scan (book II, plate 17550): the page number, Study No. 33 in twelve lines and the plate number.
% The "2" under an open D (fourth line, bar 3; seventh line, bar 6) is so printed.

#(set-global-staff-size 20.5)

\paper {
  paper-width = 214.3\mm
  paper-height = 289.6\mm
  top-margin = 8\mm
  bottom-margin = 7\mm
  left-margin = 17.4\mm
  right-margin = 8.8\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
  score-markup-spacing = #'((basic-distance . 6) (padding . 2))
  top-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
  markup-markup-spacing = #'((basic-distance . 0) (minimum-distance . 0) (padding . 0))
}

\header { tagline = ##f }

study = {
  \key g \major
  \time 4/4
  \omit Score.BarNumber
  \override Score.NonMusicalPaperColumn.line-break-permission = ##f
  \override Score.NonMusicalPaperColumn.page-break-permission = ##f
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.40)) \euterpes-bars "13.9 22.8 31.3 40.6 47.9 57.9 67.2 76.3 87.7 95.9 104.3"
  \partial 4 d'4_0_\tweak extra-offset #'(-2.5 . 2.5) \f^\upbow |
  g'2._1 d'8_0 d' |
  g'2._1 d'8_0 d' |
  g'4_1 a'_2 \stemUp b'_3 \stemNeutral a'_2 |
  g'2_1 g''^4 |
  fis''4 e'' d'' c''^4 |
  \stemUp b'4 a' g' b' \stemNeutral |
  a'4 d''^1 fis'' e'' |
  d''4 r r d'_0 |
  g'2._1 d'8_0 d' |
  g'2._1 d'8_0 d' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.84)) \euterpes-bars "22.5 32.9 45.1 58.0 73.1 88.8 104.4"
  g'8^1_( d'^0) a'^2 d'^0 b'^3_( d'^0) a'^2 d'^0 |
  g'4_1 g g'_1 g''^4 |
  fis''8^( g'') fis'' e'' d''4 c''^4 |
  b'8 c'' b' a' g'4 b''^2 |
  a''8^( d''' b'' d''') c''' d''' b'' d''' |
  a''8-.^1 g''^4^( fis'' e'' d''4) b'' |
  a''8^( d''' b'' d''') c''' d''' b'' d''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.18)) \euterpes-bars "18.8 31.9 44.0 57.5 72.5 88.7 104.4"
  a''8-. g''^4^( fis'' e'' d''4) d'_0 |
  g'8_1_( a' b' c'') d''4 b'' |
  a''8-. g''^( fis'' e'' d''4) d'_0 |
  g'8_1_( a' b' c'') d''4 b'' |
  a''8-. g''^( fis'' e'' d'') d'''^( b'' d''' |
  a''8) d'''^( b'' d''' a'') d'''^( b'' d''' |
  a''8) d'''^( b'' d''' a'') d'''^( b'' d''' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.99)) \euterpes-bars "16.2 26.0 35.0 44.0 53.9 61.7 73.2 81.2 91.8 104.5"
  a''4) r <d' d'' d'''>\downbow r |
  <d' d'' d'''>4\downbow r r d'_0^\upbow |
  g'2._1 d'8_2 d' |
  g'2._1 d'8_0 d' |
  g'4_1 a' \stemUp b' \stemNeutral a' |
  g'2_1 d'''^4 |
  c'''4 b'' a'' g''^4 |
  fis''4 e'' d'' c''^4 |
  \stemUp b'4 d'8_0 g'_1 b'4_( a') \stemNeutral |
  g'8_1 a' b' c'' d'' e'' fis'' g'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.72)) \euterpes-bars "24.0 41.5 48.5 67.9 86.7 104.5"
  a''8 b'' c''' b'' a'' g''^4 fis'' e'' |
  d''8^1 e'' fis'' e'' d'' c''^4 b' a' |
  g'2_1 d'_0 |
  g'8_1_( a') b' c'' d''^( e'') fis'' g'' |
  a''8^( b'') c''' b'' a''^( g''^4) fis'' e'' |
  d''8^( e'') fis'' e'' d''^( c''^4) b' a' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.00)) \euterpes-bars "18.5 25.1 31.3 37.7 45.0 51.6 57.2 63.9 70.6 79.4 89.5 104.6"
  g'8^( b') d'' g'' g'4 g_( |
  c'2._1) e'4_3_( |
  g'2.) g'4_( |
  \stemUp b'2._3) \stemNeutral d''4^( |
  g''2.^4) g4_( |
  c'2._1) e'4_( |
  g'2.) g'4_( |
  \stemUp b'2.) \stemNeutral d''4^( |
  g''2.) b''4^( |
  d'''4 a'') a'' a'' |
  b''2^( g''8^4) r b'8^3_( d'^0 |
  a'8^2 d'^0 b'^3 d'^0 c''^4 d'^0 a'^2 d'^0) |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.30)) \euterpes-bars "22.7 34.5 47.3 64.3 75.5 83.2 90.5 104.5"
  b'8^3_( d'^0 a'^2 d'^0 g'^1) r b''4^2^( |
  d'''4 a'') a'' a'' |
  b''2^( g''8^4) r b'8^3_( d'^0 |
  c''8^4 d'^0 b' d' c'' d' a' d' |
  g'8) r r4 r d'_0 |
  g'2._1 d'8_2 d' |
  g'2._1 d'8_0 d' |
  g'8_1_( d'_0 a'_2 d' b'_3 d' a'_2 d') |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.40)) \euterpes-bars "15.6 34.3 51.6 63.4 74.4 83.3 93.3 104.6"
  g'2._1^( g''4^4) |
  fis''8^( g'') fis'' e'' d''^( e'') d'' c''^4 |
  \stemUp b'8_( c'') b' a' \stemNeutral g'_( d'_0) g'_1 b' |
  a'4_2 d''^1 fis'' e'' |
  d''4 r r d'_0 |
  fis'2._2 a'8_0 a' |
  d''2.^1 d'8_0 d' |
  g'2._1 b'8^3 b' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.66)) \euterpes-bars "16.2 26.8 35.9 46.2 56.5 70.9 88.7 104.6"
  d''2.^1 d'8_0 d' |
  fis'4_2 fis'2_> a'4_0 |
  d''4^1 d''2^> d'4_0 |
  g'4_1 g'2_> b'4^3 |
  d''4^1 d''2^> d'4_0 |
  g'8_1_( a') b' c''_4 d''^( e'') fis'' g'' |
  a''8^( b'') c''' b'' a''^( g'') fis'' e'' |
  d''8^( e'') fis'' e'' d''^( c'') b' a' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.97)) \euterpes-bars "18.6 34.4 50.5 68.0 85.7 104.7"
  g'8_( a') b' g' d'2_0 |
  g'8_1^( a' b' c'' d'' e'' fis'' g'') |
  a''8^( b'' c''' b'' a'' g'' fis'' e'') |
  d''8^( e'' fis'' e'' d'' c'' b' a' |
  g'8) d'_0_( ees'_1 d' e'! d' fis' d' |
  g'8) d'_4_( c' d' b d' a d' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.08)) \euterpes-bars "23.5 39.1 52.5 65.4 78.6 91.0 104.0"
  g8) d'_0_( ees' d' e'! d' fis' d' |
  g'8) d'_4_( c' d' b d' a d' |
  g4) g'_1^( b' d'' |
  ees''4) d''^( fis'' d'' |
  g''4) g'^( b' d'' |
  e''!4) d''^( fis'' d'' |
  g''4) g'^( b' d'' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.12)) \euterpes-bars "17.2 33.6 50.0 59.5 72.8 82.9 92.9 103.1"
  ees''4) d''^( fis'' d'' |
  g''8) d''^( ees'' d'' e''! d'' fis'' d'' |
  g''8) d''^( ees'' d'' e''! d'' fis'' d'' |
  g''8) r r4 r d'_0^\upbow |
  g'4_1 b' d'' g'' |
  b''4 g'' d'' b' |
  g'4 r <g d' b' b''>\downbow r |
  <g d' b' g''>4\downbow r r2 \bar "|."
}

\markup \line { \hspace #1 \bold \fontsize #0.2 "4" } % printed page number
\euterpes-space "-1.28"
\markup \line { \hspace #7.9 \bold \fontsize #0.6 "Nº 33. Allegro moderato." }

\noPageBreak

\score {
  \new Staff \study
  \layout { }
}

\noPageBreak

\euterpes-space "-4"
\markup \line { \hspace #0 \bold \abs-fontsize #8.2 "17550" }