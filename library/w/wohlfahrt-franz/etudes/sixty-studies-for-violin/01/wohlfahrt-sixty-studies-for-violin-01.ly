\version "2.26.0"

% euterpes-commands: begin
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Page 3 of the scan, line for line: the heading in both languages, the fourteen bowings, Study No. 1.

#(set-default-paper-size "letter")
#(set-global-staff-size 19)

\paper {
  top-margin = 6\mm
  bottom-margin = 2\mm
  left-margin = 9\mm
  right-margin = 12\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing.basic-distance = 14.65
  markup-system-spacing.basic-distance = 8
  score-markup-spacing.basic-distance = 4
}

\header { tagline = ##f }

\markup \fill-line { \null \column { \bold "3" } } % printed page number
\markup \line {
  \hspace #32.6 \fontsize #5.5 "Etuden." \hspace #9.6 \draw-line #'(0 . 3.2) \hspace #11.6 \fontsize #5.5 "Studies."
}
\markup \vspace #1
\euterpes-space "4.5"
\markup \line {
  \hspace #2.5
  \fontsize #1 \left-column {
    \line { \hspace #32.6 \musicglyph "scripts.udownbow" \hspace #0.5 "Herunterstrich." }
    \line { \hspace #32.6 \musicglyph "scripts.uupbow" \hspace #0.5 "Hinaufstrich." }
    \vspace #0.6
    "Die Finger möglichst lange liegen lassen."
    "Das linke Handgelenk sehr ruhig."
  }
  \hspace #1.5
  \raise #1.4 \draw-line #'(0 . -12)
  \hspace #2
  \fontsize #1 \left-column {
    \line { \musicglyph "scripts.udownbow" \hspace #0.5 "Down-bow." }
    \line { \musicglyph "scripts.uupbow" \hspace #0.5 "Up-bow." }
    \vspace #0.6
    "Hold the fingers down as long as possible."
    "The left wrist very quiet."
  }
}
\markup \fill-line { \null \bold "Franz Wohlfahrt. Op. 45, Book I." }

bowings = {
  \time 4/4
  \omit Score.BarNumber
  c''8-. b'-. c''( b') c''-. d''-. e''( d'') \bar "||" \noBreak
  c''8( b') c''-. b'-. c''( d'') e''-. d''-. \bar "||" \noBreak
  c''8-. b'( c'' b') c''-. d''( e'' d'') \bar "||" \noBreak
  c''8( b' c'') b'-. c''( d'' e'') d''-. \bar "||" \noBreak
  c''8( b' c'' b') c''( d'' e'' d'') \bar "||" \noBreak
  c''8( b' c'' b' c'' d'' e'' d'') \bar "||" \noBreak
  c''8-. b'( c'') b'( c'') d''( e'') d''\laissezVibrer \bar "||"
}

bowingsB = {
  \time 4/4
  \omit Score.BarNumber
  c''8-. b'-.( c''-.) b'-.( c''-.) d''-.( e''-.) d''-.-\tweak extra-offset #'(0 . 1.2) \laissezVibrer \bar "||" \noBreak
  c''8-. b'( c'' b' c''-.) d''( e'' d'') \bar "||" \noBreak
  c''8-. b'-. c''( b' c''-.) d''-. e''( d'') \bar "||" \noBreak
  c''8-. b'( c'') b'( c'') d''-. e''-. d''-. \bar "||" \noBreak
  c''8( b' c'') b'( c'' d'' e'' d'') \bar "||" \noBreak
  c''8-. b'-. c''-. b'( c'') d''-. e''-. d''\laissezVibrer \bar "||" \noBreak
  c''8.( b'16-.) c''8.( b'16-.) c''8.( d''16-.) e''8.( d''16-.) \bar "||"
}

study = {
  \time 4/4
  \omit Score.BarNumber
  c''8\f b' c'' b' c'' d'' e''^4 d'' |
  c''8 b' c'' b' c'' g' e' g' |
  c''8 b' c'' b' c'' d'' e''^4 d'' |
  c''8 b' c'' b' c'' g' e' g' |
  \break
  c''8 b' c'' b' c'' d'' e''^0 f'' |
  g''8 a'' b'' a'' g'' f'' e''^0 d'' |
  c''8 b' c'' b' c'' b' a'_0 g' |
  f'8 e' d'_0 c' b g a b |
  \break
  c'8 b c' b c' b c' b |
  c'8 e' g' c'' e''_4 c'' g' e' |
  c'8 b c' b c' b c' b |
  c'8 e' g' c'' e''_4 c'' g' e' |
  \break
  f'8 g' a'_4 g' f' g' a'_4 g' |
  f'8 g' a'_4 g' f' e' d'_0 c' |
  b8 a g a b c' d'_0 e' |
  f'8 e' d'_0 e' f' g' a'_0 b' |
  \break
  c''8 b' c'' d'' e''^0 f'' g'' a'' |
  b''8 a'' g'' a'' b'' a'' g'' a'' |
  b''8 a'' g'' a'' g'' f'' d'' b' |
  g'8 b' d'' f'' g'' f'' d'' b' |
  \break
  c''8 b' c'' b' c'' d'' e''^4 d'' |
  c''8 b' c'' b' c'' g' e' g' |
  c''8 b' c'' b' c'' d'' e''^4 d'' |
  c''8 b' c'' b' c'' g' e' g' |
  \break
  c''8 d'' e''^4 d'' c'' d'' e''^4 d'' |
  c''8 e''^4 c'' g' e' c'' g' e' |
  c'8 b c' b c' g a b |
  c'2. r4 \bar "|."
}

\euterpes-space "0.2"

\score {
  \new Staff \with { \magnifyStaff #5/7 } \bowings
  \layout { ragged-right = ##f }
}

\euterpes-space "4.2"

\score {
  \new Staff \with { \magnifyStaff #5/7 \omit TimeSignature } \bowingsB
  \layout { ragged-right = ##f }
}

\euterpes-space "4.1"

\markup \line { \hspace #3.6 \column { \bold \large "Nº 1. Allegro moderato." } }

\euterpes-space "-1.7"

\score {
  \new Staff \study
  \layout { }
}

\euterpes-space "-3"

\markup \fill-line {
  \column { \bold \fontsize #-2.1 "17549" }
  \center-column { \italic "Copyright, 1905, by G. Schirmer, Inc." \fontsize #-3 "Printed in the U. S. A." }
  \column { "" }
}
