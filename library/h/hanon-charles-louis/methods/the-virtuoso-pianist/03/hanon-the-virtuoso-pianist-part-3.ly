\version "2.24.0"

% euterpes-commands: begin
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Page measurements taken from the scan (300 dpi).
#(set-global-staff-size 22.27)

\paper {
  paper-width = 258.06\mm
  paper-height = 347.22\mm
  two-sided = ##t
  inner-margin = 8.30\mm
  outer-margin = 22.94\mm
  indent = 0\mm
  top-margin = 12\mm
  bottom-margin = 6\mm
  first-page-number = 72
  print-first-page-number = ##t
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  system-system-spacing = #'((basic-distance . 16.70) (minimum-distance . 16.70) (padding . 0) (stretchability . 0))
  oddHeaderMarkup = \markup \fill-line { "" \lower #1.6 \fromproperty #'page:page-number-string }
  evenHeaderMarkup = \markup \fill-line { \lower #1.6 \fromproperty #'page:page-number-string "" }
  oddFooterMarkup = \markup \with-dimensions-from \null \raise #8.7 \general-align #Y #DOWN \column { \if \on-first-page \raise #0.7 \column { \fill-line { "" \fontsize #-1.7 \bold \italic "Copyright, 1900, by G. Schirmer, Inc." "" } \fill-line { \smaller "15538" \fontsize #-1.7 \bold \italic "Copyright renewal assigned, 1928, to G. Schirmer, Inc." "" } } \unless \on-first-page \fill-line { \smaller "15538" "" } }
  evenFooterMarkup = \markup \with-dimensions-from \null \raise #8.7 \general-align #Y #DOWN \column { \if \on-first-page \raise #0.7 \column { \fill-line { "" \fontsize #-1.7 \bold \italic "Copyright, 1900, by G. Schirmer, Inc." "" } \fill-line { \smaller "15538" \fontsize #-1.7 \bold \italic "Copyright renewal assigned, 1928, to G. Schirmer, Inc." "" } } \unless \on-first-page \fill-line { \smaller "15538" "" } }
}

\header {
  tagline = ##f
}


% ----- No. 44 -----
\markup \fill-line { \fontsize #4.8 \line { "The" "Virtuoso-Pianist." "Part" "III" } }
\noPageBreak
\markup \vspace #0.6
\noPageBreak
\markup \fill-line { \fontsize #2 \line { "Virtuoso" "Exercises," "for" "Obtaining" "a" "Mastery" "over" "the" } }
\noPageBreak
\markup \fill-line { \fontsize #2 \line { "Greatest" "Mechanical" "Difficulties." } }
\noPageBreak
\markup \vspace #0.35
\noPageBreak
\markup \fill-line { \fontsize #2.3 \line { "Notes" "repeated" "in" "groups" "of" "three." } }
\noPageBreak
\markup \line { \hspace #3 \override #'(line-width . 112.5) \justify-line { "Lift" "the" "fingers" "high" "and" "with" "precision," "without" "raising" "hand" "or" "wrist." "As" "soon" "as" "the" "first" "four" "meas-" } }
\noPageBreak
\markup \line { \line { "ures" "are" "well" "learned," "take" "up" "the" "rest" "of" "the" "exercise." } }
\noPageBreak
\markup \fill-line { "" \line { "C.L.HANON" } }
\noPageBreak

rightXLIV = {
\repeat volta 2 {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.70) (alignment-distances . (9.03)))
  \change Staff = "lower" \tuplet 3/2 { c8^3 c^2 c^1 } \tuplet 3/2 { c8^3 c^2 c^1 } \tuplet 3/2 { c8^3 c^2 c^1 } \tuplet 3/2 { c8^3 c^2 c^1 } |  % 1
\noBreak
  \tuplet 3/2 { c8^3 c c } \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } |  % 2
\noBreak
  \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } |  % 3
\noBreak
  \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } |  % 4
}
\break \noPageBreak
\repeat volta 2 {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.62) (alignment-distances . (11.37)))
  \set Timing.timeSignatureFraction = #'(4 . 4) \tuplet 3/2 { c8^3 c^2 c^1 } \tuplet 3/2 { d8^3 d^2 d^1 } \tuplet 3/2 { e8^3 e^2^\markup \italic "simile" e^1 } \tuplet 3/2 { f8 f f } |  % 5
\noBreak
  \tuplet 3/2 { g8 g g } \tuplet 3/2 { a8 a a } \tuplet 3/2 { b8 b b } \tuplet 3/2 { c'8 c' c' } |  % 6
\noBreak
  \change Staff = "upper" \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { f'8 f' f' } \tuplet 3/2 { g'8 g' g' } |  % 7
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.93) (alignment-distances . (10.70)))
  \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { b'8 b' b' } \tuplet 3/2 { c''8 c'' c'' } \tuplet 3/2 { d''8 d'' d'' } |  % 8
\noBreak
  \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { f''8 f'' f'' } \tuplet 3/2 { g''8 g'' g'' } \tuplet 3/2 { a''8 a'' a'' } |  % 9
\noBreak
  \tuplet 3/2 { b''8 b'' b'' } \tuplet 3/2 { c'''8 c''' c''' } \tuplet 3/2 { d'''8 d''' d''' } \tuplet 3/2 { e'''8 e''' e''' } |  % 10
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.81) (alignment-distances . (10.69)))
  \tuplet 3/2 { f'''8 f''' f''' } \tuplet 3/2 { e'''8 e''' e''' } \tuplet 3/2 { d'''8 d''' d''' } \tuplet 3/2 { c'''8 c''' c''' } |  % 11
\noBreak
  \tuplet 3/2 { b''8 b'' b'' } \tuplet 3/2 { a''8 a'' a'' } \tuplet 3/2 { g''8 g'' g'' } \tuplet 3/2 { f''8 f'' f'' } |  % 12
\noBreak
  \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { c''8 c'' c'' } \tuplet 3/2 { b'8 b' b' } |  % 13
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.02) (alignment-distances . (11.42)))
  \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { f'8 f' f' } \tuplet 3/2 { e'8 e' e' } |  % 14
\noBreak
  \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { c'8 c' c' } \change Staff = "lower" \tuplet 3/2 { b8 b b } \tuplet 3/2 { a8 a a } |  % 15
\noBreak
  \tuplet 3/2 { g8 g g } \tuplet 3/2 { f8 f f } \tuplet 3/2 { e8 e e } \tuplet 3/2 { d8 d d } |  % 16
}
\pageBreak
\repeat volta 2 {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.83) (alignment-distances . (10.09)))
  \set Timing.timeSignatureFraction = #'(4 . 4) \tuplet 3/2 { c8^3 c^2 c^1 } \tuplet 3/2 { e8^3 e^2 e^1 } \tuplet 3/2 { a8^3 a^2 a^1 } \tuplet 3/2 { f8^3 f^2-\tweak extra-offset #'(-3.1 . -6.4) ^\markup \italic "simile" f^1 } |  % 17
\noBreak
  \tuplet 3/2 { d8 d d } \tuplet 3/2 { f8 f f } \tuplet 3/2 { b8 b b } \tuplet 3/2 { g8 g g } |  % 18
\noBreak
  \tuplet 3/2 { e8 e e } \tuplet 3/2 { g8 g g } \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { a8 a a } |  % 19
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.02) (alignment-distances . (10.20)))
  \tuplet 3/2 { f8 f f } \tuplet 3/2 { a8 a a } \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { b8 b b } |  % 20
\noBreak
  \tuplet 3/2 { g8 g g } \tuplet 3/2 { b8 b b } \change Staff = "upper" \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { c'8 c' c' } |  % 21
\noBreak
  \change Staff = "lower" \tuplet 3/2 { a8 a a } \tuplet 3/2 { c'8 c' c' } \change Staff = "upper" \tuplet 3/2 { f'8 f' f' } \tuplet 3/2 { d'8 d' d' } |  % 22
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.35) (alignment-distances . (10.22)))
  \change Staff = "lower" \tuplet 3/2 { b8 b b } \change Staff = "upper" \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { e'8 e' e' } |  % 23
\noBreak
  \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { f'8 f' f' } |  % 24
\noBreak
  \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { f'8 f' f' } \tuplet 3/2 { b'8 b' b' } \tuplet 3/2 { g'8 g' g' } |  % 25
\noBreak
  \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { c''8 c'' c'' } \tuplet 3/2 { a'8 a' a' } |  % 26
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.62) (alignment-distances . (10.27)))
  \tuplet 3/2 { f'8 f' f' } \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { b'8 b' b' } |  % 27
\noBreak
  \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { b'8 b' b' } \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { c''8 c'' c'' } |  % 28
\noBreak
  \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { c''8 c'' c'' } \tuplet 3/2 { f''8 f'' f'' } \tuplet 3/2 { d''8 d'' d'' } |  % 29
\noBreak
  \tuplet 3/2 { b'8 b' b' } \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { g''8 g'' g'' } \tuplet 3/2 { e''8 e'' e'' } |  % 30
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.60) (alignment-distances . (10.20)))
  \tuplet 3/2 { c''8 c'' c'' } \tuplet 3/2 { c''8 c'' c'' } \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { c''8 c'' c'' } |  % 31
\noBreak
  \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { c''8 c'' c'' } \tuplet 3/2 { g'8 g' g' } |  % 32
\noBreak
  \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { e'8 e' e' } |  % 33
\noBreak
  \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { c'8 c' c' } |  % 34
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.75) (alignment-distances . (10.00)))
  \change Staff = "lower" \tuplet 3/2 { g8 g g } \tuplet 3/2 { g8 g g } \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { g8 g g } |  % 35
\noBreak
  \tuplet 3/2 { e8 e e } \tuplet 3/2 { e8 e e } \tuplet 3/2 { g8 g g } \tuplet 3/2 { e8 e e } |  % 36
\noBreak
  \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } \tuplet 3/2 { g,8 g, g, } \tuplet 3/2 { g,8 g, g, } |  % 37
}
\noBreak
  \change Staff = "lower" c,1-\tweak extra-offset #'(-2 . -7.1) ^2^\fermata |  % 38
  \bar "|."
}

leftXLIV = {
\repeat volta 2 {
  \change Staff = "lower" \tuplet 3/2 { c,8_3 c,_2 c,_1 } \tuplet 3/2 { c,8_3 c,_2 c,_1 } \tuplet 3/2 { c,8_3 c,_2 c,_1 } \tuplet 3/2 { c,8_3 c,_2 c,_1 } |  % 1
\noBreak
  \tuplet 3/2 { c,8_3 c, c, } \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } |  % 2
\noBreak
  \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } |  % 3
\noBreak
  \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } |  % 4
}
\break \noPageBreak
\repeat volta 2 {
  \tuplet 3/2 { c,8_3 c,_2 c,_1 } \tuplet 3/2 { d,8_3 d,_2 d,_1 } \tuplet 3/2 { e,8_3 e,_2 e,_1 } \tuplet 3/2 { f,8 f, f, } |  % 5
\noBreak
  \tuplet 3/2 { g,8 g, g, } \tuplet 3/2 { a,8 a, a, } \tuplet 3/2 { b,8 b, b, } \tuplet 3/2 { c8 c c } |  % 6
\noBreak
  \tuplet 3/2 { d8 d d } \tuplet 3/2 { e8 e e } \tuplet 3/2 { f8 f f } \tuplet 3/2 { g8 g g } |  % 7
\break \noPageBreak
  \tuplet 3/2 { a8 a a } \tuplet 3/2 { b8 b b } \tuplet 3/2 { c'8 c' c' } \change Staff = "upper" \tuplet 3/2 { d'8 d' d' } |  % 8
\noBreak
  \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { f'8 f' f' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { a'8 a' a' } |  % 9
\noBreak
  \tuplet 3/2 { b'8 b' b' } \tuplet 3/2 { c''8 c'' c'' } \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { e''8 e'' e'' } |  % 10
\break \noPageBreak
  \tuplet 3/2 { f''8 f'' f'' } \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { c''8 c'' c'' } |  % 11
\noBreak
  \tuplet 3/2 { b'8 b' b' } \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { f'8 f' f' } |  % 12
\noBreak
  \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { c'8 c' c' } \change Staff = "lower" \tuplet 3/2 { b8 b b } |  % 13
\break \noPageBreak
  \tuplet 3/2 { a8 a a } \tuplet 3/2 { g8 g g } \tuplet 3/2 { f8 f f } \tuplet 3/2 { e8 e e } |  % 14
\noBreak
  \tuplet 3/2 { d8 d d } \tuplet 3/2 { c8 c c } \tuplet 3/2 { b,8 b, b, } \tuplet 3/2 { a,8 a, a, } |  % 15
\noBreak
  \tuplet 3/2 { g,8 g, g, } \tuplet 3/2 { f,8 f, f, } \tuplet 3/2 { e,8 e, e, } \tuplet 3/2 { d,8 d, d, } |  % 16
}
\pageBreak
\repeat volta 2 {
  \tuplet 3/2 { c,8_3 c,_2 c,_1 } \tuplet 3/2 { e,8_3 e,_2 e,_1 } \tuplet 3/2 { a,8_3 a,_2 a,_1 } \tuplet 3/2 { f,8_3 f,_2 f,_1 } |  % 17
\noBreak
  \tuplet 3/2 { d,8 d, d, } \tuplet 3/2 { f,8 f, f, } \tuplet 3/2 { b,8 b, b, } \tuplet 3/2 { g,8 g, g, } |  % 18
\noBreak
  \tuplet 3/2 { e,8 e, e, } \tuplet 3/2 { g,8 g, g, } \tuplet 3/2 { c8 c c } \tuplet 3/2 { a,8 a, a, } |  % 19
\break \noPageBreak
  \tuplet 3/2 { f,8 f, f, } \tuplet 3/2 { a,8 a, a, } \tuplet 3/2 { d8 d d } \tuplet 3/2 { b,8 b, b, } |  % 20
\noBreak
  \tuplet 3/2 { g,8 g, g, } \tuplet 3/2 { b,8 b, b, } \tuplet 3/2 { e8 e e } \tuplet 3/2 { c8 c c } |  % 21
\noBreak
  \tuplet 3/2 { a,8 a, a, } \tuplet 3/2 { c8 c c } \tuplet 3/2 { f8 f f } \tuplet 3/2 { d8 d d } |  % 22
\break \noPageBreak
  \tuplet 3/2 { b,8 b, b, } \tuplet 3/2 { d8 d d } \tuplet 3/2 { g8 g g } \tuplet 3/2 { e8 e e } |  % 23
\noBreak
  \tuplet 3/2 { c8 c c } \tuplet 3/2 { e8 e e } \tuplet 3/2 { a8 a a } \tuplet 3/2 { f8 f f } |  % 24
\noBreak
  \tuplet 3/2 { d8 d d } \tuplet 3/2 { f8 f f } \tuplet 3/2 { b8 b b } \tuplet 3/2 { g8 g g } |  % 25
\noBreak
  \tuplet 3/2 { e8 e e } \tuplet 3/2 { g8 g g } \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { a8 a a } |  % 26
\break \noPageBreak
  \tuplet 3/2 { f8 f f } \tuplet 3/2 { a8 a a } \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { b8 b b } |  % 27
\noBreak
  \tuplet 3/2 { g8 g g } \tuplet 3/2 { b8 b b } \change Staff = "upper" \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { c'8 c' c' } |  % 28
\noBreak
  \change Staff = "lower" \tuplet 3/2 { a8 a a } \tuplet 3/2 { c'8 c' c' } \change Staff = "upper" \tuplet 3/2 { f'8 f' f' } \tuplet 3/2 { d'8 d' d' } |  % 29
\noBreak
  \tuplet 3/2 { b8 b b } \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { e'8 e' e' } |  % 30
\break \noPageBreak
  \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { c'8 c' c' } |  % 31
\noBreak
  \change Staff = "lower" \tuplet 3/2 { g8 g g } \tuplet 3/2 { g8 g g } \tuplet 3/2 { c'8 c' c' } \tuplet 3/2 { g8 g g } |  % 32
\noBreak
  \tuplet 3/2 { e8 e e } \tuplet 3/2 { e8 e e } \tuplet 3/2 { g8 g g } \tuplet 3/2 { e8 e e } |  % 33
\noBreak
  \tuplet 3/2 { c8 c c } \tuplet 3/2 { c8 c c } \tuplet 3/2 { e8 e e } \tuplet 3/2 { c8 c c } |  % 34
\break \noPageBreak
  \tuplet 3/2 { g,8 g, g, } \tuplet 3/2 { g,8 g, g, } \tuplet 3/2 { c8 c c } \tuplet 3/2 { g,8 g, g, } |  % 35
\noBreak
  \tuplet 3/2 { e,8 e, e, } \tuplet 3/2 { e,8 e, e, } \tuplet 3/2 { g,8 g, g, } \tuplet 3/2 { e,8 e, e, } |  % 36
\noBreak
  \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { c,8 c, c, } \tuplet 3/2 { g,,8 g,, g,, } \tuplet 3/2 { g,,8 g,, g,, } |  % 37
}
\noBreak
  \change Staff = "lower" c,,1-\tweak extra-offset #'(-2 . 1.5) _2-\tweak extra-offset #'(-0.5 . 4) _\markup \fontsize #8 "𝄑" |  % 38
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "44."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        \override TupletNumber.stencil = ##f \override TupletBracket.stencil = ##f
        \tempo \markup \normal-text "M.M. ♩ = 60 to 120."
        \rightXLIV
      }
      \new Voice { \voiceTwo \override TupletNumber.stencil = ##f \override TupletBracket.stencil = ##f \leftXLIV }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      \repeat volta 2 { s1*4 }
      \repeat volta 2 { s1*12 }
      \repeat volta 2 { s1*21 }
      s1
    }
  >>
  \layout {
    indent = 13.08\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\pageBreak

% ----- No. 45 -----
\markup \vspace #1.75
\noPageBreak
\markup \fill-line { \fontsize #2.2 \line { "Notes" "repeated" "in" "groups" "of" "two," "by" "all" "five" "fingers." } }
\noPageBreak
\markup \line { \hspace #3 \override #'(line-width . 112.5) \justify-line { "Study" "the" "first" "fingering" "until" "it" "is" "thoroughly" "mastered;" "practise" "similarly" "each" "of" "the" "five" "following" "finger-" } }
\noPageBreak
\markup \line { \line { "ings" "then" "play" "through" "the" "whole" "exercise" "without" "stopping." } }
\noPageBreak
\markup \vspace #2.2
\noPageBreak
\markup \line { \hspace #19 "Accent the first of each pair of slurred notes." }
\noPageBreak

rightXLV = {
  \repeat volta 2 {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.03) (alignment-distances . (7.89))) \euterpes-bars "54.56 101.98"
    \change Staff = "upper" c'16_1^>^([ d'_2) d'_1^>^( e'_2) e'_1^>^( f'_2) f'^>^(-\tweak extra-offset #'(-0.5 . 1.2) _\markup \italic "simile" g')] g'^>^([ a') a'^>^( b') b'^>^( c'') c''^>^( d'')] |
    d''^\markup \italic "simile"[ e'' e'' f'' f'' g'' g'' a''] a''[ b'' b'' c''' c''' d''' d'''^1 e'''^2] |
    \break \noPageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.80) (alignment-distances . (8.12))) \euterpes-bars "59.47 115.47"
    e'''^2^>^([ d'''^1) d'''^2^>^( c'''^1) c'''^2^>^( b''^1) b''^>^( a'')] a''[ g'' g'' f'' f'' e'' e'' d''] |
    d''[ c'' c'' b' b' a' a' g'] g'[ f' f' e' e' d' d'_2 c'_1] |
  }
}

leftXLV = {
  \repeat volta 2 {
    \change Staff = "lower" c16-\tweak extra-offset #'(0 . -1.6) ^2_>_([ d-\tweak extra-offset #'(0 . -1.2) ^1) d-\tweak extra-offset #'(0 . -1.2) ^2_>_( e-\tweak extra-offset #'(0 . -0.9) ^1) e-\tweak extra-offset #'(0 . -0.9) ^2_>_( f-\tweak extra-offset #'(0 . -0.5) ^1) f_>_( g)] g_>_([ a) a_>_( b) b_>_( c') c'_>_( d')] |
    \change Staff = "upper" d'[ e' e' f' f' g' g' a'] a'[ b' b' c'' c'' d'' d''_2 e''_1] |
    \break \noPageBreak
    e''_1_>_([ d''_2) d''_1_>_( c''_2) c''_1_>_( b'_2) b'_>_( a')] a'[ g' g' f' f' e' e' d'] |
    \stemDown d'[ c' c' \change Staff = "lower" b b a a g] g[ f f e e d d-\tweak extra-offset #'(0 . -1.2) ^1 c-\tweak extra-offset #'(0 . -1.6) ^2] |
  }
}

\score {
  \new PianoStaff \with {
    instrumentName = ##f
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        \tempo \markup \normal-text "(M.M. ♩ = 60 to 108)"
        \rightXLV
      }
      \new Voice { \voiceTwo \leftXLV }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      \repeat volta 2 { s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-21.9 . 3.0) \right-align \fontsize #-0.3 \concat { "1" \underline "ˢᵗ" " fingering." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-23.6 . 7.9) \right-align \fontsize #5 "45." s1*3 }
      
    }
  >>
  \layout {
    indent = 26.5\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

rightXLVb = {
  \repeat volta 2 {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.21) (alignment-distances . (8.06))) \euterpes-bars "54.56 101.98"
    \change Staff = "upper" c'16_2^>^([ d'_3) d'_2^>^( e'_3) e'_2^>^( f'_3) f'^>^(-\tweak extra-offset #'(-0.5 . 1.2) _\markup \italic "simile" g')] g'[ a' a' b' b' c'' c'' d''] |
    d''[ e'' e'' f'' f'' g'' g'' a''] a''[ b'' b'' c''' c''' d''' d'''^2 e'''^3] |
    \break \noPageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.13) (alignment-distances . (7.96))) \euterpes-bars "59.47 115.47"
    e'''^3^>^([ d'''^2) d'''^3^>^( c'''^2) c'''^>^( b'') b''^>^( a'')] a''[ g'' g'' f'' f'' e'' e'' d''] |
    d''[ c'' c'' b' b' a' a' g'] g'[ f' f' e' e' d' d'_3 c'_2] |
  }
}

leftXLVb = {
  \repeat volta 2 {
    \change Staff = "lower" c16-\tweak extra-offset #'(0 . -1.6) ^3_>_([ d-\tweak extra-offset #'(0 . -1.2) ^2) d-\tweak extra-offset #'(0 . -1.2) ^3_>_( e-\tweak extra-offset #'(0 . -0.9) ^2) e-\tweak extra-offset #'(0 . -0.9) ^3_>_( f-\tweak extra-offset #'(0 . -0.5) ^2) f_>_( g)] \stemDown g[ a a b b c' c' \change Staff = "upper" d'] |
    \change Staff = "upper" d'[ e' e' f' f' g' g' a'] a'[ b' b' c'' c'' d'' d''_3 e''_2] |
    \break \noPageBreak
    e''_2_>_([ d''_3) d''_2_>_( c''_3) c''_>_( b') b'_>_( a')] a'[ g' g' f' f' e' e' d'] |
    \stemDown d'[ c' c' \change Staff = "lower" b b a a g] g[ f f e e d d-\tweak extra-offset #'(0 . -1.2) ^2 c-\tweak extra-offset #'(0 . -1.6) ^3] |
  }
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ##f
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        
        \rightXLVb
      }
      \new Voice { \voiceTwo \leftXLVb }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      \repeat volta 2 { s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-20.8 . 3.0) \right-align \fontsize #-0.3 \concat { "2" \underline "ᵈ" " fingering." } s1*3 }
      
    }
  >>
  \layout {
    indent = 26.5\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \omit TimeSignature \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

rightXLVc = {
  \repeat volta 2 {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.53) (alignment-distances . (8.01))) \euterpes-bars "54.56 101.98"
    \change Staff = "upper" c'16_3^>^([ d'_4) d'_3^>^( e'_4) e'_3^>^( f'_4) f'^>^(-\tweak extra-offset #'(-0.5 . 1.2) _\markup \italic "simile" g')] g'[ a' a' b' b' c'' c'' d''] |
    d''[ e'' e'' f'' f'' g'' g'' a''] a''[ b'' b'' c''' c''' d''' d'''^3 e'''^4] |
    \break \noPageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.04) (alignment-distances . (8.26))) \euterpes-bars "59.47 115.47"
    e'''^4^>^([ d'''^3) d'''^4^>^( c'''^3) c'''^>^( b'') b''^>^( a'')] a''[ g'' g'' f'' f'' e'' e'' d''] |
    d''[ c'' c'' b' b' a' a' g'] g'[ f' f' e' e' d' d'_4 c'_3] |
  }
}

leftXLVc = {
  \repeat volta 2 {
    \change Staff = "lower" c16-\tweak extra-offset #'(0 . -1.6) ^4_>_([ d-\tweak extra-offset #'(0 . -1.2) ^3) d-\tweak extra-offset #'(0 . -1.2) ^4_>_( e-\tweak extra-offset #'(0 . -0.9) ^3) e-\tweak extra-offset #'(0 . -0.9) ^4_>_( f-\tweak extra-offset #'(0 . -0.5) ^3) f_>_( g)] \stemDown g[ a a b b c' c' \change Staff = "upper" d'] |
    \change Staff = "upper" d'[ e' e' f' f' g' g' a'] a'[ b' b' c'' c'' d'' d''_4 e''_3] |
    \break \noPageBreak
    e''_3_>_([ d''_4) d''_3_>_( c''_4) c''_>_( b') b'_>_( a')] a'[ g' g' f' f' e' e' d'] |
    \stemDown d'[ c' c' \change Staff = "lower" b b a a g] g[ f f e e d d-\tweak extra-offset #'(0 . -1.2) ^3 c-\tweak extra-offset #'(0 . -1.6) ^4] |
  }
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ##f
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        
        \rightXLVc
      }
      \new Voice { \voiceTwo \leftXLVc }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      \repeat volta 2 { s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-20.8 . 3.0) \right-align \fontsize #-0.3 \concat { "3" \underline "ᵈ" " fingering." } s1*3 }
      
    }
  >>
  \layout {
    indent = 26.5\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \omit TimeSignature \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

rightXLVd = {
  \repeat volta 2 {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.47) (alignment-distances . (8.93))) \euterpes-bars "54.56 101.98"
    \change Staff = "upper" c'16_4^>^([ d'_5) d'_4^>^( e'_5) e'_4^>^( f'_5) f'_4^>^( g'_5)] g'-\tweak extra-offset #'(-0.8 . 1.2) _\markup \italic "simile"[ a' a' b' b' c'' c'' d''] |
    d''[ e'' e'' f'' f'' g'' g'' a''] a''[ b'' b'' c''' c''' d''' d'''^4 e'''^5] |
    \break \noPageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.72) (alignment-distances . (8.47))) \euterpes-bars "59.47 115.47"
    e'''^5^>^([ d'''^4) d'''^5^>^( c'''^4) c'''^>^( b'') b''^>^( a'')] a''[ g'' g'' f'' f'' e'' e'' d''] |
    d''[ c'' c'' b' b' a' a' g'] g'[ f' f' e' e' d' d'_5 c'_4] |
  }
}

leftXLVd = {
  \repeat volta 2 {
    \change Staff = "lower" c16-\tweak extra-offset #'(0 . -1.6) ^5_>_([ d-\tweak extra-offset #'(0 . -1.2) ^4) d-\tweak extra-offset #'(0 . -1.2) ^5_>_( e-\tweak extra-offset #'(0 . -0.9) ^4) e-\tweak extra-offset #'(0 . -0.9) ^5_>_( f-\tweak extra-offset #'(0 . -0.5) ^4) f-\tweak extra-offset #'(0 . -0.5) ^5_>_( g-\tweak extra-offset #'(0 . -0.2) ^4)] \stemDown g[ a a b b c' c' \change Staff = "upper" d'] |
    \change Staff = "upper" d'[ e' e' f' f' g' g' a'] a'[ b' b' c'' c'' d'' d''_5 e''_4] |
    \break \noPageBreak
    e''_4_>_([ d''_5) d''_4_>_( c''_5) c''_>_( b') b'_>_( a')] a'[ g' g' f' f' e' e' d'] |
    \stemDown d'[ c' c' \change Staff = "lower" b b a a g] g[ f f e e d d-\tweak extra-offset #'(0 . -1.2) ^4 c-\tweak extra-offset #'(0 . -1.6) ^5] |
  }
}

\score {
  \new PianoStaff \with {
    instrumentName = ##f
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        
        \rightXLVd
      }
      \new Voice { \voiceTwo \leftXLVd }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      \repeat volta 2 { s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-20.8 . 3.0) \right-align \fontsize #-0.3 \concat { "4" \underline "ᵗʰ" ". fingering." } s1*3 }
      
    }
  >>
  \layout {
    indent = 24.2\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \omit TimeSignature \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

rightXLVe = {
  \repeat volta 2 {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.70) (alignment-distances . (8.69))) \euterpes-bars "54.56 101.98"
    \change Staff = "upper" c'16_1^>^([ d'_3) d'_1^>^( e'_3) e'_1^>^( f'_3) f'_1^>^( g'_3)] g'-\tweak extra-offset #'(-0.8 . 1.2) _\markup \italic "simile"[ a' a' b' b' c'' c'' d''] |
    d''[ e'' e'' f'' f'' g'' g'' a''] a''[ b'' b'' c''' c''' d''' d''' e'''] |
    \break \noPageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.09) (alignment-distances . (8.84))) \euterpes-bars "59.47 115.47"
    e'''^3^>^([ d'''^1) d'''^3^>^( c'''^1) c'''^>^( b'') b''^>^( a'')] a''[ g'' g'' f'' f'' e'' e'' d''] |
    d''[ c'' c'' b' b' a' a' g'] g'[ f' f' e' e' d' d'_3 c'_1] |
  }
}

leftXLVe = {
  \repeat volta 2 {
    \change Staff = "lower" c16-\tweak extra-offset #'(0 . -1.6) ^3_>_([ d-\tweak extra-offset #'(0 . -1.2) ^1) d-\tweak extra-offset #'(0 . -1.2) ^3_>_( e-\tweak extra-offset #'(0 . -0.9) ^1) e-\tweak extra-offset #'(0 . -0.9) ^3_>_( f-\tweak extra-offset #'(0 . -0.5) ^1) f_>_( g)] \stemDown g[ a a b b c' c' \change Staff = "upper" d'] |
    \change Staff = "upper" d'[ e' e' f' f' g' g' a'] a'[ b' b' c'' c'' d'' d'' e''] |
    \break \noPageBreak
    e''_1_>_([ d''_3) d''_1_>_( c''_3) c''_>_( b') b'_>_( a')] a'[ g' g' f' f' e' e' d'] |
    \stemDown d'[ c' c' \change Staff = "lower" b b a a g] g[ f f e e d d-\tweak extra-offset #'(0 . -1.2) ^1 c-\tweak extra-offset #'(0 . -1.6) ^3] |
  }
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ##f
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        
        \rightXLVe
      }
      \new Voice { \voiceTwo \leftXLVe }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      \repeat volta 2 { s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-20.8 . 3.0) \right-align \fontsize #-0.3 \concat { "5" \underline "ᵗʰ" " fingering." } s1*3 }
      
    }
  >>
  \layout {
    indent = 24.2\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \omit TimeSignature \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

rightXLVf = {
  \repeat volta 2 {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.04) (alignment-distances . (8.84))) \euterpes-bars "54.56 101.98"
    \change Staff = "upper" c'16_2^>^([ d'_4) d'_2^>^( e'_4) e'_2^>^( f'_4) f'_2^>^( g'_4)] g'-\tweak extra-offset #'(-0.8 . 1.2) _\markup \italic "simile"[ a' a' b' b' c'' c'' d''] |
    d''[ e'' e'' f'' f'' g'' g'' a''] a''[ b'' b'' c''' c''' d''' d''' e'''] |
    \break \noPageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.55) (alignment-distances . (9.10))) \euterpes-bars "59.47 115.47"
    e'''^4^>^([ d'''^2) d'''^4^>^( c'''^2) c'''^>^( b'') b''^>^( a'')] a''[ g'' g'' f'' f'' e'' e'' d''] |
    d''[ c'' c'' b' b' a' a' g'] g'[ f' f' e' e' d' d'_4 c'_2] |
  }
  \change Staff = "upper" c'1^3
  \bar "|."
}

leftXLVf = {
  \repeat volta 2 {
    \change Staff = "lower" c16-\tweak extra-offset #'(0 . -1.6) ^4_>_([ d-\tweak extra-offset #'(0 . -1.2) ^2) d-\tweak extra-offset #'(0 . -1.2) ^4_>_( e-\tweak extra-offset #'(0 . -0.9) ^2) e-\tweak extra-offset #'(0 . -0.9) ^4_>_( f-\tweak extra-offset #'(0 . -0.5) ^2) f-\tweak extra-offset #'(0 . -0.5) ^4_>_( g-\tweak extra-offset #'(0 . -0.2) ^2)] \stemDown g[ a a b b c' c' \change Staff = "upper" d'] |
    \change Staff = "upper" d'[ e' e' f' f' g' g' a'] a'[ b' b' c'' c'' d'' d'' e''] |
    \break \noPageBreak
    e''_2_>_([ d''_4) d''_2_>_( c''_4) c''_>_( b') b'_>_( a')] a'[ g' g' f' f' e' e' d'] |
    \stemDown d'[ c' c' \change Staff = "lower" b b a a g] g[ f f e e d d-\tweak extra-offset #'(0 . -1.2) ^2 c-\tweak extra-offset #'(0 . -1.6) ^4] |
  }
  \change Staff = "lower" c1^3
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ##f
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        
        \rightXLVf
      }
      \new Voice { \voiceTwo \leftXLVf }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      \repeat volta 2 { s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-20.8 . 3.0) \right-align \fontsize #-0.3 \concat { "6" \underline "ᵗʰ" " fingering." } s1*3 }
      s1
    }
  >>
  \layout {
    indent = 24.2\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \omit TimeSignature \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 46 -----
\markup \vspace #0.55
\noPageBreak
\markup \fill-line { \fontsize #2.8 "The Trill" }
\noPageBreak
\euterpes-space "-0.90"
\markup \fill-line { \fontsize #1.4 "for all five fingers." }
\noPageBreak
\euterpes-space "-0.55"
\markup \line { \hspace #3 \override #'(line-width . 111.8) \justify-line { "Practise" "the" "first" "6" "measures" "until" "they" "can" "be" "executed" "in" "quite" "a" "rapid" "tempo;" "then" "practise" "the" "rest" "of" "the" } }
\noPageBreak
\euterpes-space "-0.67"
\markup \line { \override #'(line-width . 109.8) \justify-line { "trill." "Where" "the" "fingering" "is" "changed" "(1)," "be" "careful" "that" "not" "the" "slightest" "unevenness" "is" "apparent." } }
\noPageBreak
\euterpes-space "0.00"


rightXLVI = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.55) (alignment-distances . (8.25)))
\change Staff = "lower" c16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.1 . 10.7) \fontsize #-1.9 \normal-text "(M.M. ♩ = 60 to 108)"[ d16^2 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] c16[ d16 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] |  % 1
\noBreak
e16^3[ d16^2 e16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 d16 e16 d16] e16[ d16 e16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 d16 e16 d16] |  % 2
\noBreak
e16^3[ f16^4 e16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 e16 f16 e16 f16] e16[ f16 e16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 e16 f16 e16 f16] |  % 3
\noBreak
g16^5[ f16^4 g16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 g16 f16 g16 f16] g16[ f16 g16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 g16 f16 g16 f16] |  % 4
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.01) (alignment-distances . (8.43)))
e16^3[ f16^4 e16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 e16 f16 e16 f16] e16[ f16 e16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 e16 f16 e16 f16] |  % 5
\noBreak
e16^3[ d16^2 e16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 d16 e16 d16] e16[ d16 e16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 d16 e16 d16] \bar ":|.|:" |  % 6
\noBreak
\set Timing.timeSignatureFraction = #'(4 . 4) c16^1[ d16^2 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] c16[ d16 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] |  % 7
\noBreak
e16^3[ d16^2 e16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 d16 e16 d16] e16[ d16 e16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 d16 e16 d16] |  % 8
\noBreak
e16^3[ f16^4 e16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 e16 f16 e16 f16] e16[ f16 e16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 e16 f16 e16 f16] |  % 9
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.91) (alignment-distances . (10.24)))
g16^5[ f16^4 g16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 g16 f16 g16 f16^1^\markup \raise #0.9 \fontsize #-2 "(1)"] g16^2[ f16^1 g16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 g16 f16 g16 f16] |  % 10
\noBreak
g16^2[ a16^3 g16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 g16 a16 g16 a16] g16[ a16 g16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 g16 a16 g16 a16] |  % 11
\noBreak
b16^4[ a16^3 b16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 b16 a16 b16 a16] b16[ a16 b16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 b16 a16 b16 a16] |  % 12
\noBreak
b16^4[ c'16^5 b16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 b16 c'16 b16 c'16] b16^1^\markup \raise #0.9 \fontsize #-2 "(1)"[ c'16^2 b16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 b16 c'16 b16 c'16] |  % 13
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.32) (alignment-distances . (8.06)))
\change Staff = "upper" d'16_3[ c'16_2 d'16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 d'16 c'16 d'16 c'16] d'16[ c'16 d'16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 d'16 c'16 d'16 c'16] |  % 14
\noBreak
d'16_3[ e'16_4 d'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 d'16 e'16 d'16 e'16] d'16[ e'16 d'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 d'16 e'16 d'16 e'16] |  % 15
\noBreak
f'16_5[ e'16_4 f'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 f'16 e'16 f'16 e'16_1] f'16_2[ e'16 f'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 f'16 e'16 f'16 e'16] |  % 16
\noBreak
f'16_2[ g'16_3 f'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 f'16 g'16 f'16 g'16] f'16[ g'16 f'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 f'16 g'16 f'16 g'16] |  % 17
\noBreak
a'16_4[ g'16_3 a'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 a'16 g'16 a'16 g'16] a'16[ g'16 a'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 a'16 g'16 a'16 g'16] |  % 18
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.08) (alignment-distances . (9.31)))
a'16_4[ b'16_5 a'16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 a'16 b'16 a'16 b'16] a'16_1[ b'16_2 a'16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 a'16 b'16 a'16 b'16] |  % 19
\noBreak
\stemDown c''16^3[ b'16^2 c''16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 c''16 b'16 c''16 b'16] c''16[ b'16 c''16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 c''16 b'16 c''16 b'16] |  % 20
\noBreak
\stemUp c''16^3[ d''16^4 c''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 c''16 d''16 c''16 d''16] c''16[ d''16 c''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 c''16 d''16 c''16 d''16] |  % 21
\noBreak
e''16^5[ d''16^4 e''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 e''16 d''16 e''16 d''16^1] e''16^2[ d''16 e''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 e''16 d''16 e''16 d''16] |  % 22
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.82) (alignment-distances . (8.47)))
e''16^2[ f''16^3 e''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 e''16 f''16 e''16 f''16] e''16[ f''16 e''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 e''16 f''16 e''16 f''16] |  % 23
\noBreak
g''16^4[ f''16^3 g''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 g''16 f''16 g''16 f''16] g''16[ f''16 g''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 g''16 f''16 g''16 f''16] |  % 24
\noBreak
g''16^4[ a''16^5 g''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 g''16 a''16 g''16 a''16] g''16^1[ a''16^2 g''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 g''16 a''16 g''16 a''16] |  % 25
\noBreak
b''16^3[ a''16^2 b''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 b''16 a''16 b''16 a''16] b''16[ a''16 b''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 b''16 a''16 b''16 a''16] |  % 26
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.74) (alignment-distances . (6.75)))
b''16^3[ c'''16^4 b''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 b''16 c'''16 b''16 c'''16] b''16[ c'''16 b''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 b''16 c'''16 b''16 c'''16] |  % 27
\noBreak
d'''16^5[ c'''16^4 d'''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 d'''16 c'''16 d'''16 c'''16^1] d'''16^2[ c'''16 d'''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 d'''16 c'''16 d'''16 c'''16] |  % 28
\noBreak
d'''16^2[ e'''16^3 d'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 d'''16 e'''16 d'''16 e'''16] d'''16[ e'''16 d'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 d'''16 e'''16 d'''16 e'''16] |  % 29
\noBreak
\ottava #1 \set Staff.ottavation = "8" f'''16^4[ e'''16^3 f'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 f'''16 e'''16 f'''16 e'''16] f'''16[ e'''16 f'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 f'''16 e'''16 f'''16 e'''16] |  % 30
\noBreak
f'''16^4[ g'''16^5 f'''16 \set stemRightBeamCount = 1 g'''16 \set stemLeftBeamCount = 1 f'''16 g'''16 f'''16 g'''16] f'''16[ g'''16 f'''16 \set stemRightBeamCount = 1 g'''16 \set stemLeftBeamCount = 1 f'''16 g'''16 f'''16 g'''16] |  % 31
\pageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.34) (alignment-distances . (9.79)))
f'''16^4[ e'''16^3 f'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 f'''16 e'''16 f'''16 e'''16] f'''16[ e'''16 f'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 f'''16 e'''16 f'''16 e'''16] |  % 32
\noBreak
d'''16^2[ e'''16^3 d'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 d'''16 e'''16 d'''16 e'''16] d'''16[ e'''16 d'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 d'''16 e'''16 d'''16 e'''16] |  % 33
\noBreak
\ottava #0 d'''16^2[ c'''16^1 d'''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 d'''16 c'''16 d'''16 c'''16] d'''16^5[ c'''16^4 d'''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 d'''16 c'''16 d'''16 c'''16] |  % 34
\noBreak
b''16^3[ c'''16^4 b''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 b''16 c'''16 b''16 c'''16] b''16[ c'''16 b''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 b''16 c'''16 b''16 c'''16] |  % 35
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.48) (alignment-distances . (9.18)))
b''16^3[ a''16^2 b''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 b''16 a''16 b''16 a''16] b''16[ a''16 b''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 b''16 a''16 b''16 a''16] |  % 36
\noBreak
g''16^1[ a''16^2 g''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 g''16 a''16 g''16 a''16^5] g''16^4[ a''16 g''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 g''16 a''16 g''16 a''16] |  % 37
\noBreak
g''16^4[ f''16^3 g''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 g''16 f''16 g''16 f''16] g''16[ f''16 g''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 g''16 f''16 g''16 f''16] |  % 38
\noBreak
e''16^2[ f''16^3 e''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 e''16 f''16 e''16 f''16] e''16[ f''16 e''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 e''16 f''16 e''16 f''16] |  % 39
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.43) (alignment-distances . (9.63)))
e''16^2[ d''16^1 e''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 e''16 d''16 e''16 d''16] e''16^5[ d''16^4 e''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 e''16 d''16 e''16 d''16] |  % 40
\noBreak
c''16^3[ d''16^4 c''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 c''16 d''16 c''16 d''16] c''16[ d''16 c''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 c''16 d''16 c''16 d''16] |  % 41
\noBreak
c''16^3[ b'16^2 c''16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 c''16 b'16 c''16 b'16] c''16[ b'16 c''16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 c''16 b'16 c''16 b'16] |  % 42
\noBreak
a'16^1[ b'16^2 a'16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 a'16 b'16 a'16 b'16^5] a'16^4[ b'16 a'16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 a'16 b'16 a'16 b'16] |  % 43
\noBreak
a'16^4[ g'16^3 a'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 a'16 g'16 a'16 g'16] a'16[ g'16 a'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 a'16 g'16 a'16 g'16] |  % 44
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.17) (alignment-distances . (8.04)))
f'16^2[ g'16^3 f'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 f'16 g'16 f'16 g'16] f'16[ g'16 f'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 f'16 g'16 f'16 g'16] |  % 45
\noBreak
f'16^2[ e'16^1 f'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 f'16 e'16 f'16 e'16] f'16^5[ e'16^4 f'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 f'16 e'16 f'16 e'16] |  % 46
\noBreak
d'16^3[ e'16^4 d'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 d'16 e'16 d'16 e'16] d'16[ e'16 d'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 d'16 e'16 d'16 e'16] |  % 47
\noBreak
d'16^3[ c'16^2 d'16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 d'16 c'16 d'16 c'16] d'16[ c'16 d'16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 d'16 c'16 d'16 c'16] |  % 48
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.73) (alignment-distances . (9.48)))
\change Staff = "lower" b16^1[ c'16^2 b16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 b16 c'16 b16 c'16^5] b16^4[ c'16 b16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 b16 c'16 b16 c'16] |  % 49
\noBreak
b16^4[ a16^3 b16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 b16 a16 b16 a16] b16[ a16 b16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 b16 a16 b16 a16] |  % 50
\noBreak
g16^2[ a16^3 g16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 g16 a16 g16 a16] g16[ a16 g16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 g16 a16 g16 a16] |  % 51
\noBreak
g16^2[ f16^1 g16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 g16 f16 g16 f16] g16^5[ f16^4 g16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 g16 f16 g16 f16] |  % 52
\noBreak
e16^3[ f16^4 e16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 e16 f16 e16 f16] e16[ f16 e16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 e16 f16 e16 f16] |  % 53
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.27) (alignment-distances . (8.69)))
e16^3^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(24.2 . 11.4) \fontsize #0.85 "It is of interest to note that Mozart used this exercise for the study of the trill."[ d16^2 e16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 d16 e16 d16] e16[ d16 e16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 d16 e16 d16] \bar ":|.|:" |  % 54
\noBreak
c16^1[ d16^2 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] c16^1[ d16^3 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] |  % 55
\noBreak
c16^2[ d16^3 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] c16^2[ d16^4 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] |  % 56
\noBreak
c16^3[ d16^4 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] c16^3[ d16^5 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] |  % 57
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.75) (alignment-distances . (8.82)))
c16^4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(73.75 . 11.4) \fontsize #1.4 "Thalberg’s trill."[ d16^5 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] c16^3[ d16^5 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] |  % 58
\noBreak
c16^3[ d16^4 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] c16^2[ d16^4 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] |  % 59
\noBreak
c16^2[ d16^3 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] c16^1[ d16^3 c16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 c16 d16 c16 d16] |  % 60
\noBreak
c16^2[ d16^3 c16^1 \set stemRightBeamCount = 1 d16^3 \set stemLeftBeamCount = 1 c16^2 d16^3 c16^1 d16^3] c16^2[ d16^3 c16^1 \set stemRightBeamCount = 1 d16^3 \set stemLeftBeamCount = 1 c16^2 d16^3 c16^1 d16^3] \bar ":|." |  % 61
\noBreak
\change Staff = "lower" c1^2 \bar "|."
}

leftXLVI = {
\change Staff = "lower" c,16_5[ d,16_4 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] c,16[ d,16 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] |  % 1
\noBreak
e,16_3[ d,16_4 e,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 e,16 d,16 e,16 d,16] e,16[ d,16 e,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 e,16 d,16 e,16 d,16] |  % 2
\noBreak
e,16_3[ f,16_2 e,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 e,16 f,16 e,16 f,16] e,16[ f,16 e,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 e,16 f,16 e,16 f,16] |  % 3
\noBreak
g,16_1[ f,16_2 g,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 g,16 f,16 g,16 f,16] g,16[ f,16 g,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 g,16 f,16 g,16 f,16] |  % 4
\break \noPageBreak
e,16_3[ f,16_2 e,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 e,16 f,16 e,16 f,16] e,16[ f,16 e,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 e,16 f,16 e,16 f,16] |  % 5
\noBreak
e,16_3[ d,16_4 e,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 e,16 d,16 e,16 d,16] e,16[ d,16 e,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 e,16 d,16 e,16 d,16] \bar ":|.|:" |  % 6
\noBreak
c,16_5[ d,16_4 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] c,16[ d,16 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] |  % 7
\noBreak
e,16_3[ d,16_4 e,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 e,16 d,16 e,16 d,16] e,16[ d,16 e,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 e,16 d,16 e,16 d,16] |  % 8
\noBreak
e,16_3[ f,16_2 e,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 e,16 f,16 e,16 f,16] e,16[ f,16 e,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 e,16 f,16 e,16 f,16] |  % 9
\break \noPageBreak
g,16_1[ f,16_2 g,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 g,16 f,16 g,16 f,16_5] g,16_4[ f,16 g,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 g,16 f,16 g,16 f,16] |  % 10
\noBreak
g,16_4[ a,16_3 g,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 g,16 a,16 g,16 a,16] g,16[ a,16 g,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 g,16 a,16 g,16 a,16] |  % 11
\noBreak
b,16_2[ a,16_3 b,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 b,16 a,16 b,16 a,16] b,16[ a,16 b,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 b,16 a,16 b,16 a,16] |  % 12
\noBreak
b,16_2[ c16_1 b,16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 b,16 c16 b,16 c16] b,16_5[ c16_4 b,16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 b,16 c16 b,16 c16] |  % 13
\break \noPageBreak
d16-\tweak extra-offset #'(0 . -1.2) ^3[ c16-\tweak extra-offset #'(0 . -1.6) ^4 d16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 d16 c16 d16 c16] d16[ c16 d16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 d16 c16 d16 c16] |  % 14
\noBreak
d16-\tweak extra-offset #'(0 . -1.2) ^3[ e16-\tweak extra-offset #'(0 . -0.9) ^2 d16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 d16 e16 d16 e16] d16[ e16 d16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 d16 e16 d16 e16] |  % 15
\noBreak
f16^1[ e16^2 f16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 f16 e16 f16 e16^5] f16^4[ e16 f16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 f16 e16 f16 e16] |  % 16
\noBreak
f16^4[ g16^3 f16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 f16 g16 f16 g16] f16[ g16 f16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 f16 g16 f16 g16] |  % 17
\noBreak
a16^2[ g16^3 a16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 a16 g16 a16 g16] a16[ g16 a16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 a16 g16 a16 g16] |  % 18
\break \noPageBreak
a16^2[ b16^1 a16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 a16 b16 a16 b16] a16^5[ b16^4 a16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 a16 b16 a16 b16] |  % 19
\noBreak
c'16^3[ b16^4 c'16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 c'16 b16 c'16 b16] c'16[ b16 c'16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 c'16 b16 c'16 b16] |  % 20
\noBreak
\change Staff = "upper" c'16_3[ d'16_2 c'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 c'16 d'16 c'16 d'16] c'16[ d'16 c'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 c'16 d'16 c'16 d'16] |  % 21
\noBreak
e'16_1[ d'16_2 e'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 e'16 d'16 e'16 d'16_5] e'16_4[ d'16 e'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 e'16 d'16 e'16 d'16] |  % 22
\break \noPageBreak
e'16_4[ f'16_3 e'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 e'16 f'16 e'16 f'16] e'16[ f'16 e'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 e'16 f'16 e'16 f'16] |  % 23
\noBreak
g'16_2[ f'16_3 g'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 g'16 f'16 g'16 f'16] g'16[ f'16 g'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 g'16 f'16 g'16 f'16] |  % 24
\noBreak
g'16_2[ a'16_1 g'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 g'16 a'16 g'16 a'16] g'16_5[ a'16_4 g'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 g'16 a'16 g'16 a'16] |  % 25
\noBreak
b'16_3[ a'16_4 b'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 b'16 a'16 b'16 a'16] b'16[ a'16 b'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 b'16 a'16 b'16 a'16] |  % 26
\break \noPageBreak
b'16_3[ c''16_2 b'16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 b'16 c''16 b'16 c''16] b'16[ c''16 b'16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 b'16 c''16 b'16 c''16] |  % 27
\noBreak
d''16_1[ c''16_2 d''16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 d''16 c''16 d''16 c''16_5] d''16_4[ c''16 d''16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 d''16 c''16 d''16 c''16] |  % 28
\noBreak
d''16_4[ e''16_3 d''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 d''16 e''16 d''16 e''16] d''16[ e''16 d''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 d''16 e''16 d''16 e''16] |  % 29
\noBreak
f''16_2[ e''16_3 f''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 f''16 e''16 f''16 e''16] f''16[ e''16 f''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 f''16 e''16 f''16 e''16] |  % 30
\noBreak
f''16_2[ g''16_1 f''16 \set stemRightBeamCount = 1 g''16 \set stemLeftBeamCount = 1 f''16 g''16 f''16 g''16] f''16[ g''16 f''16 \set stemRightBeamCount = 1 g''16 \set stemLeftBeamCount = 1 f''16 g''16 f''16 g''16] |  % 31
\pageBreak
f''16_2[ e''16_3 f''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 f''16 e''16 f''16 e''16] f''16[ e''16 f''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 f''16 e''16 f''16 e''16] |  % 32
\noBreak
d''16_4[ e''16_3 d''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 d''16 e''16 d''16 e''16] d''16[ e''16 d''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 d''16 e''16 d''16 e''16] |  % 33
\noBreak
d''16_4[ c''16_5 d''16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 d''16 c''16 d''16 c''16] d''16_1[ c''16_2 d''16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 d''16 c''16 d''16 c''16] |  % 34
\noBreak
b'16_3[ c''16_2 b'16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 b'16 c''16 b'16 c''16] b'16[ c''16 b'16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 b'16 c''16 b'16 c''16] |  % 35
\break \noPageBreak
b'16_3[ a'16_4 b'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 b'16 a'16 b'16 a'16] b'16[ a'16 b'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 b'16 a'16 b'16 a'16] |  % 36
\noBreak
g'16_5[ a'16_4 g'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 g'16 a'16 g'16 a'16_1] g'16_2[ a'16 g'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 g'16 a'16 g'16 a'16] |  % 37
\noBreak
g'16_2[ f'16_3 g'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 g'16 f'16 g'16 f'16] g'16[ f'16 g'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 g'16 f'16 g'16 f'16] |  % 38
\noBreak
e'16_4[ f'16_3 e'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 e'16 f'16 e'16 f'16] e'16[ f'16 e'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 e'16 f'16 e'16 f'16] |  % 39
\break \noPageBreak
e'16_4[ d'16_5 e'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 e'16 d'16 e'16 d'16] e'16_1[ d'16_2 e'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 e'16 d'16 e'16 d'16] |  % 40
\noBreak
c'16_3[ d'16_2 c'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 c'16 d'16 c'16 d'16] c'16[ d'16 c'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 c'16 d'16 c'16 d'16] |  % 41
\noBreak
\change Staff = "lower" c'16^3[ b16^4 c'16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 c'16 b16 c'16 b16] c'16[ b16 c'16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 c'16 b16 c'16 b16] |  % 42
\noBreak
a16^5[ b16^4 a16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 a16 b16 a16 b16^1] a16^2[ b16 a16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 a16 b16 a16 b16] |  % 43
\noBreak
a16^2[ g16^3 a16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 a16 g16 a16 g16] a16[ g16 a16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 a16 g16 a16 g16] |  % 44
\break \noPageBreak
f16^4[ g16^3 f16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 f16 g16 f16 g16] f16[ g16 f16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 f16 g16 f16 g16] |  % 45
\noBreak
f16^4[ e16^5 f16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 f16 e16 f16 e16] f16^1[ e16^2 f16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 f16 e16 f16 e16] |  % 46
\noBreak
d16^3[ e16^2 d16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 d16 e16 d16 e16] d16[ e16 d16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 d16 e16 d16 e16] |  % 47
\noBreak
d16^3[ c16^4 d16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 d16 c16 d16 c16] d16[ c16 d16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 d16 c16 d16 c16] |  % 48
\break \noPageBreak
b,16_5[ c16_4 b,16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 b,16 c16 b,16 c16_1] b,16_2[ c16 b,16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 b,16 c16 b,16 c16] |  % 49
\noBreak
b,16_2[ a,16_3 b,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 b,16 a,16 b,16 a,16] b,16[ a,16 b,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 b,16 a,16 b,16 a,16] |  % 50
\noBreak
g,16_4[ a,16_3 g,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 g,16 a,16 g,16 a,16] g,16[ a,16 g,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 g,16 a,16 g,16 a,16] |  % 51
\noBreak
g,16_4[ f,16_5 g,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 g,16 f,16 g,16 f,16] g,16_1[ f,16_2 g,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 g,16 f,16 g,16 f,16] |  % 52
\noBreak
e,16_3[ f,16_2 e,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 e,16 f,16 e,16 f,16] e,16[ f,16 e,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 e,16 f,16 e,16 f,16] |  % 53
\break \noPageBreak
e,16_3[ d,16_4 e,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 e,16 d,16 e,16 d,16] e,16[ d,16 e,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 e,16 d,16 e,16 d,16] \bar ":|.|:" |  % 54
\noBreak
c,16_5[ d,16_1 c,16_2 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] c,16_3[ d,16_1 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] |  % 55
\noBreak
c,16_3[ d,16_2 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] c,16_4[ d,16_2 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] |  % 56
\noBreak
c,16_4[ d,16_3 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] c,16_5[ d,16_3 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] |  % 57
\break \noPageBreak
c,16-\tweak extra-offset #'(0.8 . 0) _5[ d,16-\tweak extra-offset #'(0.6 . 0) _4 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] c,16_5[ d,16_3 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] |  % 58
\noBreak
c,16_4[ d,16_3 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] c,16_4[ d,16_2 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] |  % 59
\noBreak
c,16_3[ d,16_2 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] c,16_3[ d,16_1 c,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 c,16 d,16 c,16 d,16] |  % 60
\noBreak
c,16_3[ d,16_2 c,16_3 \set stemRightBeamCount = 1 d,16_1 \set stemLeftBeamCount = 1 c,16_3 d,16_2 c,16_3 d,16_1] c,16_3[ d,16_2 c,16_3 \set stemRightBeamCount = 1 d,16_1 \set stemLeftBeamCount = 1 c,16_3 d,16_2 c,16_3 d,16_1] \bar ":|." |  % 61
\noBreak
c,1_3
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "46."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        \rightXLVI
      }
      \new Voice { \voiceTwo \leftXLVI }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      s1*6 \time 4/4 s1*56

    }
  >>
  \layout {
    indent = 16.2\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 47 -----
\markup \vspace #0.9
\noPageBreak
\markup \fill-line { \fontsize #3.2 "Notes repeated in groups of four." }
\noPageBreak
\euterpes-space "0.90"
\markup \line { \hspace #3 \override #'(line-width . 111.8) \justify-line { "Lift" "the" "fingers" "high" "and" "with" "precision" "throughout" "this" "exercise," "without" "raising" "hand" "or" "wrist." "When" } }
\noPageBreak
\euterpes-space "-0.20"
\markup \line { "the first line is mastered, and not before, take up the rest of the exercise." }
\noPageBreak
\euterpes-space "0.00"

rightXLVII = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.13) (alignment-distances . (9.94)))
\stemUp \change Staff = "lower" c16^4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.1 . 11.8) \fontsize #-1.9 \normal-text "(M.M. ♩ = 60 to 120)"[ c16^3 c16^2 \set stemRightBeamCount = 1 c16^1 \set stemLeftBeamCount = 1 c16^4 c16^3 c16^2 c16^1] \stemUp c16^4[ c16 c16-\tweak extra-offset #'(-2.6 . 0) ^\markup \raise #1.6 \italic \fontsize #0 "simile" \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16^4 c16 c16 c16] | % 1
\noBreak
\stemUp c16^4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16^4 c16 c16 c16] \stemUp c16^4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16^4 c16 c16 c16] | % 2
\noBreak
\stemUp c16^4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16^4 c16 c16 c16] \stemUp c16^4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16^4 c16 c16 c16] | % 3
\noBreak
\stemUp c16^4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16^4 c16 c16 c16] \stemUp c16^4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16^4 c16 c16 c16] \bar ":|.|:" | % 4
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.50) (alignment-distances . (9.33)))
\stemUp c16^4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16^4 c16 c16 c16] \stemUp d16^4[ d16 d16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 d16^4 d16 d16 d16] | % 5
\noBreak
\stemUp e16^4[ e16 e16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 e16^4 e16 e16 e16] \stemUp f16^4[ f16 f16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 f16^4 f16 f16 f16] | % 6
\noBreak
\stemUp g16^4[ g16 g16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 g16^4 g16 g16 g16] \stemUp a16^4[ a16 a16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 a16^4 a16 a16 a16] | % 7
\noBreak
\stemUp b16^4[ b16 b16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 b16^4 b16 b16 b16] \stemUp c'16^4[ c'16 c'16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 c'16^4 c'16 c'16 c'16] | % 8
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.35) (alignment-distances . (9.79)))
\stemUp \change Staff = "upper" d'16_4[ d'16 d'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 d'16_4 d'16 d'16 d'16] \stemUp e'16_4[ e'16 e'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 e'16_4 e'16 e'16 e'16] | % 9
\noBreak
\stemUp f'16_4[ f'16 f'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 f'16_4 f'16 f'16 f'16] \stemUp g'16_4[ g'16 g'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 g'16_4 g'16 g'16 g'16] | % 10
\noBreak
\stemUp a'16_4[ a'16 a'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 a'16_4 a'16 a'16 a'16] \stemUp b'16_4[ b'16 b'16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 b'16_4 b'16 b'16 b'16] | % 11
\noBreak
\stemUp c''16^4[ c''16 c''16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 c''16^4 c''16 c''16 c''16] \stemUp d''16^4[ d''16 d''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 d''16^4 d''16 d''16 d''16] | % 12
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.44) (alignment-distances . (9.59)))
\stemUp e''16^4[ e''16 e''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 e''16^4 e''16 e''16 e''16] \stemUp f''16^4[ f''16 f''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 f''16^4 f''16 f''16 f''16] | % 13
\noBreak
\stemUp g''16^4[ g''16 g''16 \set stemRightBeamCount = 1 g''16 \set stemLeftBeamCount = 1 g''16^4 g''16 g''16 g''16] \stemUp a''16^4[ a''16 a''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 a''16^4 a''16 a''16 a''16] | % 14
\noBreak
\stemUp b''16^4[ b''16 b''16 \set stemRightBeamCount = 1 b''16 \set stemLeftBeamCount = 1 e'''16^4 e'''16 e'''16 e'''16] \stemUp d'''16^4[ d'''16 d'''16 \set stemRightBeamCount = 1 d'''16 \set stemLeftBeamCount = 1 a''16^4 a''16 a''16 a''16] | % 15
\noBreak
\stemUp g''16^4[ g''16 g''16 \set stemRightBeamCount = 1 g''16 \set stemLeftBeamCount = 1 c'''16^4 c'''16 c'''16 c'''16] \stemUp b''16^4[ b''16 b''16 \set stemRightBeamCount = 1 b''16 \set stemLeftBeamCount = 1 f''16^4 f''16 f''16 f''16] | % 16
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.71) (alignment-distances . (8.79)))
\stemDown e''16^4[ e''16 e''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 a''16^4 a''16 a''16 a''16] \stemDown g''16^4[ g''16 g''16 \set stemRightBeamCount = 1 g''16 \set stemLeftBeamCount = 1 d''16^4 d''16 d''16 d''16] | % 17
\noBreak
\stemDown c''16^4[ c''16 c''16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 f''16^4 f''16 f''16 f''16] \stemDown e''16^4[ e''16 e''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 b'16^4 b'16 b'16 b'16] | % 18
\noBreak
\stemDown a'16^4[ a'16 a'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 d''16^4 d''16 d''16 d''16] \stemUp c''16^4[ c''16 c''16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 g'16^4 g'16 g'16 g'16] | % 19
\noBreak
\stemUp f'16^4[ f'16 f'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 b'16^4 b'16 b'16 b'16] \stemUp a'16^4[ a'16 a'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 e'16^4 e'16 e'16 e'16] | % 20
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.13) (alignment-distances . (9.29)))
\stemUp d'16^4[ d'16 d'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 g'16^4 g'16 g'16 g'16] \stemUp f'16^4[ f'16 f'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 c'16^4 c'16 c'16 c'16] | % 21
\noBreak
\stemUp b16^4[ b16 b16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 e'16^4 e'16 e'16 e'16] \stemUp \once \override Beam.positions = #'(0.5 . 0.5) d'16^4[ d'16 d'16 \set stemRightBeamCount = 1 d'16 \change Staff = "lower" \set stemLeftBeamCount = 1 a16^4 a16 a16 a16] | % 22
\noBreak
\stemUp g16^4[ g16 g16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 c'16^4 c'16 c'16 c'16] \stemUp b16^4[ b16 b16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 f16^4 f16 f16 f16] | % 23
\noBreak
\stemUp e16^4[ e16 e16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 a16^4 a16 a16 a16] \stemUp g16^4[ g16 g16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 e16^4 e16 e16 e16] \bar ":|." | % 24
\noBreak
\change Staff = "lower" \stemUp c1^2 \bar "|."
}

leftXLVII = {
\stemDown \change Staff = "lower" c,16_4[ c,16_3 c,16_2 \set stemRightBeamCount = 1 c,16_1 \set stemLeftBeamCount = 1 c,16_4 c,16_3 c,16_2 c,16_1] \stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] | % 1
\noBreak
\stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] \stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] | % 2
\noBreak
\stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] \stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] | % 3
\noBreak
\stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] \stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] \bar ":|.|:" | % 4
\break \noPageBreak
\stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] \stemDown d,16_4[ d,16 d,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 d,16_4 d,16 d,16 d,16] | % 5
\noBreak
\stemDown e,16_4[ e,16 e,16 \set stemRightBeamCount = 1 e,16 \set stemLeftBeamCount = 1 e,16_4 e,16 e,16 e,16] \stemDown f,16_4[ f,16 f,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 f,16_4 f,16 f,16 f,16] | % 6
\noBreak
\stemDown g,16_4[ g,16 g,16 \set stemRightBeamCount = 1 g,16 \set stemLeftBeamCount = 1 g,16_4 g,16 g,16 g,16] \stemDown a,16_4[ a,16 a,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 a,16_4 a,16 a,16 a,16] | % 7
\noBreak
\stemDown b,16_4[ b,16 b,16 \set stemRightBeamCount = 1 b,16 \set stemLeftBeamCount = 1 b,16_4 b,16 b,16 b,16] \stemDown c16_4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16_4 c16 c16 c16] | % 8
\break \noPageBreak
\stemDown d16^4[ d16 d16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 d16^4 d16 d16 d16] \stemDown e16^4[ e16 e16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 e16^4 e16 e16 e16] | % 9
\noBreak
\stemDown f16^4[ f16 f16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 f16^4 f16 f16 f16] \stemDown g16^4[ g16 g16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 g16^4 g16 g16 g16] | % 10
\noBreak
\stemDown a16^4[ a16 a16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 a16^4 a16 a16 a16] \stemDown b16^4[ b16 b16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 b16^4 b16 b16 b16] | % 11
\noBreak
\stemDown \change Staff = "upper" c'16_4[ c'16 c'16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 c'16_4 c'16 c'16 c'16] \stemDown d'16_4[ d'16 d'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 d'16_4 d'16 d'16 d'16] | % 12
\break \noPageBreak
\stemDown e'16_4[ e'16 e'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 e'16_4 e'16 e'16 e'16] \stemDown f'16_4[ f'16 f'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 f'16_4 f'16 f'16 f'16] | % 13
\noBreak
\stemDown g'16_4[ g'16 g'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 g'16_4 g'16 g'16 g'16] \stemDown a'16_4[ a'16 a'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 a'16_4 a'16 a'16 a'16] | % 14
\noBreak
\stemDown g'16_4[ g'16 g'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 g'16_4 g'16 g'16 g'16] \stemDown f'16_4[ f'16 f'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 f'16_4 f'16 f'16 f'16] | % 15
\noBreak
\stemDown e'16_4[ e'16 e'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 e'16_4 e'16 e'16 e'16] \stemDown d'16_4[ d'16 d'16 \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 d'16_4 d'16 d'16 d'16] | % 16
\break \noPageBreak
\stemDown \change Staff = "lower" c'16^4[ c'16 c'16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 c'16^4 c'16 c'16 c'16] \stemDown b16^4[ b16 b16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 b16^4 b16 b16 b16] | % 17
\noBreak
\stemDown a16^4[ a16 a16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 a16^4 a16 a16 a16] \stemDown g16^4[ g16 g16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 g16^4 g16 g16 g16] | % 18
\noBreak
\stemDown f16^4[ f16 f16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 f16^4 f16 f16 f16] \stemDown e16^4[ e16 e16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 e16^4 e16 e16 e16] | % 19
\noBreak
\stemDown d16^4[ d16 d16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 d16^4 d16 d16 d16] \stemUp c16_4[ c16 c16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 c16_4 c16 c16 c16] | % 20
\break \noPageBreak
\stemUp b,16_4[ b,16 b,16 \set stemRightBeamCount = 1 b,16 \set stemLeftBeamCount = 1 b,16_4 b,16 b,16 b,16] \stemUp a,16_4[ a,16 a,16 \set stemRightBeamCount = 1 a,16 \set stemLeftBeamCount = 1 a,16_4 a,16 a,16 a,16] | % 21
\noBreak
\stemDown g,16-\tweak extra-offset #'(0 . -3.0) ^4[ g,16 g,16 \set stemRightBeamCount = 1 g,16 \set stemLeftBeamCount = 1 g,16-\tweak extra-offset #'(0 . -3.0) ^4 g,16 g,16 g,16] \stemDown f,16-\tweak extra-offset #'(0 . -3.5) ^4[ f,16 f,16 \set stemRightBeamCount = 1 f,16 \set stemLeftBeamCount = 1 f,16-\tweak extra-offset #'(0 . -3.5) ^4 f,16 f,16 f,16] | % 22
\noBreak
\stemDown e,16_4[ e,16 e,16 \set stemRightBeamCount = 1 e,16 \set stemLeftBeamCount = 1 e,16_4 e,16 e,16 e,16] \stemDown d,16_4[ d,16 d,16 \set stemRightBeamCount = 1 d,16 \set stemLeftBeamCount = 1 d,16_4 d,16 d,16 d,16] | % 23
\noBreak
\stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] \stemDown c,16_4[ c,16 c,16 \set stemRightBeamCount = 1 c,16 \set stemLeftBeamCount = 1 c,16_4 c,16 c,16 c,16] \bar ":|." | % 24
\noBreak
\change Staff = "lower" c,1_2
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "47."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \time 4/4 \voiceOne
        \rightXLVII
      }
      \new Voice { \voiceTwo \leftXLVII }
    >>
    \new Staff = "lower" {
      \clef bass \time 4/4
      s1*25
    }
  >>
  \layout {
    indent = 16.2\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 48 -----
\markup \vspace #1.57
\noPageBreak
\markup \fill-line { \fontsize #3.2 "Wrist - exercise." }
\noPageBreak
\euterpes-space "-1.0"
\markup \fill-line { \fontsize #1.75 "Detached Thirds and Sixths." }
\noPageBreak
\euterpes-space "0.25"
\markup \line { \hspace #3 \override #'(line-width . 111.8) \justify-line { "Lift" "the" "wrists" "well" "after" "each" "stroke," "holding" "the" "arms" "perfectly" "quiet;" "the" "wrist" "should" "be" "supple," } }
\noPageBreak
\euterpes-space "-0.42"
\markup \line { \override #'(line-width . 113.4) \justify-line { "and" "the" "fingers" "firm" "without" "stiffness." "Practise" "the" "first" "four" "measures" "until" "an" "easy" "wrist-movement" "is" } }
\noPageBreak
\euterpes-space "-0.42"
\markup \line { "obtained; then take up the rest of the exercise." }
\noPageBreak
\euterpes-space "0.0"


rightXLVIII = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.56) (alignment-distances . (9.16)))
\euterpes-bars "56.47 105.65"
\stemUp <c'^2 e'^4>16[^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.1 . 5.4) \fontsize #-1.9 \normal-text "(M.M. ♩ = 40 to 84)" <c'^2 e'^4>16 <c'^2 e'^4>16 \set stemRightBeamCount = 1 <c'^2 e'^4>16 \set stemLeftBeamCount = 1 <c' e'>16^\markup \italic "simile" <c' e'>16 <c' e'>16 <c' e'>16] \stemUp <d'^2 f'^4>16[ <d' f'>16 <d' f'>16 \set stemRightBeamCount = 1 <d' f'>16 \set stemLeftBeamCount = 1 <d' f'>16 <d' f'>16 <d' f'>16 <d' f'>16] | % p79 s1 b1
\noBreak
\stemUp <e'^2 g'^4>16[ <e' g'>16 <e' g'>16 \set stemRightBeamCount = 1 <e' g'>16 \set stemLeftBeamCount = 1 <e' g'>16 <e' g'>16 <e' g'>16 <e' g'>16] \stemUp <f'^2 a'^4>16[ <f' a'>16 <f' a'>16 \set stemRightBeamCount = 1 <f' a'>16 \set stemLeftBeamCount = 1 <f' a'>16 <f' a'>16 <f' a'>16 <f' a'>16] | % p79 s1 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.65) (alignment-distances . (9.21)))
\euterpes-bars "59.91 114.22"
\stemUp <e'^2 g'^4>16[ <e' g'>16 <e' g'>16 \set stemRightBeamCount = 1 <e' g'>16 \set stemLeftBeamCount = 1 <e' g'>16 <e' g'>16 <e' g'>16 <e' g'>16] \stemUp <f'^2 a'^4>16[ <f' a'>16 <f' a'>16 \set stemRightBeamCount = 1 <f' a'>16 \set stemLeftBeamCount = 1 <f' a'>16 <f' a'>16 <f' a'>16 <f' a'>16] | % p79 s2 b1
\noBreak
\stemUp <e'^2 g'^4>16[ <e' g'>16 <e' g'>16 \set stemRightBeamCount = 1 <e' g'>16 \set stemLeftBeamCount = 1 <e' g'>16 <e' g'>16 <e' g'>16 <e' g'>16] \stemUp <d'^2 f'^4>16[ <d' f'>16 <d' f'>16 \set stemRightBeamCount = 1 <d' f'>16 \set stemLeftBeamCount = 1 <d' f'>16 <d' f'>16 <d' f'>16 <d' f'>16] \bar ":|.|:" | % p79 s2 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.31) (alignment-distances . (9.42)))
\euterpes-bars "60.56 114.66"
\stemUp <c'^2 e'^4>16[ <d'^2 f'^4>16 <e' g'>16^\markup \italic "simile" \set stemRightBeamCount = 1 <f' a'>16 \set stemLeftBeamCount = 1 <g' b'>16 <a' c''>16 <b' d''>16 <c'' e''>16] \stemDown <d'' f''>16[ <e'' g''>16 <f'' a''>16 \set stemRightBeamCount = 1 <g'' b''>16 \ottava #1 \set Staff.ottavation = #"8" \set stemLeftBeamCount = 1 <a'' c'''>16 <b'' d'''>16 <c''' e'''>16 <d''' f'''>16] | % p79 s3 b1
\noBreak
\stemDown <e''' g'''>16[ <d''' f'''>16 <c''' e'''>16 \set stemRightBeamCount = 1 <b'' d'''>16 \ottava #0 \set stemLeftBeamCount = 1 <a'' c'''>16 <g'' b''>16 <f'' a''>16 <e'' g''>16] \stemUp <d'' f''>16[ <c'' e''>16 <b' d''>16 \set stemRightBeamCount = 1 <a' c''>16 \set stemLeftBeamCount = 1 <g' b'>16 <f' a'>16 <e' g'>16 <d' f'>16] | % p79 s3 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.59) (alignment-distances . (8.72)))
\euterpes-bars "58.10 114.83"
\stemUp <c' e'>16[ <d' f'>16 <e' g'>16 \set stemRightBeamCount = 1 <f' a'>16 \set stemLeftBeamCount = 1 <g' b'>16 <a' c''>16 <b' d''>16 <c'' e''>16] \stemUp <d'' f''>16[ <e'' g''>16 <f'' a''>16 \set stemRightBeamCount = 1 <g'' b''>16 \set stemLeftBeamCount = 1 <a'' c'''>16 <b'' d'''>16 \ottava #1 \set Staff.ottavation = #"8" <c''' e'''>16 <d''' f'''>16] | % p79 s4 b1
\noBreak
\stemUp <e''' g'''>16[ <d''' f'''>16 <c''' e'''>16 \set stemRightBeamCount = 1 <b'' d'''>16 \ottava #0 \set stemLeftBeamCount = 1 <a'' c'''>16 <g'' b''>16 <f'' a''>16 <e'' g''>16] \stemDown <d'' f''>16[ <e'' g''>16 <f'' a''>16 \set stemRightBeamCount = 1 <g'' b''>16 \set stemLeftBeamCount = 1 <a'' c'''>16 <b'' d'''>16 <c''' e'''>16 <d''' f'''>16] | % p79 s4 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.85) (alignment-distances . (8.70)))
\euterpes-bars "60.95 114.74"
\stemDown <e''' g'''>16[ <d''' f'''>16 <c''' e'''>16 \set stemRightBeamCount = 1 <b'' d'''>16 \set stemLeftBeamCount = 1 <a'' c'''>16 <g'' b''>16 <f'' a''>16 <e'' g''>16] \stemDown <d'' f''>16[ <e'' g''>16 <f'' a''>16 \set stemRightBeamCount = 1 <g'' b''>16 \set stemLeftBeamCount = 1 <a'' c'''>16 <b'' d'''>16 <c''' e'''>16 <d''' f'''>16] | % p79 s5 b1
\noBreak
\stemDown <e''' g'''>16[ <d''' f'''>16 <c''' e'''>16 \set stemRightBeamCount = 1 <b'' d'''>16 \set stemLeftBeamCount = 1 <a'' c'''>16 <g'' b''>16 <f'' a''>16 <e'' g''>16] \stemUp <d'' f''>16[ <c'' e''>16 <b' d''>16 \set stemRightBeamCount = 1 <a' c''>16 \set stemLeftBeamCount = 1 <g' b'>16 <f' a'>16 <e' g'>16 <d' f'>16] | % p79 s5 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.33) (alignment-distances . (7.98)))
\euterpes-bars "60.00 114.61"
\stemUp <c' e'>16[ <d' f'>16 <e' g'>16 \set stemRightBeamCount = 1 <f' a'>16 \set stemLeftBeamCount = 1 <g' b'>16 <a' c''>16 <b' d''>16 <c'' e''>16] \stemUp <d'' f''>16[ <c'' e''>16 <b' d''>16 \set stemRightBeamCount = 1 <a' c''>16 \set stemLeftBeamCount = 1 <g' b'>16 <f' a'>16 <e' g'>16 <d' f'>16] | % p79 s6 b1
\noBreak
\stemUp <c' e'>16[ <b d'>16 \change Staff = "lower" <a c'>16 \set stemRightBeamCount = 1 <g b>16 \set stemLeftBeamCount = 1 <f a>16 <e g>16 <d f>16 <c e>16] \stemUp <b, d>16[ <c e>16 <d f>16 \set stemRightBeamCount = 1 <e g>16 \set stemLeftBeamCount = 1 <f a>16 <g b>16 <a c'>16 <b d'>16] \bar ":|." | % p79 s6 b2
}

leftXLVIII = {
\stemDown <c^4 e^2>16[ <c^4 e^2>16 <c^4 e^2>16 \set stemRightBeamCount = 1 <c^4 e^2>16 \set stemLeftBeamCount = 1 <c e>16^\markup \italic "simile" <c e>16 <c e>16 <c e>16] \stemDown <d^4 f^2>16[ <d f>16 <d f>16 \set stemRightBeamCount = 1 <d f>16 \set stemLeftBeamCount = 1 <d f>16 <d f>16 <d f>16 <d f>16] | % p79 s1 b1
\noBreak
\stemDown <e^4 g^2>16[ <e g>16 <e g>16 \set stemRightBeamCount = 1 <e g>16 \set stemLeftBeamCount = 1 <e g>16 <e g>16 <e g>16 <e g>16] \stemDown <f^4 a^2>16[ <f a>16 <f a>16 \set stemRightBeamCount = 1 <f a>16 \set stemLeftBeamCount = 1 <f a>16 <f a>16 <f a>16 <f a>16] | % p79 s1 b2
\break \noPageBreak
\stemDown <e^4 g^2>16[ <e g>16 <e g>16 \set stemRightBeamCount = 1 <e g>16 \set stemLeftBeamCount = 1 <e g>16 <e g>16 <e g>16 <e g>16] \stemDown <f^4 a^2>16[ <f a>16 <f a>16 \set stemRightBeamCount = 1 <f a>16 \set stemLeftBeamCount = 1 <f a>16 <f a>16 <f a>16 <f a>16] | % p79 s2 b1
\noBreak
\stemDown <e^4 g^2>16[ <e g>16 <e g>16 \set stemRightBeamCount = 1 <e g>16 \set stemLeftBeamCount = 1 <e g>16 <e g>16 <e g>16 <e g>16] \stemDown <d^4 f^2>16[ <d f>16 <d f>16 \set stemRightBeamCount = 1 <d f>16 \set stemLeftBeamCount = 1 <d f>16 <d f>16 <d f>16 <d f>16] | % p79 s2 b2
\break \noPageBreak
\stemDown <c^4 e^2>16[ <d^4 f^2>16 <e g>16^\markup \italic "simile" \set stemRightBeamCount = 1 <f a>16 \set stemLeftBeamCount = 1 <g b>16 <a c'>16 <b d'>16 <c' e'>16] \stemDown \clef treble <d' f'>16[ <e' g'>16 <f' a'>16 \set stemRightBeamCount = 1 <g' b'>16 \set stemLeftBeamCount = 1 <a' c''>16 <b' d''>16 <c'' e''>16 <d'' f''>16] | % p79 s3 b1
\noBreak
\stemDown <e'' g''>16[ <d'' f''>16 <c'' e''>16 \set stemRightBeamCount = 1 <b' d''>16 \set stemLeftBeamCount = 1 <a' c''>16 <g' b'>16 <f' a'>16 <e' g'>16] \stemDown \clef bass <d' f'>16[ <c' e'>16 <b d'>16 \set stemRightBeamCount = 1 <a c'>16 \set stemLeftBeamCount = 1 <g b>16 <f a>16 <e g>16 <d f>16] | % p79 s3 b2
\break \noPageBreak
\stemDown <c e>16[ <d f>16 <e g>16 \set stemRightBeamCount = 1 <f a>16 \set stemLeftBeamCount = 1 <g b>16 <a c'>16 <b d'>16 <c' e'>16] \stemDown <d' f'>16[ <c' e'>16 <b d'>16 \set stemRightBeamCount = 1 <a c'>16 \set stemLeftBeamCount = 1 <g b>16 <f a>16 <e g>16 <d f>16] | % p79 s4 b1
\noBreak
\stemDown <c e>16[ <d f>16 <e g>16 \set stemRightBeamCount = 1 <f a>16 \set stemLeftBeamCount = 1 <g b>16 <a c'>16 <b d'>16 <c' e'>16] \stemDown \clef treble <d' f'>16[ <e' g'>16 <f' a'>16 \set stemRightBeamCount = 1 <g' b'>16 \set stemLeftBeamCount = 1 <a' c''>16 <b' d''>16 <c'' e''>16 <d'' f''>16] | % p79 s4 b2
\break \noPageBreak
\stemDown <e'' g''>16[ <d'' f''>16 <c'' e''>16 \set stemRightBeamCount = 1 <b' d''>16 \set stemLeftBeamCount = 1 <a' c''>16 <g' b'>16 <f' a'>16 <e' g'>16] \stemDown \clef bass <d' f'>16[ <c' e'>16 <b d'>16 \set stemRightBeamCount = 1 <a c'>16 \set stemLeftBeamCount = 1 <g b>16 <f a>16 <e g>16 <d f>16] | % p79 s5 b1
\noBreak
\stemDown <c e>16[ <d f>16 <e g>16 \set stemRightBeamCount = 1 <f a>16 \set stemLeftBeamCount = 1 <g b>16 <a c'>16 <b d'>16 <c' e'>16] \stemDown <d' f'>16[ <c' e'>16 <b d'>16 \set stemRightBeamCount = 1 <a c'>16 \set stemLeftBeamCount = 1 <g b>16 <f a>16 <e g>16 <d f>16] | % p79 s5 b2
\break \noPageBreak
\stemUp <c e>16[ <b, d>16 <a, c>16 \set stemRightBeamCount = 1 <g, b,>16 \set stemLeftBeamCount = 1 <f, a,>16 <e, g,>16 <d, f,>16 <c, e,>16] \stemUp <b,, d,>16[ <c, e,>16 <d, f,>16 \set stemRightBeamCount = 1 <e, g,>16 \set stemLeftBeamCount = 1 <f, a,>16 <g, b,>16 <a, c>16 <b, d>16] | % p79 s6 b1
\noBreak
\stemDown <c e>16[ <b, d>16 <a, c>16 \set stemRightBeamCount = 1 <g, b,>16 \set stemLeftBeamCount = 1 <f, a,>16 <e, g,>16 <d, f,>16 <c, e,>16] \stemDown <b,, d,>16[ <c, e,>16 <d, f,>16 \set stemRightBeamCount = 1 <e, g,>16 \set stemLeftBeamCount = 1 <f, a,>16 <g, b,>16 <a, c>16 <b, d>16] | % p79 s6 b2
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "48."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" {
      \clef treble \time 4/4
      \rightXLVIII
    }
    \new Staff = "lower" {
      \clef bass \time 4/4
      \leftXLVIII
    }
  >>
  \layout {
    indent = 16.2\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\pageBreak

\markup \vspace #0.65
\noPageBreak
\markup \fill-line { \fontsize #1.6 "Detached   Sixths." }
\noPageBreak
\euterpes-space "-0.45"
\markup \line { \hspace #5 \fontsize #0.3 "Same remarks as for the thirds." }
\noPageBreak
\euterpes-space "0.0"


rightXLVIIIb = {
\set fingeringOrientations = #'(left)
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.31) (alignment-distances . (10.89)))
\euterpes-bars "56.34 106.21"
\stemUp <e'-1 c''-5>16[^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.1 . 4.35) \fontsize #-1.9 \normal-text "(M.M. ♩ = 40 to 84)" <e' c''>16 <e' c''>16 \set stemRightBeamCount = 1 <e' c''>16 \set stemLeftBeamCount = 1 <e' c''>16 <e' c''>16 <e' c''>16 <e' c''>16] \stemUp <f'-1 d''-5>16[ <f' d''>16 <f' d''>16 \set stemRightBeamCount = 1 <f' d''>16 \set stemLeftBeamCount = 1 <f' d''>16 <f' d''>16 <f' d''>16 <f' d''>16] | % p80 s1 b1
\noBreak
\stemDown <g'-\tweak extra-offset #'(0.3 . 0) -1 e''-\tweak extra-offset #'(0.3 . 0) -5>16[ <g' e''>16 <g' e''>16 \set stemRightBeamCount = 1 <g' e''>16 \set stemLeftBeamCount = 1 <g' e''>16 <g' e''>16 <g' e''>16 <g' e''>16] \stemDown <a'-1 f''-5>16[ <a' f''>16 <a' f''>16 \set stemRightBeamCount = 1 <a' f''>16 \set stemLeftBeamCount = 1 <a' f''>16 <a' f''>16 <a' f''>16 <a' f''>16] | % p80 s1 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.16) (alignment-distances . (10.98)))
\euterpes-bars "58.36 115.09"
\stemDown <g'-1 e''-5>16[ <g' e''>16 <g' e''>16 \set stemRightBeamCount = 1 <g' e''>16 \set stemLeftBeamCount = 1 <g' e''>16 <g' e''>16 <g' e''>16 <g' e''>16] \stemDown <a'-1 f''-5>16[ <a' f''>16 <a' f''>16 \set stemRightBeamCount = 1 <a' f''>16 \set stemLeftBeamCount = 1 <a' f''>16 <a' f''>16 <a' f''>16 <a' f''>16] | % p80 s2 b1
\noBreak
\stemDown <g'-\tweak extra-offset #'(0.3 . 0) -1 e''-\tweak extra-offset #'(0.3 . 0) -5>16[ <g' e''>16 <g' e''>16 \set stemRightBeamCount = 1 <g' e''>16 \set stemLeftBeamCount = 1 <g' e''>16 <g' e''>16 <g' e''>16 <g' e''>16] \stemUp <f' d''-5>16[ <f' d''>16 <f' d''>16 \set stemRightBeamCount = 1 <f' d''>16 \set stemLeftBeamCount = 1 <f' d''>16 <f' d''>16 <f' d''>16 <f' d''>16] \bar ":|.|:" | % p80 s2 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.77) (alignment-distances . (10.05)))
\euterpes-bars "60.95 115.52"
\stemUp <e'^1 c''^5>16[ <f'^1 d''^5>16 <g' e''>16^\markup \italic "simile" \set stemRightBeamCount = 1 <a' f''>16 \set stemLeftBeamCount = 1 <b' g''>16 <c'' a''>16 <d'' b''>16 <e'' c'''>16] \stemUp \ottava #1 \set Staff.ottavation = #"8" <f'' d'''>16[ <g'' e'''>16 <a'' f'''>16 \set stemRightBeamCount = 1 <b'' g'''>16 \set stemLeftBeamCount = 1 <c''' a'''>16 <d''' b'''>16 <e''' c''''>16 <f''' d''''>16] | % p80 s3 b1
\noBreak
\stemUp <g''' e''''>16[ <f''' d''''>16 <e''' c''''>16 \set stemRightBeamCount = 1 <d''' b'''>16 \set stemLeftBeamCount = 1 <c''' a'''>16 <b'' g'''>16 <a'' f'''>16 <g'' e'''>16] \stemUp \ottava #0 <f'' d'''>16[ <e'' c'''>16 <d'' b''>16 \set stemRightBeamCount = 1 <c'' a''>16 \set stemLeftBeamCount = 1 <b' g''>16 <a' f''>16 <g' e''>16 <f' d''>16] | % p80 s3 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.86) (alignment-distances . (8.90)))
\euterpes-bars "60.86 115.52"
\stemUp <e' c''>16[ <f' d''>16 <g' e''>16 \set stemRightBeamCount = 1 <a' f''>16 \set stemLeftBeamCount = 1 <b' g''>16 <c'' a''>16 <d'' b''>16 <e'' c'''>16] \stemUp \ottava #1 \set Staff.ottavation = #"8" <f'' d'''>16[ <g'' e'''>16 <a'' f'''>16 \set stemRightBeamCount = 1 <b'' g'''>16 \set stemLeftBeamCount = 1 <c''' a'''>16 <d''' b'''>16 <e''' c''''>16 <f''' d''''>16] | % p80 s4 b1
\noBreak
\stemUp <g''' e''''>16[ <f''' d''''>16 <e''' c''''>16 \set stemRightBeamCount = 1 <d''' b'''>16 \set stemLeftBeamCount = 1 <c''' a'''>16 <b'' g'''>16 <a'' f'''>16 <g'' e'''>16] \stemUp <f'' d'''>16[ <g'' e'''>16 <a'' f'''>16 \set stemRightBeamCount = 1 <b'' g'''>16 \set stemLeftBeamCount = 1 <c''' a'''>16 <d''' b'''>16 <e''' c''''>16 <f''' d''''>16] | % p80 s4 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.75) (alignment-distances . (8.43)))
\euterpes-bars "57.76 115.43"
\stemUp <g''' e''''>16[ <f''' d''''>16 <e''' c''''>16 \set stemRightBeamCount = 1 <d''' b'''>16 \set stemLeftBeamCount = 1 <c''' a'''>16 <b'' g'''>16 <a'' f'''>16 <g'' e'''>16] \stemUp <f'' d'''>16[ <g'' e'''>16 <a'' f'''>16 \set stemRightBeamCount = 1 <b'' g'''>16 \set stemLeftBeamCount = 1 <c''' a'''>16 <d''' b'''>16 <e''' c''''>16 <f''' d''''>16] | % p80 s5 b1
\noBreak
\stemUp <g''' e''''>16[ <f''' d''''>16 <e''' c''''>16 \set stemRightBeamCount = 1 <d''' b'''>16 \set stemLeftBeamCount = 1 <c''' a'''>16 <b'' g'''>16 <a'' f'''>16 <g'' e'''>16] \stemUp \ottava #0 <f'' d'''>16[ <e'' c'''>16 <d'' b''>16 \set stemRightBeamCount = 1 <c'' a''>16 \set stemLeftBeamCount = 1 <b' g''>16 <a' f''>16 <g' e''>16 <f' d''>16] | % p80 s5 b2
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.11) (alignment-distances . (8.59)))
\euterpes-bars "55.34 108.06 115.30"
\stemUp <e' c''>16[ <f' d''>16 <g' e''>16 \set stemRightBeamCount = 1 <a' f''>16 \set stemLeftBeamCount = 1 <b' g''>16 <c'' a''>16 <d'' b''>16 <e'' c'''>16] \stemUp <f'' d'''>16[ <e'' c'''>16 <d'' b''>16 \set stemRightBeamCount = 1 <c'' a''>16 \set stemLeftBeamCount = 1 <b' g''>16 <a' f''>16 <g' e''>16 <f' d''>16] | % p80 s6 b1
\noBreak
\stemUp <e' c''>16[ <d' b'>16 <c' a'>16 \set stemRightBeamCount = 1 <b g'>16 \set stemLeftBeamCount = 1 <a f'>16 <g e'>16 \change Staff = "lower" <f d'>16 <e c'>16] \stemUp <d b>16[ <e c'>16 <f d'>16 \set stemRightBeamCount = 1 <g e'>16 \change Staff = "upper" \set stemLeftBeamCount = 1 <a f'>16 <b g'>16 <c' a'>16 <d' b'>16] \bar ":|." | % p80 s6 b2
\noBreak
<e' c''>1 \bar "|." | % final bar
}

leftXLVIIIb = {
\set fingeringOrientations = #'(left)
\stemDown <e-5 c'-1>16[ <e c'>16 <e c'>16 \set stemRightBeamCount = 1 <e c'>16 \set stemLeftBeamCount = 1 <e c'>16 <e c'>16 <e c'>16 <e c'>16] \stemDown <f-5 d'-1>16[ <f d'>16 <f d'>16 \set stemRightBeamCount = 1 <f d'>16 \set stemLeftBeamCount = 1 <f d'>16 <f d'>16 <f d'>16 <f d'>16] | % p80 s1 b1
\noBreak
\stemDown <g-\tweak extra-offset #'(0.3 . 0) -5 e'-\tweak extra-offset #'(0.3 . 0) -1>16[ <g e'>16 <g e'>16 \set stemRightBeamCount = 1 <g e'>16 \set stemLeftBeamCount = 1 <g e'>16 <g e'>16 <g e'>16 <g e'>16] \stemDown <a-5 f'-1>16[ <a f'>16 <a f'>16 \set stemRightBeamCount = 1 <a f'>16 \set stemLeftBeamCount = 1 <a f'>16 <a f'>16 <a f'>16 <a f'>16] | % p80 s1 b2
\break \noPageBreak
\stemDown <g-5 e'-1>16[ <g e'>16 <g e'>16 \set stemRightBeamCount = 1 <g e'>16 \set stemLeftBeamCount = 1 <g e'>16 <g e'>16 <g e'>16 <g e'>16] \stemDown <a-5 f'-1>16[ <a f'>16 <a f'>16 \set stemRightBeamCount = 1 <a f'>16 \set stemLeftBeamCount = 1 <a f'>16 <a f'>16 <a f'>16 <a f'>16] | % p80 s2 b1
\noBreak
\stemDown <g-\tweak extra-offset #'(0.3 . 0) -5 e'-\tweak extra-offset #'(0.3 . 0) -1>16[ <g e'>16 <g e'>16 \set stemRightBeamCount = 1 <g e'>16 \set stemLeftBeamCount = 1 <g e'>16 <g e'>16 <g e'>16 <g e'>16] \stemDown <f-5 d'>16[ <f d'>16 <f d'>16 \set stemRightBeamCount = 1 <f d'>16 \set stemLeftBeamCount = 1 <f d'>16 <f d'>16 <f d'>16 <f d'>16] | % p80 s2 b2
\break \noPageBreak
\stemDown <e^5 c'^1>16[ <f^5 d'^1>16 <g e'>16^\markup \italic "simile" \set stemRightBeamCount = 1 <a f'>16 \clef treble \set stemLeftBeamCount = 1 <b g'>16 <c' a'>16 <d' b'>16 <e' c''>16] \stemDown <f' d''>16[ <g' e''>16 <a' f''>16 \set stemRightBeamCount = 1 <b' g''>16 \set stemLeftBeamCount = 1 <c'' a''>16 <d'' b''>16 <e'' c'''>16 <f'' d'''>16] | % p80 s3 b1
\noBreak
\stemDown <g'' e'''>16[ <f'' d'''>16 <e'' c'''>16 \set stemRightBeamCount = 1 <d'' b''>16 \set stemLeftBeamCount = 1 <c'' a''>16 <b' g''>16 <a' f''>16 <g' e''>16] \stemDown <f' d''>16[ <e' c''>16 <d' b'>16 \set stemRightBeamCount = 1 <c' a'>16 \set stemLeftBeamCount = 1 <b g'>16 <a f'>16 \clef bass <g e'>16 <f d'>16] | % p80 s3 b2
\break \noPageBreak
\stemDown <e c'>16[ <f d'>16 <g e'>16 \set stemRightBeamCount = 1 <a f'>16 \clef treble \set stemLeftBeamCount = 1 <b g'>16 <c' a'>16 <d' b'>16 <e' c''>16] \stemDown <f' d''>16[ <e' c''>16 <d' b'>16 \set stemRightBeamCount = 1 <c' a'>16 \set stemLeftBeamCount = 1 <b g'>16 <a f'>16 \clef bass <g e'>16 <f d'>16] | % p80 s4 b1
\noBreak
\stemDown <e c'>16[ <f d'>16 <g e'>16 \set stemRightBeamCount = 1 <a f'>16 \clef treble \set stemLeftBeamCount = 1 <b g'>16 <c' a'>16 <d' b'>16 <e' c''>16] \stemDown <f' d''>16[ <g' e''>16 <a' f''>16 \set stemRightBeamCount = 1 <b' g''>16 \set stemLeftBeamCount = 1 <c'' a''>16 <d'' b''>16 <e'' c'''>16 <f'' d'''>16] | % p80 s4 b2
\break \noPageBreak
\stemDown <g'' e'''>16[ <f'' d'''>16 <e'' c'''>16 \set stemRightBeamCount = 1 <d'' b''>16 \set stemLeftBeamCount = 1 <c'' a''>16 <b' g''>16 <a' f''>16 <g' e''>16] \stemDown <f' d''>16[ <e' c''>16 <d' b'>16 \set stemRightBeamCount = 1 <c' a'>16 \set stemLeftBeamCount = 1 <b g'>16 <a f'>16 \clef bass <g e'>16 <f d'>16] | % p80 s5 b1
\noBreak
\stemDown <e c'>16[ <f d'>16 <g e'>16 \set stemRightBeamCount = 1 <a f'>16 \clef treble \set stemLeftBeamCount = 1 <b g'>16 <c' a'>16 <d' b'>16 <e' c''>16] \stemDown <f' d''>16[ <e' c''>16 <d' b'>16 \set stemRightBeamCount = 1 <c' a'>16 \set stemLeftBeamCount = 1 <b g'>16 <a f'>16 \clef bass <g e'>16 <f d'>16] | % p80 s5 b2
\break \noPageBreak
\stemDown <e c'>16[ <d b>16 <c a>16 \set stemRightBeamCount = 1 <b, g>16 \set stemLeftBeamCount = 1 <a, f>16 <g, e>16 <f, d>16 <e, c>16] \stemDown <d, b,>16[ <e, c>16 <f, d>16 \set stemRightBeamCount = 1 <g, e>16 \set stemLeftBeamCount = 1 <a, f>16 <b, g>16 <c a>16 <d b>16] | % p80 s6 b1
\noBreak
\stemDown <e c'>16[ <d b>16 <c a>16 \set stemRightBeamCount = 1 <b, g>16 \set stemLeftBeamCount = 1 <a, f>16 <g, e>16 <f, d>16 <e, c>16] \stemDown <d, b,>16[ <e, c>16 <f, d>16 \set stemRightBeamCount = 1 <g, e>16 \set stemLeftBeamCount = 1 <a, f>16 <b, g>16 <c a>16 <d b>16] | % p80 s6 b2
\noBreak
<e c'>1 | % final bar
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" {
      \clef treble \time 4/4
      \rightXLVIIIb
    }
    \new Staff = "lower" {
      \clef bass \time 4/4
      \leftXLVIIIb
    }
  >>
  \layout {
    indent = 18.2\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 49 -----
\markup \vspace #2.37
\noPageBreak
\markup \fontsize #-0.6 \line { \hspace #-0.8 "Stretches" \hspace #0.41 "from" \hspace #0.41 "the" \hspace #0.41 \concat { "1" \raise #0.9 \fontsize #-1.8 \underline "st" } \hspace #0.41 "to" \hspace #0.41 "the" \hspace #0.41 \concat { "4" \raise #0.9 \fontsize #-1.8 \underline "th" } \hspace #0.41 "fingers," \hspace #0.41 "and" \hspace #0.41 "from" \hspace #0.41 "the" \hspace #0.41 \concat { "2" \raise #0.9 \fontsize #-1.8 \underline "d" } \hspace #0.41 "to" \hspace #0.41 "the" \hspace #0.41 \concat { "5" \raise #0.9 \fontsize #-1.8 \underline "th" "," } \hspace #0.41 "in" \hspace #0.41 "each" \hspace #0.41 "hand." }
\noPageBreak
\euterpes-space "3.1"
\markup \line { \hspace #7.6 \override #'(line-width . 65.2) \justify-line { "Very" "useful" "for" "increasing" "the" "stretching-capacity" "of" "these" "fingers." } }
\noPageBreak
\euterpes-space "0.0"


rightXLIX = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.28) (alignment-distances . (9.42)))
\euterpes-bars "56.34 104.78"
\stemDown e'16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-8.5 . 4.4) \fontsize #-0.5 \normal-text "(M.M. ♩ = 60 to 108)"[ c''^4 g'^2 \set stemRightBeamCount = 1 e''^5 \set stemLeftBeamCount = 1 f'^1 d''^4 a'^2 f''^5] \stemDown g'_\markup \italic "simile"[ e'' b' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 a' f'' c'' a''] |
\noBreak
\stemDown b'[ g'' d'' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 c'' a'' e'' c'''] \stemDown d''[ b'' f'' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 e'' c''' g'' e'''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.62) (alignment-distances . (11.12)))
\euterpes-bars "42.0 76.98 114.66"
\stemDown \ottava #1 \set Staff.ottavation = #"8" f''[ d''' a'' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 g'' e''' b'' g'''] \stemDown a''[ f''' c''' \set stemRightBeamCount = 1 a''' \set stemLeftBeamCount = 1 b'' g''' d''' b'''] |
\noBreak
\stemDown c'''[ a''' e''' \set stemRightBeamCount = 1 c'''' \set stemLeftBeamCount = 1 d''' b''' f''' d''''] \stemDown e'''^1[ c''''^4 g'''^2 \set stemRightBeamCount = 1 c''''^4 \set stemLeftBeamCount = 1 e''''^5 c''''^4 g'''^2 e'''^1] |
\noBreak
\stemDown e''''^5[ g'''^2 c''''^4 \set stemRightBeamCount = 1 e'''^1 \set stemLeftBeamCount = 1 d''''^5 f'''^2 b'''^4 d'''^1] \stemDown c''''_\markup \italic "simile"[ e''' a''' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 b''' d''' g''' b''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.10) (alignment-distances . (10.56)))
\euterpes-bars "38.5 72.2 105.95 114.2"
\stemDown \ottava #1 \set Staff.ottavation = #"8" a'''[ c''' f''' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 g''' b'' e''' g''] \stemUp f'''[ a'' d''' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 e''' g'' c''' e''] |
\noBreak
\stemDown \ottava #0 d'''[ f'' b'' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 c''' e'' a'' c''] \stemDown b''[ d'' g'' \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 a'' c'' f'' a'] |
\noBreak
\stemDown g''[ b' e'' \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 f'' a' d'' f'] \stemUp e''[ g' c'' \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 d'' f'_2 g'_3 f'_2] \bar ":|." <e'^1 c''^5>1 \bar "|."
}

leftXLIX = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.28) (alignment-distances . (9.42)))
\euterpes-bars "56.34 104.78"
\stemUp e,16_5[ c_2 g,_4 \set stemRightBeamCount = 1 e_1 \set stemLeftBeamCount = 1 f,_5 d_2 a,_4 f_1] \stemDown g,[ e b, \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a, f c a] |
\noBreak
\stemDown b,[ g d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c a e c'] \stemDown d[ b f \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 e c' g e'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.62) (alignment-distances . (11.12)))
\euterpes-bars "42.0 76.98 114.66"
\stemDown f[ d' a \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 g e' b g'] \stemUp \clef treble a[ f' c' \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 b g' d' b'] |
\noBreak
\stemUp c'[ a' e' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 d' b' f' d''] \stemUp e'^5[ c''^2 g'^4 \set stemRightBeamCount = 1 c''^2 \set stemLeftBeamCount = 1 e''^1 c''^2 g'^4 e'^5] |
\noBreak
\stemUp e''_1[ g'_4 c''_2 \set stemRightBeamCount = 1 e'_5 \set stemLeftBeamCount = 1 d''_1 f'_4 b'_2 d'_5] \stemUp << { s16*7 s32 \clef bass s32 } { c''16[ e' a' \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 b' d' g' b] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.10) (alignment-distances . (10.56)))
\euterpes-bars "38.5 72.2 105.95 114.2"
\stemDown a'[ c' f' \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g' b e' g] \stemDown f'[ a d' \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e' g c' e] |
\noBreak
\stemDown d'[ f b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c' e a c] \stemDown b[ d g \set stemRightBeamCount = 1 b, \set stemLeftBeamCount = 1 a c f a,] |
\noBreak
\stemUp g[ b, e \set stemRightBeamCount = 1 g, \set stemLeftBeamCount = 1 f a, d f,] \stemUp e[ g, c \set stemRightBeamCount = 1 e, \set stemLeftBeamCount = 1 d f,_4 g,_3 f,_4] \bar ":|." <e,^5 c^1>1 \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "49."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" {
      \clef treble \time 4/4
      \rightXLIX
    }
    \new Staff = "lower" {
      \clef bass \time 4/4
      \leftXLIX
    }
  >>
  \layout {
    indent = 19.7\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak
\markup \vspace #0.2
\noPageBreak
\markup \fontsize #-0.6 \line { \hspace #0.05 \override #'(line-width . 41) \justify-line { "Continuation" "of" "the" "preceding" "exercise." } }
\noPageBreak
\euterpes-space "0.6"


rightXLIXb = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.31) (alignment-distances . (10.00)))
\euterpes-bars "56.4 104.7"
\stemDown e'16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-7.4 . 3.75) \fontsize #-1.9 \normal-text "(M.M. ♩ = 60 to 108)"[ c''^4 f'^2 \set stemRightBeamCount = 1 d''^5 \set stemLeftBeamCount = 1 f'^1 d''^4 g'^2 e''^5] \stemDown g'_\markup \italic "simile"[ e'' a' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 a' f'' b' g''] |
\noBreak
\stemDown b'[ g'' c'' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 c'' a'' d'' b''] \stemDown d''[ b'' e'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 e'' c''' f'' d'''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.83) (alignment-distances . (10.65)))
\euterpes-bars "42.1 76.8 114.7"
\stemDown \ottava #1 \set Staff.ottavation = #"8" f''[ d''' g'' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 g'' e''' a'' f'''] \stemDown a''[ f''' b'' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 b'' g''' c''' a'''] |
\noBreak
\stemDown c'''[ a''' d''' \set stemRightBeamCount = 1 b''' \set stemLeftBeamCount = 1 d''' b''' e''' c''''] \stemDown e'''[ c'''' f''' \set stemRightBeamCount = 1 d'''' \set stemLeftBeamCount = 1 f''' d'''' g''' e''''] |
\noBreak
\stemDown e''''^5[ g'''^2 d''''^4 \set stemRightBeamCount = 1 f'''^1 \set stemLeftBeamCount = 1 d''''^5 f'''^2 c''''^4 e'''^1] \stemDown c''''[ e''' b''' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 b''' d''' a''' c'''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.12) (alignment-distances . (10.65)))
\euterpes-bars "38.4 72.1 105.9 113.97"
\stemDown \ottava #1 \set Staff.ottavation = #"8" a'''[ c''' g''' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 g''' b'' f''' a''] \stemDown f'''[ a'' e''' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 e''' g'' d''' f''] |
\noBreak
\stemDown \ottava #0 d'''[ f'' c''' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 c''' e'' b'' d''] \stemDown b''[ d'' a'' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 a'' c'' g'' b'] |
\noBreak
\stemDown g''[ b' f'' \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 f'' a' e'' g'] \stemUp e''[ g' d'' \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 d'' f'_2 g'_3 f'_2] \bar ":|." \set fingeringOrientations = #'(left) <e'-1 c''-5>1 \bar "|."
}

leftXLIXb = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.31) (alignment-distances . (10.00)))
\euterpes-bars "56.4 104.7"
\stemUp e,16_5[ c_2 f,_4 \set stemRightBeamCount = 1 d_1 \set stemLeftBeamCount = 1 f,_5 d_2 g,_4 e_1] \stemUp g,[ e a, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a, f b, g] |
\noBreak
\stemDown b,[ g c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a d b] \stemDown d[ b e \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 e c' f d'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.83) (alignment-distances . (10.65)))
\euterpes-bars "42.1 76.8 114.7"
\stemDown f[ d' g \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 g e' a f'] \stemDown << { s16*7 s32 \clef treble s32 } { a16[ f' b \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 b g' c' a'] } >> |
\noBreak
\stemUp c'[ a' d' \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 d' b' e' c''] \stemUp e'[ c'' f' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 f' d'' g' e''] |
\noBreak
\stemUp e''_1[ g'_4 d''_2 \set stemRightBeamCount = 1 f'_5 \set stemLeftBeamCount = 1 d''_1 f'_4 c''_2 e'_5] \stemUp << { s16*7 s32 \clef bass s32 } { c''16[ e' b' \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 b' d' a' c'] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.12) (alignment-distances . (10.65)))
\euterpes-bars "38.4 72.1 105.9 113.97"
\stemDown a'[ c' g' \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g' b f' a] \stemDown f'[ a e' \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e' g d' f] |
\noBreak
\stemDown d'[ f c' \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c' e b d] \stemDown b[ d a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c g b,] |
\noBreak
\stemUp g[ b, f \set stemRightBeamCount = 1 a, \set stemLeftBeamCount = 1 f a, e g,] \stemUp e[ g, d \set stemRightBeamCount = 1 f, \set stemLeftBeamCount = 1 d f,_4 g,_3 f,_4] \bar ":|." \set fingeringOrientations = #'(left) <e,-5 c-1>1 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" {
      \clef treble \time 4/4
      \rightXLIXb
    }
    \new Staff = "lower" {
      \clef bass \time 4/4
      \leftXLIXb
    }
  >>
  \layout {
    indent = 19.2\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\pageBreak

% ----- No. 50 -----
\markup \vspace #1.6
\noPageBreak
\markup \translate #'(-2.2 . 0) \fill-line { \fontsize #1.6 "Legato   Thirds." }
\noPageBreak
\euterpes-space "0.05"
\markup \line { \hspace #3 \override #'(line-width . 111.8) \justify-line { "We" "recommend" "careful" "study" "of" "this" "exercise," "as" "Thirds" "occupy" "a" "very" "important" "place" "in" "difficult" "music." } }
\noPageBreak
\euterpes-space "-0.25"
\markup \line { "All notes must be struck evenly and very distinctly." }
\noPageBreak
\euterpes-space "0.0"


rightL = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.16) (alignment-distances . (10.17)))
\euterpes-bars "56.3 105.6"
\stemUp
\change Staff = "lower" <c^1 e^3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.5 . 12.5) \fontsize #-1.9 \normal-text "(M.M. ♩ = 40 to 84)"[ <d^2 f^4> <e^3 g^5> \set stemRightBeamCount = 1 <d^2 f^4> \set stemLeftBeamCount = 1 <c^1 e^3> <d f> <e g> <d f>] <c e>[ <d f> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <e g> <d f>] |
\noBreak
<c e>[ <d f> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <e g> <d f>] <c e>[ <d f> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <e g> <d f>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.91) (alignment-distances . (8.32)))
\euterpes-bars "59.3 114.2"
\stemUp
\change Staff = "lower" <c e>[ <d f> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <e g> <d f>] <c e>[ <d f> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <e g> <d f>] |
\noBreak
<c e>[ <d f> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <e g> <d f>] <c e>[ <d f> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <e g> <d f>] \bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.03) (alignment-distances . (9.48)))
\euterpes-bars "59.3 114.7"
\stemUp
\change Staff = "lower" <c^1 e^3>[ <d^2 f^4> <e^3 g^5> \set stemRightBeamCount = 1 <d^2 f^4> \set stemLeftBeamCount = 1 <d^1 f^3> <e g> <f a> <e g>] <e^1 g^3>[ <f a> <g b> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <f^1 a^3> <g b> <a c'> <g b>] |
\noBreak
<g^1 b^3>[ <a c'> <b d'> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <a^1 c'^3> <b d'> <c' e'> <b d'>] \change Staff = "upper" <b^1 d'^3>[ <c' e'> <d' f'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <c'^1 e'^3> <d' f'> <e' g'> <d' f'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.55) (alignment-distances . (8.64)))
\euterpes-bars "59.4 114.9"
\stemUp
<d'^1 f'^3>[ <e' g'> <f' a'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <e'^1 g'^3> <f' a'> <g' b'> <f' a'>] <f'^1 a'^3>[ <g' b'> <a' c''> \set stemRightBeamCount = 1 <g' b'> \set stemLeftBeamCount = 1 <g'^1 b'^3> <a' c''> <b' d''> <a' c''>] |
\noBreak
<a'^1 c''^3>[ <b' d''> <c'' e''> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <b'^1 d''^3> <c'' e''> <d'' f''> <c'' e''>] <c''^1 e''^3>[ <d'' f''> <e'' g''> \set stemRightBeamCount = 1 <d'' f''> \set stemLeftBeamCount = 1 <d''^1 f''^3> <e'' g''> <f'' a''> <e'' g''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.15) (alignment-distances . (9.35)))
\euterpes-bars "59.4 114.9"
\stemUp
<e''^1 g''^3>[ <f'' a''> <g'' b''> \set stemRightBeamCount = 1 <f'' a''> \set stemLeftBeamCount = 1 <f''^1 a''^3> <g'' b''> <a'' c'''> <g'' b''>] <g''^1 b''^3>[ <a'' c'''> <b'' d'''> \set stemRightBeamCount = 1 <a'' c'''> \set stemLeftBeamCount = 1 <a''^1 c'''^3> <b'' d'''> <c''' e'''> <b'' d'''>] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" <b''^1 d'''^3>[ <c''' e'''> <d''' f'''> \set stemRightBeamCount = 1 <c''' e'''> \set stemLeftBeamCount = 1 <c'''^1 e'''^3> <d''' f'''> <e''' g'''> <d''' f'''>] <e'''^3 g'''^5>[ <d'''^2 f'''^4> <c'''^1 e'''^3> \set stemRightBeamCount = 1 <d'''^2 f'''^4> \set stemLeftBeamCount = 1 <d'''^3 f'''^5> <c''' e'''> <b'' d'''> <c''' e'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.43) (alignment-distances . (9.87)))
\euterpes-bars "59.5 114.7"
\stemUp
\ottava #0 <c'''^3 e'''^5>[ <b'' d'''> <a'' c'''> \set stemRightBeamCount = 1 <b'' d'''> \set stemLeftBeamCount = 1 <b''^3 d'''^5> <a'' c'''> <g'' b''> <a'' c'''>] <a''^3 c'''^5>[ <g'' b''> <f'' a''> \set stemRightBeamCount = 1 <g'' b''> \set stemLeftBeamCount = 1 <g''^3 b''^5> <f'' a''> <e'' g''> <f'' a''>] |
\noBreak
<f''^3 a''^5>[ <e'' g''> <d'' f''> \set stemRightBeamCount = 1 <e'' g''> \set stemLeftBeamCount = 1 <e''^3 g''^5> <d'' f''> <c'' e''> <d'' f''>] <d''^3 f''^5>[ <c'' e''> <b' d''> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <c''^3 e''^5> <b' d''> <a' c''> <b' d''>] |
}

leftL = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.16) (alignment-distances . (10.17)))
\euterpes-bars "56.3 105.6"
\stemDown
<c,_5 e,_3>16[ <d,_4 f,_2> <e,_3 g,_1> \set stemRightBeamCount = 1 <d,_4 f,_2> \set stemLeftBeamCount = 1 <c,_5 e,_3> <d, f,> <e, g,> <d, f,>] <c, e,>[ <d, f,> <e, g,> \set stemRightBeamCount = 1 <d, f,> \set stemLeftBeamCount = 1 <c, e,> <d, f,> <e, g,> <d, f,>] |
\noBreak
<c, e,>[ <d, f,> <e, g,> \set stemRightBeamCount = 1 <d, f,> \set stemLeftBeamCount = 1 <c, e,> <d, f,> <e, g,> <d, f,>] <c, e,>[ <d, f,> <e, g,> \set stemRightBeamCount = 1 <d, f,> \set stemLeftBeamCount = 1 <c, e,> <d, f,> <e, g,> <d, f,>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.91) (alignment-distances . (8.32)))
\euterpes-bars "59.3 114.2"
\stemDown
<c, e,>[ <d, f,> <e, g,> \set stemRightBeamCount = 1 <d, f,> \set stemLeftBeamCount = 1 <c, e,> <d, f,> <e, g,> <d, f,>] <c, e,>[ <d, f,> <e, g,> \set stemRightBeamCount = 1 <d, f,> \set stemLeftBeamCount = 1 <c, e,> <d, f,> <e, g,> <d, f,>] |
\noBreak
<c, e,>[ <d, f,> <e, g,> \set stemRightBeamCount = 1 <d, f,> \set stemLeftBeamCount = 1 <c, e,> <d, f,> <e, g,> <d, f,>] <c, e,>[ <d, f,> <e, g,> \set stemRightBeamCount = 1 <d, f,> \set stemLeftBeamCount = 1 <c, e,> <d, f,> <e, g,> <d, f,>] \bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.03) (alignment-distances . (9.48)))
\euterpes-bars "59.3 114.7"
\stemDown
<c,_5 e,_3>[ <d, f,> <e, g,> \set stemRightBeamCount = 1 <d, f,> \set stemLeftBeamCount = 1 <d,_5 f,_3> <e, g,> <f, a,> <e, g,>] <e,_5 g,_3>[ <f, a,> <g, b,> \set stemRightBeamCount = 1 <f, a,> \set stemLeftBeamCount = 1 <f,_5 a,_3> <g, b,> <a, c> <g, b,>] |
\noBreak
<g,_5 b,_3>[ <a, c> <b, d> \set stemRightBeamCount = 1 <a, c> \set stemLeftBeamCount = 1 <a,_5 c_3> <b, d> <c e> <b, d>] <b,_5 d_3>[ <c e> <d f> \set stemRightBeamCount = 1 <c e> \set stemLeftBeamCount = 1 <c_5 e_3> <d f> <e g> <d f>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.55) (alignment-distances . (8.64)))
\euterpes-bars "59.4 114.9"
\stemDown
<d_5 f_3>[ <e g> <f a> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <e_5 g_3> <f a> <g b> <f a>] <f_5 a_3>[ <g b> <a c'> \set stemRightBeamCount = 1 <g b> \set stemLeftBeamCount = 1 <g_5 b_3> <a c'> <b d'> <a c'>] |
\noBreak
<a_5 c'_3>[ <b d'> <c' e'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <b_5 d'_3> \change Staff = "upper" <c' e'> <d' f'> <c' e'>] <c'_5 e'_3>[ <d' f'> <e' g'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <d'_5 f'_3> <e' g'> <f' a'> <e' g'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.15) (alignment-distances . (9.35)))
\euterpes-bars "59.4 114.9"
\stemDown
\change Staff = "upper" <e'_5 g'_3>[ <f' a'> <g' b'> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <f'_5 a'_3> <g' b'> <a' c''> <g' b'>] <g'_5 b'_3>[ <a' c''> <b' d''> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <a'_5 c''_3> <b' d''> <c'' e''> <b' d''>] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" <b'_5 d''_3>[ <c'' e''> <d'' f''> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <c''_5 e''_3> <d'' f''> <e'' g''> <d'' f''>] <e''_3 g''_1>[ <d''_4 f''_2> <c''_5 e''_3> \set stemRightBeamCount = 1 <d''_4 f''_2> \set stemLeftBeamCount = 1 <d''_3 f''_1> <c'' e''> <b' d''> <c'' e''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.43) (alignment-distances . (9.87)))
\euterpes-bars "59.5 114.7"
\stemDown
\ottava #0 \change Staff = "upper" <c''_3 e''_1>[ <b' d''> <a' c''> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <b'_3 d''_1> <a' c''> <g' b'> <a' c''>] <a'_3 c''_1>[ <g' b'> <f' a'> \set stemRightBeamCount = 1 <g' b'> \set stemLeftBeamCount = 1 <g'_3 b'_1> <f' a'> <e' g'> <f' a'>] |
\noBreak
<f'_3 a'_1>[ <e' g'> <d' f'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <e'_3 g'_1> <d' f'> <c' e'> <d' f'>] <d'_3 f'_1>[ <c' e'> <b d'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <c'_3 e'_1> <b d'> <a c'> <b d'>] |
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "50."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" {
      \clef treble \time 4/4
      \new Voice = "rh" { \rightL }
    }
    \new Staff = "lower" {
      \clef bass \time 4/4
      \new Voice = "lh" { \leftL }
    }
  >>
  \layout {
    indent = 17.6\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 50 (continued, p. 83) -----

rightLb = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.38) (alignment-distances . (9.81)))
\euterpes-bars "39.66 75.86 112.42"
\stemUp
<b'^3 d''^5>16[ <a' c''> <g' b'> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <a'^3 c''^5> <g' b'> <f' a'> <g' b'>] <g'^3 b'^5>[ <f' a'> <e' g'> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <f'^3 a'^5> <e' g'> <d' f'> <e' g'>] |
\noBreak
<e'^3 g'^5>[ <d' f'> <c' e'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <d'^3 f'^5> <c' e'> <b d'> <c' e'>] <c'^3 e'^5>[ \change Staff = "lower" <b d'> <a c'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <b^3 d'^5> <a c'> <g b> <a c'>] |
\noBreak
<a^3 c'^5>[ <g b> <f a> \set stemRightBeamCount = 1 <g b> \set stemLeftBeamCount = 1 <g^3 b^5> <f a> <e g> <f a>] <f^3 a^5>[ <e g> <d f> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <e^3 g^5> <d f> <c e> <d f>] \bar ":|."
}

leftLb = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.38) (alignment-distances . (9.81)))
\euterpes-bars "39.66 75.86 112.42"
\stemDown
<b^3 d'^1>16[ <a c'> <g b> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <a^3 c'^1> <g b> <f a> <g b>] <g^3 b^1>[ <f a> <e g> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <f^3 a^1> <e g> <d f> <e g>] |
\noBreak
<e_3 g_1>[ <d f> <c e> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <d_3 f_1> <c e> <b, d> <c e>] <c_3 e_1>[ <b, d> <a, c> \set stemRightBeamCount = 1 <b, d> \set stemLeftBeamCount = 1 <b,_3 d_1> <a, c> <g, b,> <a, c>] |
\noBreak
<a,_3 c_1>[ <g, b,> <f, a,> \set stemRightBeamCount = 1 <g, b,> \set stemLeftBeamCount = 1 <g,_3 b,_1> <f, a,> <e, g,> <f, a,>] <f,_3 a,_1>[ <e, g,> <d, f,> \set stemRightBeamCount = 1 <e, g,> \set stemLeftBeamCount = 1 <e,_3 g,_1> <d, f,> <c, e,> <d, f,>] \bar ":|."
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \omit Staff.TimeSignature \new Voice = "rh" { \rightLb } }
    \new Staff = "lower" { \clef bass \time 4/4 \omit Staff.TimeSignature \new Voice = "lh" { \leftLb } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak
\markup \vspace #0.4
\markup \line { \hspace #3.1 \override #'(line-width . 110.8) \justify-line { \fontsize #1.2 "Scales in Legato Thirds." "It" "is" "indispensable" "to" "practise" "scales" "in" "legato" "thirds." "To" "obtain" "a" "smooth" "le-" } }
\noPageBreak
\markup \line { \override #'(line-width . 113.4) \justify-line { "gato," "keep" "the" "fifth" "finger" "of" "the" "right" "hand" "for" "an" "instant" "on" "its" "note" "while" "the" "thumb" "and" \concat { "3" \raise #0.7 \fontsize #-4 \underline "d" } "finger" "are" } }
\noPageBreak
\markup \line { \override #'(line-width . 113.9) \justify-line { "passing" "over" "to" "the" "next" "third;" "in" "the" "left" "hand," "the" "thumb" "is" "similarly" "held" "for" "an" "instant." "Notes" "to" "be" } }
\noPageBreak
\markup \line { \override #'(line-width . 113.9) \justify-line { "held" "are" "indicated" "by" "half-" "notes.(1)" "Proceed" "similarly" "in" "the" "chrormatic" "scale" "further" "on," "and" "in" "all" "scales" } }
\noPageBreak
\markup \line { "in Thirds." }
\noPageBreak
rightLc = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.40) (alignment-distances . (9.68)))
\euterpes-bars "39.12 75.14 111.46"
\stemUp
\change Staff = "lower" <c^1 e^3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.03 . 14.95) \fontsize #-1.2 \normal-text "(M.M. ♩ = 40 to 84)"[ <d^2 f^4> <e^3 \tweak duration-log #1 g^5>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.70 . 9.50) \fontsize #-1 "(1)" \set stemRightBeamCount = 1 <f^1 a^3> \set stemLeftBeamCount = 1 <g b> <a \tweak duration-log #1 c'> <b^1 d'^3> <c' e'>] \change Staff = "upper" <d' \tweak duration-log #1 f'>[ <e'^1 g'^3> <f' a'> \set stemRightBeamCount = 1 <g' \tweak duration-log #1 b'> \set stemLeftBeamCount = 1 <a'^1 c''^3> <b' d''> <c'' \tweak duration-log #1 e''> <d''^1 f''^3>] |
\noBreak
<e'' g''>[ <f'' \tweak duration-log #1 a''> <g''^1 b''^3> \set stemRightBeamCount = 1 <a'' c'''> \set stemLeftBeamCount = 1 <b'' \tweak duration-log #1 d'''> <c'''^1 e'''^3> <d''' f'''> <e''' g'''>] <d''' f'''>[ <\tweak duration-log #1 c''' e'''> <b''^3 d'''^5> \set stemRightBeamCount = 1 <a'' c'''> \set stemLeftBeamCount = 1 <\tweak duration-log #1 g'' b''> <f''^3 a''^5> <e'' g''> <\tweak duration-log #1 d'' f''>] |
\noBreak
<c''^3 e''^5>[ <b' d''> <\tweak duration-log #1 a' c''> \set stemRightBeamCount = 1 <g'^3 b'^5> \set stemLeftBeamCount = 1 <f' a'> <\tweak duration-log #1 e' g'> <d'^3 f'^5> <c' e'>] \change Staff = "lower" <\tweak duration-log #1 b d'>[ <a^3 c'^5> <g b> \set stemRightBeamCount = 1 <\tweak duration-log #1 f a> \set stemLeftBeamCount = 1 <e^3 g^5> <d f> <c e> <d \tweak duration-log #1 f>] \bar ":|."
}

leftLc = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.40) (alignment-distances . (9.68)))
\euterpes-bars "39.12 75.14 111.46"
\stemDown
<c,_5 e,_3>16[ <d, f,> <e, \tweak duration-log #1 g,>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.70 . -1.60) \fontsize #-1 "(1)" \set stemRightBeamCount = 1 <f,_5 a,_3> \set stemLeftBeamCount = 1 <g, b,> <a, \tweak duration-log #1 c> <b,_5 d_3> <c e>] <d \tweak duration-log #1 f>[ <e_5 g_3> <f a> \set stemRightBeamCount = 1 <g \tweak duration-log #1 b> \set stemLeftBeamCount = 1 <a_5 c'_3> <b d'> \change Staff = "upper" <c' \tweak duration-log #1 e'> <d'_5 f'_3>] |
\noBreak
<e' g'>[ <f' \tweak duration-log #1 a'> <g'_5 b'_3> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <b' \tweak duration-log #1 d''> <c''_5 e''_3> <d'' f''> <e'' g''>] <d'' f''>[ <\tweak duration-log #1 c'' e''> <b'_3 d''_1> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <\tweak duration-log #1 g' b'> <f'_3 a'_1> <e' g'> <\tweak duration-log #1 d' f'>] |
\noBreak
<c'_3 e'_1>[ <b d'> \change Staff = "lower" <\tweak duration-log #1 a c'> \set stemRightBeamCount = 1 <g_3 b_1> \set stemLeftBeamCount = 1 <f a> <\tweak duration-log #1 e g> <d_3 f_1> <c e>] <\tweak duration-log #1 b, d>[ <a,_3 c_1> <g, b,> \set stemRightBeamCount = 1 <\tweak duration-log #1 f, a,> \set stemLeftBeamCount = 1 <e,_3 g,_1> <d,_4 f,_2> <c,_5 e,_3> <d, f,>] \bar ":|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightLc } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lh" { \leftLc } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak
\markup \vspace #-1.25
\markup \line { \hspace #30.30 \fontsize #1.4 "Chromatic  scales  in  minor  thirds." }
\noPageBreak
rightLd = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.57) (alignment-distances . (9.50)))
\euterpes-bars "60.87 112.78"
\accidentalStyle voice
\stemUp
\bar ".|:"
\change Staff = "lower" <c^1 ees^3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-7.60 . 12.10) \fontsize #-1.2 \normal-text "(M.M. ♩ = 40 to 84)"[ <cis^2 \tweak duration-log #1 e^4> <d^1 f^3> \set stemRightBeamCount = 1 <dis^2 fis^4> \set stemLeftBeamCount = 1 <e^3 \tweak duration-log #1 g^5> <eis^1 gis^3> <fis!^2 \tweak duration-log #1 a^4> \set stemRightBeamCount = 1 <g^1 bes^3> \set stemLeftBeamCount = 1 <gis^2 \tweak duration-log #1 b^4> <a^1 c'^3> <ais^2 cis'^4> <b^3 \tweak duration-log #1 d'^5>] |
\noBreak
\change Staff = "upper" <c'^1 ees'^3>[ <cis' \tweak duration-log #1 e'> <d'^1 f'^3> \set stemRightBeamCount = 1 <dis' fis'> \set stemLeftBeamCount = 1 <e' \tweak duration-log #1 g'> <eis'^1 gis'^3> <fis'! \tweak duration-log #1 a'> \set stemRightBeamCount = 1 <g'^1 bes'^3> \set stemLeftBeamCount = 1 <gis' \tweak duration-log #1 b'> <a'^1 c''^3> <ais' cis''> <b' \tweak duration-log #1 d''>] |
}

leftLd = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.57) (alignment-distances . (9.50)))
\euterpes-bars "60.87 112.78"
\accidentalStyle voice
\stemDown
\bar ".|:"
<c,_4 ees,_2>16[ <cis,_3 \tweak duration-log #1 e,_1> <d,_5 f,_3> \set stemRightBeamCount = 1 <dis,_4 fis,_2> \set stemLeftBeamCount = 1 <e,_3 \tweak duration-log #1 g,_1> <eis,_4 gis,_2> <fis,!_3 \tweak duration-log #1 a,_1> \set stemRightBeamCount = 1 <g,_4 bes,_2> \set stemLeftBeamCount = 1 <gis,_3 \tweak duration-log #1 b,_1> <a,_5 c_3> <ais,_4 cis_2> <b,_3 \tweak duration-log #1 d_1>] |
\noBreak
<c^4 ees^2>[ <cis \tweak duration-log #1 e> <d^5 f^3> \set stemRightBeamCount = 1 <dis fis> \set stemLeftBeamCount = 1 <e \tweak duration-log #1 g> <eis^4 gis^2> <fis! \tweak duration-log #1 a> \set stemRightBeamCount = 1 <g^4 bes^2> \set stemLeftBeamCount = 1 <gis \tweak duration-log #1 b> <a^5 c'^3> <ais cis'> <b \tweak duration-log #1 d'>] |
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 3/4 \new Voice = "rh" { \rightLd } }
    \new Staff = "lower" { \clef bass \time 3/4 \new Voice = "lh" { \leftLd } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak

rightLe = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.17) (alignment-distances . (9.44)))
\euterpes-bars "56.19 112.5"
\accidentalStyle voice
\stemUp
<c''^1 ees''^3>16[ <cis'' \tweak duration-log #1 e''> <d''^1 f''^3> \set stemRightBeamCount = 1 <dis'' fis''> \set stemLeftBeamCount = 1 <e'' \tweak duration-log #1 g''> <eis''^1 gis''^3> <fis''! \tweak duration-log #1 a''> \set stemRightBeamCount = 1 <g''^1 bes''^3> \set stemLeftBeamCount = 1 <gis'' \tweak duration-log #1 b''> <a''^1 c'''^3> <ais'' cis'''> <b'' \tweak duration-log #1 d'''>] |
\noBreak
<\tweak duration-log #1 c'''^1 ees'''^3>[ <b''^3 d'''^5> <bes''^2 des'''^4> \set stemRightBeamCount = 1 <\tweak duration-log #1 a''^1 c'''^3> \set stemLeftBeamCount = 1 <gis''^2 b''^4> <\tweak duration-log #1 g''^1 bes''^3> <fis''^2 a''^4> \set stemRightBeamCount = 1 <\tweak duration-log #1 f''^1 aes''^3> \set stemLeftBeamCount = 1 <e''^3 g''^5> <ees''^2 ges''^4> <\tweak duration-log #1 d''^1 f''^3> <cis''^2 e''^4>] |
}

leftLe = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.17) (alignment-distances . (9.44)))
\euterpes-bars "56.19 112.5"
\accidentalStyle voice
\stemDown
\change Staff = "upper" <c'_4 ees'_2>16[ <cis'_3 \tweak duration-log #1 e'_1> <d'_5 f'_3> \set stemRightBeamCount = 1 <dis' fis'> \set stemLeftBeamCount = 1 <e'_3 \tweak duration-log #1 g'_1> <eis'_4 gis'_2> <fis'! \tweak duration-log #1 a'> \set stemRightBeamCount = 1 <g'_4 bes'_2> \set stemLeftBeamCount = 1 <gis' \tweak duration-log #1 b'> <a'_5 c''_3> <ais' cis''> <b' \tweak duration-log #1 d''>] |
\noBreak
<\tweak duration-log #1 c''_4 ees''_2>[ <b'_3 d''_1> <bes'_4 des''_2> \set stemRightBeamCount = 1 <\tweak duration-log #1 a'_5 c''_3> \set stemLeftBeamCount = 1 <gis'_3 b'_1> <\tweak duration-log #1 g'_4 bes'_2> <fis'_3 a'_1> \set stemRightBeamCount = 1 <\tweak duration-log #1 f'_4 aes'_2> \set stemLeftBeamCount = 1 <e'!_3 g'_1> <ees'_4 ges'_2> <\tweak duration-log #1 d'_5 f'_3> <cis'_3 e'_1>] |
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 3/4 \omit Staff.TimeSignature \new Voice = "rh" { \rightLe } }
    \new Staff = "lower" { \clef bass \time 3/4 \omit Staff.TimeSignature \new Voice = "lh" { \leftLe } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak

rightLf = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.91) (alignment-distances . (9.65)))
\euterpes-bars "53.33 100.87 111.47"
\accidentalStyle voice
\stemUp
<\tweak duration-log #1 c''!^1 ees''^3>16[ <b'^3 d''^5> <bes' des''> \set stemRightBeamCount = 1 <\tweak duration-log #1 a' c''> \set stemLeftBeamCount = 1 <gis'^2 b'^4> <\tweak duration-log #1 g' bes'> <fis'^2 a'^4> \set stemRightBeamCount = 1 <\tweak duration-log #1 f' aes'> \set stemLeftBeamCount = 1 <e'^3 g'^5> <ees' ges'> <\tweak duration-log #1 d' f'> <cis'^2 e'^4>] |
\noBreak
<\tweak duration-log #1 c'! ees'>[ <b^3 d'^5> <bes des'> \change Staff = "lower" \set stemRightBeamCount = 1 <\tweak duration-log #1 a c'> \set stemLeftBeamCount = 1 <gis^2 b!^4> <\tweak duration-log #1 g bes> <fis^2 a^4> \set stemRightBeamCount = 1 <\tweak duration-log #1 f aes> \set stemLeftBeamCount = 1 <e^3 g^5> <ees ges> <\tweak duration-log #1 d f> <cis^2 e^4>] \bar ":|."
\noBreak
\change Staff = "lower" <c! ees>2 \change Staff = "upper" r4 \bar "|."
}

leftLf = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.91) (alignment-distances . (9.65)))
\euterpes-bars "53.33 100.87 111.47"
\accidentalStyle voice
\stemDown
\change Staff = "upper" <\tweak duration-log #1 c'! ees'>16[ \change Staff = "lower" <b^3 d'^1> <bes des'> \set stemRightBeamCount = 1 <\tweak duration-log #1 a^5 c'^3> \set stemLeftBeamCount = 1 <gis^3 b^1> <\tweak duration-log #1 g bes> <fis^3 a^1> \set stemRightBeamCount = 1 <\tweak duration-log #1 f aes> \set stemLeftBeamCount = 1 <e!^3 g^1> <ees ges> <\tweak duration-log #1 d f> <cis^3 e^1>] |
\noBreak
<\tweak duration-log #1 c! ees>[ <b,_3 d_1> <bes, des> \set stemRightBeamCount = 1 <\tweak duration-log #1 a,_5 c_3> \set stemLeftBeamCount = 1 <gis,_3 b,_1> <\tweak duration-log #1 g, bes,> <fis,_3 a,_1> \set stemRightBeamCount = 1 <\tweak duration-log #1 f, aes,> \set stemLeftBeamCount = 1 <e,_3 g,_1> <ees, ges,> <\tweak duration-log #1 d, f,> <cis,_3 e,_1>] \bar ":|."
\noBreak
<c,! ees,>2 \voiceTwo r4 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 3/4 \omit Staff.TimeSignature \new Voice = "rh" { \rightLf } }
    \new Staff = "lower" { \clef bass \time 3/4 \omit Staff.TimeSignature \new Voice = "lh" { \leftLf } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

\markup \vspace #2.06
\noPageBreak
\markup \line { \hspace #26.8 \fontsize #1.9 "Preparatory  Exercise  for  Scales  in  Octaves." }
\noPageBreak
\euterpes-space "-0.4"
\markup \line { \hspace #3.1 \override #'(line-width . 110.4) \justify-line { "The" "wrists" "should" "be" "very" "supple," "the" "fingers" "taking" "the" "octaves" "should" "be" "held" "firmly" "but" "without" } }
\noPageBreak
\euterpes-space "-0.55"
\markup \line { \hspace #0.13 "stiffness, and the unoccupied fingers should assume a slightly rounded position." }
\noPageBreak
\euterpes-space "-0.75"
\markup \line { \hspace #3.1 \override #'(line-width . 110.4) \justify-line { "At" "first" "repeat" "these" "three" "first" "lines" "slowly" "until" "a" "good" "wrist-" "movement" "is" "attained," "and" "then" "accel-" } }
\noPageBreak
\euterpes-space "-0.75"
\markup \line { \hspace #0.1 \override #'(line-width . 113.4) \justify-line { "erate" "the" "tempo," "continuing" "the" "exercise" "without" "interruption." "If" "the" "wrists" "become" "fatigued," "play" "more" } }
\noPageBreak
\euterpes-space "-0.75"
\markup \line { \hspace #0.1 \override #'(line-width . 113.4) \justify-line { "slowly" "until" "the" "feeling" "of" "fatigue" "has" "disappeared," "and" "then" "gradually" "accelerate" "up" "to" "the" "first" "tempo." } }
\noPageBreak
\euterpes-space "-0.75"
\markup \line { \hspace #0.04 \italic "See remarks to Nº 48." }
\noPageBreak

rightLI = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.38) (alignment-distances . (9.98)))
\euterpes-bars "56.7 105.4"
\stemUp <c' c''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.55 . 4.20) \fontsize #-0.5 \normal-text "(M.M. ♩ = 40 to 84)"[ <c' c''> <c' c''> \set stemRightBeamCount = 1 <c' c''> \set stemLeftBeamCount = 1 <c' c''> <c' c''> <c' c''> <c' c''>] \stemUp <d' d''>[ <d' d''> <d' d''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <d' d''> <d' d''> <d' d''> <d' d''>] |
\noBreak
\stemUp <e' e''>[ <e' e''> <e' e''> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <e' e''> <e' e''> <e' e''> <e' e''>] \stemDown <f' f''>[ <f' f''> <f' f''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <f' f''> <f' f''> <f' f''> <f' f''>] |
\break \noPageBreak

\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.31) (alignment-distances . (10.16)))
\euterpes-bars "44.68 82.33 116.9"
\stemDown <g' g''>16[ <g' g''> <g' g''> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <g' g''> <g' g''> <g' g''> <g' g''>] \stemDown <a' a''>[ <a' a''> <a' a''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <a' a''> <a' a''> <a' a''> <a' a''>] |
\noBreak
\stemDown <b' b''>[ <b' b''> <b' b''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <b' b''> <b' b''> <b' b''> <b' b''>] \stemDown <c'' c'''>[ <c'' c'''> <c'' c'''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <c'' c'''> <c'' c'''> <c'' c'''> <c'' c'''>] |
\noBreak
\stemDown <d'' d'''>[ <d'' d'''> <d'' d'''> \set stemRightBeamCount = 1 <d'' d'''> \set stemLeftBeamCount = 1 <d'' d'''> <d'' d'''> <d'' d'''> <d'' d'''>] \stemDown <c'' c'''>[ <c'' c'''> <c'' c'''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <c'' c'''> <c'' c'''> <c'' c'''> <c'' c'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.57) (alignment-distances . (10.46)))
\euterpes-bars "42.54 80.59 116.7"
\stemDown <b' b''>16[ <b' b''> <b' b''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <b' b''> <b' b''> <b' b''> <b' b''>] \stemDown <a' a''>[ <a' a''> <a' a''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <a' a''> <a' a''> <a' a''> <a' a''>] |
\noBreak
\stemDown <g' g''>[ <g' g''> <g' g''> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <g' g''> <g' g''> <g' g''> <g' g''>] \stemDown <f' f''>[ <f' f''> <f' f''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <f' f''> <f' f''> <f' f''> <f' f''>] |
\noBreak
\stemUp <e' e''>[ <e' e''> <e' e''> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <e' e''> <e' e''> <e' e''> <e' e''>] \stemUp <d' d''>[ <d' d''> <d' d''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <d' d''> <d' d''> <d' d''> <d' d''>] \bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.13) (alignment-distances . (9.19)))
\euterpes-bars "42.45 81.2 116.9"
\stemUp <c' c''>16[ <d' d''> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <d' d''> <c' c''> <d' d''>] \stemUp <e' e''>[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] |
\noBreak
\stemUp <g' g''>[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] \stemUp <g' g''>[ <a' a''> <g' g''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <e' e''> <d' d''> <c' c''> <d' d''>] |
\noBreak
\stemUp <e' e''>[ <f' f''> <g' g''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <b' b''> <a' a''> <g' g''> <f' f''>] \stemUp <e' e''>[ <d' d''> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <f' f''> <g' g''> <a' a''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.3) (alignment-distances . (10.7)))
\euterpes-bars "42.31 81.09 116.9"
\stemUp <b' b''>16[ <c'' c'''> <b' b''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <g' g''> <f' f''> <e' e''> <d' d''>] \stemUp <c' c''>[ <d' d''> <e' e''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <g' g''> <a' a''> <b' b''> <c'' c'''>] |
\noBreak
\stemDown <d'' d'''>[ <c'' c'''> <b' b''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <g' g''> <f' f''> <e' e''> <d' d''>] \stemDown <c' c''>[ <d' d''> <e' e''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <g' g''> <a' a''> <b' b''> <c'' c'''>] |
\noBreak
\stemDown <d'' d'''>[ <e'' e'''> <d'' d'''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <b' b''> <a' a''> <g' g''> <f' f''>] \stemDown <e' e''>[ <d' d''> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <f' f''> <g' g''> <a' a''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.80) (alignment-distances . (10.50)))
\euterpes-bars "42.09 81.05 116.9"
\stemDown <b' b''>16[ <c'' c'''> <d'' d'''> \set stemRightBeamCount = 1 <e'' e'''> \set stemLeftBeamCount = 1 <f'' f'''> <e'' e'''> <d'' d'''> <c'' c'''>] \stemDown <b' b''>[ <a' a''> <g' g''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <e' e''> <d' d''> <c' c''> <d' d''>] |
\noBreak
\stemDown <e' e''>[ <f' f''> <g' g''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <b' b''> <c'' c'''> <d'' d'''> <e'' e'''>] \stemDown <f'' f'''>[ <g'' g'''> <f'' f'''> \set stemRightBeamCount = 1 <e'' e'''> \set stemLeftBeamCount = 1 <d'' d'''> <c'' c'''> <b' b''> <a' a''>] |
\noBreak
\stemDown <g' g''>[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] \stemDown <g' g''>[ <a' a''> <b' b''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <d'' d'''> <e'' e'''> <f'' f'''> \ottava #1 \set Staff.ottavation = #"8" <g'' g'''>] |
\pageBreak


\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.69) (alignment-distances . (11.39)))
\euterpes-bars "36.12 77.51 112.2"
\stemDown \ottava #1 \set Staff.ottavation = #"8" <a'' a'''>16[ <g'' g'''> <f'' f'''> \set stemRightBeamCount = 1 <e'' e'''> \ottava #0 \set stemLeftBeamCount = 1 <d'' d'''> <c'' c'''> <b' b''> <a' a''>] \stemDown <g' g''>[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] |
\noBreak
\stemDown <g' g''>[ <a' a''> <b' b''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <d'' d'''> <e'' e'''> \ottava #1 \set Staff.ottavation = #"8" <f'' f'''> <g'' g'''>] \stemDown <a'' a'''>[ <b'' b'''> <a'' a'''> \set stemRightBeamCount = 1 <g'' g'''> \set stemLeftBeamCount = 1 <f'' f'''> <e'' e'''> \ottava #0 <d'' d'''> <c'' c'''>] |
\noBreak
\stemDown <b' b''>[ <a' a''> <g' g''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <e' e''> <d' d''> <c' c''> <d' d''>] \stemDown <e' e''>[ <f' f''> <g' g''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <b' b''> <c'' c'''> <d'' d'''> <e'' e'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.9) (alignment-distances . (12.14)))
\euterpes-bars "58.78 112.2"
\stemDown \ottava #1 \set Staff.ottavation = #"8" <f'' f'''>16[ <g'' g'''> <a'' a'''> \set stemRightBeamCount = 1 <b'' b'''> \set stemLeftBeamCount = 1 <c''' c''''> <b'' b'''> <a'' a'''> <g'' g'''>] \stemDown \ottava #0 <f'' f'''>[ <e'' e'''> <d'' d'''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <b' b''> <a' a''> <g' g''> <f' f''>] |
\noBreak
\stemDown <e' e''>[ <d' d''> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <f' f''> <g' g''> <a' a''>] \stemDown <b' b''>[ <c'' c'''> <d'' d'''> \set stemRightBeamCount = 1 <e'' e'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <f'' f'''> <g'' g'''> <a'' a'''> <b'' b'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.1) (alignment-distances . (12.17)))
\euterpes-bars "55.77 112.2"
\stemDown \ottava #1 \set Staff.ottavation = #"8" <a'' a'''>16[ <g'' g'''> <f'' f'''> \set stemRightBeamCount = 1 <e'' e'''> \ottava #0 \set stemLeftBeamCount = 1 <d'' d'''> <c'' c'''> <b' b''> <a' a''>] \stemDown <g' g''>[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] |
\noBreak
\stemDown <g' g''>[ <a' a''> <b' b''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <d'' d'''> <e'' e'''> <f'' f'''> <g'' g'''>] \stemDown <a'' a'''>[ <g'' g'''> <f'' f'''> \set stemRightBeamCount = 1 <e'' e'''> \set stemLeftBeamCount = 1 \ottava #0 <d'' d'''> <c'' c'''> <b' b''> <a' a''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.5) (alignment-distances . (10.01)))
\euterpes-bars "55.86 112.2"
\stemDown <g' g''>16[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] \stemDown <g' g''>[ <a' a''> <b' b''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <d'' d'''> <e'' e'''> <f'' f'''> <g'' g'''>] |
\noBreak
\stemDown <f'' f'''>[ <e'' e'''> <d'' d'''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <b' b''> <a' a''> <g' g''> <f' f''>] \stemDown <e' e''>[ <d' d''> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <f' f''> <g' g''> <a' a''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.17) (alignment-distances . (9.65)))
\euterpes-bars "38.26 75.2 112.2"
\stemDown <b' b''>16[ <c'' c'''> <d'' d'''> \set stemRightBeamCount = 1 <e'' e'''> \set stemLeftBeamCount = 1 <f'' f'''> <e'' e'''> <d'' d'''> <c'' c'''>] \stemDown <b' b''>[ <a' a''> <g' g''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <e' e''> <d' d''> <c' c''> <d' d''>] |
\noBreak
\stemDown <e' e''>[ <f' f''> <g' g''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <b' b''> <c'' c'''> <d'' d'''> <e'' e'''>] \stemDown <d'' d'''>[ <c'' c'''> <b' b''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <g' g''> <f' f''> <e' e''> <d' d''>] |
\noBreak
\stemDown <c' c''>[ <d' d''> <e' e''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <g' g''> <a' a''> <b' b''> <c'' c'''>] \stemDown <d'' d'''>[ <c'' c'''> <b' b''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <g' g''> <f' f''> <e' e''> <d' d''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.60) (alignment-distances . (10.19)))
\euterpes-bars "37.6 74.53 110.3"
\stemDown <c' c''>16[ <d' d''> <e' e''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <g' g''> <a' a''> <b' b''> <c'' c'''>] \stemDown <b' b''>[ <a' a''> <g' g''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <e' e''> <d' d''> <c' c''> <d' d''>] |
\noBreak
\stemDown <e' e''>[ <f' f''> <g' g''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <b' b''> <a' a''> <g' g''> <f' f''>] \stemDown <e' e''>[ <d' d''> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <f' f''> <g' g''> <a' a''>] |
\noBreak
\stemDown <g' g''>[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] \stemDown <g' g''>[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] \bar ":|.|:"
\pageBreak


\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.87) (alignment-distances . (13.49)))
\euterpes-bars "44.55 79.92 113.23"
\stemDown <e' e''>16[ <f' f''> <g' g''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <b' b''> <c'' c'''> <d'' d'''> <e'' e'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <f'' f'''>[ <g'' g'''> <a'' a'''> \set stemRightBeamCount = 1 <b'' b'''> \set stemLeftBeamCount = 1 <c''' c''''> <d''' d''''> <e''' e''''> <d''' d''''>] \ottava #0 |
\noBreak
\stemDown \ottava #1 \set Staff.ottavation = #"8" <c''' c''''>[ <b'' b'''> <a'' a'''> \set stemRightBeamCount = 1 <g'' g'''> \set stemLeftBeamCount = 1 \ottava #0 <f'' f'''> <e'' e'''> <d'' d'''> <c'' c'''>] \stemDown <b' b''>[ <a' a''> <g' g''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <e' e''> <d' d''> <c' c''> <d' d''>] |
\noBreak
\stemDown <e' e''>[ <f' f''> <g' g''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <b' b''> <c'' c'''> <d'' d'''> <e'' e'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <f'' f'''>[ <g'' g'''> <a'' a'''> \set stemRightBeamCount = 1 <b'' b'''> \set stemLeftBeamCount = 1 <c''' c''''> <b'' b'''> <a'' a'''> <g'' g'''>] \ottava #0 |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.82) (alignment-distances . (13.36)))
\euterpes-bars "42.09 78.05 113.23"
\stemDown <f'' f'''>16[ <e'' e'''> <d'' d'''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <b' b''> <a' a''> <g' g''> <f' f''>] \stemDown <e' e''>[ <d' d''> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <f' f''> <g' g''> <a' a''>] |
\noBreak
\stemDown <b' b''>[ <c'' c'''> <d'' d'''> \set stemRightBeamCount = 1 <e'' e'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <f'' f'''> <g'' g'''> <a'' a'''> <b'' b'''>] \stemDown <c''' c''''>[ <d''' d''''> <e''' e''''> \set stemRightBeamCount = 1 <d''' d''''> \set stemLeftBeamCount = 1 <c''' c''''> <b'' b'''> <a'' a'''> <g'' g'''>] \ottava #0 |
\noBreak
\stemDown <f'' f'''>[ <e'' e'''> <d'' d'''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <d'' d'''> <e'' e'''> <f'' f'''> <g'' g'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <a'' a'''>[ <b'' b'''> <c''' c''''> \set stemRightBeamCount = 1 <b'' b'''> \set stemLeftBeamCount = 1 <a'' a'''> \ottava #0 <g'' g'''> <f'' f'''> <e'' e'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.84) (alignment-distances . (13.01)))
\euterpes-bars "40.86 81.9 113.23"
\stemDown <d'' d'''>16[ <c'' c'''> <b' b''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <g' g''> <f' f''> <e' e''> <d' d''>] \stemUp <c' c''>[ <d' d''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <d' d''>] \bar ":|.|:"
\noBreak
\stemUp \time 3/4 <c' c''^5>[ <cis' cis''^4> <d' d''^5> <dis' dis''^4>] \stemDown <e' e''>[ <f' f''> <fis' fis''^4> <g' g''>] \stemDown <gis' gis''^4>[ <a' a''> <ais' ais''^4> <b' b''>] |
\noBreak
\stemDown <c'' c'''>[ <cis'' cis'''^4> <d'' d'''> <dis'' dis'''^4>] \stemDown <e'' e'''>[ <f'' f'''> <fis'' fis'''^4> <g'' g'''>] \stemDown <gis'' gis'''^4>[ \ottava #1 \set Staff.ottavation = #"8" <a'' a'''> <ais'' ais'''^4> <b'' b'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.64) (alignment-distances . (13.08)))
\euterpes-bars "39.83 74.35 113.23"
\stemDown <c''' c''''>16[ <b'' b'''> <bes'' bes'''^4> <a'' a'''>] \stemDown <aes'' aes'''^4>[ <g'' g'''> <ges'' ges'''^4> <f'' f'''>] \stemDown \ottava #0 <e'' e'''>[ <ees'' ees'''^4> <d'' d'''> <des'' des'''^4>] |
\noBreak
\stemDown <c'' c'''>[ <b' b''> <bes' bes''^4> <a' a''>] \stemDown <aes' aes''^4>[ <g' g''> <ges' ges''^4> <f' f''>] \stemUp <e' e''>[ <ees' ees''^4> <d' d''> <des' des''^4>] \bar ":|.|:"
\noBreak
\stemDown <ees' ees''>[ <e' e''> <f' f''> <fis' fis''>] \stemDown <g' g''>[ <aes' aes''> <a' a''> <bes' bes''>] \stemDown <b' b''>[ <c'' c'''> <cis'' cis'''> <d'' d'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.42) (alignment-distances . (13.09)))
\euterpes-bars "42.22 77.34 111.2 120.96"
\stemDown <ees'' ees'''>16[ <e'' e'''> <f'' f'''> <fis'' fis'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <g'' g'''>[ <aes'' aes'''> <a'' a'''> <bes'' bes'''>] \stemDown <b'' b'''>[ <c''' c''''> <cis''' cis''''> <d''' d''''>] |
\noBreak
\stemDown <ees''' ees''''>[ <d''' d''''> <des''' des''''> <c''' c''''>] \stemDown <b'' b'''>[ <bes'' bes'''> <a'' a'''> <aes'' aes'''>] \stemDown <g'' g'''>[ <ges'' ges'''> <f'' f'''> <e''! e'''!>] \ottava #0 |
\noBreak
\stemDown <ees'' ees'''^4>[ <d'' d'''> <des'' des'''^4> <c'' c'''>] \stemDown <b' b''>[ <bes' bes''^4> <a' a''> <aes' aes''^4>] \stemDown <g' g''>[ <ges' ges''^4> <f' f''> <e' e''>] \bar ":|."
\noBreak
\stemUp <ees' ees''^4>2 r4 \bar "|."
}

leftLI = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.38) (alignment-distances . (9.98)))
\euterpes-bars "56.7 105.4"
\stemUp <c, c>16[ <c, c> <c, c> \set stemRightBeamCount = 1 <c, c> \set stemLeftBeamCount = 1 <c, c> <c, c> <c, c> <c, c>] \stemUp <d, d>[ <d, d> <d, d> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <d, d> <d, d> <d, d> <d, d>] |
\noBreak
\stemUp <e, e>[ <e, e> <e, e> \set stemRightBeamCount = 1 <e, e> \set stemLeftBeamCount = 1 <e, e> <e, e> <e, e> <e, e>] \stemUp <f, f>[ <f, f> <f, f> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <f, f> <f, f> <f, f> <f, f>] |
\break \noPageBreak

\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.31) (alignment-distances . (10.16)))
\euterpes-bars "44.68 82.33 116.9"
\stemUp <g, g>16[ <g, g> <g, g> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <g, g> <g, g> <g, g> <g, g>] \stemDown <a, a>[ <a, a> <a, a> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <a, a> <a, a> <a, a> <a, a>] |
\noBreak
\stemDown <b, b>[ <b, b> <b, b> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <b, b> <b, b> <b, b> <b, b>] \stemDown <c c'>[ <c c'> <c c'> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <c c'> <c c'> <c c'> <c c'>] |
\noBreak
\stemDown <d d'>[ <d d'> <d d'> \set stemRightBeamCount = 1 <d d'> \set stemLeftBeamCount = 1 <d d'> <d d'> <d d'> <d d'>] \stemDown <c c'>[ <c c'> <c c'> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <c c'> <c c'> <c c'> <c c'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.57) (alignment-distances . (10.46)))
\euterpes-bars "42.54 80.59 116.7"
\stemDown <b, b>16[ <b, b> <b, b> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <b, b> <b, b> <b, b> <b, b>] \stemDown <a, a>[ <a, a> <a, a> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <a, a> <a, a> <a, a> <a, a>] |
\noBreak
\stemUp <g, g>[ <g, g> <g, g> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <g, g> <g, g> <g, g> <g, g>] \stemUp <f, f>[ <f, f> <f, f> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <f, f> <f, f> <f, f> <f, f>] |
\noBreak
\stemUp <e, e>[ <e, e> <e, e> \set stemRightBeamCount = 1 <e, e> \set stemLeftBeamCount = 1 <e, e> <e, e> <e, e> <e, e>] \stemUp <d, d>[ <d, d> <d, d> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <d, d> <d, d> <d, d> <d, d>] \bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.13) (alignment-distances . (9.19)))
\euterpes-bars "42.45 81.2 116.9"
\stemUp <c, c>16[ <d, d> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <d, d> <c, c> <d, d>] \stemUp <e, e>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] |
\noBreak
\stemUp <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] \stemUp <g, g>[ <a, a> <g, g> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <e, e> <d, d> <c, c> <d, d>] |
\noBreak
\stemUp <e, e>[ <f, f> <g, g> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <b, b> <a, a> <g, g> <f, f>] \stemUp <e, e>[ <d, d> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <f, f> <g, g> <a, a>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.3) (alignment-distances . (10.7)))
\euterpes-bars "42.31 81.09 116.9"
\stemUp <b, b>16[ <c c'> <b, b> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <g, g> <f, f> <e, e> <d, d>] \stemUp <c, c>[ <d, d> <e, e> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <g, g> <a, a> <b, b> <c c'>] |
\noBreak
\stemDown <d d'>[ <c c'> <b, b> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <g, g> <f, f> <e, e> <d, d>] \stemUp <c, c>[ <d, d> <e, e> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <g, g> <a, a> <b, b> <c c'>] |
\noBreak
\stemDown <d d'>[ <e e'> <d d'> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <b, b> <a, a> <g, g> <f, f>] \stemDown <e, e>[ <d, d> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <f, f> <g, g> <a, a>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.80) (alignment-distances . (10.50)))
\euterpes-bars "42.09 81.05 116.9"
\stemDown <b, b>16[ <c c'> <d d'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <f f'> <e e'> <d d'> <c c'>] \stemDown <b, b>[ <a, a> <g, g> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <e, e> <d, d> <c, c> <d, d>] |
\noBreak
\stemDown <e, e>[ <f, f> <g, g> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <b, b> <c c'> <d d'> <e e'>] \stemDown <f f'>[ <g g'> <f f'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b, b> <a, a>] |
\noBreak
\stemDown <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] \stemDown <g, g>[ <a, a> <b, b> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <d d'> <e e'> <f f'> <g g'>] |
\pageBreak


\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.69) (alignment-distances . (11.39)))
\euterpes-bars "36.12 77.51 112.2"
\stemDown <a a'>16[ <g g'> <f f'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b, b> <a, a>] \stemDown <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] |
\noBreak
\stemDown <g, g>[ <a, a> <b, b> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <d d'> <e e'> <f f'> <g g'>] \stemDown \clef treble <a a'>[ <b b'> <a a'> \set stemRightBeamCount = 1 <g g'> \clef bass \set stemLeftBeamCount = 1 <f f'> <e e'> <d d'> <c c'>] |
\noBreak
\stemDown <b, b>[ <a, a> <g, g> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <e, e> <d, d> <c, c> <d, d>] \stemDown <e, e>[ <f, f> <g, g> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <b, b> <c c'> <d d'> <e e'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.9) (alignment-distances . (12.14)))
\euterpes-bars "58.78 112.2"
\stemDown <f f'>16[ <g g'> \clef treble <a a'> \set stemRightBeamCount = 1 <b b'> \set stemLeftBeamCount = 1 <c' c''> <b b'> <a a'> <g g'>] \stemDown \clef bass <f f'>[ <e e'> <d d'> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <b, b> <a, a> <g, g> <f, f>] |
\noBreak
\stemDown <e, e>[ <d, d> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <f, f> <g, g> <a, a>] \stemDown <b, b>[ <c c'> <d d'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <f f'> <g g'> <a a'> <b b'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.1) (alignment-distances . (12.17)))
\euterpes-bars "55.77 112.2"
\stemDown <a a'>16[ <g g'> <f f'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b, b> <a, a>] \stemDown <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] |
\noBreak
\stemDown <g, g>[ <a, a> <b, b> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <d d'> <e e'> <f f'> <g g'>] \stemDown <a a'>[ <g g'> <f f'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b, b> <a, a>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.5) (alignment-distances . (10.01)))
\euterpes-bars "55.86 112.2"
\stemDown <g, g>16[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] \stemDown <g, g>[ <a, a> <b, b> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <d d'> <e e'> <f f'> <g g'>] |
\noBreak
\stemDown <f f'>[ <e e'> <d d'> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <b, b> <a, a> <g, g> <f, f>] \stemDown <e, e>[ <d, d> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <f, f> <g, g> <a, a>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.17) (alignment-distances . (9.65)))
\euterpes-bars "38.26 75.2 112.2"
\stemDown <b, b>16[ <c c'> <d d'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <f f'> <e e'> <d d'> <c c'>] \stemDown <b, b>[ <a, a> <g, g> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <e, e> <d, d> <c, c> <d, d>] |
\noBreak
\stemDown <e, e>[ <f, f> <g, g> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <b, b> <c c'> <d d'> <e e'>] \stemDown <d d'>[ <c c'> <b, b> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <g, g> <f, f> <e, e> <d, d>] |
\noBreak
\stemDown <c, c>[ <d, d> <e, e> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <g, g> <a, a> <b, b> <c c'>] \stemDown <d d'>[ <c c'> <b, b> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <g, g> <f, f> <e, e> <d, d>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.60) (alignment-distances . (10.19)))
\euterpes-bars "37.6 74.53 110.3"
\stemDown <c, c>16[ <d, d> <e, e> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <g, g> <a, a> <b, b> <c c'>] \stemDown <b, b>[ <a, a> <g, g> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <e, e> <d, d> <c, c> <d, d>] |
\noBreak
\stemDown <e, e>[ <f, f> <g, g> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <b, b> <a, a> <g, g> <f, f>] \stemDown <e, e>[ <d, d> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <f, f> <g, g> <a, a>] |
\noBreak
\stemDown <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] \stemDown <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <d, d>] \bar ":|.|:"
\pageBreak


\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.87) (alignment-distances . (13.49)))
\euterpes-bars "44.55 79.92 113.23"
\stemDown <c, c>16[ <d, d> <e, e> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <g, g> <a, a> <b, b> <c c'>] \stemDown << { s16*7 s32 \clef bass s32 } { <d d'>16[ <e e'> <f f'> \set stemRightBeamCount = 1 <g g'> \set stemLeftBeamCount = 1 \clef treble <a a'> <b b'> <c' c''> <b b'>] } >> |
\noBreak
\stemDown <a a'>[ <g g'> <f f'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b, b> <a, a>] \stemUp <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] |
\noBreak
\stemDown <g, g>[ <a, a> <b, b> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <d d'> <e e'> <f f'> <g g'>] \stemUp \clef treble << { s16*7 s32 \clef bass s32 } { <a a'>16[ <b b'> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <d' d''> <c' c''> <b b'>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.82) (alignment-distances . (13.36)))
\euterpes-bars "42.09 78.05 113.23"
\stemDown <a a'>16[ <g g'> <f f'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b, b> <a, a>] \stemUp <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] |
\noBreak
\stemDown <g, g>[ <a, a> <b, b> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <b, b> <a, a> <g, g> <f, f>] \stemUp <e, e>[ <d, d> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <f, f> <g, g> <a, a>] |
\noBreak
\stemDown <b, b>[ <c c'> <d d'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b, b> <a, a>] \stemDown <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <g, g> <a, a> <b, b> <c c'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.84) (alignment-distances . (13.01)))
\euterpes-bars "40.86 81.9 113.23"
\stemDown <d d'>16[ <e e'> <d d'> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <b, b> <a, a> <g, g> <f, f>] \stemUp <e, e>[ <d, d> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <d, d> <c, c> <d, d>] \bar ":|.|:"
\noBreak
\stemUp \time 3/4 <c,_5 c>[ <cis,_4 cis> <d, d> <dis,_4 dis>] \stemUp <e, e>[ <f, f> <fis,_4 fis> <g, g>] \stemDown <gis,_4 gis>[ <a, a> <ais,_4 ais> <b, b>] |
\noBreak
\stemDown <c c'>[ <cis_4 cis'> <d d'> <dis_4 dis'>] \stemDown <e e'>[ <f f'> <fis_4 fis'> <g g'>] \stemDown <gis_4 gis'>[ <a a'> <ais_4 ais'> <b b'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.64) (alignment-distances . (13.08)))
\euterpes-bars "39.83 74.35 113.23"
\stemDown <c' c''>16[ <b b'> <bes_4 bes'> <a a'>] \stemDown <aes_4 aes'>[ <g g'> <ges_4 ges'> <f f'>] \stemDown <e e'>[ <ees_4 ees'> <d d'> <des_4 des'>] |
\noBreak
\stemDown <c c'>[ <b, b> <bes,_4 bes> <a, a>] \stemUp <aes,_4 aes>[ <g, g> <ges,_4 ges> <f, f>] \stemUp <e, e>[ <ees,_4 ees> <d, d> <des,_4 des>] \bar ":|.|:"
\noBreak
\stemUp <c, c>[ <cis, cis> <d, d> <dis, dis>] \stemUp <e, e>[ <f, f> <fis, fis> <g, g>] \stemDown <gis, gis>[ <a, a> <ais, ais> <b, b>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.42) (alignment-distances . (13.09)))
\euterpes-bars "42.22 77.34 111.2 120.96"
\stemDown <c c'>16[ <cis cis'> <d d'> <dis dis'>] \stemDown <e e'>[ <f f'> <fis fis'> <g g'>] \stemDown <gis gis'>[ <a a'> <ais ais'> <b b'>] |
\noBreak
\stemDown <c' c''>[ <b b'> <bes bes'> <a a'>] \stemDown <gis gis'>[ <g g'> <fis fis'> <f f'>] \stemDown <e e'>[ <ees ees'> <d d'> <cis cis'>] |
\noBreak
\stemDown <c! c'!>[ <b, b> <bes, bes> <a, a>] \stemUp <gis, gis>[ <g, g> <fis, fis> <f, f>] \stemUp <e, e>[ <ees, ees> <d, d> <cis, cis>] \bar ":|."
\noBreak
\stemUp <c,! c!>2 r4 \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "51."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightLI } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lh" { \leftLI } }
  >>
  \layout {
    indent = 19.7\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

\pageBreak

\markup \vspace #1.74
\noPageBreak
\markup \fill-line { \fontsize #2.4 "Scales in Thirds, in the Keys Most Used." }
\noPageBreak
\euterpes-space "0.58"
\markup \line { \hspace #4.7 \override #'(line-width . 108.5) \justify-line { "Play" "these" "scales" "legato," "and" "very" "evenly;" "it" "is" "highly" "important" "to" "master" "them" "thoroughly." \italic "See" "remarks" } }
\noPageBreak
\markup \line { "to" "Nº" "50." }
\noPageBreak
rightLIIb = {

\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.2) (alignment-distances . (11.36)))
\euterpes-bars "33.36 57.88 84.96 111.25"
\stemUp <c'_1 e'_2>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.3 . 6.7) \fontsize #1.8 "C major."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.7 . 3.9) \fontsize #-1 \concat { "M.M. " "♩" " = 40 to 84." }[ <d'_1 f'_3> <e'-\tweak extra-offset #'(0 . 0.3) _2 g'-\tweak extra-offset #'(0 . 0.3) _4> \set stemRightBeamCount = 1 <f'-\tweak extra-offset #'(0 . 0.4) _3 a'-\tweak extra-offset #'(0 . 0.4) _5> \set stemLeftBeamCount = 1 <g'-\tweak extra-offset #'(0 . 0.6) _1 b'-\tweak extra-offset #'(0 . 0.6) _3> <a'-\tweak extra-offset #'(0 . 1.15) _2 c''-\tweak extra-offset #'(0 . 1.15) _4> <b'-\tweak extra-offset #'(0 . 1.5) _3 d''-\tweak extra-offset #'(0 . 1.5) _5> <c''-\tweak extra-offset #'(0 . 2.2) _1 e''-\tweak extra-offset #'(0 . 2.2) _2>] |
\noBreak
\stemDown <d''^1 f''^3>[ <e'' g''> <f'' a''> \set stemRightBeamCount = 1 <g''^1 b''^3> \set stemLeftBeamCount = 1 <a'' c'''> <b'' d'''> <c'''^1 e'''^3> <b''^3 d'''^5>] |
\noBreak
\stemDown <a'' c'''>[ <g'' b''> <f''^3 a''^5> \set stemRightBeamCount = 1 <e'' g''> \set stemLeftBeamCount = 1 <d'' f''> <c''^1 e''^2> <b'^3 d''^5> <a' c''>] |
\noBreak
\stemUp <g' b'>[ <f'^3 a'^5> <e' g'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <c'^1 e'^2> <d'^1 f'^3> <e' g'> <f' a'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.45) (alignment-distances . (12.60)))
\euterpes-bars "33.97 66.91 98.43 111.65"
\stemDown <g'^1 b'^3>16[ <a' c''> <b' d''> \set stemRightBeamCount = 1 <c''^1 e''^2> \set stemLeftBeamCount = 1 <d''^1 f''^3> <e'' g''> <f'' a''> <g''^1 b''^3>] |
\noBreak
\stemDown <a'' c'''>[ <b'' d'''> <c'''^1 e'''^3> \set stemRightBeamCount = 1 <b''^3 d'''^5> \set stemLeftBeamCount = 1 <a'' c'''> <g'' b''> <f''^3 a''^5> <e'' g''>] |
\noBreak
\stemUp <d'' f''>[ <c''_1 e''_2> <b'_3 d''_5> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <g' b'> <f'_3 a'_5> <e' g'> <d' f'>] \bar ":|."
\noBreak
\stemUp <c'^1 e'^2>2 \bar "|."
}

leftLIIb = {

\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.2) (alignment-distances . (11.36)))
\euterpes-bars "33.36 57.88 84.96 111.25"
\stemDown << { s16*7 s32 \clef treble s32 } { <c-\tweak extra-offset #'(0 . -1) ^5 e-\tweak extra-offset #'(0 . -1) ^3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-15.3 . 6.0) \right-align \fontsize #6.0 "52."[ <d-\tweak extra-offset #'(0 . -0.5) ^4 f-\tweak extra-offset #'(0 . -0.5) ^2> <e-\tweak extra-offset #'(0 . -0.4) ^3 g-\tweak extra-offset #'(0 . -0.4) ^1> \set stemRightBeamCount = 1 <f^2 a^1> \set stemLeftBeamCount = 1 <g^5 b^3> <a^4 c'^2> <b^3 d'^1> <c'^5 e'^3>] } >> |
\noBreak
\stemUp <d' f'>[ <e' g'> <f'_2 a'_1> \set stemRightBeamCount = 1 <g'_5 b'_3> \set stemLeftBeamCount = 1 <a' c''> <b' d''> <c''_2 e''_1> <b'_3 d''_1>] |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <a' c''>16[ <g' b'> <f'_2 a'_1> \set stemRightBeamCount = 1 <e'_3 g'_1> \set stemLeftBeamCount = 1 <d' f'> <c' e'> <b_3 d'_1> <a c'>] } >> |
\noBreak
\stemDown <g b>[ <f^2 a^1> <e^3 g^1> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c^5 e^3> <d f> <e g> <f^2 a^1>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.45) (alignment-distances . (12.60)))
\euterpes-bars "33.97 66.91 98.43 111.65"
\stemDown <g-\tweak extra-offset #'(0.5 . 6) _5 b-\tweak extra-offset #'(0.5 . 6) _3>16[ <a c'> <b d'> \set stemRightBeamCount = 1 <c'-\tweak extra-offset #'(0.15 . 6) _5 e'-\tweak extra-offset #'(0.15 . 6) _3> \clef treble \set stemLeftBeamCount = 1 <d' f'> <e' g'> <f'^2 a'^1> <g'^5 b'^3>] |
\noBreak
\stemDown << { s16*7 s32 \clef bass s32 } { <a' c''>16[ <b' d''> <c''^2 e''^1> \set stemRightBeamCount = 1 <b'^3 d''^1> \set stemLeftBeamCount = 1 <a' c''> <g' b'> <f'^2 a'^1> <e'^3 g'^1>] } >> |
\noBreak
\stemDown <d' f'>[ <c' e'> <b^3 d'^1> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <g b> <f^2 a^1> <e^3 g^1> <d f>] \bar ":|."
\noBreak
\stemDown <c^5 e^3>2 \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIb } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIb } }
  >>
  \layout {
    indent = 6.95\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

rightLIIc = {
\key g \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.65) (alignment-distances . (11.13)))
\euterpes-bars "31.54 58.92 86.61 112.63"
\stemUp \change Staff = "lower" <g-\tweak extra-offset #'(-0.35 . -5.9) ^1 b-\tweak extra-offset #'(-0.35 . -5.9) ^2>16[ <a-\tweak extra-offset #'(-0.35 . -6.2) ^1 c'-\tweak extra-offset #'(-0.35 . -6.2) ^3> <b-\tweak extra-offset #'(-0.35 . -6.5) ^2 d'-\tweak extra-offset #'(-0.35 . -6.5) ^4> \set stemRightBeamCount = 1 <c'-\tweak extra-offset #'(-0.35 . -6.6) ^3 e'-\tweak extra-offset #'(-0.35 . -6.6) ^5> \change Staff = "upper" \set stemLeftBeamCount = 1 <d'_1 fis'_3> <e'_2 g'_4> <fis'_3 a'_5> <g'_1 b'_2>] |
\noBreak
\stemDown <a'^1 c''^3>[ <b' d''> <c'' e''> \set stemRightBeamCount = 1 <d''^1 fis''^3> \set stemLeftBeamCount = 1 <e'' g''> <fis'' a''> <g''^1 b''^3> <fis''^3 a''^5>] |
\noBreak
\stemDown <e'' g''>[ <d'' fis''> <c''^3 e''^5> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <a' c''> <g'^1 b'^2> <fis'^3 a'^5> <e' g'>] |
\noBreak
\stemUp <d' fis'>[ <c'^3 e'^5> <b d'> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <g^1 b^2> <a^1 c'^3> <b d'> <c' e'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.45) (alignment-distances . (10.64)))
\euterpes-bars "35.33 68.72 98.99 111.7"
\stemUp <d'_1 fis'_3>16[ <e' g'> <fis' a'> \set stemRightBeamCount = 1 <g'_1 b'_2> \set stemLeftBeamCount = 1 <a'_1 c''_3> <b' d''> <c'' e''> <d''_1 fis''_3>] |
\noBreak
\stemDown <e'' g''>[ <fis'' a''> <g''^1 b''^3> \set stemRightBeamCount = 1 <fis''^3 a''^5> \set stemLeftBeamCount = 1 <e'' g''> <d'' fis''> <c''^3 e''^5> <b' d''>] |
\noBreak
\stemUp <a' c''>[ <g'_1 b'_2> <fis'_3 a'_5> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <d' fis'> <c'_3 e'_5> <b d'> \change Staff = "lower" <a c'>] \bar ":|."
\noBreak
\stemUp <g^1 b^2>2 \bar "|."
}

leftLIIc = {
\key g \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.65) (alignment-distances . (11.13)))
\euterpes-bars "31.54 58.92 86.61 112.63"
\stemDown <g,_5 b,_3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.3 . 14.1) \fontsize #1.8 "G major."[ <a,_4 c_2> <b,_3 d_1> \set stemRightBeamCount = 1 <c_2 e_1> \set stemLeftBeamCount = 1 <d_5 fis_3> <e_4 g_2> <fis_3 a_1> <g_5 b_3>] |
\noBreak
\stemDown <a c'>[ <b d'> <c'-\tweak extra-offset #'(0.5 . 6.6) _2 e'-\tweak extra-offset #'(0.5 . 6.6) _1> \set stemRightBeamCount = 1 <d'-\tweak extra-offset #'(0.15 . 6.6) _5 fis'-\tweak extra-offset #'(0.15 . 6.6) _3> \clef treble \set stemLeftBeamCount = 1 <e' g'> <fis' a'> <g'^2 b'^1> <fis'^3 a'^1>] |
\noBreak
\stemDown <e' g'>[ <d' fis'> <c'^2 e'^1> \set stemRightBeamCount = 1 <b^3 d'^1> \clef bass \set stemLeftBeamCount = 1 <a c'> <g b> <fis^3 a^1> <e g>] |
\noBreak
\stemUp <d fis>[ <c_2 e_1> <b,_3 d_1> \set stemRightBeamCount = 1 <a, c> \set stemLeftBeamCount = 1 <g,_5 b,_3> <a, c> <b, d> <c_2 e_1>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.45) (alignment-distances . (10.64)))
\euterpes-bars "35.33 68.72 98.99 111.7"
\stemDown << { s16*7 s32 \clef treble s32 } { <d_5 fis_3>16[ <e g> <fis a> \set stemRightBeamCount = 1 <g_5 b_3> \set stemLeftBeamCount = 1 <a c'> <b d'> <c'_2 e'_1> <d'_5 fis'_3>] } >> |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <e' g'>16[ <fis' a'> <g'_2 b'_1> \set stemRightBeamCount = 1 <fis'_3 a'_1> \set stemLeftBeamCount = 1 <e' g'> <d' fis'> <c'_2 e'_1> <b_3 d'_1>] } >> |
\noBreak
\stemDown <a c'>[ <g b> <fis_3 a_1> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <d fis> <c_2 e_1> <b,_3 d_1> <a, c>] \bar ":|."
\noBreak
\stemDown <g,-\tweak extra-offset #'(0.5 . 0) _5 b,-\tweak extra-offset #'(0.5 . 0) _3>2 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIc } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIc } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

rightLIId = {
\key d \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.95) (alignment-distances . (10.99)))
\euterpes-bars "33.55 58.68 85.45 112.54"
\stemDown <d'-\tweak extra-offset #'(0 . -1.6) ^1 fis'-\tweak extra-offset #'(0 . -1.6) ^2>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.7 . 5.0) \fontsize #1.8 "D major."[ <e'-\tweak extra-offset #'(0 . -1.2) ^1 g'-\tweak extra-offset #'(0 . -1.2) ^3> <fis'-\tweak extra-offset #'(0 . -0.7) ^2 a'-\tweak extra-offset #'(0 . -0.7) ^4> \set stemRightBeamCount = 1 <g'^3 b'^5> \set stemLeftBeamCount = 1 <a'^1 cis''^3> <b'^2 d''^4> <cis''^3 e''^5> <d''^1 fis''^2>] |
\noBreak
\stemDown <e''^1 g''^3>[ <fis'' a''> <g'' b''> \set stemRightBeamCount = 1 <a''^1 cis'''^3> \set stemLeftBeamCount = 1 <b'' d'''> <cis''' e'''> <d'''^1 fis'''^3> <cis'''^3 e'''^5>] |
\noBreak
\stemDown <b'' d'''>[ <a'' cis'''> <g''^3 b''^5> \set stemRightBeamCount = 1 <fis'' a''> \set stemLeftBeamCount = 1 <e'' g''> <d''^1 fis''^2> <cis''^3 e''^5> <b' d''>] |
\noBreak
\stemUp <a' cis''>[ <g'_3 b'_5> <fis' a'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <d'_1 fis'_2> <e'_1 g'_3> <fis' a'> <g' b'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.2) (alignment-distances . (10.33)))
\euterpes-bars "37.05 67.39 99.54 111.59"
\stemDown <a'^1 cis''^3>16[ <b' d''> <cis'' e''> \set stemRightBeamCount = 1 <d''^1 fis''^2> \set stemLeftBeamCount = 1 <e''^1 g''^3> <fis'' a''> <g'' b''> <a''^1 cis'''^3>] |
\noBreak
\stemDown <b'' d'''>[ <cis''' e'''> <d'''^1 fis'''^3> \set stemRightBeamCount = 1 <cis'''^3 e'''^5> \set stemLeftBeamCount = 1 <b'' d'''> <a'' cis'''> <g''^3 b''^5> <fis'' a''>] |
\noBreak
\stemDown <e'' g''>[ <d''^1 fis''^2> <cis''^3 e''^5> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <a' cis''> <g'^3 b'^5> <fis' a'> <e' g'>] \bar ":|."
\noBreak
\stemUp <d'^1 fis'^2>2 \bar "|."
}

leftLIId = {
\key d \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.95) (alignment-distances . (10.99)))
\euterpes-bars "33.55 58.68 85.45 112.54"
\stemDown << { s16*7 s32 \clef treble s32 } { <d_5 fis_3>16[ <e_4 g_2> <fis_3 a_1> \set stemRightBeamCount = 1 <g_2 b_1> \set stemLeftBeamCount = 1 <a_5 cis'_3> <b_4 d'_2> <cis'_3 e'_1> <d'_5 fis'_3>] } >> |
\noBreak
\stemUp <e' g'>[ <fis' a'> <g'_2 b'_1> \set stemRightBeamCount = 1 <a'_5 cis''_3> \set stemLeftBeamCount = 1 <b' d''> <cis'' e''> <d''_2 fis''_1> <cis''_3 e''_1>] |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <b' d''>16[ <a' cis''> <g'_2 b'_1> \set stemRightBeamCount = 1 <fis'_3 a'_1> \set stemLeftBeamCount = 1 <e' g'> <d' fis'> <cis'_3 e'_1> <b d'>] } >> |
\noBreak
\stemDown <a cis'>[ <g_2 b_1> <fis_3 a_1> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <d_5 fis_3> <e g> <fis a> <g_2 b_1>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.2) (alignment-distances . (10.33)))
\euterpes-bars "37.05 67.39 99.54 111.59"
\stemDown <a-\tweak extra-offset #'(0.5 . 5.9) _5 cis'-\tweak extra-offset #'(0.5 . 5.9) _3>16[ <b d'> <cis' e'> \set stemRightBeamCount = 1 <d'-\tweak extra-offset #'(0.15 . 5.9) _5 fis'-\tweak extra-offset #'(0.15 . 5.9) _3> \clef treble \set stemLeftBeamCount = 1 <e' g'> <fis' a'> <g'^2 b'^1> <a'^5 cis''^3>] |
\noBreak
\stemDown <b' d''>16[ <cis'' e''> <d''^2 fis''^1> \set stemRightBeamCount = 1 <cis''^3 e''^1> \set stemLeftBeamCount = 1 <b' d''> <a' cis''> <g'^2 b'^1> <fis'^3 a'^1>] |
\noBreak
\stemDown <e' g'>[ <d' fis'> <cis'^3 e'^1> \set stemRightBeamCount = 1 <b d'> \clef bass \set stemLeftBeamCount = 1 <a cis'> <g_2 b_1> <fis_3 a_1> <e g>] \bar ":|."
\noBreak
\stemDown <d-\tweak extra-offset #'(0.5 . 0) _5 fis-\tweak extra-offset #'(0.5 . 0) _3>2 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIId } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIId } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

\noPageBreak

\pageBreak

rightLIIe = {
\key a \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.39) (alignment-distances . (11.54)))
\euterpes-bars "39.77 64.79 92.59 115.0"
\stemUp <a^1 cis'^3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.3 . 5.5) \fontsize #1.8 "A major."[ <b^2 d'^4> <cis'^3 e'^5> \set stemRightBeamCount = 1 <d'^1 fis'^2> \set stemLeftBeamCount = 1 <e'^1 gis'^3> <fis'^2 a'^4> <gis'^3 b'^5> <a'^1 cis''^3>] |
\noBreak
\stemDown <b' d''>[ <cis'' e''> <d''^1 fis''^2> \set stemRightBeamCount = 1 <e''^1 gis''^3> \set stemLeftBeamCount = 1 <fis'' a''> <gis'' b''> <a''^1 cis'''^3> <gis''^3 b''^5>] |
\noBreak
\stemDown <fis'' a''>[ <e'' gis''> <d''^1 fis''^2> \set stemRightBeamCount = 1 <cis''^3 e''^5> \set stemLeftBeamCount = 1 <b' d''> <a' cis''> <gis'^3 b'^5> <fis' a'>] |
\noBreak
\stemUp <e' gis'>[ <d'^1 fis'^2> <cis'^3 e'^5> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <a^1 cis'^3> <b d'> <cis' e'> <d'^1 fis'^2>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.74) (alignment-distances . (12.18)))
\euterpes-bars "43.76 77.52 109.22 120.94"
\stemDown <e'^1 gis'^3>16[ <fis' a'> <gis' b'> \set stemRightBeamCount = 1 <a'^1 cis''^3> \set stemLeftBeamCount = 1 <b' d''> <cis'' e''> <d''^1 fis''^2> <e''^1 gis''^3>] |
\noBreak
\stemDown <fis'' a''>[ <gis'' b''> <a''^1 cis'''^3> \set stemRightBeamCount = 1 <gis''^3 b''^5> \set stemLeftBeamCount = 1 <fis'' a''> <e'' gis''> <d''^1 fis''^2> <cis''^3 e''^5>] |
\noBreak
\stemUp <b' d''>[ <a' cis''> <gis'_3 b'_5> \set stemRightBeamCount = 1 <fis' a'> \set stemLeftBeamCount = 1 <e' gis'> <d'_1 fis'_2> <cis'_3 e'_5> <b d'>] \bar ":|."
\noBreak
\stemUp <a^1 cis'^3>2 \bar "|."
}

leftLIIe = {
\key a \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.39) (alignment-distances . (11.54)))
\euterpes-bars "39.77 64.79 92.59 115.0"
\stemDown << { s16*7 s32 \clef treble s32 } { <a,^5 cis^3>16[ <b,^4 d^2> <cis^3 e^1> \set stemRightBeamCount = 1 <d^5 fis^3> \set stemLeftBeamCount = 1 <e^4 gis^2> <fis^3 a^1> <gis^2 b^1> <a^5 cis'^3>] } >> |
\noBreak
\stemUp <b d'>[ <cis' e'> <d'_5 fis'_3> \set stemRightBeamCount = 1 <e' gis'> \set stemLeftBeamCount = 1 <fis' a'> <gis'_2 b'_1> <a'_4 cis''_2> <gis'_2 b'_1>] |
\noBreak
\stemDown <fis'^3 a'^1>[ <e' gis'> <d' fis'> \set stemRightBeamCount = 1 <cis'^3 e'^1> \clef bass \set stemLeftBeamCount = 1 <b d'> <a cis'> <gis^2 b^1> <fis^3 a^1>] |
\noBreak
\stemDown <e gis>[ <d fis> <cis^3 e^1> \set stemRightBeamCount = 1 <b, d> \set stemLeftBeamCount = 1 <a,^5 cis^3> <b, d> <cis e> <d^5 fis^3>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.74) (alignment-distances . (12.18)))
\euterpes-bars "43.76 77.52 109.22 120.94"
\stemDown << { s16*7 s32 \clef treble s32 } { <e gis>16[ <fis a> <gis^2 b^1> \set stemRightBeamCount = 1 <a^5 cis'^3> \set stemLeftBeamCount = 1 <b d'> <cis' e'> <d'^5 fis'^3> <e' gis'>] } >> |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <fis' a'>16[ <gis'^2 b'^1> <a'^4 cis''^2> \set stemRightBeamCount = 1 <gis'^2 b'^1> \set stemLeftBeamCount = 1 <fis'^3 a'^1> <e' gis'> <d' fis'> <cis'^3 e'^1>] } >> |
\noBreak
\stemDown <b d'>[ <a cis'> <gis^2 b^1> \set stemRightBeamCount = 1 <fis^3 a^1> \set stemLeftBeamCount = 1 <e gis> <d fis> <cis^3 e^1> <b, d>] \bar ":|."
\noBreak
\stemUp <a,_5 cis_3>2 \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIe } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIe } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

rightLIIf = {
\key e \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.72) (alignment-distances . (12.33)))
\euterpes-bars "40.12 64.84 91.59 115.0"
\stemDown <e'-\tweak extra-offset #'(0 . -2) ^1 gis'-\tweak extra-offset #'(0 . -2) ^3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.7 . 6.2) \fontsize #1.8 "E major."[ <fis'-\tweak extra-offset #'(0 . -1.5) ^2 a'-\tweak extra-offset #'(0 . -1.5) ^4> <gis'-\tweak extra-offset #'(0 . -1) ^3 b'-\tweak extra-offset #'(0 . -1) ^5> \set stemRightBeamCount = 1 <a'-\tweak extra-offset #'(0 . -0.4) ^1 cis''-\tweak extra-offset #'(0 . -0.4) ^2> \set stemLeftBeamCount = 1 <b'^1 dis''^3> <cis''^2 e''^4> <dis''^3 fis''^5> <e''^1 gis''^3>] |
\noBreak
\stemDown <fis'' a''>[ <gis'' b''> <a''^1 cis'''^2> \set stemRightBeamCount = 1 <b''^1 dis'''^3> \ottava #1 \set Staff.ottavation = #"8" \set stemLeftBeamCount = 1 <cis''' e'''> <dis''' fis'''> <e'''^1 gis'''^3> <dis'''^3 fis'''^5>] |
\noBreak
\stemDown <cis''' e'''>[ <b'' dis'''> <a''^1 cis'''^2> \set stemRightBeamCount = 1 <gis''^3 b''^5> \ottava #0 \set stemLeftBeamCount = 1 <fis'' a''> <e'' gis''> <dis''^3 fis''^5> <cis'' e''>] |
\noBreak
\stemUp <b' dis''>[ <a'_1 cis''_2> <gis'_3 b'_5> \set stemRightBeamCount = 1 <fis' a'> \set stemLeftBeamCount = 1 <e'_1 gis'_3> <fis' a'> <gis' b'> <a'_1 cis''_2>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.70) (alignment-distances . (11.42)))
\euterpes-bars "43.54 74.69 108.49 120.94"
\stemDown <b'^1 dis''^3>16[ <cis'' e''> <dis'' fis''> \set stemRightBeamCount = 1 <e''^1 gis''^3> \set stemLeftBeamCount = 1 <fis'' a''> <gis'' b''> <a''^1 cis'''^2> <b''^1 dis'''^3>] |
\noBreak
\stemDown \ottava #1 \set Staff.ottavation = #"8" <cis''' e'''>[ <dis''' fis'''> <e'''^1 gis'''^3> \set stemRightBeamCount = 1 <dis'''^3 fis'''^5> \set stemLeftBeamCount = 1 <cis''' e'''> <b'' dis'''> <a''^1 cis'''^2> <gis''^3 b''^5>] \ottava #0  |
\noBreak
\stemDown <fis'' a''>[ <e'' gis''> <dis''^3 fis''^5> \set stemRightBeamCount = 1 <cis'' e''> \set stemLeftBeamCount = 1 <b' dis''> <a'^1 cis''^2> <gis'^3 b'^5> <fis' a'>] \bar ":|."
\noBreak
\stemUp <e'^1 gis'^3>2 \bar "|."
}

leftLIIf = {
\key e \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.72) (alignment-distances . (12.33)))
\euterpes-bars "40.12 64.84 91.59 115.0"
\stemDown << { s16*7 s32 \clef treble s32 } { <e^5 gis^3>16[ <fis^4 a^2> <gis^3 b^1> \set stemRightBeamCount = 1 <a^5 cis'^3> \set stemLeftBeamCount = 1 <b^4 dis'^2> <cis'^3 e'^1> <dis'^2 fis'^1> <e'^5 gis'^3>] } >> |
\noBreak
\stemDown <fis' a'>[ <gis' b'> <a'^5 cis''^3> \set stemRightBeamCount = 1 <b' dis''> \set stemLeftBeamCount = 1 <cis'' e''> <dis''^2 fis''^1> <e''^4 gis''^2> <dis''^2 fis''^1>] |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <cis''_3 e''_1>16[ <b' dis''> <a' cis''> \set stemRightBeamCount = 1 <gis'_3 b'_1> \set stemLeftBeamCount = 1 <fis' a'> <e' gis'> <dis'_2 fis'_1> <cis'_3 e'_1>] } >> |
\noBreak
\stemDown << { s16*7 s32 \clef treble s32 } { <b dis'>16[ <a cis'> <gis^3 b^1> \set stemRightBeamCount = 1 <fis a> \set stemLeftBeamCount = 1 <e^5 gis^3> <fis a> <gis b> <a^5 cis'^3>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.70) (alignment-distances . (11.42)))
\euterpes-bars "43.54 74.69 108.49 120.94"
\stemUp <b dis'>16[ <cis' e'> <dis'_2 fis'_1> \set stemRightBeamCount = 1 <e'_5 gis'_3> \set stemLeftBeamCount = 1 <fis' a'> <gis' b'> <a'_5 cis''_3> <b' dis''>] |
\noBreak
\stemDown <cis'' e''>[ <dis''^2 fis''^1> <e''^4 gis''^2> \set stemRightBeamCount = 1 <dis''^2 fis''^1> \set stemLeftBeamCount = 1 <cis''^3 e''^1> <b' dis''> <a' cis''> <gis'^3 b'^1>] |
\noBreak
\stemDown <fis' a'>[ <e' gis'> <dis'^2 fis'^1> \set stemRightBeamCount = 1 <cis'^3 e'^1> \clef bass \set stemLeftBeamCount = 1 <b dis'> <a cis'> <gis^3 b^1> <fis a>] \bar ":|."
\noBreak
\stemDown <e^5 gis^3>2 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIf } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIf } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

rightLIIg = {
\key f \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.69) (alignment-distances . (11.23)))
\euterpes-bars "36.25 65.45 91.68 115.0"
\stemUp \change Staff = "lower" <f-\tweak extra-offset #'(-0.35 . -6.9) ^1 a-\tweak extra-offset #'(-0.35 . -6.9) ^2>16[ <g-\tweak extra-offset #'(-0.35 . -7.3) ^1 bes-\tweak extra-offset #'(-0.35 . -7.3) ^3> <a-\tweak extra-offset #'(-0.35 . -7.65) ^2 c'-\tweak extra-offset #'(-0.35 . -7.65) ^4> \set stemRightBeamCount = 1 <bes-\tweak extra-offset #'(-0.35 . -7.95) ^3 d'-\tweak extra-offset #'(-0.35 . -7.95) ^5> \change Staff = "upper" \set stemLeftBeamCount = 1 <c'^1 e'^3> <d'^2 f'^4> <e'^3 g'^5> <f'^1 a'^2>] |
\noBreak
\stemDown <g'^1 bes'^3>[ <a' c''> <bes' d''> \set stemRightBeamCount = 1 <c''^1 e''^3> \set stemLeftBeamCount = 1 <d'' f''> <e'' g''> <f''^1 a''^3> <e''^3 g''^5>] |
\noBreak
\stemUp <d'' f''>[ <c'' e''> <bes'_3 d''_5> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <g' bes'> <f'_1 a'_2> <e'_3 g'_5> <d' f'>] |
\noBreak
\stemUp <c' e'>[ <bes^3 d'^5> \change Staff = "lower" <a c'> \set stemRightBeamCount = 1 <g bes> \set stemLeftBeamCount = 1 <f-\tweak extra-offset #'(0 . 2.8) ^1 a-\tweak extra-offset #'(0 . 2.8) ^2> <g-\tweak extra-offset #'(0 . 3.3) ^1 bes-\tweak extra-offset #'(0 . 3.3) ^3> <a c'> <bes d'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.16) (alignment-distances . (11.61)))
\euterpes-bars "42.09 76.27 109.02 120.94"
\stemUp \change Staff = "upper" <c'_1 e'_3>16[ <d' f'> <e' g'> \set stemRightBeamCount = 1 <f'_1 a'_2> \set stemLeftBeamCount = 1 <g'_1 bes'_3> <a' c''> <bes' d''> <c''_1 e''_3>] |
\noBreak
\stemDown <d'' f''>[ <e'' g''> <f''^1 a''^3> \set stemRightBeamCount = 1 <e''^3 g''^5> \set stemLeftBeamCount = 1 <d'' f''> <c'' e''> <bes'^3 d''^5> <a' c''>] |
\noBreak
\stemUp <g' bes'>[ <f'^1 a'^2> <e'^3 g'^5> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <c' e'> <bes^3 d'^5> \change Staff = "lower" <a c'> <g bes>] \bar ":|."
\noBreak
\stemUp <f^1 a^2>2 \bar "|."
}

leftLIIg = {
\key f \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.69) (alignment-distances . (11.23)))
\euterpes-bars "36.25 65.45 91.68 115.0"
\stemDown <f,_5 a,_3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.6 . 14.5) \fontsize #1.8 "F major."[ <g,_4 bes,_2> <a,_3 c_1> \set stemRightBeamCount = 1 <bes,_2 d_1> \set stemLeftBeamCount = 1 <c_5 e_3> <d_4 f_2> <e_3 g_1> <f_5 a_3>] |
\noBreak
\stemDown << { s16*7 s32 \clef bass s32 } { <g bes>16[ <a c'> <bes-\tweak extra-offset #'(0.5 . 6.9) _2 d'-\tweak extra-offset #'(0.5 . 6.9) _1> \set stemRightBeamCount = 1 <c'-\tweak extra-offset #'(0.15 . 6.8) _5 e'-\tweak extra-offset #'(0.15 . 6.8) _3> \clef treble \set stemLeftBeamCount = 1 <d' f'> <e' g'> <f'^4 a'^2> <e'^3 g'^1>] } >> |
\noBreak
\stemDown <d' f'>[ <c' e'> <bes_2 d'_1> \set stemRightBeamCount = 1 <a_3 c'_1> \set stemLeftBeamCount = 1 <g bes> <f a> <e_3 g_1> <d f>] |
\noBreak
\stemDown <c e>[ <bes,_2 d_1> <a,_3 c_1> \set stemRightBeamCount = 1 <g, bes,> \set stemLeftBeamCount = 1 <f,_5 a,_3> <g, bes,> <a, c> <bes,_2 d_1>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.16) (alignment-distances . (11.61)))
\euterpes-bars "42.09 76.27 109.02 120.94"
\stemDown << { s16*7 s32 \clef treble s32 } { <c_5 e_3>16[ <d f> <e g> \set stemRightBeamCount = 1 <f_5 a_3> \set stemLeftBeamCount = 1 <g bes> <a c'> <bes_2 d'_1> <c'_5 e'_3>] } >> |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <d' f'>16[ <e' g'> <f'_4 a'_2> \set stemRightBeamCount = 1 <e'_3 g'_1> \set stemLeftBeamCount = 1 <d' f'> <c' e'> <bes_2 d'_1> <a_3 c'_1>] } >> |
\noBreak
\stemDown <g bes>[ <f a> <e_3 g_1> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <bes,_2 d_1> <a,_3 c_1> <g, bes,>] \bar ":|."
\noBreak
\stemDown <f,-\tweak extra-offset #'(0.5 . 0) _5 a,-\tweak extra-offset #'(0.5 . 0) _3>2 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIg } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIg } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

\noPageBreak

\pageBreak

rightLIIh = {
\key bes \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.74) (alignment-distances . (11.07)))
\euterpes-bars "33.17 58.61 86.26 111.98"
\stemUp <bes^2 d'^4>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.3 . 6.65) \fontsize #1.8 "B♭ major."[ <c'^1 ees'^2> <d'^1 f'^3> \set stemRightBeamCount = 1 <ees'^2 g'^4> \set stemLeftBeamCount = 1 <f'^3 a'^5> <g'^1 bes'^3> <a'^2 c''^4> <bes'^3 d''^5>] |
\noBreak
\stemDown <c''^1 ees''^2>[ <d''^1 f''^3> <ees'' g''> \set stemRightBeamCount = 1 <f'' a''> \set stemLeftBeamCount = 1 <g''^1 bes''^3> <a'' c'''> <bes''^3 d'''^5> <a'' c'''>] |
\noBreak
\stemDown <g'' bes''>[ <f''^3 a''^5> <ees'' g''> \set stemRightBeamCount = 1 <d'' f''> \set stemLeftBeamCount = 1 <c''^1 ees''^2> <bes'^3 d''^5> <a' c''> <g' bes'>] |
\noBreak
\stemUp <f'^3 a'^5>[ <ees' g'> <d' f'> \set stemRightBeamCount = 1 <c'^1 ees'^2> \set stemLeftBeamCount = 1 <bes^2 d'^4> <c'^1 ees'^2> <d'^1 f'^3> <ees' g'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.40) (alignment-distances . (11.67)))
\euterpes-bars "36.13 67.71 97.39 111.01"
\stemDown <f' a'>16[ <g'^1 bes'^3> <a' c''> \set stemRightBeamCount = 1 <bes' d''> \set stemLeftBeamCount = 1 <c''^1 ees''^2> <d''^1 f''^3> <ees'' g''> <f'' a''>] |
\noBreak
\stemDown <g''^1 bes''^3>[ <a'' c'''> <bes''^3 d'''^5> \set stemRightBeamCount = 1 <a'' c'''> \set stemLeftBeamCount = 1 <g'' bes''> <f''^3 a''^5> <ees'' g''> <d'' f''>] |
\noBreak
\stemUp <c''^1 ees''^2>[ <bes'^3 d''^5> <a' c''> \set stemRightBeamCount = 1 <g' bes'> \set stemLeftBeamCount = 1 <f'^3 a'^5> <ees' g'> <d' f'> <c'^1 ees'^2>] \bar ":|."
\noBreak
\stemUp <bes^2 d'^4>2 \bar "|."
}

leftLIIh = {
\key bes \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.74) (alignment-distances . (11.07)))
\euterpes-bars "33.17 58.61 86.26 111.98"
\stemDown << { s16*7 s32 \clef treble s32 } { <bes,^3 d^1>16[ <c^5 ees^3> <d^4 f^2> \set stemRightBeamCount = 1 <ees^3 g^1> \set stemLeftBeamCount = 1 <f^2 a^1> <g^5 bes^3> <a^4 c'^2> <bes^3 d'^1>] } >> |
\noBreak
\stemUp <c'_5 ees'_3>[ <d' f'> <ees' g'> \set stemRightBeamCount = 1 <f'_2 a'_1> \set stemLeftBeamCount = 1 <g'_5 bes'_3> <a' c''> <bes'_3 d''_1> <a' c''>] |
\noBreak
\stemDown <g' bes'>[ <f'^2 a'^1> <ees'^3 g'^1> \set stemRightBeamCount = 1 <d' f'> \clef bass \set stemLeftBeamCount = 1 <c' ees'> <bes-\tweak extra-offset #'(0.5 . 7.1) _3 d'-\tweak extra-offset #'(0.5 . 7.1) _1> <a c'> <g bes>] |
\noBreak
\stemDown <f^2 a^1>[ <ees^3 g^1> <d f> \set stemRightBeamCount = 1 <c ees> \set stemLeftBeamCount = 1 <bes,^3 d^1> <c^5 ees^3> <d f> <ees g>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.40) (alignment-distances . (11.67)))
\euterpes-bars "36.13 67.71 97.39 111.01"
\stemDown <f^2 a^1>16[ <g^5 bes^3> <a c'> \set stemRightBeamCount = 1 <bes d'> \clef treble \set stemLeftBeamCount = 1 <c'^5 ees'^3> <d' f'> <ees' g'> <f'^2 a'^1>] |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <g'_5 bes'_3>16[ <a' c''> <bes'_3 d''_1> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <g' bes'> <f'_2 a'_1> <ees'_3 g'_1> <d' f'>] } >> |
\noBreak
\stemDown <c' ees'>[ <bes^3 d'^1> <a c'> \set stemRightBeamCount = 1 <g bes> \set stemLeftBeamCount = 1 <f^2 a^1> <ees^3 g^1> <d f> <c ees>] \bar ":|."
\noBreak
\stemUp <bes,-\tweak extra-offset #'(-0.4 . 0) ^3 d-\tweak extra-offset #'(-0.4 . 0) ^1>2 \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIh } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIh } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

rightLIIi = {
\key ees \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.59) (alignment-distances . (11.93)))
\euterpes-bars "33.6 58.01 85.17 111.89"
\stemDown <ees'^2 g'^4>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.3 . 6.4) \fontsize #1.8 "E♭ major."[ <f'^1 aes'^2> <g'^1 bes'^3> \set stemRightBeamCount = 1 <aes'^2 c''^4> \set stemLeftBeamCount = 1 <bes'^3 d''^5> <c''^1 ees''^3> <d''^2 f''^4> <ees''^3 g''^5>] |
\noBreak
\stemDown <f''^1 aes''^2>[ <g''^1 bes''^3> <aes'' c'''> \set stemRightBeamCount = 1 <bes'' d'''> \ottava #1 \set Staff.ottavation = #"8" \set stemLeftBeamCount = 1 <c'''^1 ees'''^3> <d''' f'''> <ees''' g'''> <d''' f'''>] \ottava #0  |
\noBreak
\stemDown <c''' ees'''>[ <bes''^3 d'''^5> <aes'' c'''> \set stemRightBeamCount = 1 <g'' bes''> \set stemLeftBeamCount = 1 <f''^1 aes''^2> <ees''^3 g''^5> <d'' f''> <c'' ees''>] |
\noBreak
\stemUp <bes'^3 d''^5>[ <aes' c''> <g' bes'> \set stemRightBeamCount = 1 <f'^1 aes'^2> \set stemLeftBeamCount = 1 <ees'^2 g'^4> <f'^1 aes'^2> <g'^1 bes'^3> <aes' c''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.67) (alignment-distances . (11.45)))
\euterpes-bars "35.38 65.09 97.26 110.84"
\stemDown <bes' d''>16[ <c''^1 ees''^3> <d'' f''> \set stemRightBeamCount = 1 <ees'' g''> \set stemLeftBeamCount = 1 <f''^1 aes''^2> <g''^1 bes''^3> <aes'' c'''> <bes'' d'''>] |
\noBreak
\stemDown \ottava #1 \set Staff.ottavation = #"8" <c'''^1 ees'''^3>[ <d''' f'''> <ees'''^3 g'''^5> \set stemRightBeamCount = 1 <d''' f'''> \ottava #0 \set stemLeftBeamCount = 1 <c''' ees'''> <bes''^3 d'''^5> <aes'' c'''> <g'' bes''>] |
\noBreak
\stemDown <f''^1 aes''^2>[ <ees''^3 g''^5> <d'' f''> \set stemRightBeamCount = 1 <c'' ees''> \set stemLeftBeamCount = 1 <bes'^3 d''^5> <aes' c''> <g' bes'> <f'^1 aes'^2>] \bar ":|."
\noBreak
\stemUp <ees'^2 g'^4>2 \bar "|."
}

leftLIIi = {
\key ees \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.59) (alignment-distances . (11.93)))
\euterpes-bars "33.6 58.01 85.17 111.89"
\stemDown << { s16*7 s32 \clef treble s32 } { <ees^3 g^1>16[ <f^5 aes^3> <g^4 bes^2> \set stemRightBeamCount = 1 <aes^3 c'^1> \set stemLeftBeamCount = 1 <bes^2 d'^1> <c'^5 ees'^3> <d'^4 f'^2> <ees'^3 g'^1>] } >> |
\noBreak
\stemDown <f'^5 aes'^3>[ <g' bes'> <aes' c''> \set stemRightBeamCount = 1 <bes'^2 d''^1> \set stemLeftBeamCount = 1 <c''^5 ees''^3> <d'' f''> <ees''^3 g''^1> <d'' f''>] |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <c'' ees''>16[ <bes'_2 d''_1> <aes'_3 c''_1> \set stemRightBeamCount = 1 <g' bes'> \set stemLeftBeamCount = 1 <f' aes'> <ees'_3 g'_1> <d' f'> <c' ees'>] } >> |
\noBreak
\stemDown << { s16*7 s32 \clef treble s32 } { <bes^2 d'^1>16[ <aes^3 c'^1> <g bes> \set stemRightBeamCount = 1 <f aes> \set stemLeftBeamCount = 1 <ees^3 g^1> <f^5 aes^3> <g bes> <aes c'>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.67) (alignment-distances . (11.45)))
\euterpes-bars "35.38 65.09 97.26 110.84"
\stemUp <bes^2 d'^1>16[ <c'^5 ees'^3> <d' f'> \set stemRightBeamCount = 1 <ees' g'> \set stemLeftBeamCount = 1 <f'_5 aes'_3> <g' bes'> <aes' c''> <bes'_2 d''_1>] |
\noBreak
\stemDown <c''^5 ees''^3>[ <d'' f''> <ees''^3 g''^1> \set stemRightBeamCount = 1 <d'' f''> \set stemLeftBeamCount = 1 <c'' ees''> <bes'^2 d''^1> <aes'^3 c''^1> <g' bes'>] |
\noBreak
\stemDown <f' aes'>[ <ees'^3 g'^1> <d' f'> \set stemRightBeamCount = 1 <c' ees'> \clef bass \set stemLeftBeamCount = 1 <bes^2 d'^1> <aes^3 c'^1> <g bes> <f aes>] \bar ":|."
\noBreak
\stemDown <ees^3 g^1>2 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIi } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIi } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

rightLIIj = {
\key aes \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.85) (alignment-distances . (11.97)))
\euterpes-bars "34.74 59.8 86.81 111.72"
\stemUp <aes^2 c'^4>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.3 . 6.65) \fontsize #1.8 "A♭ major."[ <bes^1 des'^2> <c'^1 ees'^3> \set stemRightBeamCount = 1 <des'^2 f'^4> \set stemLeftBeamCount = 1 <ees'^3 g'^5> <f'^1 aes'^3> <g'^2 bes'^4> <aes'^3 c''^5>] |
\noBreak
\stemDown <bes'^1 des''^2>[ <c''^1 ees''^3> <des'' f''> \set stemRightBeamCount = 1 <ees'' g''> \set stemLeftBeamCount = 1 <f''^1 aes''^3> <g'' bes''> <aes''^3 c'''^5> <g'' bes''>] |
\noBreak
\stemDown <f'' aes''>[ <ees''^3 g''^5> <des'' f''> \set stemRightBeamCount = 1 <c'' ees''> \set stemLeftBeamCount = 1 <bes'^1 des''^2> <aes'^3 c''^5> <g' bes'> <f' aes'>] |
\noBreak
\stemUp <ees'^3 g'^5>[ <des' f'> <c' ees'> \set stemRightBeamCount = 1 <bes^1 des'^2> \set stemLeftBeamCount = 1 <aes^2 c'^4> <bes^1 des'^2> <c'^1 ees'^3> <des' f'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.32) (alignment-distances . (11.19)))
\euterpes-bars "37.2 68.14 97.23 110.77"
\stemDown <ees' g'>16[ <f'^1 aes'^3> <g' bes'> \set stemRightBeamCount = 1 <aes' c''> \set stemLeftBeamCount = 1 <bes'^1 des''^2> <c''^1 ees''^3> <des'' f''> <ees'' g''>] |
\noBreak
\stemDown <f''^1 aes''^3>[ <g'' bes''> <aes''^3 c'''^5> \set stemRightBeamCount = 1 <g'' bes''> \set stemLeftBeamCount = 1 <f'' aes''> <ees''^3 g''^5> <des'' f''> <c'' ees''>] |
\noBreak
\stemUp <bes'_1 des''_2>[ <aes'_3 c''_5> <g' bes'> \set stemRightBeamCount = 1 <f' aes'> \set stemLeftBeamCount = 1 <ees'_3 g'_5> <des' f'> <c' ees'> <bes_1 des'_2>] \bar ":|."
\noBreak
\stemUp <aes^2 c'^4>2 \bar "|."
}

leftLIIj = {
\key aes \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.85) (alignment-distances . (11.97)))
\euterpes-bars "34.74 59.8 86.81 111.72"
\stemDown << { s16*7 s32 \clef treble s32 } { <aes,^3 c^1>16[ <bes,^5 des^3> <c^4 ees^2> \set stemRightBeamCount = 1 <des^3 f^1> \set stemLeftBeamCount = 1 <ees^2 g^1> <f^5 aes^3> <g^4 bes^2> <aes^3 c'^1>] } >> |
\noBreak
\stemUp <bes_5 des'_3>[ <c' ees'> <des' f'> \set stemRightBeamCount = 1 <ees'_2 g'_1> \set stemLeftBeamCount = 1 <f'_5 aes'_3> <g' bes'> <aes'_3 c''_1> <g' bes'>] |
\noBreak
\stemDown <f' aes'>[ <ees'^2 g'^1> <des'^3 f'^1> \set stemRightBeamCount = 1 <c' ees'> \clef bass \set stemLeftBeamCount = 1 <bes des'> <aes^3 c'^1> <g bes> <f aes>] |
\noBreak
\stemDown <ees^2 g^1>[ <des^3 f^1> <c ees> \set stemRightBeamCount = 1 <bes, des> \set stemLeftBeamCount = 1 <aes,^3 c^1> <bes,^5 des^3> <c ees> <des f>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.32) (alignment-distances . (11.19)))
\euterpes-bars "37.2 68.14 97.23 110.77"
\stemDown <ees^2 g^1>16[ <f^5 aes^3> <g bes> \set stemRightBeamCount = 1 <aes c'> \clef treble \set stemLeftBeamCount = 1 <bes^5 des'^3> <c' ees'> <des' f'> <ees'^2 g'^1>] |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <f'_5 aes'_3>16[ <g' bes'> <aes'_3 c''_1> \set stemRightBeamCount = 1 <g' bes'> \set stemLeftBeamCount = 1 <f' aes'> <ees'_2 g'_1> <des'_3 f'_1> <c' ees'>] } >> |
\noBreak
\stemDown <bes des'>[ <aes_3 c'_1> <g bes> \set stemRightBeamCount = 1 <f aes> \set stemLeftBeamCount = 1 <ees_2 g_1> <des_3 f_1> <c ees> <bes, des>] \bar ":|."
\noBreak
\stemUp <aes,_3 c_1>2 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIj } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIj } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

\noPageBreak
\pageBreak

rightLIIk = {
\key a \minor
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.31) (alignment-distances . (11.36)))
\euterpes-bars "35.76 61.76 91.93 113.2"
\stemUp <a^1 c'^2>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.2 . 6.65) \fontsize #1.8 "A minor."[ <b^1 d'^3> <c'^2 e'^4> \set stemRightBeamCount = 1 <d'^3 f'^5> \set stemLeftBeamCount = 1 <e'^1 gis'^3> <f'^2 a'^4> <gis'^3 b'^5> <a'^1 c''^2>] |
\noBreak
\stemDown <b'^1 d''^3>[ <c'' e''> <d'' f''> \set stemRightBeamCount = 1 <e''^1 gis''^3> \set stemLeftBeamCount = 1 <f'' a''> <gis'' b''> <a''^1 c'''^3> <gis''^3 b''^5>] |
\noBreak
\stemDown <f'' a''>[ <e'' gis''> <d''^3 f''^5> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <b' d''> <a'^1 c''^2> <gis'^3 b'^5> <f' a'>] |
\noBreak
\stemUp <e' gis'>[ <d'^3 f'^5> <c' e'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <a^1 c'^2> <b^1 d'^3> <c' e'> <d' f'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.56) (alignment-distances . (12.17)))
\euterpes-bars "41.59 73.86 105.7 114.46"
\stemDown <e'^1 gis'^3>16[ <f' a'> <gis' b'> \set stemRightBeamCount = 1 <a'^1 c''^2> \set stemLeftBeamCount = 1 <b'^1 d''^3> <c'' e''> <d'' f''> <e''^1 gis''^3>] |
\noBreak
\stemDown <f'' a''>[ <gis'' b''> <a''^1 c'''^3> \set stemRightBeamCount = 1 <gis''^3 b''^5> \set stemLeftBeamCount = 1 <f'' a''> <e'' gis''> <d''^3 f''^5> <c'' e''>] |
\noBreak
\stemUp <b' d''>[ <a'_1 c''_2> <gis'_3 b'_5> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <e' gis'> <d'_3 f'_5> <c' e'> <b d'>] \bar ":|."
\noBreak
\stemUp <a^1 c'^2>2 \bar "|."
}

leftLIIk = {
\key a \minor
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.31) (alignment-distances . (11.36)))
\euterpes-bars "35.76 61.76 91.93 113.2"
\stemDown << { s16*7 s32 \clef treble s32 } { <a,^5 c^3>16[ <b,^4 d^2> <c^3 e^1> \set stemRightBeamCount = 1 <d^2 f^1> \set stemLeftBeamCount = 1 <e^5 gis^3> <f^4 a^2> <gis^3 b^1> <a^5 c'^3>] } >> |
\noBreak
\stemUp <b d'>[ <c' e'> <d'_2 f'_1> \set stemRightBeamCount = 1 <e'_5 gis'_3> \set stemLeftBeamCount = 1 <f' a'> <gis' b'> <a'_2 c''_1> <gis'_3 b'_1>] |
\noBreak
\stemDown <f' a'>[ <e' gis'> <d'^2 f'^1> \set stemRightBeamCount = 1 <c'^3 e'^1> \clef bass \set stemLeftBeamCount = 1 <b d'> <a c'> <gis^3 b^1> <f a>] |
\noBreak
\stemDown <e gis>[ <d^2 f^1> <c^3 e^1> \set stemRightBeamCount = 1 <b, d> \set stemLeftBeamCount = 1 <a,^5 c^3> <b, d> <c e> <d^2 f^1>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.56) (alignment-distances . (12.17)))
\euterpes-bars "41.59 73.86 105.7 114.46"
\stemDown <e^5 gis^3>16[ <f a> <gis b> \set stemRightBeamCount = 1 <a-\tweak extra-offset #'(0.5 . 6.9) _5 c'-\tweak extra-offset #'(0.5 . 6.9) _3> \clef treble \set stemLeftBeamCount = 1 <b d'> <c' e'> <d'^2 f'^1> <e'^5 gis'^3>] |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <f' a'>16[ <gis' b'> <a'_2 c''_1> \set stemRightBeamCount = 1 <gis'_3 b'_1> \set stemLeftBeamCount = 1 <f' a'> <e' gis'> <d'_2 f'_1> <c'_3 e'_1>] } >> |
\noBreak
\stemDown <b d'>[ <a c'> <gis^3 b^1> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <e gis> <d^2 f^1> <c^3 e^1> <b, d>] \bar ":|."
\noBreak
\stemUp <a,_5 c_3>2 \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIk } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIk } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

rightLIIl = {
\key d \minor
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.53) (alignment-distances . (12.79)))
\euterpes-bars "38.22 63.56 92.19 113.2"
\stemDown <d'-\tweak extra-offset #'(0 . -2) ^1 f'-\tweak extra-offset #'(0 . -2) ^3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.0 . 5.0) \fontsize #1.8 "D minor."[ <e'-\tweak extra-offset #'(0 . -1.5) ^2 g'-\tweak extra-offset #'(0 . -1.5) ^4> <f'-\tweak extra-offset #'(0 . -1) ^3 a'-\tweak extra-offset #'(0 . -1) ^5> \set stemRightBeamCount = 1 <g'-\tweak extra-offset #'(0 . -0.4) ^1 bes'-\tweak extra-offset #'(0 . -0.4) ^2> \set stemLeftBeamCount = 1 <a'^1 cis''^3> <bes'^2 d''^4> <cis''^3 e''^5> <d''^1 f''^3>] |
\noBreak
\stemDown <e'' g''>[ <f'' a''> <g''^1 bes''^2> \set stemRightBeamCount = 1 <a''^1 cis'''^3> \set stemLeftBeamCount = 1 <bes'' d'''> <cis''' e'''> <d'''^1 f'''^3> <cis'''^3 e'''^5>] |
\noBreak
\stemDown <bes'' d'''>[ <a'' cis'''> <g''^1 bes''^2> \set stemRightBeamCount = 1 <f''^3 a''^5> \set stemLeftBeamCount = 1 <e'' g''> <d'' f''> <cis''^3 e''^5> <bes' d''>] |
\noBreak
\stemUp <a' cis''>[ <g'^1 bes'^2> <f'^3 a'^5> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <d'^1 f'^3> <e' g'> <f' a'> <g'^1 bes'^2>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.8) (alignment-distances . (10.63)))
\euterpes-bars "40.6 70.48 105.13 114.46"
\stemDown <a'^1 cis''^3>16[ <bes' d''> <cis'' e''> \set stemRightBeamCount = 1 <d''^1 f''^3> \set stemLeftBeamCount = 1 <e'' g''> <f'' a''> <g''^1 bes''^2> <a''^1 cis'''^3>] |
\noBreak
\stemDown <bes'' d'''>[ <cis''' e'''> <d'''^1 f'''^3> \set stemRightBeamCount = 1 <cis'''^3 e'''^5> \set stemLeftBeamCount = 1 <bes'' d'''> <a'' cis'''> <g''^1 bes''^2> <f''^3 a''^5>] |
\noBreak
\stemDown <e'' g''>[ <d'' f''> <cis''^3 e''^5> \set stemRightBeamCount = 1 <bes' d''> \set stemLeftBeamCount = 1 <a' cis''> <g'^1 bes'^2> <f'^3 a'^5> <e' g'>] \bar ":|."
\noBreak
\stemUp <d'^1 f'^3>2 \bar "|."
}

leftLIIl = {
\key d \minor
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.53) (alignment-distances . (12.79)))
\euterpes-bars "38.22 63.56 92.19 113.2"
\stemDown << { s16*7 s32 \clef treble s32 } { <d^5 f^3>16[ <e^4 g^2> <f^3 a^1> \set stemRightBeamCount = 1 <g^5 bes^3> \set stemLeftBeamCount = 1 <a^4 cis'^2> <bes^3 d'^1> <cis'^2 e'^1> <d'^5 f'^3>] } >> |
\noBreak
\stemUp <e' g'>[ <f' a'> <g'_5 bes'_3> \set stemRightBeamCount = 1 <a' cis''> \set stemLeftBeamCount = 1 <bes' d''> <cis''_2 e''_1> <d''_4 f''_2> <cis''_2 e''_1>] |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <bes'_3 d''_1>16[ <a' cis''> <g' bes'> \set stemRightBeamCount = 1 <f'_3 a'_1> \set stemLeftBeamCount = 1 <e' g'> <d' f'> <cis'_2 e'_1> <bes_3 d'_1>] } >> |
\noBreak
\stemDown << { s16*7 s32 \clef treble s32 } { <a cis'>16[ <g bes> <f^3 a^1> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <d^5 f^3> <e g> <f a> <g^5 bes^3>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.8) (alignment-distances . (10.63)))
\euterpes-bars "40.6 70.48 105.13 114.46"
\stemUp <a cis'>16[ <bes d'> <cis'_2 e'_1> \set stemRightBeamCount = 1 <d'_5 f'_3> \set stemLeftBeamCount = 1 <e' g'> <f' a'> <g'_5 bes'_3> <a' cis''>] |
\noBreak
\stemDown <bes' d''>[ <cis''^2 e''^1> <d''^4 f''^2> \set stemRightBeamCount = 1 <cis''^2 e''^1> \set stemLeftBeamCount = 1 <bes'^3 d''^1> <a' cis''> <g' bes'> <f'^3 a'^1>] |
\noBreak
\stemDown <e' g'>[ <d' f'> <cis'^2 e'^1> \set stemRightBeamCount = 1 <bes^3 d'^1> \clef bass \set stemLeftBeamCount = 1 <a cis'!> <g bes> <f-\tweak extra-offset #'(0.5 . 6.7) _3 a-\tweak extra-offset #'(0.5 . 6.7) _1> <e g>] \bar ":|."
\noBreak
\stemDown <d-\tweak extra-offset #'(0.5 . 0) _5 f-\tweak extra-offset #'(0.5 . 0) _3>2 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIl } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIl } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

rightLIIm = {
\key g \minor
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.7) (alignment-distances . (12.07)))
\euterpes-bars "38.18 65.33 92.06 113.2"
\stemUp <g^1 bes^3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.8 . 6.1) \fontsize #1.8 "G minor."[ <a^2 c'^4> <bes^3 d'^5> \set stemRightBeamCount = 1 <c'^1 ees'^2> \set stemLeftBeamCount = 1 <d'^1 fis'^3> <ees'^2 g'^4> <fis'^3 a'^5> <g'^1 bes'^3>] |
\noBreak
\stemDown <a' c''>[ <bes' d''> <c''^1 ees''^2> \set stemRightBeamCount = 1 <d''^1 fis''^3> \set stemLeftBeamCount = 1 <ees'' g''> <fis'' a''> <g''^1 bes''^3> <fis''^3 a''^5>] |
\noBreak
\stemDown <ees'' g''>[ <d'' fis''> <c''^1 ees''^2> \set stemRightBeamCount = 1 <bes'^3 d''^5> \set stemLeftBeamCount = 1 <a' c''> <g' bes'> <fis'^3 a'^5> <ees' g'>] |
\noBreak
\stemUp <d' fis'>[ <c'^1 ees'^2> <bes^3 d'^5> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <g^1 bes^3> <a c'> <bes d'> <c'^1 ees'^2>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.1) (alignment-distances . (11.39)))
\euterpes-bars "42.99 73.71 104.47 114.46"
\stemDown <d'^1 fis'^3>16[ <ees' g'> <fis' a'> \set stemRightBeamCount = 1 <g'^1 bes'^3> \set stemLeftBeamCount = 1 <a' c''> <bes' d''> <c''^1 ees''^2> <d''^1 fis''^3>] |
\noBreak
\stemDown <ees'' g''>[ <fis'' a''> <g''^1 bes''^3> \set stemRightBeamCount = 1 <fis''^3 a''^5> \set stemLeftBeamCount = 1 <ees'' g''> <d'' fis''> <c''^1 ees''^2> <bes'^3 d''^5>] |
\noBreak
\stemUp <a' c''>[ <g' bes'> <fis'^3 a'^5> \set stemRightBeamCount = 1 <ees' g'> \set stemLeftBeamCount = 1 <d' fis'> <c'^1 ees'^2> <bes^3 d'^5> <a c'>] \bar ":|."
\noBreak
\stemUp <g^1 bes^3>2 \bar "|."
}

leftLIIm = {
\key g \minor
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.7) (alignment-distances . (12.07)))
\euterpes-bars "38.18 65.33 92.06 113.2"
\stemDown << { s16*7 s32 \clef treble s32 } { <g,^5 bes,^3>16[ <a,^4 c^2> <bes,^3 d^1> \set stemRightBeamCount = 1 <c^5 ees^3> \set stemLeftBeamCount = 1 <d^4 fis^2> <ees^3 g^1> <fis^2 a^1> <g^5 bes^3>] } >> |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <a c'>16[ <bes d'> <c'_5 ees'_3> \set stemRightBeamCount = 1 <d' fis'> \set stemLeftBeamCount = 1 <ees' g'> <fis'_2 a'_1> <g'_4 bes'_2> <fis'_2 a'_1>] } >> |
\noBreak
\stemDown <ees'^3 g'^1>[ <d' fis'> <c' ees'> \set stemRightBeamCount = 1 <bes^3 d'^1> \set stemLeftBeamCount = 1 <a c'> <g bes> <fis^2 a^1> <ees^3 g^1>] |
\noBreak
\stemDown <d fis>[ <c ees> <bes,^3 d^1> \set stemRightBeamCount = 1 <a, c> \set stemLeftBeamCount = 1 <g,^5 bes,^3> <a, c> <bes, d> <c^5 ees^3>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.1) (alignment-distances . (11.39)))
\euterpes-bars "42.99 73.71 104.47 114.46"
\stemDown << { s16*7 s32 \clef treble s32 } { <d fis>16[ <ees g> <fis^2 a^1> \set stemRightBeamCount = 1 <g^5 bes^3> \set stemLeftBeamCount = 1 <a c'> <bes d'> <c'^5 ees'^3> <d' fis'>] } >> |
\noBreak
\stemUp << { s16*7 s32 \clef bass s32 } { <ees' g'>16[ <fis'_2 a'_1> <g'_4 bes'_2> \set stemRightBeamCount = 1 <fis'_2 a'_1> \set stemLeftBeamCount = 1 <ees'_3 g'_1> <d' fis'> <c' ees'> <bes_3 d'_1>] } >> |
\noBreak
\stemDown <a c'>[ <g bes> <fis^2 a^1> \set stemRightBeamCount = 1 <ees^3 g^1> \set stemLeftBeamCount = 1 <d fis> <c ees> <bes,^3 d^1> <a, c>] \bar ":|."
\noBreak
\stemUp <g,_5 bes,_3>2 \bar "|."
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 2/4 \new Voice = "rh" { \rightLIIm } }
    \new Staff = "lower" { \clef bass \time 2/4 \new Voice = "lh" { \leftLIIm } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

\noPageBreak

\pageBreak

\markup \vspace #2.19
\noPageBreak
\markup \line { \hspace #34.7 \fontsize #3.0 \raise #1.2 "Scales in Octaves in the 24 Keys." }
\noPageBreak
\markup \line { \hspace #5.0 \override #'(line-width . 115) \justify-line { "First" "practise" "each" "of" "these" "scales" "until" "it" "can" "be" "executed" "with" "facility;" "then" "play" "through" "all" "24" "with-" } }
\noPageBreak
\markup \vspace #-0.12
\noPageBreak
\markup \line { "out" "interruption." }
\noPageBreak
\markup \vspace #-0.12
\noPageBreak
\markup \line { \hspace #5.0 \override #'(line-width . 115) \justify-line { "We" "cannot" "too" "strongly" "insist" "on" "the" "absolute" "necessity" "of" "a" "proper" "wrist-movement;" "it" "is" "the" "only" "means" } }
\noPageBreak
\markup \vspace #-0.12
\noPageBreak
\markup \line { "of" "executing" "octaves" "without" "stiffness," "and" "with" "suppleness," "vivacity" "and" "energy." }
\noPageBreak
\markup \vspace #-0.12
\noPageBreak
\markup \line { \hspace #5.0 \italic "See" "the" "explanations" "for" \concat { "N" \raise #0.7 \fontsize #-4 \underline "os" } "48" "and" "51." }
\noPageBreak
rightLIIIa = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.10) (alignment-distances . (11.83)))
\euterpes-bars "56.79 105.99"
\stemDown <c' c''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.28 . 5.4) \fontsize #-0.4 \concat { "M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 40 to 84." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.28 . 3.4) \fontsize #1.25 "C major."[ <d' d''> <e' e''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <g' g''> <a' a''> <b' b''> <c'' c'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <d'' d'''>[ <e'' e'''> <f'' f'''> \set stemRightBeamCount = 1 <g'' g'''> \set stemLeftBeamCount = 1 <a'' a'''> <b'' b'''> <c''' c''''> <b'' b'''>] |
\noBreak
\stemDown <a'' a'''>[ <g'' g'''> <f'' f'''> \set stemRightBeamCount = 1 <e'' e'''> \ottava #0 \set stemLeftBeamCount = 1 <d'' d'''> <c'' c'''> <b' b''> <a' a''>] \stemUp <g' g''>[ <f' f''> <e' e''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <c' c''> <b b'>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.55) (alignment-distances . (12.05)))
\euterpes-bars "56.42 112.61"
\stemDown <a a'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.43 . 3.1) \fontsize #1.25 "A minor."[ <b b'> <c' c''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <f' f''> <gis'! gis''!^4>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.5 . 4.6) \fontsize #-1 "(1)" <a' a''>] \stemDown <b' b''>[ <c'' c'''> <d'' d'''> \set stemRightBeamCount = 1 <e'' e'''> \ottava #1 \set Staff.ottavation = #"8" \set stemLeftBeamCount = 1 <f'' f'''> <gis''! gis'''!> <a'' a'''> <gis'' gis'''>] |
\noBreak
\stemDown <f'' f'''>[ <e'' e'''> <d'' d'''> \set stemRightBeamCount = 1 <c'' c'''> \ottava #0 \set stemLeftBeamCount = 1 <b' b''> <a' a''> <gis'! gis''!> <f' f''>] \stemUp <e' e''>[ <d' d''> <c' c''> \set stemRightBeamCount = 1 <b b'> \set stemLeftBeamCount = 1 <a a'> <bes! bes'!> <a a'> <g! g'!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.95) (alignment-distances . (11.42)))
\euterpes-bars "39.07 73.02 113.39"
\key f \major
\stemUp <f f'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.42 . 3.92) \fontsize #1.25 "F major."[ <g g'> <a a'> \set stemRightBeamCount = 1 <bes bes'> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <e' e''> <f' f''>] \stemDown <g' g''>[ <a' a''> <bes' bes''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <d'' d'''> <e'' e'''> <f'' f'''> <e'' e'''>] |
\noBreak
\stemDown <d'' d'''>[ <c'' c'''> <bes' bes''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <g' g''> <f' f''> <e' e''> <d' d''>] \stemUp <c' c''>[ <bes bes'> <a a'> \set stemRightBeamCount = 1 <g g'> \set stemLeftBeamCount = 1 <f f'> <g g'> <f f'> <e e'>] \bar "||"
\noBreak
\key d \minor
\stemDown <d' d''>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.68 . 3.74) \fontsize #1.25 "D minor."[ <e' e''> <f' f''> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <a' a''> <bes' bes''> <cis''! cis'''!> <d'' d'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <e'' e'''>[ <f'' f'''> <g'' g'''> \set stemRightBeamCount = 1 <a'' a'''> \set stemLeftBeamCount = 1 <bes'' bes'''> <cis'''! cis''''!> <d''' d''''> <cis''' cis''''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.10) (alignment-distances . (14.20)))
\euterpes-bars "44.39 79.02 112.76"
\stemDown \ottava #1 \set Staff.ottavation = #"8" <bes'' bes'''>16[ <a'' a'''> <g'' g'''> \set stemRightBeamCount = 1 <f'' f'''> \ottava #0 \set stemLeftBeamCount = 1 <e'' e'''> <d'' d'''> <cis''! cis'''!> <bes' bes''>] \stemDown <a' a''>[ <g' g''> <f' f''> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <d' d''> <ees'! ees''!> <d' d''> <c'! c''!>] \bar "||"
\noBreak
\key bes \major
\stemDown <bes bes'>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.34 . 3.27) \fontsize #1.25 "B♭ major."[ <c' c''> <d' d''> \set stemRightBeamCount = 1 <ees' ees''> \set stemLeftBeamCount = 1 <f' f''> <g' g''> <a' a''> <bes' bes''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <c'' c'''>[ <d'' d'''> <ees'' ees'''> \set stemRightBeamCount = 1 <f'' f'''> \set stemLeftBeamCount = 1 <g'' g'''> <a'' a'''> <bes'' bes'''> <a'' a'''>] |
\noBreak
\stemDown <g'' g'''>[ <f'' f'''> <ees'' ees'''> \set stemRightBeamCount = 1 <d'' d'''> \ottava #0 \set stemLeftBeamCount = 1 <c'' c'''> <bes' bes''> <a' a''> <g' g''>] \stemUp <f' f''>[ <ees' ees''> <d' d''> \set stemRightBeamCount = 1 <c' c''> \set stemLeftBeamCount = 1 <bes bes'> <c' c''> <bes bes'> <a a'>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.60) (alignment-distances . (11.70)))
\euterpes-bars "58.41 112.56"
\key g \minor
\stemUp <g g'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.22 . 3.62) \fontsize #1.25 "G minor."[ <a a'> <bes bes'> \set stemRightBeamCount = 1 <c' c''> \set stemLeftBeamCount = 1 <d' d''> <ees' ees''> <fis'! fis''!> <g' g''>] \stemDown <a' a''>[ <bes' bes''> <c'' c'''> \set stemRightBeamCount = 1 <d'' d'''> \ottava #1 \set Staff.ottavation = #"8" \set stemLeftBeamCount = 1 <ees'' ees'''> <fis''! fis'''!> <g'' g'''> <fis'' fis'''>] \ottava #0 |
\noBreak
\stemDown <ees'' ees'''>[ <d'' d'''> <c'' c'''> \set stemRightBeamCount = 1 <bes' bes''> \set stemLeftBeamCount = 1 <a' a''> <g' g''> <fis'! fis''!> <ees' ees''>] \stemUp <d' d''>[ <c' c''> <bes bes'> \set stemRightBeamCount = 1 <a a'> \set stemLeftBeamCount = 1 <g g'> <aes! aes'!> <g g'> <f! f'!>] \bar "||"
}

leftLIIIa = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.10) (alignment-distances . (11.83)))
\euterpes-bars "56.79 105.99"
\stemUp <c, c>16[ <d, d> <e, e> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <g, g> <a, a> <b, b> <c c'>] \stemDown << { s4 \clef treble s16*3 s32 \clef bass s32 } { <d d'>16[ <e e'> <f f'> \set stemRightBeamCount = 1 <g g'> \set stemLeftBeamCount = 1 <a a'> <b b'> <c' c''> <b b'>] } >> |
\noBreak
\stemDown <a a'>[ <g g'> <f f'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b, b> <a, a>] \stemUp <g, g>[ <f, f> <e, e> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <d, d> <c, c> <b,, b,>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.55) (alignment-distances . (12.05)))
\euterpes-bars "56.42 112.61"
\stemUp <a,, a,>16[ <b,, b,> <c, c> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <f, f> <gis,!_4 gis!> <a, a>] \stemDown <b, b>[ <c c'> <d d'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <f f'> <gis! gis'!> <a a'> <gis gis'>] |
\noBreak
\stemDown <f f'>[ <e e'> <d d'> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <b, b> <a, a> <gis,! gis!> <f, f>] \stemUp <e, e>[ <d, d> <c, c> \set stemRightBeamCount = 1 <b,, b,> \set stemLeftBeamCount = 1 <a,, a,> <bes,,! bes,!> <a,, a,> <g,,! g,!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.95) (alignment-distances . (11.42)))
\euterpes-bars "39.07 73.02 113.39"
\key f \major
\stemUp <f,, f,>16[ <g,, g,> <a,, a,> \set stemRightBeamCount = 1 <bes,, bes,> \set stemLeftBeamCount = 1 <c, c> <d, d> <e, e> <f, f>] \stemDown <g, g>[ <a, a> <bes, bes> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <d d'> <e e'> <f f'> <e e'>] |
\noBreak
\stemDown <d d'>[ <c c'> <bes, bes> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <g, g> <f, f> <e, e> <d, d>] \stemUp <c, c>[ <bes,, bes,> <a,, a,> \set stemRightBeamCount = 1 <g,, g,> \set stemLeftBeamCount = 1 <f,, f,> <g,, g,> <f,, f,> <e,, e,>] \bar "||"
\noBreak
\key d \minor
\stemDown <d, d>[ <e, e> <f, f> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <a, a> <bes, bes> <cis! cis'!> <d d'>] \stemDown << { s4 \clef treble s4 } { <e e'>16[ <f f'> <g g'> \set stemRightBeamCount = 1 <a a'> \set stemLeftBeamCount = 1 <bes bes'> <cis'! cis''!> <d' d''> <cis' cis''>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.10) (alignment-distances . (14.20)))
\euterpes-bars "44.39 79.02 112.76"
\stemUp <bes bes'>16[ <a a'> <g g'> \set stemRightBeamCount = 1 <f f'> \clef bass \set stemLeftBeamCount = 1 <e e'> <d d'> <cis! cis'!> <bes, bes>] \stemUp <a, a>[ <g, g> <f, f> \set stemRightBeamCount = 1 <e, e> \set stemLeftBeamCount = 1 <d, d> <ees,! ees!> <d, d> <c,! c!>] \bar "||"
\noBreak
\key bes \major
\stemUp <bes,, bes,>[ <c, c> <d, d> \set stemRightBeamCount = 1 <ees, ees> \set stemLeftBeamCount = 1 <f, f> <g, g> <a, a> <bes, bes>] \stemUp \ottava #1 \set Staff.ottavation = #"8" <c c'>[ <d d'> <ees ees'> \set stemRightBeamCount = 1 <f f'> \set stemLeftBeamCount = 1 <g g'> <a a'> <bes bes'> <a a'>] |
\noBreak
\stemUp <g g'>[ <f f'> <ees ees'> \set stemRightBeamCount = 1 <d d'> \ottava #0 \set stemLeftBeamCount = 1 <c c'> <bes, bes> <a, a> <g, g>] \stemUp <f, f>[ <ees, ees> <d, d> \set stemRightBeamCount = 1 <c, c> \set stemLeftBeamCount = 1 <bes,, bes,> <c, c> <bes,, bes,> <a,, a,>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.60) (alignment-distances . (11.70)))
\euterpes-bars "58.41 112.56"
\key g \minor
\stemUp <g,, g,>16_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.7 . -6.7) \fontsize #-0.8 \concat { \fontsize #1 "(1)" " In all scales in Octaves, the black keys are to be taken with the 4" \underline "ᵗʰ" " finger of either hand." }[ <a,, a,> <bes,, bes,> \set stemRightBeamCount = 1 <c, c> \set stemLeftBeamCount = 1 <d, d> <ees, ees> <fis,! fis!> <g, g>] \stemDown <a, a>[ <bes, bes> <c c'> \set stemRightBeamCount = 1 <d d'> \set stemLeftBeamCount = 1 <ees ees'> <fis! fis'!> <g g'> <fis fis'>] |
\noBreak
\stemDown <ees ees'>[ <d d'> <c c'> \set stemRightBeamCount = 1 <bes, bes> \set stemLeftBeamCount = 1 <a, a> <g, g> <fis,! fis!> <ees, ees>] \stemUp <d, d>[ <c, c> <bes,, bes,> \set stemRightBeamCount = 1 <a,, a,> \set stemLeftBeamCount = 1 <g,, g,> <aes,,! aes,!> <g,, g,> <f,,! f,!>] \bar "||"
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "53."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightLIIIa } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lh" { \leftLIIIa } }
  >>
  \layout {
    indent = 12.65\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}
\noPageBreak
\pageBreak

rightLIVa = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.60) (alignment-distances . (10.17)))
\euterpes-bars "59.37 112.63"
\key ees \major
\stemDown <ees' ees''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.1 . 4.02) \fontsize #1.25 "E♭ major."[ <f' f''> <g' g''> \set stemRightBeamCount = 1 <aes' aes''> \set stemLeftBeamCount = 1 <bes' bes''> <c'' c'''> <d'' d'''> <ees'' ees'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <f'' f'''>[ <g'' g'''> <aes'' aes'''> \set stemRightBeamCount = 1 <bes'' bes'''> \set stemLeftBeamCount = 1 <c''' c''''> <d''' d''''> <ees''' ees''''> <d''' d''''>] |
\noBreak
\stemDown <c''' c''''>[ <bes'' bes'''> <aes'' aes'''> \set stemRightBeamCount = 1 <g'' g'''> \ottava #0 \set stemLeftBeamCount = 1 <f'' f'''> <ees'' ees'''> <d'' d'''> <c'' c'''>] \stemDown <bes' bes''>[ <aes' aes''> <g' g''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <ees' ees''> <f' f''> <ees' ees''> <d' d''>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.01) (alignment-distances . (12.61)))
\euterpes-bars "61.47 112.63"
\key c \minor
\stemDown <c' c''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.45 . 3.63) \fontsize #1.25 "C minor."[ <d' d''> <ees' ees''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <g' g''> <aes' aes''> <b'! b''!> <c'' c'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <d'' d'''>[ <ees'' ees'''> <f'' f'''> \set stemRightBeamCount = 1 <g'' g'''> \set stemLeftBeamCount = 1 <aes'' aes'''> <b''! b'''!> <c''' c''''> <b'' b'''>] |
\noBreak
\stemDown <aes'' aes'''>[ <g'' g'''> <f'' f'''> \set stemRightBeamCount = 1 <ees'' ees'''> \ottava #0 \set stemLeftBeamCount = 1 <d'' d'''> <c'' c'''> <b'! b''!> <aes' aes''>] \stemUp <g' g''>[ <f' f''> <ees' ees''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <c' c''> <des'! des''!> <c' c''> <bes! bes'!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.57) (alignment-distances . (12.28)))
\euterpes-bars "61.99 112.63"
\key aes \major
\stemDown <aes aes'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.31 . 3.76) \fontsize #1.25 "A♭ major."[ <bes bes'> <c' c''> \set stemRightBeamCount = 1 <des' des''> \set stemLeftBeamCount = 1 <ees' ees''> <f' f''> <g' g''> <aes' aes''>] \stemDown <bes' bes''>[ <c'' c'''> <des'' des'''> \set stemRightBeamCount = 1 <ees'' ees'''> \ottava #1 \set Staff.ottavation = #"8" \set stemLeftBeamCount = 1 <f'' f'''> <g'' g'''> <aes'' aes'''> <g'' g'''>] |
\noBreak
\stemDown <f'' f'''>[ <ees'' ees'''> <des'' des'''> \set stemRightBeamCount = 1 <c'' c'''> \ottava #0 \set stemLeftBeamCount = 1 <bes' bes''> <aes' aes''> <g' g''> <f' f''>] \stemUp <ees' ees''>[ <des' des''> <c' c''> \set stemRightBeamCount = 1 <bes bes'> \set stemLeftBeamCount = 1 <aes aes'> <bes bes'> <aes aes'> <g g'>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.48) (alignment-distances . (11.83)))
\euterpes-bars "60.41 112.63"
\key f \minor
\stemDown <f' f''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.53 . 3.63) \fontsize #1.25 "F minor."[ <g' g''> <aes' aes''> \set stemRightBeamCount = 1 <bes' bes''> \set stemLeftBeamCount = 1 <c'' c'''> <des'' des'''> <e''! e'''!> <f'' f'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <g'' g'''>[ <aes'' aes'''> <bes'' bes'''> \set stemRightBeamCount = 1 <c''' c''''> \set stemLeftBeamCount = 1 <des''' des''''> <e'''! e''''!> <f''' f''''> <e''' e''''>] |
\noBreak
\stemDown <des''' des''''>[ <c''' c''''> <bes'' bes'''> \set stemRightBeamCount = 1 <aes'' aes'''> \set stemLeftBeamCount = 1 <g'' g'''> <f'' f'''> <e''! e'''!> <des'' des'''>] \stemDown \ottava #0 <c'' c'''>[ <bes' bes''> <aes' aes''> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <f' f''> <ges'! ges''!> <f' f''> <ees'! ees''!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.58) (alignment-distances . (12.02)))
\euterpes-bars "60.79 112.63"
\key des \major
\stemDown <des' des''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.73 . 3.93) \fontsize #1.25 "D♭ major."[ <ees' ees''> <f' f''> \set stemRightBeamCount = 1 <ges' ges''> \set stemLeftBeamCount = 1 <aes' aes''> <bes' bes''> <c'' c'''> <des'' des'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <ees'' ees'''>[ <f'' f'''> <ges'' ges'''> \set stemRightBeamCount = 1 <aes'' aes'''> \set stemLeftBeamCount = 1 <bes'' bes'''> <c''' c''''> <des''' des''''> <c''' c''''>] |
\noBreak
\stemDown <bes'' bes'''>[ <aes'' aes'''> <ges'' ges'''> \set stemRightBeamCount = 1 <f'' f'''> \ottava #0 \set stemLeftBeamCount = 1 <ees'' ees'''> <des'' des'''> <c'' c'''> <bes' bes''>] \stemDown <aes' aes''>[ <ges' ges''> <f' f''> \set stemRightBeamCount = 1 <ees' ees''> \set stemLeftBeamCount = 1 <des' des''> <ees' ees''> <des' des''> <c' c''>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.95) (alignment-distances . (12.59)))
\euterpes-bars "58.7 112.63"
\key bes \minor
\stemDown <bes bes'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.65 . 3.76) \fontsize #1.25 "B♭ minor."[ <c' c''> <des' des''> \set stemRightBeamCount = 1 <ees' ees''> \set stemLeftBeamCount = 1 <f' f''> <ges' ges''> <a'! a''!> <bes' bes''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <c'' c'''>[ <des'' des'''> <ees'' ees'''> \set stemRightBeamCount = 1 <f'' f'''> \set stemLeftBeamCount = 1 <ges'' ges'''> <a''! a'''!> <bes'' bes'''> <a'' a'''>] |
\noBreak
\stemDown <ges'' ges'''>[ <f'' f'''> <ees'' ees'''> \set stemRightBeamCount = 1 <des'' des'''> \ottava #0 \set stemLeftBeamCount = 1 <c'' c'''> <bes' bes''> <a'! a''!> <ges' ges''>] \stemUp <f' f''>[ <ees' ees''> <des' des''> \set stemRightBeamCount = 1 <c' c''> \set stemLeftBeamCount = 1 <bes bes'> <ces'! ces''!> <bes bes'> <aes! aes'!>] \bar "||"
}

leftLIVa = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.60) (alignment-distances . (10.17)))
\euterpes-bars "59.37 112.63"
\key ees \major
\stemDown <ees, ees>16[ <f, f> <g, g> \set stemRightBeamCount = 1 <aes, aes> \set stemLeftBeamCount = 1 <bes, bes> <c c'> <d d'> <ees ees'>] \stemUp \clef treble <f f'>[ <g g'> <aes aes'> \set stemRightBeamCount = 1 <bes bes'> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <ees' ees''> <d' d''>] |
\noBreak
\stemDown << { s4 \clef bass s4 } { <c' c''>16[ <bes bes'> <aes aes'> \set stemRightBeamCount = 1 <g g'> \set stemLeftBeamCount = 1 <f f'> <ees ees'> <d d'> <c c'>] } >> \stemUp <bes, bes>[ <aes, aes> <g, g> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <ees, ees> <f, f> <ees, ees> <d, d>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.01) (alignment-distances . (12.61)))
\euterpes-bars "61.47 112.63"
\key c \minor
\stemDown <c, c>16[ <d, d> <ees, ees> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <g, g> <aes, aes> <b,! b!> <c c'>] \stemDown << { s4 \clef treble s16*3 s32 \clef bass s32 } { <d d'>16[ <ees ees'> <f f'> \set stemRightBeamCount = 1 <g g'> \set stemLeftBeamCount = 1 <aes aes'> <b! b'!> <c' c''> <b b'>] } >> |
\noBreak
\stemDown <aes aes'>[ <g g'> <f f'> \set stemRightBeamCount = 1 <ees ees'> \set stemLeftBeamCount = 1 <d d'> <c c'> <b,! b!> <aes, aes>] \stemUp <g, g>[ <f, f> <ees, ees> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <c, c> <des,! des!> <c, c> <bes,,! bes,!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.57) (alignment-distances . (12.28)))
\euterpes-bars "61.99 112.63"
\key aes \major
\stemUp <aes,, aes,>16[ <bes,, bes,> <c, c> \set stemRightBeamCount = 1 <des, des> \set stemLeftBeamCount = 1 <ees, ees> <f, f> <g, g> <aes, aes>] \stemDown <bes, bes>[ <c c'> <des des'> \set stemRightBeamCount = 1 <ees ees'> \set stemLeftBeamCount = 1 <f f'> <g g'> <aes aes'> <g g'>] |
\noBreak
\stemDown <f f'>[ <ees ees'> <des des'> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <bes, bes> <aes, aes> <g, g> <f, f>] \stemUp <ees, ees>[ <des, des> <c, c> \set stemRightBeamCount = 1 <bes,, bes,> \set stemLeftBeamCount = 1 <aes,, aes,> <bes,, bes,> <aes,, aes,> <g,, g,>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.48) (alignment-distances . (11.83)))
\euterpes-bars "60.41 112.63"
\key f \minor
\stemDown <f, f>16[ <g, g> <aes, aes> \set stemRightBeamCount = 1 <bes, bes> \set stemLeftBeamCount = 1 <c c'> <des des'> <e! e'!> <f f'>] \stemUp \clef treble <g g'>[ <aes aes'> <bes bes'> \set stemRightBeamCount = 1 <c' c''> \set stemLeftBeamCount = 1 <des' des''> <e'! e''!> <f' f''> <e' e''>] |
\noBreak
\stemDown << { s4 \clef bass s4 } { <des' des''>16[ <c' c''> <bes bes'> \set stemRightBeamCount = 1 <aes aes'> \set stemLeftBeamCount = 1 <g g'> <f f'> <e! e'!> <des des'>] } >> \stemDown <c c'>[ <bes, bes> <aes, aes> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <f, f> <ges,! ges!> <f, f> <ees,! ees!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.58) (alignment-distances . (12.02)))
\euterpes-bars "60.79 112.63"
\key des \major
\stemDown <des, des>16[ <ees, ees> <f, f> \set stemRightBeamCount = 1 <ges, ges> \set stemLeftBeamCount = 1 <aes, aes> <bes, bes> <c c'> <des des'>] \stemDown << { s4 \clef treble s4 } { <ees ees'>16[ <f f'> <ges ges'> \set stemRightBeamCount = 1 <aes aes'> \set stemLeftBeamCount = 1 <bes bes'> <c' c''> <des' des''> <c' c''>] } >> |
\noBreak
\stemDown << { s4 \clef bass s4 } { <bes bes'>16[ <aes aes'> <ges ges'> \set stemRightBeamCount = 1 <f f'> \set stemLeftBeamCount = 1 <ees ees'> <des des'> <c c'> <bes, bes>] } >> \stemUp <aes, aes>[ <ges, ges> <f, f> \set stemRightBeamCount = 1 <ees, ees> \set stemLeftBeamCount = 1 <des, des> <ees, ees> <des, des> <c, c>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.95) (alignment-distances . (12.59)))
\euterpes-bars "58.7 112.63"
\key bes \minor
\stemUp <bes,, bes,>16[ <c, c> <des, des> \set stemRightBeamCount = 1 <ees, ees> \set stemLeftBeamCount = 1 <f, f> <ges, ges> <a,! a!> <bes, bes>] \stemDown <c c'>[ <des des'> <ees ees'> \set stemRightBeamCount = 1 <f f'> \set stemLeftBeamCount = 1 <ges ges'> <a! a'!> <bes bes'> <a a'>] |
\noBreak
\stemDown <ges ges'>[ <f f'> <ees ees'> \set stemRightBeamCount = 1 <des des'> \set stemLeftBeamCount = 1 <c c'> <bes, bes> <a,! a!> <ges, ges>] \stemUp <f, f>[ <ees, ees> <des, des> \set stemRightBeamCount = 1 <c, c> \set stemLeftBeamCount = 1 <bes,, bes,> <ces,! ces!> <bes,, bes,> <aes,,! aes,!>] \bar "||"
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" \with { \omit TimeSignature } { \clef treble \time 4/4 \new Voice = "rh" { \rightLIVa } }
    \new Staff = "lower" \with { \omit TimeSignature } { \clef bass \time 4/4 \new Voice = "lh" { \leftLIVa } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}
\noPageBreak
\pageBreak

rightLIVb = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.38) (alignment-distances . (10.42)))
\euterpes-bars "66.94 121.76"
\key ges \major
\stemUp <ges ges'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-8.84 . 3.58) \fontsize #1.25 "G major."[ <aes aes'> <bes bes'> \set stemRightBeamCount = 1 <ces' ces''> \set stemLeftBeamCount = 1 <des' des''> <ees' ees''> <f' f''> <ges' ges''>] \stemDown <aes' aes''>[ <bes' bes''> <ces'' ces'''> \set stemRightBeamCount = 1 <des'' des'''> \set stemLeftBeamCount = 1 <ees'' ees'''> <f'' f'''> <ges'' ges'''> <f'' f'''>] |
\noBreak
\stemDown <ees'' ees'''>[ <des'' des'''> <ces'' ces'''> \set stemRightBeamCount = 1 <bes' bes''> \set stemLeftBeamCount = 1 <aes' aes''> <ges' ges''> <f' f''> <ees' ees''>] \stemUp <des' des''>[ <ces' ces''> <bes bes'> \set stemRightBeamCount = 1 <aes aes'> \set stemLeftBeamCount = 1 <ges ges'> <aes aes'> <ges ges'> <f f'>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.94) (alignment-distances . (12.12)))
\euterpes-bars "65.4 122.14"
\key ees \minor
\stemDown <ees' ees''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-8.75 . 5.66) \fontsize #1.25 "E♭ minor."[ <f' f''> <ges' ges''> \set stemRightBeamCount = 1 <aes' aes''> \set stemLeftBeamCount = 1 <bes' bes''> <ces'' ces'''> <d''! d'''!> <ees'' ees'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <f'' f'''>[ <ges'' ges'''> <aes'' aes'''> \set stemRightBeamCount = 1 <bes'' bes'''> \set stemLeftBeamCount = 1 <ces''' ces''''> <d'''! d''''!> <ees''' ees''''> <d''' d''''>] |
\noBreak
\stemDown <ces''' ces''''>[ <bes'' bes'''> <aes'' aes'''> \set stemRightBeamCount = 1 <ges'' ges'''> \set stemLeftBeamCount = 1 <f'' f'''> <ees'' ees'''> <d''! d'''!> <ces'' ces'''>] \stemDown \ottava #0 <bes' bes''>[ <aes' aes''> <ges' ges''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <ees' ees''> <fes'! fes''!> <ees' ees''> <des'! des''!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.62) (alignment-distances . (12.66)))
\euterpes-bars "67.3 123.16"
\key b \major
\stemDown <b b'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-7.97 . 3.97) \fontsize #1.25 "B major."[ <cis' cis''> <dis' dis''> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <fis' fis''> <gis' gis''> <ais' ais''> <b' b''>] \stemDown <cis'' cis'''>[ <dis'' dis'''> <e'' e'''> \set stemRightBeamCount = 1 <fis'' fis'''> \ottava #1 \set Staff.ottavation = #"8" \set stemLeftBeamCount = 1 <gis'' gis'''> <ais'' ais'''> <b'' b'''> <ais'' ais'''>] |
\noBreak
\stemDown <gis'' gis'''>[ <fis'' fis'''> <e'' e'''> \set stemRightBeamCount = 1 <dis'' dis'''> \ottava #0 \set stemLeftBeamCount = 1 <cis'' cis'''> <b' b''> <ais' ais''> <gis' gis''>] \stemUp <fis' fis''>[ <e' e''> <dis' dis''> \set stemRightBeamCount = 1 <cis' cis''> \set stemLeftBeamCount = 1 <b b'> <cis' cis''> <b b'> <ais ais'>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.07) (alignment-distances . (10.29)))
\euterpes-bars "66.51 124.98"
\key gis \minor
\stemUp <gis gis'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-8.14 . 4.36) \fontsize #1.25 "G♯ minor."[ <ais ais'> <b b'> \set stemRightBeamCount = 1 <cis' cis''> \set stemLeftBeamCount = 1 <dis' dis''> <e' e''> <fisis'! fisis''!> <gis' gis''>] \stemDown <ais' ais''>[ <b' b''> <cis'' cis'''> \set stemRightBeamCount = 1 <dis'' dis'''> \set stemLeftBeamCount = 1 <e'' e'''> <fisis''! fisis'''!> <gis'' gis'''> <fisis'' fisis'''>] |
\noBreak
\stemDown <e'' e'''>[ <dis'' dis'''> <cis'' cis'''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <ais' ais''> <gis' gis''> <fisis'! fisis''!> <e' e''>] \stemUp <dis' dis''>[ <cis' cis''> <b b'> \set stemRightBeamCount = 1 <ais ais'> \set stemLeftBeamCount = 1 <gis gis'> <a! a'!> <gis gis'> <fis! fis'!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.24) (alignment-distances . (12.72)))
\euterpes-bars "66.37 124.37"
\key e \major
\stemDown <e' e''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-7.07 . 4.36) \fontsize #1.25 "E major."[ <fis' fis''> <gis' gis''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <b' b''> <cis'' cis'''> <dis'' dis'''> <e'' e'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <fis'' fis'''>[ <gis'' gis'''> <a'' a'''> \set stemRightBeamCount = 1 <b'' b'''> \set stemLeftBeamCount = 1 <cis''' cis''''> <dis''' dis''''> <e''' e''''> <dis''' dis''''>] |
\noBreak
\stemDown <cis''' cis''''>[ <b'' b'''> <a'' a'''> \set stemRightBeamCount = 1 <gis'' gis'''> \set stemLeftBeamCount = 1 <fis'' fis'''> <e'' e'''> <dis'' dis'''> <cis'' cis'''>] \stemDown \ottava #0 <b' b''>[ <a' a''> <gis' gis''> \set stemRightBeamCount = 1 <fis' fis''> \set stemLeftBeamCount = 1 <e' e''> <fis' fis''> <e' e''> <dis' dis''>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.17) (alignment-distances . (12.63)))
\euterpes-bars "68.49 124.83"
\key cis \minor
\stemDown <cis' cis''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-7.11 . 5.53) \fontsize #1.25 "C♯ minor."[ <dis' dis''> <e' e''> \set stemRightBeamCount = 1 <fis' fis''> \set stemLeftBeamCount = 1 <gis' gis''> <a' a''> <bis'! bis''!> <cis'' cis'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <dis'' dis'''>[ <e'' e'''> <fis'' fis'''> \set stemRightBeamCount = 1 <gis'' gis'''> \set stemLeftBeamCount = 1 <a'' a'''> <bis''! bis'''!> <cis''' cis''''> <bis'' bis'''>] |
\noBreak
\stemDown <a'' a'''>[ <gis'' gis'''> <fis'' fis'''> \set stemRightBeamCount = 1 <e'' e'''> \ottava #0 \set stemLeftBeamCount = 1 <dis'' dis'''> <cis'' cis'''> <bis'! bis''!> <a' a''>] \stemUp <gis' gis''>[ <fis' fis''> <e' e''> \set stemRightBeamCount = 1 <dis' dis''> \set stemLeftBeamCount = 1 <cis' cis''> <d'! d''!> <cis' cis''> <b! b'!>] \bar "||"
}

leftLIVb = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.38) (alignment-distances . (10.42)))
\euterpes-bars "66.94 121.76"
\key ges \major
\stemUp <ges,, ges,>16[ <aes,, aes,> <bes,, bes,> \set stemRightBeamCount = 1 <ces, ces> \set stemLeftBeamCount = 1 <des, des> <ees, ees> <f, f> <ges, ges>] \stemDown <aes, aes>[ <bes, bes> <ces ces'> \set stemRightBeamCount = 1 <des des'> \set stemLeftBeamCount = 1 <ees ees'> <f f'> <ges ges'> <f f'>] |
\noBreak
\stemDown <ees ees'>[ <des des'> <ces ces'> \set stemRightBeamCount = 1 <bes, bes> \set stemLeftBeamCount = 1 <aes, aes> <ges, ges> <f, f> <ees, ees>] \stemUp <des, des>[ <ces, ces> <bes,, bes,> \set stemRightBeamCount = 1 <aes,, aes,> \set stemLeftBeamCount = 1 <ges,, ges,> <aes,, aes,> <ges,, ges,> <f,, f,>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.94) (alignment-distances . (12.12)))
\euterpes-bars "65.4 122.14"
\key ees \minor
\stemDown <ees, ees>16[ <f, f> <ges, ges> \set stemRightBeamCount = 1 <aes, aes> \set stemLeftBeamCount = 1 <bes, bes> <ces ces'> <d! d'!> <ees ees'>] \stemUp \clef treble <f f'>[ <ges ges'> <aes aes'> \set stemRightBeamCount = 1 <bes bes'> \set stemLeftBeamCount = 1 <ces' ces''> <d'! d''!> <ees' ees''> <d' d''>] |
\noBreak
\stemDown << { s4 \clef bass s4 } { <ces' ces''>16[ <bes bes'> <aes aes'> \set stemRightBeamCount = 1 <ges ges'> \set stemLeftBeamCount = 1 <f f'> <ees ees'> <d! d'!> <ces ces'>] } >> \stemUp <bes, bes>[ <aes, aes> <ges, ges> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <ees, ees> <fes,! fes!> <ees, ees> <des,! des!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.62) (alignment-distances . (12.66)))
\euterpes-bars "67.3 123.16"
\key b \major
\stemUp <b,, b,>16[ <cis, cis> <dis, dis> \set stemRightBeamCount = 1 <e, e> \set stemLeftBeamCount = 1 <fis, fis> <gis, gis> <ais, ais> <b, b>] \stemDown <cis cis'>[ <dis dis'> <e e'> \set stemRightBeamCount = 1 <fis fis'> \set stemLeftBeamCount = 1 <gis gis'> <ais ais'> <b b'> <ais ais'>] |
\noBreak
\stemDown <gis gis'>[ <fis fis'> <e e'> \set stemRightBeamCount = 1 <dis dis'> \set stemLeftBeamCount = 1 <cis cis'> <b, b> <ais, ais> <gis, gis>] \stemUp <fis, fis>[ <e, e> <dis, dis> \set stemRightBeamCount = 1 <cis, cis> \set stemLeftBeamCount = 1 <b,, b,> <cis, cis> <b,, b,> <ais,, ais,>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.07) (alignment-distances . (10.29)))
\euterpes-bars "66.51 124.98"
\key gis \minor
\stemUp <gis,, gis,>16[ <ais,, ais,> <b,, b,> \set stemRightBeamCount = 1 <cis, cis> \set stemLeftBeamCount = 1 <dis, dis> <e, e> <fisis,! fisis!> <gis, gis>] \stemDown <ais, ais>[ <b, b> <cis cis'> \set stemRightBeamCount = 1 <dis dis'> \set stemLeftBeamCount = 1 <e e'> <fisis! fisis'!> <gis gis'> <fisis fisis'>] |
\noBreak
\stemDown <e e'>[ <dis dis'> <cis cis'> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <ais, ais> <gis, gis> <fisis,! fisis!> <e, e>] \stemUp <dis, dis>[ <cis, cis> <b,, b,> \set stemRightBeamCount = 1 <ais,, ais,> \set stemLeftBeamCount = 1 <gis,, gis,> <a,,! a,!> <gis,, gis,> <fis,,! fis,!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.24) (alignment-distances . (12.72)))
\euterpes-bars "66.37 124.37"
\key e \major
\stemDown <e, e>16[ <fis, fis> <gis, gis> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <b, b> <cis cis'> <dis dis'> <e e'>] \stemDown << { s4 \clef treble s4 } { <fis fis'>16[ <gis gis'> <a a'> \set stemRightBeamCount = 1 <b b'> \set stemLeftBeamCount = 1 <cis' cis''> <dis' dis''> <e' e''> <dis' dis''>] } >> |
\noBreak
\stemDown << { s4 \clef bass s4 } { <cis' cis''>16[ <b b'> <a a'> \set stemRightBeamCount = 1 <gis gis'> \set stemLeftBeamCount = 1 <fis fis'> <e e'> <dis dis'> <cis cis'>] } >> \stemUp <b, b>[ <a, a> <gis, gis> \set stemRightBeamCount = 1 <fis, fis> \set stemLeftBeamCount = 1 <e, e> <fis, fis> <e, e> <dis, dis>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.17) (alignment-distances . (12.63)))
\euterpes-bars "68.49 124.83"
\key cis \minor
\stemDown <cis, cis>16[ <dis, dis> <e, e> \set stemRightBeamCount = 1 <fis, fis> \set stemLeftBeamCount = 1 <gis, gis> <a, a> <bis,! bis!> <cis cis'>] \stemDown << { s4 \clef treble s16*3 s32 \clef bass s32 } { <dis dis'>16[ <e e'> <fis fis'> \set stemRightBeamCount = 1 <gis gis'> \set stemLeftBeamCount = 1 <a a'> <bis! bis'!> <cis' cis''> <bis bis'>] } >> |
\noBreak
\stemDown <a a'>[ <gis gis'> <fis fis'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <dis dis'> <cis cis'> <bis,! bis!> <a, a>] \stemUp <gis, gis>[ <fis, fis> <e, e> \set stemRightBeamCount = 1 <dis, dis> \set stemLeftBeamCount = 1 <cis, cis> <d,! d!> <cis, cis> <b,,! b,!>] \bar "||"
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" \with { \omit TimeSignature } { \clef treble \time 4/4 \new Voice = "rh" { \rightLIVb } }
    \new Staff = "lower" \with { \omit TimeSignature } { \clef bass \time 4/4 \new Voice = "lh" { \leftLIVb } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}

\pageBreak

rightLIVc = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.37) (alignment-distances . (12.54)))
\euterpes-bars "64.28 120.25"
\key a \major
\stemUp <a a'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.58 . 4.53) \fontsize #1.25 "A major."[ <b b'> <cis' cis''> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <e' e''> <fis' fis''> <gis' gis''> <a' a''>] \stemDown <b' b''>[ <cis'' cis'''> <d'' d'''> \set stemRightBeamCount = 1 <e'' e'''> \ottava #1 \set Staff.ottavation = #"8" \set stemLeftBeamCount = 1 <fis'' fis'''> <gis'' gis'''> <a'' a'''> <gis'' gis'''>] |
\noBreak
\stemDown <fis'' fis'''>[ <e'' e'''> <d'' d'''> \set stemRightBeamCount = 1 <cis'' cis'''> \ottava #0 \set stemLeftBeamCount = 1 <b' b''> <a' a''> <gis' gis''> <fis' fis''>] \stemUp <e' e''>[ <d' d''> <cis' cis''> \set stemRightBeamCount = 1 <b b'> \set stemLeftBeamCount = 1 <a a'> <b b'> <a a'> <gis gis'>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.38) (alignment-distances . (10.25)))
\euterpes-bars "63.06 119.04"
\key fis \minor
\stemUp <fis fis'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.05 . 4.19) \fontsize #1.25 "F♯ minor."[ <gis gis'> <a a'> \set stemRightBeamCount = 1 <b b'> \set stemLeftBeamCount = 1 <cis' cis''> <d' d''> <eis'! eis''!> <fis' fis''>] \stemDown <gis' gis''>[ <a' a''> <b' b''> \set stemRightBeamCount = 1 <cis'' cis'''> \set stemLeftBeamCount = 1 <d'' d'''> <eis''! eis'''!> <fis'' fis'''> <eis'' eis'''>] |
\noBreak
\stemDown <d'' d'''>[ <cis'' cis'''> <b' b''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <gis' gis''> <fis' fis''> <eis'! eis''!> <d' d''>] \stemUp <cis' cis''>[ <b b'> <a a'> \set stemRightBeamCount = 1 <gis gis'> \set stemLeftBeamCount = 1 <fis fis'> <g! g'!> <fis fis'> <e! e'!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.65) (alignment-distances . (12.33)))
\euterpes-bars "62.51 118.56"
\key d \major
\stemDown <d' d''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.14 . 3.8) \fontsize #1.25 "D major."[ <e' e''> <fis' fis''> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <a' a''> <b' b''> <cis'' cis'''> <d'' d'''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <e'' e'''>[ <fis'' fis'''> <g'' g'''> \set stemRightBeamCount = 1 <a'' a'''> \set stemLeftBeamCount = 1 <b'' b'''> <cis''' cis''''> <d''' d''''> <cis''' cis''''>] |
\noBreak
\stemDown <b'' b'''>[ <a'' a'''> <g'' g'''> \set stemRightBeamCount = 1 <fis'' fis'''> \ottava #0 \set stemLeftBeamCount = 1 <e'' e'''> <d'' d'''> <cis'' cis'''> <b' b''>] \stemDown <a' a''>[ <g' g''> <fis' fis''> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <d' d''> <e' e''> <d' d''> <cis' cis''>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.11) (alignment-distances . (12.92)))
\euterpes-bars "60.48 117.0"
\key b \minor
\stemDown <b b'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.32 . 3.67) \fontsize #1.25 "B minor."[ <cis' cis''> <d' d''> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <fis' fis''> <g' g''> <ais'! ais''!> <b' b''>] \stemDown \ottava #1 \set Staff.ottavation = #"8" <cis'' cis'''>[ <d'' d'''> <e'' e'''> \set stemRightBeamCount = 1 <fis'' fis'''> \set stemLeftBeamCount = 1 <g'' g'''> <ais''! ais'''!> <b'' b'''> <ais'' ais'''>] |
\noBreak
\stemDown <g'' g'''>[ <fis'' fis'''> <e'' e'''> \set stemRightBeamCount = 1 <d'' d'''> \ottava #0 \set stemLeftBeamCount = 1 <cis'' cis'''> <b' b''> <ais'! ais''!> <g' g''>] \stemUp <fis' fis''>[ <e' e''> <d' d''> \set stemRightBeamCount = 1 <cis' cis''> \set stemLeftBeamCount = 1 <b b'> <c'! c''!> <b b'> <a! a'!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.83) (alignment-distances . (10.66)))
\euterpes-bars "60.92 116.37"
\key g \major
\stemUp <g g'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.54 . 4.28) \fontsize #1.25 "G major."[ <a a'> <b b'> \set stemRightBeamCount = 1 <c' c''> \set stemLeftBeamCount = 1 <d' d''> <e' e''> <fis' fis''> <g' g''>] \stemDown <a' a''>[ <b' b''> <c'' c'''> \set stemRightBeamCount = 1 <d'' d'''> \set stemLeftBeamCount = 1 <e'' e'''> <fis'' fis'''> <g'' g'''> <fis'' fis'''>] |
\noBreak
\stemDown <e'' e'''>[ <d'' d'''> <c'' c'''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <a' a''> <g' g''> <fis' fis''> <e' e''>] \stemUp <d' d''>[ <c' c''> <b b'> \set stemRightBeamCount = 1 <a a'> \set stemLeftBeamCount = 1 <g g'> <a a'> <g g'> <fis fis'>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.76) (alignment-distances . (11.63)))
\euterpes-bars "52.88 101.73 113.71"
\key e \minor
\stemUp <e e'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.6 . 3.8) \fontsize #1.25 "E minor."[ <fis fis'> <g g'> \set stemRightBeamCount = 1 <a a'> \set stemLeftBeamCount = 1 <b b'> <c' c''> <dis'! dis''!> <e' e''>] \stemDown <fis' fis''>[ <g' g''> <a' a''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <c'' c'''> <dis''! dis'''!> <e'' e'''> <dis'' dis'''>] |
\noBreak
\stemDown <c'' c'''>[ <b' b''> <a' a''> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <fis' fis''> <e' e''> <dis'! dis''!> <c' c''>] \stemUp <b b'>[ <a a'> <g g'> \set stemRightBeamCount = 1 <fis fis'> \set stemLeftBeamCount = 1 <e e'> <f! f'!> <e e'> <d! d'!>] \bar "||"
\noBreak <c c'>1 \bar "|."
}

leftLIVc = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.37) (alignment-distances . (12.54)))
\euterpes-bars "64.28 120.25"
\key a \major
\stemUp <a,, a,>16[ <b,, b,> <cis, cis> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <e, e> <fis, fis> <gis, gis> <a, a>] \stemDown <b, b>[ <cis cis'> <d d'> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <fis fis'> <gis gis'> <a a'> <gis gis'>] |
\noBreak
\stemDown <fis fis'>[ <e e'> <d d'> \set stemRightBeamCount = 1 <cis cis'> \set stemLeftBeamCount = 1 <b, b> <a, a> <gis, gis> <fis, fis>] \stemUp <e, e>[ <d, d> <cis, cis> \set stemRightBeamCount = 1 <b,, b,> \set stemLeftBeamCount = 1 <a,, a,> <b,, b,> <a,, a,> <gis,, gis,>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.38) (alignment-distances . (10.25)))
\euterpes-bars "63.06 119.04"
\key fis \minor
\stemUp <fis,, fis,>16[ <gis,, gis,> <a,, a,> \set stemRightBeamCount = 1 <b,, b,> \set stemLeftBeamCount = 1 <cis, cis> <d, d> <eis,! eis!> <fis, fis>] \stemDown <gis, gis>[ <a, a> <b, b> \set stemRightBeamCount = 1 <cis cis'> \set stemLeftBeamCount = 1 <d d'> <eis! eis'!> <fis fis'> <eis eis'>] |
\noBreak
\stemDown <d d'>[ <cis cis'> <b, b> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <gis, gis> <fis, fis> <eis,! eis!> <d, d>] \stemUp <cis, cis>[ <b,, b,> <a,, a,> \set stemRightBeamCount = 1 <gis,, gis,> \set stemLeftBeamCount = 1 <fis,, fis,> <g,,! g,!> <fis,, fis,> <e,,! e,!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.65) (alignment-distances . (12.33)))
\euterpes-bars "62.51 118.56"
\key d \major
\stemDown <d, d>16[ <e, e> <fis, fis> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <a, a> <b, b> <cis cis'> <d d'>] \stemDown << { s4 \clef treble s4 } { <e e'>16[ <fis fis'> <g g'> \set stemRightBeamCount = 1 <a a'> \set stemLeftBeamCount = 1 <b b'> <cis' cis''> <d' d''> <cis' cis''>] } >> |
\noBreak
\stemDown << { s4 \clef bass s4 } { <b b'>16[ <a a'> <g g'> \set stemRightBeamCount = 1 <fis fis'> \set stemLeftBeamCount = 1 <e e'> <d d'> <cis cis'> <b, b>] } >> \stemUp <a, a>[ <g, g> <fis, fis> \set stemRightBeamCount = 1 <e, e> \set stemLeftBeamCount = 1 <d, d> <e, e> <d, d> <cis, cis>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.11) (alignment-distances . (12.92)))
\euterpes-bars "60.48 117.0"
\key b \minor
\stemUp <b,, b,>16[ <cis, cis> <d, d> \set stemRightBeamCount = 1 <e, e> \set stemLeftBeamCount = 1 <fis, fis> <g, g> <ais,! ais!> <b, b>] \stemDown <cis cis'>[ <d d'> <e e'> \set stemRightBeamCount = 1 <fis fis'> \set stemLeftBeamCount = 1 <g g'> <ais! ais'!> <b b'> <ais ais'>] |
\noBreak
\stemDown <g g'>[ <fis fis'> <e e'> \set stemRightBeamCount = 1 <d d'> \set stemLeftBeamCount = 1 <cis cis'> <b, b> <ais,! ais!> <g, g>] \stemUp <fis, fis>[ <e, e> <d, d> \set stemRightBeamCount = 1 <cis, cis> \set stemLeftBeamCount = 1 <b,, b,> <c,! c!> <b,, b,> <a,,! a,!>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.83) (alignment-distances . (10.66)))
\euterpes-bars "60.92 116.37"
\key g \major
\stemUp <g,, g,>16[ <a,, a,> <b,, b,> \set stemRightBeamCount = 1 <c, c> \set stemLeftBeamCount = 1 <d, d> <e, e> <fis, fis> <g, g>] \stemDown <a, a>[ <b, b> <c c'> \set stemRightBeamCount = 1 <d d'> \set stemLeftBeamCount = 1 <e e'> <fis fis'> <g g'> <fis fis'>] |
\noBreak
\stemDown <e e'>[ <d d'> <c c'> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <a, a> <g, g> <fis, fis> <e, e>] \stemUp <d, d>[ <c, c> <b,, b,> \set stemRightBeamCount = 1 <a,, a,> \set stemLeftBeamCount = 1 <g,, g,> <a,, a,> <g,, g,> <fis,, fis,>] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.76) (alignment-distances . (11.63)))
\euterpes-bars "52.88 101.73 113.71"
\key e \minor
\stemUp <e,, e,>16[ <fis,, fis,> <g,, g,> \set stemRightBeamCount = 1 <a,, a,> \set stemLeftBeamCount = 1 <b,, b,> <c, c> <dis,! dis!> <e, e>] \stemDown <fis, fis>[ <g, g> <a, a> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <c c'> <dis! dis'!> <e e'> <dis dis'>] |
\noBreak
\stemUp <c c'>[ <b, b> <a, a> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <fis, fis> <e, e> <dis,! dis!> <c, c>] \stemUp <b,, b,>[ <a,, a,> <g,, g,> \set stemRightBeamCount = 1 <fis,, fis,> \set stemLeftBeamCount = 1 <e,, e,> <f,,! f,!> <e,, e,> <d,,! d,!>] \bar "||"
\noBreak <c,, c,>1 \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = ""
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" \with { \omit TimeSignature } { \clef treble \time 4/4 \new Voice = "rh" { \rightLIVc } }
    \new Staff = "lower" \with { \omit TimeSignature } { \clef bass \time 4/4 \new Voice = "lh" { \leftLIVc } }
  >>
  \layout {
    indent = 0\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}
\noPageBreak
\pageBreak

\markup \vspace #2.46
\noPageBreak
\markup \fill-line { \fontsize #2.67 "The Fourfold Trill in Thirds, for all five fingers." }
\noPageBreak
\euterpes-space "5.00"
\markup \line { \hspace #-1.7 \fontsize #0.95 "Execute this exercise very smoothly and evenly, striking each Third very clearly." }
\noPageBreak
\euterpes-space "0.00"

rightFourfoldA = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.20) (alignment-distances . (12.30)))
\euterpes-bars "48.37 89.88 132.75"
\stemUp <c'-1 e'-3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.4 . 6.3) \fontsize #-0.4 \concat { "(M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 40 to 92.)" }[ <d'-2 f'-4> <c' e'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <c' e'> <d' f'> <c' e'> <d' f'>] \stemUp <e'-3 g'-5>16[ <d'-2 f'-4> <e' g'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <e' g'> <d' f'> <e' g'> <d' f'>] |
\noBreak
\stemUp <d'-1 f'-3>16[ <e'-2 g'-4> <d' f'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <d' f'> <e' g'> <d' f'> <e' g'>] \stemUp <f'-3 a'-5>16[ <e'-2 g'-4> <f' a'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <f' a'> <e' g'> <f' a'> <e' g'>] |
\noBreak
\stemUp <e'-1 g'-3>16[ <f'-2 a'-4> <e' g'> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <e' g'> <f' a'> <e' g'> <f' a'>] \stemUp <g'-3 b'-5>16[ <f'-2 a'-4> <g' b'> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <g' b'> <f' a'> <g' b'> <f' a'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.73) (alignment-distances . (15.67)))
\euterpes-bars "45.19 85.73 127.46"
\stemUp <f'-1 a'-3>16[ <g'-2 b'-4> <f' a'> \set stemRightBeamCount = 1 <g' b'> \set stemLeftBeamCount = 1 <f' a'> <g' b'> <f' a'> <g' b'>] \stemUp <a'-3 c''-5>16[ <g'-2 b'-4> <a' c''> \set stemRightBeamCount = 1 <g' b'> \set stemLeftBeamCount = 1 <a' c''> <g' b'> <a' c''> <g' b'>] |
\noBreak
\stemUp <g'-1 b'-3>16[ <a'-2 c''-4> <g' b'> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <g' b'> <a' c''> <g' b'> <a' c''>] \stemDown <b'-3 d''-5>16[ <a' c''> <b' d''> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <b' d''> <a' c''> <b' d''> <a' c''>] |
\noBreak
\stemDown <a'-1 c''-3>16[ <b' d''> <a' c''> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <a' c''> <b' d''> <a' c''> <b' d''>] \stemDown <c''-3 e''-5>16[ <b' d''> <c'' e''> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <c'' e''> <b' d''> <c'' e''> <b' d''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.08) (alignment-distances . (12.55)))
\euterpes-bars "45.1 85.73 127.46"
\stemUp <b'-1 d''-3>16[ <c'' e''> <b' d''> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <b' d''> <c'' e''> <b' d''> <c'' e''>] \stemUp <d''-3 f''-5>16[ <c'' e''> <d'' f''> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <d'' f''> <c'' e''> <d'' f''> <c'' e''>] |
\noBreak
\stemUp <c''-1 e''-3>16[ <d'' f''> <c'' e''> \set stemRightBeamCount = 1 <d'' f''> \set stemLeftBeamCount = 1 <c'' e''> <d'' f''> <c'' e''> <d'' f''>] \stemUp <e''-3 g''-5>16[ <d'' f''> <e'' g''> \set stemRightBeamCount = 1 <d'' f''> \set stemLeftBeamCount = 1 <e'' g''> <d'' f''> <e'' g''> <d'' f''>] |
\noBreak
\stemUp <d''-3 f''-5>16[ <c''-2 e''-4> <d'' f''> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <d'' f''> <c'' e''> <d'' f''> <c'' e''>] \stemUp <b'-1 d''-3>16[ <c'' e''> <b' d''> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <b' d''> <c'' e''> <b' d''> <c'' e''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.14) (alignment-distances . (12.83)))
\euterpes-bars "45.01 85.69 127.46"
\stemUp <c''-3 e''-5>16[ <b' d''> <c'' e''> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <c'' e''> <b' d''> <c'' e''> <b' d''>] \stemUp <a'-1 c''-3>16[ <b' d''> <a' c''> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <a' c''> <b' d''> <a' c''> <b' d''>] |
\noBreak
\stemUp <b'-3 d''-5>16[ <a' c''> <b' d''> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <b' d''> <a' c''> <b' d''> <a' c''>] \stemUp <g'-1 b'-3>16[ <a' c''> <g' b'> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <g' b'> <a' c''> <g' b'> <a' c''>] |
\noBreak
\stemUp <a'-3 c''-5>16[ <g' b'> <a' c''> \set stemRightBeamCount = 1 <g' b'> \set stemLeftBeamCount = 1 <a' c''> <g' b'> <a' c''> <g' b'>] \stemUp <f'-1 a'-3>16[ <g' b'> <f' a'> \set stemRightBeamCount = 1 <g' b'> \set stemLeftBeamCount = 1 <f' a'> <g' b'> <f' a'> <g' b'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.28) (alignment-distances . (12.58)))
\euterpes-bars "39.96 75.85 113.01 124.49"
\stemUp <g'-3 b'-5>16[ <f' a'> <g' b'> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <g' b'> <f' a'> <g' b'> <f' a'>] \stemUp <e'-1 g'-3>16[ <f' a'> <e' g'> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <e' g'> <f' a'> <e' g'> <f' a'>] |
\noBreak
\stemUp <f'-3 a'-5>16[ <e' g'> <f' a'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <f' a'> <e' g'> <f' a'> <e' g'>] \stemUp <d'-1 f'-3>16[ <e' g'> <d' f'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <d' f'> <e' g'> <d' f'> <e' g'>] |
\noBreak
\stemUp <e'-3 g'-5>16[ <d' f'> <e' g'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <e' g'> <d' f'> <e' g'> <d' f'>] \stemUp <c'-1 e'-3>16[ <d' f'> <c' e'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <c' e'> <d' f'> <c' e'> <d' f'>] \bar ":|."
\noBreak <c' e'>1 \bar "|."
}

ltFourfoldA = {
s1 |
s1 |
s1 |
s1 |
s1 |
s1 |
s2 <d'_3 f'_1>16[ <c' e'> <d' f'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <d' f'> <c' e'> <d' f'> <c' e'>] |
<c'_5 e'_3>16[ <d' f'> <c' e'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <c' e'> <d' f'> <c' e'> <d' f'>] <e'_3 g'_1>16[ <d' f'> <e' g'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <e' g'> <d' f'> <e' g'> <d' f'>] |
<d'_3 f'_1>16[ <c'_4 e'_2> <d' f'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <d' f'> <c' e'> <d' f'> <c' e'>] <b_5 d'_3>16[ <c' e'> <b d'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <b d'> <c' e'> <b d'> <c' e'>] |
<c'_3 e'_1>16[ <b d'> <c' e'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <c' e'> <b d'> <c' e'> <b d'>] s2 |
s1 |
s1 |
s1 |
s1 |
s1 |
s1
}

leftFourfoldA = {
<c^5 e^3>16[ <d^4 f^2> <c e> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <c e> <d f>] <e^3 g^1>16[ <d^4 f^2> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <e g> <d f> <e g> <d f>] |
<d^5 f^3>16[ <e^4 g^2> <d f> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <d f> <e g> <d f> <e g>] <f^3 a^1>16[ <e^4 g^2> <f a> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <f a> <e g> <f a> <e g>] |
<e^5 g^3>16[ <f^4 a^2> <e g> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <e g> <f a> <e g> <f a>] <g^3 b^1>16[ <f^4 a^2> <g b> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <g b> <f a> <g b> <f a>] |
<f^5 a^3>16[ <g^4 b^2> <f a> \set stemRightBeamCount = 1 <g b> \set stemLeftBeamCount = 1 <f a> <g b> <f a> <g b>] <a^3 c'^1>16[ <g^4 b^2> <a c'> \set stemRightBeamCount = 1 <g b> \set stemLeftBeamCount = 1 <a c'> <g b> <a c'> <g b>] |
<g^5 b^3>16[ <a^4 c'^2> <g b> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <g b> <a c'> <g b> <a c'>] <b^3 d'^1>16[ <a c'> <b d'> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <b d'> <a c'> <b d'> <a c'>] |
<a^5 c'^3>16[ <b d'> <a c'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <a c'> <b d'> <a c'> <b d'>] <c'^3 e'^1>16[ <b d'> <c' e'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <c' e'> <b d'> <c' e'> <b d'>] |
<b^5 d'^3>16[ <c' e'> <b d'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <b d'> <c' e'> <b d'> <c' e'>] s2 |
s1 |
s1 |
s2 <a^5 c'^3>16[ <b d'> <a c'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <a c'> <b d'> <a c'> <b d'>] |
<b^3 d'^1>16[ <a c'> <b d'> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <b d'> <a c'> <b d'> <a c'>] <g^5 b^3>16[ <a c'> <g b> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <g b> <a c'> <g b> <a c'>] |
<a^3 c'^1>16[ <g b> <a c'> \set stemRightBeamCount = 1 <g b> \set stemLeftBeamCount = 1 <a c'> <g b> <a c'> <g b>] <f^5 a^3>16[ <g b> <f a> \set stemRightBeamCount = 1 <g b> \set stemLeftBeamCount = 1 <f a> <g b> <f a> <g b>] |
<g^3 b^1>16[ <f a> <g b> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <g b> <f a> <g b> <f a>] <e^5 g^3>16[ <f a> <e g> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <e g> <f a> <e g> <f a>] |
<f^3 a^1>16[ <e g> <f a> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <f a> <e g> <f a> <e g>] <d^5 f^3>16[ <e g> <d f> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <d f> <e g> <d f> <e g>] |
<e^3 g^1>16[ <d f> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <e g> <d f> <e g> <d f>] <c^5 e^3>16[ <d f> <c e> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <c e> <d f>] \bar ":|."
<c e>1 \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "54."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice = "rh" { \clef treble \time 4/4 \voiceOne \set fingeringOrientations = #'(up) \rightFourfoldA }
      \new Voice = "lt" { \voiceTwo \set fingeringOrientations = #'(down) \ltFourfoldA }
    >>
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \stemDown \set fingeringOrientations = #'(up) \leftFourfoldA } }
  >>
  \layout {
    indent = 10.3\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak

\pageBreak

rightFourfoldB = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.15) (alignment-distances . (11.42)))
\euterpes-bars "63.63 115.57"
\bar ".|:"
\stemUp <c'-1 e'-3>16[ <d'-2 f'-4> <c' e'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <c' e'> <d' f'> <c' e'> <d' f'>] \stemUp <d'-1 f'-3>16[ <e'-2 g'-4> <d' f'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <d' f'> <e' g'> <d' f'> <e' g'>] |
\noBreak
\stemUp <e'-1 g'-3>16[ <f'-2 a'-4> <e' g'> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <e' g'> <f' a'> <e' g'> <f' a'>] \stemUp <f'-1 a'-3>16[ <g'-2 b'-4> <f' a'> \set stemRightBeamCount = 1 <g' b'> \set stemLeftBeamCount = 1 <f' a'> <g' b'> <f' a'> <g' b'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.57) (alignment-distances . (12.68)))
\euterpes-bars "60.78 115.57"
\stemUp <g'-1 b'-3>16[ <a'-2 c''-4> <g' b'> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <g' b'> <a' c''> <g' b'> <a' c''>] \stemDown <a'-1 c''-3>16[ <b' d''> <a' c''> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <a' c''> <b' d''> <a' c''> <b' d''>] |
\noBreak
\stemDown <b'-1 d''-3>16[ <c'' e''> <b' d''> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <b' d''> <c'' e''> <b' d''> <c'' e''>] \stemUp <c''-1 e''-3>16[ <d'' f''> <c'' e''> \set stemRightBeamCount = 1 <d'' f''> \set stemLeftBeamCount = 1 <c'' e''> <d'' f''> <c'' e''> <d'' f''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.20) (alignment-distances . (12.00)))
\euterpes-bars "61.20 115.57"
\stemUp <d''-1 f''-3>16[ <e''-2 g''-4> <d'' f''> \set stemRightBeamCount = 1 <e'' g''> \set stemLeftBeamCount = 1 <d'' f''> <e'' g''> <d'' f''> <e'' g''>] \stemUp <e''-3 g''-5>16[ <d''-2 f''-4> <e'' g''> \set stemRightBeamCount = 1 <d'' f''> \set stemLeftBeamCount = 1 <e'' g''> <d'' f''> <e'' g''> <d'' f''>] |
\noBreak
\stemUp <d''-3 f''-5>16[ <c''-2 e''-4> <d'' f''> \set stemRightBeamCount = 1 <c'' e''> \set stemLeftBeamCount = 1 <d'' f''> <c'' e''> <d'' f''> <c'' e''>] \stemUp <c''-3 e''-5>16[ <b' d''> <c'' e''> \set stemRightBeamCount = 1 <b' d''> \set stemLeftBeamCount = 1 <c'' e''> <b' d''> <c'' e''> <b' d''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.14) (alignment-distances . (11.44)))
\euterpes-bars "39.30 73.50 109.00 116.09"
\stemDown <b'-3 d''-5>16[ <a' c''> <b' d''> \set stemRightBeamCount = 1 <a' c''> \set stemLeftBeamCount = 1 <b' d''> <a' c''> <b' d''> <a' c''>] \stemUp <a'-3 c''-5>16[ <g' b'> <a' c''> \set stemRightBeamCount = 1 <g' b'> \set stemLeftBeamCount = 1 <a' c''> <g' b'> <a' c''> <g' b'>] |
\noBreak
\stemUp <g'-3 b'-5>16[ <f' a'> <g' b'> \set stemRightBeamCount = 1 <f' a'> \set stemLeftBeamCount = 1 <g' b'> <f' a'> <g' b'> <f' a'>] \stemUp <f'-3 a'-5>16[ <e' g'> <f' a'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <f' a'> <e' g'> <f' a'> <e' g'>] |
\noBreak
\stemUp <e'-3 g'-5>16[ <d' f'> <e' g'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <e' g'> <d' f'> <e' g'> <d' f'>] \stemUp <d'-3 f'-5>16[ <c' e'> <d' f'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <d' f'> <c' e'> <d' f'> <c' e'>] \bar ":|."
\noBreak <c' e'>1 \bar "|."
}

ltFourfoldB = {
s1 |
s1 |
s1 |
s2 <c'_4 e'_2>16[ <d'_3 f'_1> <c' e'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <c' e'> <d' f'> <c' e'> <d' f'>] |
<d'_4 f'_2>16[ <e'_3 g'_1> <d' f'> \set stemRightBeamCount = 1 <e' g'> \set stemLeftBeamCount = 1 <d' f'> <e' g'> <d' f'> <e' g'>] <e'_4 g'_2>16[ <d'_5 f'_3> <e' g'> \set stemRightBeamCount = 1 <d' f'> \set stemLeftBeamCount = 1 <e' g'> <d' f'> <e' g'> <d' f'>] |
<d'_4 f'_2>16[ <c'_5 e'_3> <d' f'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <d' f'> <c' e'> <d' f'> <c' e'>] <c'_4 e'_2>16[ <b_5 d'_3> <c' e'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <c' e'> <b d'> <c' e'> <b d'>] |
s1 |
s1 |
s1 |
s1
}

leftFourfoldB = {
<c^4 e^2>16[ <d^3 f^1> <c e> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <c e> <d f> <c e> <d f>] <d^4 f^2>16[ <e^3 g^1> <d f> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <d f> <e g> <d f> <e g>] |
<e^4 g^2>16[ <f^3 a^1> <e g> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <e g> <f a> <e g> <f a>] <f^4 a^2>16[ <g^3 b^1> <f a> \set stemRightBeamCount = 1 <g b> \set stemLeftBeamCount = 1 <f a> <g b> <f a> <g b>] |
<g^4 b^2>16[ <a^3 c'^1> <g b> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <g b> <a c'> <g b> <a c'>] <a^4 c'^2>16[ <b^3 d'^1> <a c'> \set stemRightBeamCount = 1 <b d'> \set stemLeftBeamCount = 1 <a c'> <b d'> <a c'> <b d'>] |
<b^4 d'^2>16[ <c'^3 e'^1> <b d'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <b d'> <c' e'> <b d'> <c' e'>] s2 |
s1 |
s1 |
<b_4 d'_2>16[ <a_5 c'_3> <b d'> \set stemRightBeamCount = 1 <a c'> \set stemLeftBeamCount = 1 <b d'> <a c'> <b d'> <a c'>] <a_4 c'_2>16[ <g_5 b_3> <a c'> \set stemRightBeamCount = 1 <g b> \set stemLeftBeamCount = 1 <a c'> <g b> <a c'> <g b>] |
<g_4 b_2>16[ <f_5 a_3> <g b> \set stemRightBeamCount = 1 <f a> \set stemLeftBeamCount = 1 <g b> <f a> <g b> <f a>] <f_4 a_2>16[ <e_5 g_3> <f a> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <f a> <e g> <f a> <e g>] |
<e^4 g^2>16[ <d^5 f^3> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <e g> <d f> <e g> <d f>] <d^4 f^2>16[ <c^5 e^3> <d f> \set stemRightBeamCount = 1 <c e> \set stemLeftBeamCount = 1 <d f> <c e> <d f> <c e>] \bar ":|."
<c e>1 \bar "|."
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice = "rh" { \clef treble \time 4/4 \voiceOne \set fingeringOrientations = #'(up) \rightFourfoldB }
      \new Voice = "lt" { \voiceTwo \set fingeringOrientations = #'(down) \ltFourfoldB }
    >>
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \stemDown \set fingeringOrientations = #'(up) \leftFourfoldB } }
  >>
  \layout {
    indent = 3.30\mm
    short-indent = 3.30\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak
\markup \vspace #1.70
\noPageBreak
\markup \line { \hspace #45.00 \fontsize #3.00 "The Threefold Trill." }
\noPageBreak
\euterpes-space "1.20"
\markup \line { \hspace #1.25 \fontsize #0.95 "Same remark as for Nº 54." }
\noPageBreak
\euterpes-space "0.00"

rightThreefoldA = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.27) (alignment-distances . (13.53)))
\euterpes-bars "70.64 126.80"
\change Staff = "lower" \stemUp <g-1 c'-4>16[ <a-2 d'-5> <g-1 c'-4> \set stemRightBeamCount = 1 <a-2 d'-5> \set stemLeftBeamCount = 1 <g c'> <a d'> <g c'> <a d'>] <a-1 d'-4>16[ <b-2 e'-5> <a d'> \set stemRightBeamCount = 1 <b e'> \set stemLeftBeamCount = 1 <a d'> <b e'> <a d'> <b e'>] |
\noBreak
\change Staff = "upper" \stemUp <b-1 e'-4>16[ <c'-2 f'-5> <b e'> \set stemRightBeamCount = 1 <c' f'> \set stemLeftBeamCount = 1 <b e'> <c' f'> <b e'> <c' f'>] <c'-1 f'-4>16[ <d' g'> <c' f'> \set stemRightBeamCount = 1 <d' g'> \set stemLeftBeamCount = 1 <c' f'> <d' g'> <c' f'> <d' g'>] |
}

spThreefoldA = {
s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.7 . 3.2) \fontsize #-0.4 \concat { "M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 40 to 92" } | s1
}

leftThreefoldA = {
\stemDown e16_5_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.5 . -3.1) \italic \fontsize #1.2 "ben marcato"[ f_4 e_5 \set stemRightBeamCount = 1 f_4 \set stemLeftBeamCount = 1 e_5 f_4 e_5 f_4] f16_5[ g_4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f g] |
\noBreak
\stemDown g16^5[ a^4 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g a] a16^5[ b^4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a b] |
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "55."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice = "rh" { \clef treble \time 4/4 \voiceOne \set fingeringOrientations = #'(up) \rightThreefoldA }
      \new Voice = "sp" { \voiceTwo \spThreefoldA }
    >>
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \stemDown \leftThreefoldA } }
  >>
  \layout {
    indent = 19.80\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak

\pageBreak

rightThreefoldB = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.53) (alignment-distances . (12.18)))
\euterpes-bars "42.54 79.94 118.80"
\stemUp <d'-1 g'-4>16[ <e' a'> <d' g'> \set stemRightBeamCount = 1 <e' a'> \set stemLeftBeamCount = 1 <d' g'> <e' a'> <d' g'> <e' a'>] \stemUp <e'-1 a'-4>16[ <f' b'> <e' a'> \set stemRightBeamCount = 1 <f' b'> \set stemLeftBeamCount = 1 <e' a'> <f' b'> <e' a'> <f' b'>] |
\noBreak
\stemUp <f'-1 b'-4>16[ <g' c''> <f' b'> \set stemRightBeamCount = 1 <g' c''> \set stemLeftBeamCount = 1 <f' b'> <g' c''> <f' b'> <g' c''>] \stemUp <g'-1 c''-4>16[ <a' d''> <g' c''> \set stemRightBeamCount = 1 <a' d''> \set stemLeftBeamCount = 1 <g' c''> <a' d''> <g' c''> <a' d''>] |
\noBreak
\stemUp <a'-1 d''-4>16[ <b' e''> <a' d''> \set stemRightBeamCount = 1 <b' e''> \set stemLeftBeamCount = 1 <a' d''> <b' e''> <a' d''> <b' e''>] \stemUp <b'-1 e''-4>16[ <c'' f''> <b' e''> \set stemRightBeamCount = 1 <c'' f''> \set stemLeftBeamCount = 1 <b' e''> <c'' f''> <b' e''> <c'' f''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.46) (alignment-distances . (12.18)))
\euterpes-bars "44.28 82.44 118.80"
\stemUp <c''-1 f''-4>16[ <d'' g''> <c'' f''> \set stemRightBeamCount = 1 <d'' g''> \set stemLeftBeamCount = 1 <c'' f''> <d'' g''> <c'' f''> <d'' g''>] \stemUp <d''-1 g''-4>16[ <e'' a''> <d'' g''> \set stemRightBeamCount = 1 <e'' a''> \set stemLeftBeamCount = 1 <d'' g''> <e'' a''> <d'' g''> <e'' a''>] |
\noBreak
\stemUp <e''-1 a''-4>16[ <f'' b''> <e'' a''> \set stemRightBeamCount = 1 <f'' b''> \set stemLeftBeamCount = 1 <e'' a''> <f'' b''> <e'' a''> <f'' b''>] \stemUp <f''-1 b''-4>16[ <g'' c'''> <f'' b''> \set stemRightBeamCount = 1 <g'' c'''> \set stemLeftBeamCount = 1 <f'' b''> <g'' c'''> <f'' b''> <g'' c'''>] |
\noBreak
\stemUp <g''-1 c'''-4>16[ <a'' d'''> <g'' c'''> \set stemRightBeamCount = 1 <a'' d'''> \set stemLeftBeamCount = 1 <g'' c'''> <a'' d'''> <g'' c'''> <a'' d'''>] \stemUp <a''-2 d'''-5>16[ <g''-1 c'''-4> <a''-2 d'''-5> \set stemRightBeamCount = 1 <g''-1 c'''-4> \set stemLeftBeamCount = 1 <a'' d'''> <g'' c'''> <a'' d'''> <g'' c'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.04) (alignment-distances . (12.07)))
\euterpes-bars "42.33 80.31 118.80"
\stemUp <g''-2 c'''-5>16[ <f'' b''> <g'' c'''> \set stemRightBeamCount = 1 <f'' b''> \set stemLeftBeamCount = 1 <g'' c'''> <f'' b''> <g'' c'''> <f'' b''>] \stemUp <f''-2 b''-5>16[ <e'' a''> <f'' b''> \set stemRightBeamCount = 1 <e'' a''> \set stemLeftBeamCount = 1 <f'' b''> <e'' a''> <f'' b''> <e'' a''>] |
\noBreak
\stemUp <e''-2 a''-5>16[ <d'' g''> <e'' a''> \set stemRightBeamCount = 1 <d'' g''> \set stemLeftBeamCount = 1 <e'' a''> <d'' g''> <e'' a''> <d'' g''>] \stemUp <d''-2 g''-5>16[ <c'' f''> <d'' g''> \set stemRightBeamCount = 1 <c'' f''> \set stemLeftBeamCount = 1 <d'' g''> <c'' f''> <d'' g''> <c'' f''>] |
\noBreak
\stemUp <c''-2 f''-5>16[ <b' e''> <c'' f''> \set stemRightBeamCount = 1 <b' e''> \set stemLeftBeamCount = 1 <c'' f''> <b' e''> <c'' f''> <b' e''>] \stemUp <b'-2 e''-5>16[ <a' d''> <b' e''> \set stemRightBeamCount = 1 <a' d''> \set stemLeftBeamCount = 1 <b' e''> <a' d''> <b' e''> <a' d''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.13) (alignment-distances . (12.06)))
\euterpes-bars "42.37 80.29 118.80"
\stemUp <a'-2 d''-5>16[ <g' c''> <a' d''> \set stemRightBeamCount = 1 <g' c''> \set stemLeftBeamCount = 1 <a' d''> <g' c''> <a' d''> <g' c''>] \stemUp <g'-2 c''-5>16[ <f' b'> <g' c''> \set stemRightBeamCount = 1 <f' b'> \set stemLeftBeamCount = 1 <g' c''> <f' b'> <g' c''> <f' b'>] |
\noBreak
\stemUp <f'-2 b'-5>16[ <e' a'> <f' b'> \set stemRightBeamCount = 1 <e' a'> \set stemLeftBeamCount = 1 <f' b'> <e' a'> <f' b'> <e' a'>] \stemUp <e'-2 a'-5>16[ <d' g'> <e' a'> \set stemRightBeamCount = 1 <d' g'> \set stemLeftBeamCount = 1 <e' a'> <d' g'> <e' a'> <d' g'>] |
\noBreak
\stemUp <d'-2 g'-5>16[ <c' f'> <d' g'> \set stemRightBeamCount = 1 <c' f'> \set stemLeftBeamCount = 1 <d' g'> <c' f'> <d' g'> <c' f'>] \stemUp <c'-2 f'-5>16[ <b e'> <c' f'> \set stemRightBeamCount = 1 <b e'> \set stemLeftBeamCount = 1 <c' f'> <b e'> <c' f'> <b e'>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.68) (alignment-distances . (12.14)))
\euterpes-bars "57.01 109.41 116.00"
\change Staff = "lower"
\stemUp <b-2 e'-5>16[ <a d'> <b e'> \set stemRightBeamCount = 1 <a d'> \set stemLeftBeamCount = 1 <b e'> <a d'> <b e'> <a d'>] \stemUp <a-2 d'-5>16[ <g c'> <a d'> \set stemRightBeamCount = 1 <g c'> \set stemLeftBeamCount = 1 <a d'> <g c'> <a d'> <g c'>] |
\noBreak
\stemUp <g-2 c'-5>16[ <f b> <g c'> \set stemRightBeamCount = 1 <f b> \set stemLeftBeamCount = 1 <g c'> <f b> <g c'> <f b>] \stemUp <g c'>16[ <f b> <g c'> \set stemRightBeamCount = 1 <f b> \set stemLeftBeamCount = 1 <g c'> <f b> <g c'> <f b>] \bar ":|."
\noBreak \change Staff = "lower" s1 \bar "|."
}

ltThreefoldB = {
s1 |
\stemDown d'16_5[ e'_4 d' \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 d' e' d' e'] \stemDown e'16_5[ f'_4 e' \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 e' f' e' f'] |
\stemDown f'16_5[ g'_4 f' \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 f' g' f' g'] \stemDown g'16_5[ a'_4 g' \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 g' a' g' a'] |
\stemDown a'16_5[ b'_4 a' \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 a' b' a' b'] \stemDown b'16_5[ c''_4 b' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 b' c'' b' c''] |
\stemDown c''16_5[ d''_4 c'' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 c'' d'' c'' d''] \stemDown d''16_5[ e''_4 d'' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 d'' e'' d'' e''] |
\stemDown e''16_5[ f''_4 e'' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 e'' f'' e'' f''] \stemDown f''16_3[ e''_4 f''_3 \set stemRightBeamCount = 1 e''_4 \set stemLeftBeamCount = 1 f''_3 e''_4 f''_3 e''_4] |
\stemDown e''16_3[ d''_4 e'' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 e'' d'' e'' d''] \stemDown d''16_3[ c''_4 d'' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 d'' c'' d'' c''] |
\stemDown c''16_3[ b'_4 c'' \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 c'' b' c'' b'] \stemDown b'16_3[ a'_4 b' \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 b' a' b' a'] |
\stemDown a'16_3[ g'_4 a' \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 a' g' a' g'] \stemDown g'16_3[ f'_4 g' \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 g' f' g' f'] |
\stemDown f'16_3[ e'_4 f' \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 f' e' f' e'] \stemDown e'16_3[ d'_4 e' \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 e' d' e' d'] |
\stemDown d'16_3[ c'_4 d' \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 d' c' d' c'] s2 |
s1 |
s1 |
s1 \bar ":|."
s1
}

leftThreefoldB = {
\stemDown b16^5[ c'^4 b \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 b c' b c'] \stemDown c'16^5[ d'^4 c' \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 c' d' c' d'] |
s1 |
s1 |
s1 |
s1 |
s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(16.3 . 4.95) \italic \fontsize #1.15 "ben marcato" |
s1 |
s1 |
s1 |
s1 |
s2 \stemDown c'16^3[ b^4 c' \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c' b c' b] |
\stemDown b16^3[ a^4 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b a] \stemDown a16^3[ g^4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a g] |
\stemDown g16_3[ f_4 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g f] \stemDown f16_3[ e_4 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f e] |
\stemDown e16_3[ d_4 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e d] \stemDown e16[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e d] \bar ":|."
\once \set fingeringOrientations = #'(right) <c-5 e-3 g-2 c'-5>1 \bar "|."
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice = "rh" { \clef treble \time 4/4 \voiceOne \set fingeringOrientations = #'(up) \rightThreefoldB }
      \new Voice = "lt" { \voiceTwo \ltThreefoldB }
    >>
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \stemDown \leftThreefoldB } }
  >>
  \layout {
    indent = 0.00\mm
    short-indent = 0.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}
\noPageBreak

\pageBreak

rightFourfoldC = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.30) (alignment-distances . (11.33)))
\euterpes-bars "57.31 118.80"
\bar ".|:" \stemUp
<cis'-2 e'-3>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-8.34 . 8.10) \fontsize #1.20 "Special fingerings for the fourfold Trill."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.10 . 5.60) \italic \fontsize #1.18 "legato."[( <d'-1 f'-4> <cis'-2 e'-3> \set stemRightBeamCount = 1 <d'-1 f'-4> \set stemLeftBeamCount = 1 <cis' e'> <d' f'> <cis' e'> <d' f'>)] <b-2 d'-3>16[( <c'!-1 e'-4> <b d'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <b d'> <c' e'> <b d'> <c' e'>)] |
\noBreak
\change Staff = "lower" <bes-2 cis'-3>16[ <a!-1 d'-4> <bes cis'> \set stemRightBeamCount = 1 <a d'> \set stemLeftBeamCount = 1 <bes cis'> <a d'> <bes cis'> <a d'>] <aes-2 b-3>16[ <g-1 c'!-4> <aes b> \set stemRightBeamCount = 1 <g c'> \set stemLeftBeamCount = 1 <aes b> <g c'> <aes b> <g c'>] \bar ":|.|:" |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.20) (alignment-distances . (11.90)))
\euterpes-bars "59.33 118.80"
\change Staff = "upper" \stemUp
<cis'-2 e'-4>16[( <d'-1 f'-5> <cis'-2 e'-4> \set stemRightBeamCount = 1 <d'-1 f'-5> \set stemLeftBeamCount = 1 <cis' e'> <d' f'> <cis' e'> <d' f'>)] << { s16*7 s32 \clef bass s32 } { <b-2 d'-4>16[( <c'!-1 e'-5> <b d'> \set stemRightBeamCount = 1 <c' e'> \set stemLeftBeamCount = 1 <b d'> <c' e'> <b d'> <c' e'>)] } >> |
\noBreak
\stemDown <bes-2 cis'-4>16[ <a-1 d'-5> <bes cis'> \set stemRightBeamCount = 1 <a d'> \set stemLeftBeamCount = 1 <bes cis'> <a d'> <bes cis'> <a d'>] \stemDown <aes-2 b-4>16[ <g-1 c'!-5> <aes b> \set stemRightBeamCount = 1 <g c'> \set stemLeftBeamCount = 1 <aes b> <g c'> <aes b> <g c'>] \bar ":|.|:" |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.19) (alignment-distances . (12.34)))
\euterpes-bars "64.56 118.80"
\stemDown
\stemDown <g-1 c'-4>16[ <a-2 d'-5> <g c'> \set stemRightBeamCount = 1 <a d'> \set stemLeftBeamCount = 1 <f-1 b-4> <g-2 c'-5> <f b> <g c'>] \stemDown <e-1 a-4>16[ <f-2 b-5> <e a> \set stemRightBeamCount = 1 <f b> \set stemLeftBeamCount = 1 <d-1 g-4> <e-2 a-5> <d g> <e a>] |
\noBreak
\stemDown <g-1 c'-4>16[ <a-2 d'-5> <g c'> \set stemRightBeamCount = 1 <a d'> \set stemLeftBeamCount = 1 <f-1 b-4> <g-2 c'-5> <f b> <g c'>] \stemDown <e-1 a-4>16[ <f-2 b-5> <e a> \set stemRightBeamCount = 1 <f b> \set stemLeftBeamCount = 1 <d-1 g-4> <e-2 a-5> <d g> <e a>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.90) (alignment-distances . (12.33)))
\euterpes-bars "56.49 113.92 118.80"
\stemDown
\stemDown <g-1 c'-4>16[ <a-2 d'-5> <f-1 b-4> \set stemRightBeamCount = 1 <g-2 c'-5> \set stemLeftBeamCount = 1 <e-1 a-4> <f-2 b-5> <d-1 g-4> <e-2 a-5>] \stemDown <d-1 g-4>16[ <e-2 a-5> <f-1 b-4> \set stemRightBeamCount = 1 <g-2 c'-5> \set stemLeftBeamCount = 1 <a-2 d'-5> <g-1 c'-4> <f-2 b-5> <e-1 a-4>] |
\noBreak
\stemDown <d-1 g-4>16[ <e-2 a-5> <d g> \set stemRightBeamCount = 1 <e a> \set stemLeftBeamCount = 1 <f-1 b-4> <g-2 c'-5> <f b> <g c'>] \stemDown <f b>16[ <g c'> <f b> \set stemRightBeamCount = 1 <g c'> \set stemLeftBeamCount = 1 <f b> <e-1 a-3> <f-1 b-4> <g-2 c'-5>] \bar ":|."
<e g c'>1 \bar "|."
}

ltFourfoldC = {
s1 | s1 |
s1 | s1 |
s1 | s1 |
s1 | s1 | s1
}

leftFourfoldC = {
\stemDown
<g_3 bes_2>16[( <f_4 a_1> <g_3 bes_2> \set stemRightBeamCount = 1 <f_4 a_1> \set stemLeftBeamCount = 1 <g bes> <f a> <g bes> <f a>)] <f_3 aes_2>16[( <e_4 g_1> <f aes> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <f aes> <e g> <f aes> <e g>)] |
<e_3 g_2>16[ <d_4 f_1> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <e g> <d f> <e g> <d f>] <d_3 f_2>16[ <c_4 e_1> <d f> \set stemRightBeamCount = 1 <c e> \set stemLeftBeamCount = 1 <d f> <c e> <d f> <c e>] |
\stemDown
<g_4 bes_2>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.50 . 3.45) \fontsize #1.00 "another fingering."[ <f_5 a_1> <g_4 bes_2> \set stemRightBeamCount = 1 <f_5 a_1> \set stemLeftBeamCount = 1 <g bes> <f a> <g bes> <f a>] <f_4 aes_2>16[ <e_5 g_1> <f aes> \set stemRightBeamCount = 1 <e g> \set stemLeftBeamCount = 1 <f aes> <e g> <f aes> <e g>] |
<e^4 g^2>16[ <d^5 f^1> <e g> \set stemRightBeamCount = 1 <d f> \set stemLeftBeamCount = 1 <e g> <d f> <e g> <d f>] <d^4 f^2>16[ <c^5 e^1> <d f> \set stemRightBeamCount = 1 <c e> \set stemLeftBeamCount = 1 <d f> <c e> <d f> <c e>] |
\stemUp
e16^2[ f^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^2 e^1 d e] c16^2[ d^1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b,^2 c^1 b, c] |
e16^2[ f^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^2 e^1 d e] c16^2[ d^1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b,^2 c^1 b, c] |
e16^2[ f^1 d^2 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 c^2 d^1 b,^2 c^1] b,16^2[ c^1 d^2 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 f^2 e^1 d^2 c^1] |
b,16^2[ c^1 b, \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d^2 e^1 d e] d16[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^2 c^3 d^2 e^1] | <c, c>1
}

leftLowFourfoldC = {
s1 | s1 |
s1 | s1 |
\stemDown g,2 g,2 | g,4 g,4 g,4 g,4 |
g,8[ g, g, g,] g,8[ g, g, g,] | g,8[ g, g, g,] g,8[ g, g, g,] | s1
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice = "rh" { \clef treble \time 4/4 \voiceOne \set fingeringOrientations = #'(up) \slurDown \rightFourfoldC }
      \new Voice = "lt" { \voiceTwo \ltFourfoldC }
    >>
    \new Staff = "lower" <<
      \new Voice = "lb" { \clef bass \time 4/4 \voiceOne \slurUp \leftFourfoldC }
      \new Voice = "lb2" { \voiceTwo \leftLowFourfoldC }
    >>
  >>
  \layout {
    indent = 1.86\mm
    short-indent = 1.86\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak

rightScaleA = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.72) (alignment-distances . (11.39)))
\euterpes-bars "33.40 62.70 86.30 109.40"
\stemDown c'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(14.10 . 16.28) \fontsize #2.75 "Scales in Broken Octaves, in the 24 Keys."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-15.17 . 11.67) \fontsize #0.95 "Play them through without stopping."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-15.21 . 8.92) \fontsize #1.00 "This highly important exercise likewise prepares the wrists for the study of the tremolo."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.28 . 5.12) \fontsize #-0.60 \concat { "M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 60 to 120." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.74 . 3.24) \fontsize #1.43 "C major."[ c'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 e' e'' f' f'']
\stemDown g'16[ g'' a' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 b' b'' c'' c'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown d''16[ d''' e'' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 f'' f''' g'' g''']
\stemDown a''16[ a''' b'' \set stemRightBeamCount = 1 b''' \set stemLeftBeamCount = 1 c''' c'''' b'' b'''] |
\noBreak
\stemDown a''16[ a''' g'' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 f'' f''' e'' e''']
\ottava #0 \stemDown d''16[ d''' c'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 b' b'' a' a''] |
\noBreak
\stemDown g'16[ g'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 e' e'' d' d'']
\stemUp c'16[ c'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 c' c'' b b'] \bar "||" |
}

leftScaleA = {
\stemUp c,16[ c d, \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e, e f, f]
\stemDown g,16[ g a, \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b, b c c'] |
\noBreak
\stemDown d16[ d' e \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 f f' g g']
\clef treble \stemUp << { s16*7 s32 \clef bass s32 } { a16[ a' b \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 c' c'' b b'] } >> |
\noBreak
\stemDown a16[ a' g \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 f f' e e']
\stemDown d16[ d' c \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 b, b a, a] |
\noBreak
\stemUp g,16[ g f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e, e d, d]
\stemUp c,16[ c d, \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c, c b,, b,] |
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "56."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightScaleA } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftScaleA } }
  >>
  \layout {
    indent = 19.68\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
  }
}
\noPageBreak

\pageBreak

rightScaleB = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.96) (alignment-distances . (11.25)))
\euterpes-bars "33.20 61.70 91.42 121.76"
\key a \minor
\stemUp a16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.40 . 4.35) \fontsize #1.00 "A minor."[ a' b \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 c' c'' d' d'']
\stemDown e'16[ e'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 gis' gis''^4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.40 . 4.00) \fontsize #0.00 "(1)" a' a''] |
\noBreak
\stemDown b'16[ b'' c'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 d'' d''' e'' e''']
\ottava #1 \set Staff.ottavation = #"8" \stemDown f''16[ f''' gis'' \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 a'' a''' gis'' gis'''] |
\noBreak
\ottava #0 \stemDown f''16[ f''' e'' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 d'' d''' c'' c''']
\stemDown b'16[ b'' a' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 gis' gis'' f' f''] |
\noBreak
\stemUp e'16[ e'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 c' c'' b b']
\stemUp a16[ a' bes \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 a a' g g'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.83) (alignment-distances . (11.23)))
\euterpes-bars "35.32 65.75 93.84 122.03"
\key f \major
\stemUp f16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.20 . 4.35) \fontsize #1.00 "F major."[ f' g \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 a a' bes bes']
\stemUp c'16[ c'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 e' e'' f' f''] |
\noBreak
\stemDown g'16[ g'' a' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 bes' bes'' c'' c''']
\stemDown d''16[ d''' e'' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 f'' f''' e'' e'''] |
\noBreak
\stemDown d''16[ d''' c'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 bes' bes'' a' a'']
\stemDown g'16[ g'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 e' e'' d' d''] |
\noBreak
\stemUp c'16[ c'' bes \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 a a' g g']
\stemUp f16[ f' g \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 f f' e e'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.20) (alignment-distances . (11.24)))
\euterpes-bars "32.64 62.52 94.28 122.03"
\key d \minor
\stemDown d'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.70 . 4.40) \fontsize #1.00 "D minor."[ d'' e' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 f' f'' g' g'']
\stemDown a'16[ a'' bes' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 cis'' cis''' d'' d'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown e''16[ e''' f'' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 g'' g''' a'' a''']
\stemDown bes''16[ bes''' cis''' \set stemRightBeamCount = 1 cis'''' \set stemLeftBeamCount = 1 d''' d'''' cis''' cis''''] |
\noBreak
\stemDown bes''16[ bes''' a'' \set stemRightBeamCount = 1 a''' \set stemLeftBeamCount = 1 g'' g''' f'' f''']
\ottava #0 \stemDown e''16[ e''' d'' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 cis'' cis''' bes' bes''] |
\noBreak
\stemDown a'16[ a'' g' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 f' f'' e' e'']
\stemUp d'16[ d'' ees' \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 d' d'' c' c''] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.44) (alignment-distances . (11.08)))
\euterpes-bars "38.58 68.97 96.33 123.02"
\key bes \major
\stemUp bes16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.60 . 4.40) \fontsize #1.00 "B♭ major."[ bes' c' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 d' d'' ees' ees'']
\stemDown f'16[ f'' g' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 a' a'' bes' bes''] |
\noBreak
\stemDown c''16[ c''' d'' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 ees'' ees''' f'' f''']
\ottava #1 \set Staff.ottavation = #"8" \stemDown g''16[ g''' a'' \set stemRightBeamCount = 1 a''' \set stemLeftBeamCount = 1 bes'' bes''' a'' a'''] |
\noBreak
\ottava #0 \stemDown g''16[ g''' f'' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 ees'' ees''' d'' d''']
\stemDown c''16[ c''' bes' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 a' a'' g' g''] |
\noBreak
\stemUp f'16[ f'' ees' \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 d' d'' c' c'']
\stemUp bes16[ bes' c' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 bes bes' a a'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.43) (alignment-distances . (11.20)))
\euterpes-bars "36.70 64.24 91.79 121.40"
\key g \minor
\stemUp g16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.80 . 4.55) \fontsize #1.00 "G minor."[ g' a \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 bes bes' c' c'']
\stemDown d'16[ d'' ees' \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 fis' fis'' g' g''] |
\noBreak
\stemDown a'16[ a'' bes' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 c'' c''' d'' d''']
\stemDown ees''16[ ees''' fis'' \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 g'' g''' fis'' fis'''] |
\noBreak
\stemDown ees''16[ ees''' d'' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 c'' c''' bes' bes'']
\stemDown a'16[ a'' g' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 fis' fis'' ees' ees''] |
\noBreak
\stemUp d'16[ d'' c' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 bes bes' a a']
\stemUp g16[ g' aes \set stemRightBeamCount = 1 aes' \set stemLeftBeamCount = 1 g g' f f'] \bar "||"
}

leftScaleB = {
\key a \minor
\stemUp a,,16[ a, b,, \set stemRightBeamCount = 1 b, \set stemLeftBeamCount = 1 c, c d, d]
\stemUp e,16[ e f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 gis,_4 gis a, a] |
\stemDown b,16[ b c \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 d d' e e']
\stemDown f16[ f' gis \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 a a' gis gis'] |
\stemDown f16[ f' e \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 d d' c c']
\stemDown b,16[ b a, \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 gis, gis f, f] |
\stemUp e,16[ e d, \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c, c b,, b,]
\stemUp a,,16[ a, bes,, \set stemRightBeamCount = 1 bes, \set stemLeftBeamCount = 1 a,, a, g,, g,] |
\key f \major
\stemUp f,,16[ f, g,, \set stemRightBeamCount = 1 g, \set stemLeftBeamCount = 1 a,, a, bes,, bes,]
\stemUp c,16[ c d, \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e, e f, f] |
\stemDown g,16[ g a, \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 bes, bes c c']
\stemDown d16[ d' e \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 f f' e e'] |
\stemDown d16[ d' c \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 bes, bes a, a]
\stemUp g,16[ g f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e, e d, d] |
\stemUp c,16[ c bes,, \set stemRightBeamCount = 1 bes, \set stemLeftBeamCount = 1 a,, a, g,, g,]
\stemUp f,,16[ f, g,, \set stemRightBeamCount = 1 g, \set stemLeftBeamCount = 1 f,, f, e,, e,] |
\key d \minor
\stemUp d,16[ d e, \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f, f g, g]
\stemDown a,16[ a bes, \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 cis cis' d d'] |
\stemDown e16[ e' f \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 g g' a a']
\clef treble \stemUp << { s16*7 s32 \clef bass s32 } { bes16[ bes' cis' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 d' d'' cis' cis''] } >> |
\stemDown bes16[ bes' a \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 g g' f f']
\stemDown e16[ e' d \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 cis cis' bes, bes] |
\stemUp a,16[ a g, \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f, f e, e]
\stemUp d,16[ d ees, \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 d, d c, c] |
\key bes \major
\stemUp bes,,16[ bes, c, \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d, d ees, ees]
\stemDown f,16[ f g, \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a, a bes, bes] |
\stemDown c16[ c' d \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 ees ees' f f']
\stemDown g16[ g' a \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 bes bes' a a'] |
\stemDown g16[ g' f \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 ees ees' d d']
\stemDown c16[ c' bes, \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 a, a g, g] |
\stemUp f,16[ f ees, \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 d, d c, c]
\stemUp bes,,16[ bes, c, \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 bes,, bes, a,, a,] |
\key g \minor
\stemUp g,,16_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-8.40 . -9.80) \fontsize #0.00 "(1) Thoughout this exercise, take the black keys with the 4th finger of each hand."[ g, a,, \set stemRightBeamCount = 1 a, \set stemLeftBeamCount = 1 bes,, bes, c, c]
\stemUp d,16[ d ees, \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 fis, fis g, g] |
\stemDown a,16[ a bes, \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 c c' d d']
\stemDown ees16[ ees' fis \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 g g' fis fis'] |
\stemDown ees16[ ees' d \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 c c' bes, bes]
\stemUp a,16[ a g, \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 fis, fis ees, ees] |
\stemUp d,16[ d c, \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 bes,, bes, a,, a,]
\stemUp g,,16[ g, aes,, \set stemRightBeamCount = 1 aes, \set stemLeftBeamCount = 1 g,, g, f,, f,] |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightScaleB } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftScaleB } }
  >>
  \layout {
    indent = -2.30\mm
    short-indent = -2.30\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible
      \override TimeSignature.stencil = ##f }
  }
}
\noPageBreak

\pageBreak

rightScaleB = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.09) (alignment-distances . (11.47)))
\euterpes-bars "35.67 64.35 93.12 117.33"
\key ees \major
\stemDown ees'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.40 . 4.40) \fontsize #1.00 \concat { "E" \raise #0.55 \fontsize #-1.5 "♭" " major." }[ ees'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 g' g'' aes' aes'']
\stemDown bes'16[ bes'' c'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 d'' d''' ees'' ees'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown f''16[ f''' g'' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 aes'' aes''' bes'' bes''']
\stemDown c'''16[ c'''' d''' \set stemRightBeamCount = 1 d'''' \set stemLeftBeamCount = 1 ees''' ees'''' d''' d''''] |
\noBreak
\stemDown c'''16[ c'''' bes'' \set stemRightBeamCount = 1 bes''' \set stemLeftBeamCount = 1 aes'' aes''' g'' g''']
\ottava #0 \stemDown f''16[ f''' ees'' \set stemRightBeamCount = 1 ees''' \set stemLeftBeamCount = 1 d'' d''' c'' c'''] |
\noBreak
\stemDown bes'16[ bes'' aes' \set stemRightBeamCount = 1 aes'' \set stemLeftBeamCount = 1 g' g'' f' f'']
\stemUp ees'16[ ees'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 ees' ees'' d' d''] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.55) (alignment-distances . (11.68)))
\euterpes-bars "35.63 66.33 92.82 117.33"
\key c \minor
\stemUp c'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.60 . 4.40) \fontsize #1.00 "C minor."[ c'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 ees' ees'' f' f'']
\stemDown g'16[ g'' aes' \set stemRightBeamCount = 1 aes'' \set stemLeftBeamCount = 1 b' b'' c'' c'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown d''16[ d''' ees'' \set stemRightBeamCount = 1 ees''' \set stemLeftBeamCount = 1 f'' f''' g'' g''']
\stemDown aes''16[ aes''' b'' \set stemRightBeamCount = 1 b''' \set stemLeftBeamCount = 1 c''' c'''' b'' b'''] |
\noBreak
\stemDown aes''16[ aes''' g'' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 f'' f''' ees'' ees''']
\ottava #0 \stemDown d''16[ d''' c'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 b' b'' aes' aes''] |
\noBreak
\stemDown g'16[ g'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 ees' ees'' d' d'']
\stemUp c'16[ c'' des' \set stemRightBeamCount = 1 des'' \set stemLeftBeamCount = 1 c' c'' bes bes'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.84) (alignment-distances . (11.51)))
\euterpes-bars "38.37 66.53 94.60 117.33"
\key aes \major
\stemUp aes16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.60 . 4.30) \fontsize #1.00 \concat { "A" \raise #0.55 \fontsize #-1.5 "♭" " major." }[ aes' bes \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 c' c'' des' des'']
\stemDown ees'16[ ees'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 g' g'' aes' aes''] |
\noBreak
\stemDown bes'16[ bes'' c'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 des'' des''' ees'' ees''']
\ottava #1 \set Staff.ottavation = #"8" \stemDown f''16[ f''' g'' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 aes'' aes''' g'' g'''] |
\noBreak
\stemUp f''16[ f''' ees'' \set stemRightBeamCount = 1 ees''' \set stemLeftBeamCount = 1 des'' des''' c'' c''']
\ottava #0 \stemDown bes'16[ bes'' aes' \set stemRightBeamCount = 1 aes'' \set stemLeftBeamCount = 1 g' g'' f' f''] |
\noBreak
\stemUp ees'16[ ees'' des' \set stemRightBeamCount = 1 des'' \set stemLeftBeamCount = 1 c' c'' bes bes']
\stemUp aes16[ aes' bes \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 aes aes' g g'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.43) (alignment-distances . (11.38)))
\euterpes-bars "39.03 65.33 94.12 117.33"
\key f \minor
\stemDown f'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.40 . 4.65) \fontsize #1.00 "F minor."[ f'' g' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 aes' aes'' bes' bes'']
\stemDown c''16[ c''' des'' \set stemRightBeamCount = 1 des''' \set stemLeftBeamCount = 1 e'' e''' f'' f'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown g''16[ g''' aes'' \set stemRightBeamCount = 1 aes''' \set stemLeftBeamCount = 1 bes'' bes''' c''' c'''']
\stemDown des'''16[ des'''' e''' \set stemRightBeamCount = 1 e'''' \set stemLeftBeamCount = 1 f''' f'''' e''' e''''] |
\noBreak
\stemDown des'''16[ des'''' c''' \set stemRightBeamCount = 1 c'''' \set stemLeftBeamCount = 1 bes'' bes''' aes'' aes''']
\ottava #0 \stemDown g''16[ g''' f'' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 e'' e''' des'' des'''] |
\noBreak
\stemDown c''16[ c''' bes' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 aes' aes'' g' g'']
\stemDown f'16[ f'' ges' \set stemRightBeamCount = 1 ges'' \set stemLeftBeamCount = 1 f' f'' ees' ees''] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.89) (alignment-distances . (11.38)))
\euterpes-bars "36.65 64.28 92.44 117.33"
\key des \major
\stemDown des'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.20 . 3.70) \fontsize #1.00 \concat { "D" \raise #0.55 \fontsize #-1.5 "♭" " major." }[ des'' ees' \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 f' f'' ges' ges'']
\stemDown aes'16[ aes'' bes' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 c'' c''' des'' des'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown ees''16[ ees''' f'' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 ges'' ges''' aes'' aes''']
\stemDown bes''16[ bes''' c''' \set stemRightBeamCount = 1 c'''' \set stemLeftBeamCount = 1 des''' des'''' c''' c''''] |
\noBreak
\stemDown bes''16[ bes''' aes'' \set stemRightBeamCount = 1 aes''' \set stemLeftBeamCount = 1 ges'' ges''' f'' f''']
\ottava #0 \stemDown ees''16[ ees''' des'' \set stemRightBeamCount = 1 des''' \set stemLeftBeamCount = 1 c'' c''' bes' bes''] |
\noBreak
\stemDown aes'16[ aes'' ges' \set stemRightBeamCount = 1 ges'' \set stemLeftBeamCount = 1 f' f'' ees' ees'']
\stemUp des'16[ des'' ees' \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 des' des'' c' c''] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.36) (alignment-distances . (11.42)))
\euterpes-bars "38.53 69.26 94.57 117.33"
\key bes \minor
\stemUp bes16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.20 . 4.60) \fontsize #1.00 \concat { "B" \raise #0.55 \fontsize #-1.5 "♭" " minor." }[ bes' c' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 des' des'' ees' ees'']
\stemDown f'16[ f'' ges' \set stemRightBeamCount = 1 ges'' \set stemLeftBeamCount = 1 a' a'' bes' bes''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemUp c''16[ c''' des'' \set stemRightBeamCount = 1 des''' \set stemLeftBeamCount = 1 ees'' ees''' f'' f''']
\stemDown ges''16[ ges''' a'' \set stemRightBeamCount = 1 a''' \set stemLeftBeamCount = 1 bes'' bes''' a'' a'''] |
\noBreak
\stemDown ges''16[ ges''' f'' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 ees'' ees''' des'' des''']
\ottava #0 \stemDown c''16[ c''' bes' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 a' a'' ges' ges''] |
\noBreak
\stemUp f'16[ f'' ees' \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 des' des'' c' c'']
\stemUp bes16[ bes' ces' \set stemRightBeamCount = 1 ces'' \set stemLeftBeamCount = 1 bes bes' aes aes'] \bar "||"
}

leftScaleB = {
\key ees \major
\stemUp ees,16[ ees f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g, g aes, aes]
\stemDown bes,16[ bes c \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 d d' ees ees'] |
\stemDown f16[ f' g \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 aes aes' bes bes']
\clef treble \stemUp c'16[ c'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 ees' ees'' d' d''] |
\stemUp c'16[ c'' bes \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 aes aes' g g']
\clef bass \stemDown f16[ f' ees \set stemRightBeamCount = 1 ees' \set stemLeftBeamCount = 1 d d' c c'] |
\stemDown bes,16[ bes aes, \set stemRightBeamCount = 1 aes \set stemLeftBeamCount = 1 g, g f, f]
\stemUp ees,16[ ees f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 ees, ees d, d] |
\key c \minor
\stemUp c,16[ c d, \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 ees, ees f, f]
\stemDown g,16[ g aes, \set stemRightBeamCount = 1 aes \set stemLeftBeamCount = 1 b, b c c'] |
\stemDown d16[ d' ees \set stemRightBeamCount = 1 ees' \set stemLeftBeamCount = 1 f f' g g']
\clef treble \stemUp << { s16*7 s32 \clef bass s32 } { aes16[ aes' b \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 c' c'' b b'] } >> |
\stemDown aes16[ aes' g \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 f f' ees ees']
\stemDown d16[ d' c \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 b, b aes, aes] |
\stemUp g,16[ g f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 ees, ees d, d]
\stemUp c,16[ c des, \set stemRightBeamCount = 1 des \set stemLeftBeamCount = 1 c, c bes,, bes,] |
\key aes \major
\stemUp aes,,16[ aes, bes,, \set stemRightBeamCount = 1 bes, \set stemLeftBeamCount = 1 c, c des, des]
\stemUp ees,16[ ees f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g, g aes, aes] |
\stemDown bes,16[ bes c \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 des des' ees ees']
\stemDown f16[ f' g \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 aes aes' g g'] |
\stemDown f16[ f' ees \set stemRightBeamCount = 1 ees' \set stemLeftBeamCount = 1 des des' c c']
\stemDown bes,16[ bes aes, \set stemRightBeamCount = 1 aes \set stemLeftBeamCount = 1 g, g f, f] |
\stemUp ees,16[ ees des, \set stemRightBeamCount = 1 des \set stemLeftBeamCount = 1 c, c bes,, bes,]
\stemUp aes,,16[ aes, bes,, \set stemRightBeamCount = 1 bes, \set stemLeftBeamCount = 1 aes,, aes, g,, g,] |
\key f \minor
\stemDown f,16[ f g, \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 aes, aes bes, bes]
\stemDown << { s16*7 s32 \clef treble s32 } { c16[ c' des \set stemRightBeamCount = 1 des' \set stemLeftBeamCount = 1 e e' f f'] } >> |
\stemUp g16[ g' aes \set stemRightBeamCount = 1 aes' \set stemLeftBeamCount = 1 bes bes' c' c'']
\stemUp des'16[ des'' e' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 f' f'' e' e''] |
\stemUp des'16[ des'' c' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 bes bes' aes aes']
\clef bass \stemDown g16[ g' f \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 e e' des des'] |
\stemDown c16[ c' bes, \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 aes, aes g, g]
\stemUp f,16[ f ges, \set stemRightBeamCount = 1 ges \set stemLeftBeamCount = 1 f, f ees, ees] |
\key des \major
\stemUp des,16[ des ees, \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 f, f ges, ges]
\stemDown aes,16[ aes bes, \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 c c' des des'] |
\stemDown ees16[ ees' f \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 ges ges' aes aes']
\clef treble \stemUp bes16[ bes' c' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 des' des'' c' c''] |
\stemUp bes16[ bes' aes \set stemRightBeamCount = 1 aes' \set stemLeftBeamCount = 1 ges ges' f f']
\clef bass \stemDown ees16[ ees' des \set stemRightBeamCount = 1 des' \set stemLeftBeamCount = 1 c c' bes, bes] |
\stemUp aes,16[ aes ges, \set stemRightBeamCount = 1 ges \set stemLeftBeamCount = 1 f, f ees, ees]
\stemUp des,16[ des ees, \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 des, des c, c] |
\key bes \minor
\stemUp bes,,16[ bes, c, \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 des, des ees, ees]
\stemDown f,16[ f ges, \set stemRightBeamCount = 1 ges \set stemLeftBeamCount = 1 a, a bes, bes] |
\stemDown c16[ c' des \set stemRightBeamCount = 1 des' \set stemLeftBeamCount = 1 ees ees' f f']
\clef treble \stemUp << { s16*7 s32 \clef bass s32 } { ges16[ ges' a \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 bes bes' a a'] } >> |
\stemDown ges16[ ges' f \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 ees ees' des des']
\stemDown c16[ c' bes, \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 a, a ges, ges] |
\stemUp f,16[ f ees, \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 des, des c, c]
\stemUp bes,,16[ bes, ces, \set stemRightBeamCount = 1 ces \set stemLeftBeamCount = 1 bes,, bes, aes,, aes,] |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightScaleB } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftScaleB } }
  >>
  \layout {
    indent = 1.65\mm
    short-indent = 1.65\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible
      \override TimeSignature.stencil = ##f }
  }
}
\noPageBreak
\pageBreak

rightScaleB = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.59) (alignment-distances . (10.36)))
\euterpes-bars "37.03 62.51 91.12 118.23"
\key ges \major
\stemUp ges16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.50 . 4.40) \fontsize #1.00 \concat { "G" \raise #0.55 \fontsize #-1.5 "♭" " major." }[ ges' aes \set stemRightBeamCount = 1 aes' \set stemLeftBeamCount = 1 bes bes' ces' ces'']
\stemDown des'16[ des'' ees' \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 f' f'' ges' ges''] |
\noBreak
\stemDown aes'16[ aes'' bes' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 ces'' ces''' des'' des''']
\stemDown ees''16[ ees''' f'' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 ges'' ges''' f'' f'''] |
\noBreak
\stemDown ees''16[ ees''' des'' \set stemRightBeamCount = 1 des''' \set stemLeftBeamCount = 1 ces'' ces''' bes' bes'']
\stemDown aes'16[ aes'' ges' \set stemRightBeamCount = 1 ges'' \set stemLeftBeamCount = 1 f' f'' ees' ees''] |
\noBreak
\stemUp des'16[ des'' ces' \set stemRightBeamCount = 1 ces'' \set stemLeftBeamCount = 1 bes bes' aes aes']
\stemUp ges16[ ges' aes \set stemRightBeamCount = 1 aes' \set stemLeftBeamCount = 1 ges ges' f f'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.50) (alignment-distances . (10.38)))
\euterpes-bars "39.08 65.10 92.58 118.23"
\key ees \minor
\stemDown ees'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.80 . 4.40) \fontsize #1.00 \concat { "E" \raise #0.55 \fontsize #-1.5 "♭" " minor." }[ ees'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 ges' ges'' aes' aes'']
\stemDown bes'16[ bes'' ces'' \set stemRightBeamCount = 1 ces''' \set stemLeftBeamCount = 1 d'' d''' ees'' ees'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown f''16[ f''' ges'' \set stemRightBeamCount = 1 ges''' \set stemLeftBeamCount = 1 aes'' aes''' bes'' bes''']
\stemDown ces'''16[ ces'''' d''' \set stemRightBeamCount = 1 d'''' \set stemLeftBeamCount = 1 ees''' ees'''' d''' d''''] |
\noBreak
\stemDown ces'''16[ ces'''' bes'' \set stemRightBeamCount = 1 bes''' \set stemLeftBeamCount = 1 aes'' aes''' ges'' ges''']
\ottava #0 \stemDown f''16[ f''' ees'' \set stemRightBeamCount = 1 ees''' \set stemLeftBeamCount = 1 d'' d''' ces'' ces'''] |
\noBreak
\stemDown bes'16[ bes'' aes' \set stemRightBeamCount = 1 aes'' \set stemLeftBeamCount = 1 ges' ges'' f' f'']
\stemUp ees'16[ ees'' fes' \set stemRightBeamCount = 1 fes'' \set stemLeftBeamCount = 1 ees' ees'' des' des''] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.10) (alignment-distances . (11.20)))
\euterpes-bars "37.26 64.15 90.94 118.23"
\key b \major
\stemUp b16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.70 . 5.20) \fontsize #1.00 "B major."[ b' cis' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 dis' dis'' e' e'']
\stemDown fis'16[ fis'' gis' \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 ais' ais'' b' b''] |
\noBreak
\stemDown cis''16[ cis''' dis'' \set stemRightBeamCount = 1 dis''' \set stemLeftBeamCount = 1 e'' e''' fis'' fis''']
\ottava #1 \set Staff.ottavation = #"8" \stemDown gis''16[ gis''' ais'' \set stemRightBeamCount = 1 ais''' \set stemLeftBeamCount = 1 b'' b''' ais'' ais'''] |
\noBreak
\stemDown gis''16[ gis''' fis'' \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 e'' e''' dis'' dis''']
\ottava #0 \stemDown cis''16[ cis''' b' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 ais' ais'' gis' gis''] |
\noBreak
\stemUp fis'16[ fis'' e' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 dis' dis'' cis' cis'']
\stemUp b16[ b' cis' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 b b' ais ais'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.48) (alignment-distances . (10.52)))
\euterpes-bars "38.38 65.83 92.53 118.23"
\key gis \minor
\stemUp gis16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.50 . 4.40) \fontsize #1.00 \concat { "G" \raise #0.55 \fontsize #-1.5 "♯" " minor." }[ gis' ais \set stemRightBeamCount = 1 ais' \set stemLeftBeamCount = 1 b b' cis' cis'']
\stemDown dis'16[ dis'' e' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 fisis' fisis'' gis' gis''] |
\noBreak
\stemDown ais'16[ ais'' b' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 cis'' cis''' dis'' dis''']
\stemDown e''16[ e''' fisis'' \set stemRightBeamCount = 1 fisis''' \set stemLeftBeamCount = 1 gis'' gis''' fisis'' fisis'''] |
\noBreak
\stemDown e''16[ e''' dis'' \set stemRightBeamCount = 1 dis''' \set stemLeftBeamCount = 1 cis'' cis''' b' b'']
\stemDown ais'16[ ais'' gis' \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 fisis' fisis'' e' e''] |
\noBreak
\stemUp dis'16[ dis'' cis' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 b b' ais ais']
\stemUp gis16[ gis' a \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 gis gis' fis fis'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.27) (alignment-distances . (10.45)))
\euterpes-bars "34.72 62.74 92.85 118.23"
\key e \major
\stemDown e'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.30 . 4.40) \fontsize #1.00 "E major."[ e'' fis' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 gis' gis'' a' a'']
\stemDown b'16[ b'' cis'' \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 dis'' dis''' e'' e'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown fis''16[ fis''' gis'' \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 a'' a''' b'' b''']
\stemDown cis'''16[ cis'''' dis''' \set stemRightBeamCount = 1 dis'''' \set stemLeftBeamCount = 1 e''' e'''' dis''' dis''''] |
\noBreak
\stemDown cis'''16[ cis'''' b'' \set stemRightBeamCount = 1 b''' \set stemLeftBeamCount = 1 a'' a''' gis'' gis''']
\ottava #0 \stemDown fis''16[ fis''' e'' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 dis'' dis''' cis'' cis'''] |
\noBreak
\stemDown b'16[ b'' a' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 gis' gis'' fis' fis'']
\stemUp e'16[ e'' fis' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 e' e'' dis' dis''] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.50) (alignment-distances . (11.30)))
\euterpes-bars "36.54 68.05 93.94 118.23"
\key cis \minor
\stemUp cis'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.20 . 5.25) \fontsize #1.00 \concat { "C" \raise #0.55 \fontsize #-1.5 "♯" " minor." }[ cis'' dis' \set stemRightBeamCount = 1 dis'' \set stemLeftBeamCount = 1 e' e'' fis' fis'']
\stemDown gis'16[ gis'' a' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 bis' bis'' cis'' cis'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown dis''16[ dis''' e'' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 fis'' fis''' gis'' gis''']
\stemDown a''16[ a''' bis'' \set stemRightBeamCount = 1 bis''' \set stemLeftBeamCount = 1 cis''' cis'''' bis'' bis'''] |
\noBreak
\stemDown a''16[ a''' gis'' \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 fis'' fis''' e'' e''']
\ottava #0 \stemDown dis''16[ dis''' cis'' \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 bis' bis'' a' a''] |
\noBreak
\stemDown gis'16[ gis'' fis' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 e' e'' dis' dis'']
\stemUp cis'16[ cis'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 cis' cis'' b b'] \bar "||"
}

leftScaleB = {
\key ges \major
\stemUp ges,,16[ ges, aes,, \set stemRightBeamCount = 1 aes, \set stemLeftBeamCount = 1 bes,, bes, ces, ces]
\stemUp des,16[ des ees, \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 f, f ges, ges] |
\stemDown aes,16[ aes bes, \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 ces ces' des des']
\stemDown ees16[ ees' f \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 ges ges' f f'] |
\stemDown ees16[ ees' des \set stemRightBeamCount = 1 des' \set stemLeftBeamCount = 1 ces ces' bes, bes]
\stemUp aes,16[ aes ges, \set stemRightBeamCount = 1 ges \set stemLeftBeamCount = 1 f, f ees, ees] |
\stemUp des,16[ des ces, \set stemRightBeamCount = 1 ces \set stemLeftBeamCount = 1 bes,, bes, aes,, aes,]
\stemUp ges,,16[ ges, aes,, \set stemRightBeamCount = 1 aes, \set stemLeftBeamCount = 1 ges,, ges, f,, f,] |
\key ees \minor
\stemUp ees,16[ ees f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 ges, ges aes, aes]
\stemDown << { s16*7 s32 \clef treble s32 } { bes,16[ bes ces \set stemRightBeamCount = 1 ces' \set stemLeftBeamCount = 1 d d' ees ees'] } >> |
\stemUp f16[ f' ges \set stemRightBeamCount = 1 ges' \set stemLeftBeamCount = 1 aes aes' bes bes']
\stemUp ces'16[ ces'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 ees' ees'' d' d''] |
\stemUp ces'16[ ces'' bes \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 aes aes' ges ges']
\clef bass \stemDown f16[ f' ees \set stemRightBeamCount = 1 ees' \set stemLeftBeamCount = 1 d d' ces ces'] |
\stemDown bes,16[ bes aes, \set stemRightBeamCount = 1 aes \set stemLeftBeamCount = 1 ges, ges f, f]
\stemUp ees,16[ ees fes, \set stemRightBeamCount = 1 fes \set stemLeftBeamCount = 1 ees, ees des, des] |
\key b \major
\stemUp b,,16[ b, cis, \set stemRightBeamCount = 1 cis \set stemLeftBeamCount = 1 dis, dis e, e]
\stemDown fis,16[ fis gis, \set stemRightBeamCount = 1 gis \set stemLeftBeamCount = 1 ais, ais b, b] |
\stemDown cis16[ cis' dis \set stemRightBeamCount = 1 dis' \set stemLeftBeamCount = 1 e e' fis fis']
\stemDown gis16[ gis' ais \set stemRightBeamCount = 1 ais' \set stemLeftBeamCount = 1 b b' ais ais'] |
\stemDown gis16[ gis' fis \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 e e' dis dis']
\stemDown cis16[ cis' b, \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 ais, ais gis, gis] |
\stemUp fis,16[ fis e, \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 dis, dis cis, cis]
\stemUp b,,16[ b, cis, \set stemRightBeamCount = 1 cis \set stemLeftBeamCount = 1 b,, b, ais,, ais,] |
\key gis \minor
\stemUp gis,,16[ gis, ais,, \set stemRightBeamCount = 1 ais, \set stemLeftBeamCount = 1 b,, b, cis, cis]
\stemUp dis,16[ dis e, \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 fisis, fisis gis, gis] |
\stemDown ais,16[ ais b, \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 cis cis' dis dis']
\stemDown e16[ e' fisis \set stemRightBeamCount = 1 fisis' \set stemLeftBeamCount = 1 gis gis' fisis fisis'] |
\stemDown e16[ e' dis \set stemRightBeamCount = 1 dis' \set stemLeftBeamCount = 1 cis cis' b, b]
\stemUp ais,16[ ais gis, \set stemRightBeamCount = 1 gis \set stemLeftBeamCount = 1 fisis, fisis e, e] |
\stemUp dis,16[ dis cis, \set stemRightBeamCount = 1 cis \set stemLeftBeamCount = 1 b,, b, ais,, ais,]
\stemUp gis,,16[ gis, a,, \set stemRightBeamCount = 1 a, \set stemLeftBeamCount = 1 gis,, gis, fis,, fis,] |
\key e \major
\stemUp e,16[ e fis, \set stemRightBeamCount = 1 fis \set stemLeftBeamCount = 1 gis, gis a, a]
\stemDown b,16[ b cis \set stemRightBeamCount = 1 cis' \set stemLeftBeamCount = 1 dis dis' e e'] |
\stemDown fis16[ fis' gis \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 a a' b b']
\clef treble \stemUp cis'16[ cis'' dis' \set stemRightBeamCount = 1 dis'' \set stemLeftBeamCount = 1 e' e'' dis' dis''] |
\stemUp cis'16[ cis'' b \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 a a' gis gis']
\clef bass \stemDown fis16[ fis' e \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 dis dis' cis cis'] |
\stemDown b,16[ b a, \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 gis, gis fis, fis]
\stemUp e,16[ e fis, \set stemRightBeamCount = 1 fis \set stemLeftBeamCount = 1 e, e dis, dis] |
\key cis \minor
\stemUp cis,16[ cis dis, \set stemRightBeamCount = 1 dis \set stemLeftBeamCount = 1 e, e fis, fis]
\stemDown gis,16[ gis a, \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 bis, bis cis cis'] |
\stemDown dis16[ dis' e \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 fis fis' gis gis']
\clef treble \stemUp << { s16*7 s32 \clef bass s32 } { a16[ a' bis \set stemRightBeamCount = 1 bis' \set stemLeftBeamCount = 1 cis' cis'' bis bis'] } >> |
\stemDown a16[ a' gis \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 fis fis' e e']
\stemDown dis16[ dis' cis \set stemRightBeamCount = 1 cis' \set stemLeftBeamCount = 1 bis, bis a, a] |
\stemUp gis,16[ gis fis, \set stemRightBeamCount = 1 fis \set stemLeftBeamCount = 1 e, e dis, dis]
\stemUp cis,16[ cis d, \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 cis, cis b,, b,] |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightScaleB } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftScaleB } }
  >>
  \layout {
    indent = 0.00\mm
    short-indent = 0.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible
      \override TimeSignature.stencil = ##f }
  }
}
\noPageBreak

\pageBreak

rightScaleB = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.37) (alignment-distances . (11.69)))
\euterpes-bars "38.28 66.94 94.37 117.66"
\key a \major
\stemUp a16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.40 . 4.62) \fontsize #1.00 "A major."[ a' b \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 cis' cis'' d' d'']
\stemDown e'16[ e'' fis' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 gis' gis'' a' a''] |
\noBreak
\stemDown b'16[ b'' cis'' \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 d'' d''' e'' e''']
\ottava #1 \set Staff.ottavation = #"8" \stemDown fis''16[ fis''' gis'' \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 a'' a''' gis'' gis'''] |
\noBreak
\ottava #0 \stemDown fis''16[ fis''' e'' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 d'' d''' cis'' cis''']
\stemDown b'16[ b'' a' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 gis' gis'' fis' fis''] |
\noBreak
\stemUp e'16[ e'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 cis' cis'' b b']
\stemUp a16[ a' b \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 a a' gis gis'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.31) (alignment-distances . (11.74)))
\euterpes-bars "38.25 65.68 93.94 117.66"
\key fis \minor
\stemUp fis16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.74 . 3.62) \fontsize #1.00 \concat { "F" \raise #0.55 \fontsize #-1.5 "♯" " minor." }[ fis' gis \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 a a' b b']
\stemUp cis'16[ cis'' d' \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 eis' eis'' fis' fis''] |
\noBreak
\stemDown gis'16[ gis'' a' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 b' b'' cis'' cis''']
\stemDown d''16[ d''' eis'' \set stemRightBeamCount = 1 eis''' \set stemLeftBeamCount = 1 fis'' fis''' eis'' eis'''] |
\noBreak
\stemDown d''16[ d''' cis'' \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 b' b'' a' a'']
\stemDown gis'16[ gis'' fis' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 eis' eis'' d' d''] |
\noBreak
\stemUp cis'16[ cis'' b \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 a a' gis gis']
\stemUp fis16[ fis' g \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 fis fis' e e'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.63) (alignment-distances . (11.65)))
\euterpes-bars "34.04 62.35 91.37 117.66"
\key d \major
\stemDown d'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.85 . 4.85) \fontsize #1.00 "D major."[ d'' e' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 fis' fis'' g' g'']
\stemDown a'16[ a'' b' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 cis'' cis''' d'' d'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown e''16[ e''' fis'' \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 g'' g''' a'' a''']
\stemDown b''16[ b''' cis''' \set stemRightBeamCount = 1 cis'''' \set stemLeftBeamCount = 1 d''' d'''' cis''' cis''''] |
\noBreak
\stemDown b''16[ b''' a'' \set stemRightBeamCount = 1 a''' \set stemLeftBeamCount = 1 g'' g''' fis'' fis''']
\ottava #0 \stemDown e''16[ e''' d'' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 cis'' cis''' b' b''] |
\noBreak
\stemDown a'16[ a'' g' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 fis' fis'' e' e'']
\stemUp d'16[ d'' e' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 d' d'' cis' cis''] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.34) (alignment-distances . (11.58)))
\euterpes-bars "33.40 64.12 91.84 117.66"
\key b \minor
\stemUp b16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.07 . 4.85) \fontsize #1.00 "B minor."[ b' cis' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 d' d'' e' e'']
\stemDown fis'16[ fis'' g' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 ais' ais'' b' b''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemUp cis''16[ cis''' d'' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 e'' e''' fis'' fis''']
\stemDown g''16[ g''' ais'' \set stemRightBeamCount = 1 ais''' \set stemLeftBeamCount = 1 b'' b''' ais'' ais'''] |
\noBreak
\stemDown g''16[ g''' fis'' \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 e'' e''' d'' d''']
\ottava #0 \stemDown cis''16[ cis''' b' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 ais' ais'' g' g''] |
\noBreak
\stemUp fis'16[ fis'' e' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 d' d'' cis' cis'']
\stemUp b16[ b' c' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 b b' a a'] \bar "||"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.10) (alignment-distances . (11.87)))
\euterpes-bars "36.37 64.88 93.85 117.66"
\key g \major
\stemUp g16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.74 . 4.40) \fontsize #1.00 "G major."[ g' a \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 b b' c' c'']
\stemDown d'16[ d'' e' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 fis' fis'' g' g''] |
\noBreak
\stemDown a'16[ a'' b' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 c'' c''' d'' d''']
\stemDown e''16[ e''' fis'' \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 g'' g''' fis'' fis'''] |
\noBreak
\stemDown e''16[ e''' d'' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 c'' c''' b' b'']
\stemDown a'16[ a'' g' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 fis' fis'' e' e''] |
\noBreak
\stemUp d'16[ d'' c' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 b b' a a']
\stemUp g16[ g' a \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 g g' fis fis'] \bar "||"
}

leftScaleB = {
\key a \major
\stemUp a,,16[ a, b,, \set stemRightBeamCount = 1 b, \set stemLeftBeamCount = 1 cis, cis d, d]
\stemUp e,16[ e fis, \set stemRightBeamCount = 1 fis \set stemLeftBeamCount = 1 gis, gis a, a] |
\stemDown b,16[ b cis \set stemRightBeamCount = 1 cis' \set stemLeftBeamCount = 1 d d' e e']
\stemDown fis16[ fis' gis \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 a a' gis gis'] |
\stemDown fis16[ fis' e \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 d d' cis cis']
\stemDown b,16[ b a, \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 gis, gis fis, fis] |
\stemUp e,16[ e d, \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 cis, cis b,, b,]
\stemUp a,,16[ a, b,, \set stemRightBeamCount = 1 b, \set stemLeftBeamCount = 1 a,, a, gis,, gis,] |
\key fis \minor
\stemUp fis,,16[ fis, gis,, \set stemRightBeamCount = 1 gis, \set stemLeftBeamCount = 1 a,, a, b,, b,]
\stemUp cis,16[ cis d, \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 eis, eis fis, fis] |
\stemDown gis,16[ gis a, \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b, b cis cis']
\stemDown d16[ d' eis \set stemRightBeamCount = 1 eis' \set stemLeftBeamCount = 1 fis fis' eis eis'] |
\stemDown d16[ d' cis \set stemRightBeamCount = 1 cis' \set stemLeftBeamCount = 1 b, b a, a]
\stemUp gis,16[ gis fis, \set stemRightBeamCount = 1 fis \set stemLeftBeamCount = 1 eis, eis d, d] |
\stemUp cis,16[ cis b,, \set stemRightBeamCount = 1 b, \set stemLeftBeamCount = 1 a,, a, gis,, gis,]
\stemUp fis,,16[ fis, g,, \set stemRightBeamCount = 1 g, \set stemLeftBeamCount = 1 fis,, fis, e,, e,] |
\key d \major
\stemUp d,16[ d e, \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 fis, fis g, g]
\stemDown a,16[ a b, \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 cis cis' d d'] |
\stemDown e16[ e' fis \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 g g' a a']
\clef treble \stemUp b16[ b' cis' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 d' d'' cis' cis''] |
\stemUp b16[ b' a \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 g g' fis fis']
\clef bass \stemDown e16[ e' d \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 cis cis' b, b] |
\stemUp a,16[ a g, \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 fis, fis e, e]
\stemUp d,16[ d e, \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d, d cis, cis] |
\key b \minor
\stemUp b,,16[ b, cis, \set stemRightBeamCount = 1 cis \set stemLeftBeamCount = 1 d, d e, e]
\stemDown fis,16[ fis g, \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 ais, ais b, b] |
\stemDown cis16[ cis' d \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 e e' fis fis']
\clef treble \stemUp << { s16*7 s32 \clef bass s32 } { g16[ g' ais \set stemRightBeamCount = 1 ais' \set stemLeftBeamCount = 1 b b' ais ais'] } >> |
\stemDown g16[ g' fis \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 e e' d d']
\stemDown cis16[ cis' b, \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 ais, ais g, g] |
\stemUp fis,16[ fis e, \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d, d cis, cis]
\stemUp b,,16[ b, c, \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b,, b, a,, a,] |
\key g \major
\stemUp g,,16[ g, a,, \set stemRightBeamCount = 1 a, \set stemLeftBeamCount = 1 b,, b, c, c]
\stemUp d,16[ d e, \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 fis, fis g, g] |
\stemDown a,16[ a b, \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c c' d d']
\stemDown e16[ e' fis \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 g g' fis fis'] |
\stemDown e16[ e' d \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 c c' b, b]
\stemUp a,16[ a g, \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 fis, fis e, e] |
\stemUp d,16[ d c, \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b,, b, a,, a,]
\stemUp g,,16[ g, a,, \set stemRightBeamCount = 1 a, \set stemLeftBeamCount = 1 g,, g, fis,, fis,] |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightScaleB } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftScaleB } }
  >>
  \layout {
    indent = 1.00\mm
    short-indent = 1.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible
      \override TimeSignature.stencil = ##f }
  }
}
\noPageBreak

\pageBreak

rightScaleC = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.40) (alignment-distances . (11.98)))
\euterpes-bars "31.63 58.45 87.06 114.51 119.80"
\key e \minor
\stemDown e'16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.53 . 4.40) \fontsize #1.00 "E minor."[ e'' fis' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 g' g'' a' a'']
\stemDown b'16[ b'' c'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 dis'' dis''' e'' e'''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8" \stemDown fis''16[ fis''' g'' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 a'' a''' b'' b''']
\stemDown c'''16[ c'''' dis''' \set stemRightBeamCount = 1 dis'''' \set stemLeftBeamCount = 1 e''' e'''' dis''' dis''''] |
\noBreak
\stemDown c'''16[ c'''' b'' \set stemRightBeamCount = 1 b''' \set stemLeftBeamCount = 1 a'' a''' g'' g''']
\ottava #0 \stemDown fis''16[ fis''' e'' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 dis'' dis''' c'' c'''] |
\noBreak
\stemDown b'16[ b'' a' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 g' g'' fis' fis'']
\stemUp e'16[ e'' f' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 e' e'' d' d''] \bar "||"
\noBreak
\stemNeutral <c' c''>1 \bar "|."
}

leftScaleC = {
\key e \minor
\stemUp e,16[ e fis, \set stemRightBeamCount = 1 fis \set stemLeftBeamCount = 1 g, g a, a]
\stemDown << { s16*7 s32 \clef treble s32 } { b,16[ b c \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 dis dis' e e'] } >> |
\stemDown fis'16[ fis'' g' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 a' a'' b' b'']
\stemDown c''16[ c''' dis'' \set stemRightBeamCount = 1 dis''' \set stemLeftBeamCount = 1 e'' e''' dis'' dis'''] |
\stemDown c''16[ c''' b' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 a' a'' g' g'']
\clef bass \stemDown fis16[ fis' e \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 dis dis' c c'] |
\stemDown b,16[ b a, \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g, g fis, fis]
\stemUp e,16[ e f, \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e, e d, d] |
<c, c>1 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightScaleC } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftScaleC } }
  >>
  \layout {
    indent = 1.00\mm
    short-indent = 1.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible
      \override TimeSignature.stencil = ##f }
  }
}
\noPageBreak

rightArp = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.90) (alignment-distances . (12.90)))
\euterpes-bars "43.85 60.57 78.93 111.58"
\key c \major
\stemDown <c' c''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(11.38 . 19.57) \fontsize #3.05 "Broken Arpeggios in Octaves, in the 24 Keys."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-11.90 . 15.51) \fontsize #0.92 "To begin with, practise the first arpeggio in C, which must be played cleanly and distinctly, with a good"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-13.25 . 13.03) \fontsize #0.92 "wrist-movement, before passing to the next in minor."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-11.90 . 10.54) \fontsize #0.92 "Similarly practise each of the 24 arpeggios; then play them all through without interruption."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.78 . 7.48) \fontsize #-0.60 \concat { "M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 40 to 72" }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.61 . 5.06) \fontsize #1.00 "C major."[ <g' g''> <e' e''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <g' g''> <e'' e'''> <c'' c'''> <g'' g'''>]
\stemDown \ottava #1 \set Staff.ottavation = #"8" <e'' e'''>16[ <c''' c''''> <g'' g'''> \set stemRightBeamCount = 1 <c''' c''''> \set stemLeftBeamCount = 1 <e'' e'''> <g'' g'''> <c'' c'''> <e'' e'''>] |
\noBreak
\partial 2 \ottava #0 \stemDown <g' g''>16[ <c'' c'''> <e' e''> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <c' c''> <d' d''> <c' c''> <b b'>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <a a'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.22 . 5.23) \fontsize #1.00 "A minor."[ <e' e''> <c' c''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <e' e''> <c'' c'''> <a' a''> <e'' e'''>] |
\noBreak
\stemDown <c'' c'''>16[ <a'' a'''> <e'' e'''> \set stemRightBeamCount = 1 <a'' a'''> \set stemLeftBeamCount = 1 <c'' c'''> <e'' e'''> <a' a''> <c'' c'''>]
\stemUp <e' e''>16[ <a' a''> <c' c''> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <a a'> <bes bes'-\tweak extra-offset #'(0 . -3.5) ^4>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.24 . 6.1) \fontsize #0.00 "(1)" <a a'> <g g'>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.55) (alignment-distances . (12.90)))
\euterpes-bars "46.17 63.42 85.22 120.03"
\key f \major
\stemDown <f' f''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.81 . 4.56) \fontsize #1.00 "F major."[ <c'' c'''> <a' a''> \set stemRightBeamCount = 1 <f'' f'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <c'' c'''> <a'' a'''> <f'' f'''> <c''' c''''>]
\stemDown <a'' a'''>16[ <f''' f''''> <c''' c''''> \set stemRightBeamCount = 1 <f''' f''''> \set stemLeftBeamCount = 1 <a'' a'''> <c''' c''''> <f'' f'''> <a'' a'''>] |
\noBreak
\partial 2 \ottava #0 \stemDown <c'' c'''>16[ <f'' f'''> <a' a''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <f' f''> <g' g''> <f' f''> <e' e''>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <d' d''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.22 . 4.67) \fontsize #1.00 "D minor."[ <a' a''> <f' f''> \set stemRightBeamCount = 1 <d'' d'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <a' a''> <f'' f'''> <d'' d'''> <a'' a'''>] |
\noBreak
\stemDown <f'' f'''>16[ <d''' d''''> <a'' a'''> \set stemRightBeamCount = 1 <d''' d''''> \set stemLeftBeamCount = 1 <f'' f'''> <a'' a'''> <d'' d'''> <f'' f'''>]
\ottava #0 \stemDown <a' a''>16[ <d'' d'''> <f' f''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <d' d''> <ees' ees''> <d' d''> <c' c''>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.55) (alignment-distances . (11.70)))
\euterpes-bars "43.87 61.85 83.22 120.03"
\key bes \major
\stemDown <bes bes'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.92 . 4.43) \fontsize #1.00 "B♭ major."[ <f' f''> <d' d''> \set stemRightBeamCount = 1 <bes' bes''> \set stemLeftBeamCount = 1 <f' f''> <d'' d'''> <bes' bes''> <f'' f'''>]
\stemUp \ottava #1 \set Staff.ottavation = #"8" <d'' d'''>16[ <bes'' bes'''> <f'' f'''> \set stemRightBeamCount = 1 <bes'' bes'''> \set stemLeftBeamCount = 1 <d'' d'''> <f'' f'''> <bes' bes''> <d'' d'''>] |
\noBreak
\partial 2 \ottava #0 \stemUp <f' f''>16[ <bes' bes''> <d' d''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <bes bes'> <c' c''> <bes bes'> <a a'>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <g g'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.77 . 4.43) \fontsize #1.00 "G minor."[ <d' d''> <bes bes'> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <d' d''> <bes' bes''> <g' g''> <d'' d'''>] |
\noBreak
\stemDown <bes' bes''>16[ <g'' g'''> <d'' d'''> \set stemRightBeamCount = 1 <g'' g'''> \set stemLeftBeamCount = 1 <bes' bes''> <d'' d'''> <g' g''> <bes' bes''>]
\stemUp <d' d''>16[ <g' g''> <bes bes'> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <g g'> <aes aes'> <g g'> <f f'>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.25) (alignment-distances . (12.60)))
\euterpes-bars "47.55 64.44 84.40 120.03"
\key ees \major
\stemDown <ees' ees''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-6.92 . 4.55) \fontsize #1.00 "E♭ major."[ <bes' bes''> <g' g''> \set stemRightBeamCount = 1 <ees'' ees'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <bes' bes''> <g'' g'''> <ees'' ees'''> <bes'' bes'''>]
\stemDown <g'' g'''>16[ <ees''' ees''''> <bes'' bes'''> \set stemRightBeamCount = 1 <ees''' ees''''> \set stemLeftBeamCount = 1 <g'' g'''> <bes'' bes'''> <ees'' ees'''> <g'' g'''>] |
\noBreak
\partial 2 \ottava #0 \stemDown <bes' bes''>16[ <ees'' ees'''> <g' g''> \set stemRightBeamCount = 1 <bes' bes''> \set stemLeftBeamCount = 1 <ees' ees''> <f' f''> <ees' ees''> <d' d''>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <c' c''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.66 . 5.55) \fontsize #1.00 "C minor."[ <g' g''> <ees' ees''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <g' g''> <ees'' ees'''> \ottava #1 \set Staff.ottavation = #"8" <c'' c'''> <g'' g'''>] |
\noBreak
\stemDown <ees'' ees'''>16[ <c''' c''''> <g'' g'''> \set stemRightBeamCount = 1 <c''' c''''> \set stemLeftBeamCount = 1 <ees'' ees'''> <g'' g'''> <c'' c'''> <ees'' ees'''>]
\ottava #0 \stemDown <g' g''>16[ <c'' c'''> <ees' ees''> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <c' c''> <des' des''> <c' c''> <bes bes'>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-102.80 . -23.70) \fontsize #0.50 "(1) Throughout this exercise, take the black keys with the 4th finger of each hand."] |
\bar ":|."
}

leftArp = {
\key c \major
\stemDown <c, c>16[ <g, g> <e, e> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <g, g> <e e'> <c c'> <g g'>]
\stemDown \clef treble <e e'>16[ <c' c''> <g g'> \set stemRightBeamCount = 1 <c' c''> \set stemLeftBeamCount = 1 \clef bass <e e'> <g g'> <c c'> <e e'>] |
\stemUp <g, g>16[ <c c'> <e, e> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <c, c> <d, d> <c, c> <b,, b,>]
\stemUp <a,, a,>16[ <e, e> <c, c> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <e, e> <c c'> <a, a> <e e'>] |
\stemDown <c c'>16[ <a a'> <e e'> \set stemRightBeamCount = 1 <a a'> \set stemLeftBeamCount = 1 <c c'> <e e'> <a, a> <c c'>]
\stemUp <e, e>16[ <a, a> <c, c> \set stemRightBeamCount = 1 <e, e> \set stemLeftBeamCount = 1 <a,, a,> <bes,,_4 bes,>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.24 . 4.86) \fontsize #0.00 "(1)" <a,, a,> <g,, g,>] |
\key f \major
\stemDown <f, f>16[ <c c'> <a, a> \set stemRightBeamCount = 1 <f f'> \set stemLeftBeamCount = 1 <c c'> \clef treble <a a'> <f f'> <c' c''>]
\stemUp << { s16*7 s32 \clef bass s32 } { <a a'>16[ <f' f''> <c' c''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <a a'> <c' c''> <f f'> <a a'>] } >> |
\stemDown <c c'>16[ <f f'> <a, a> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <f, f> <g, g> <f, f> <e, e>]
\stemDown << { s16*7 s32 \clef treble s32 } { <d, d>16[ <a, a> <f, f> \set stemRightBeamCount = 1 <d d'> \set stemLeftBeamCount = 1 <a, a> <f f'> <d d'> <a a'>] } >> |
\stemUp <f f'>16[ <d' d''> <a a'> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <f f'> <a a'> \clef bass <d d'> <f f'>]
\stemUp <a, a>16[ <d d'> <f, f> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <d, d> <ees, ees> <d, d> <c, c>] |
\key bes \major
\stemDown <bes,, bes,>16[ <f, f> <d, d> \set stemRightBeamCount = 1 <bes, bes> \set stemLeftBeamCount = 1 <f, f> <d d'> <bes, bes> <f f'>]
\stemDown <d d'>16[ <bes bes'> <f f'> \set stemRightBeamCount = 1 <bes bes'> \set stemLeftBeamCount = 1 <d d'> <f f'> <bes, bes> <d d'>] |
\stemUp <f, f>16[ <bes, bes> <d, d> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <bes,, bes,> <c, c> <bes,, bes,> <a,, a,>]
\stemUp <g,, g,>16[ <d, d> <bes,, bes,> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <d, d> <bes, bes> <g, g> <d d'>] |
\stemDown <bes, bes>16[ <g g'> <d d'> \set stemRightBeamCount = 1 <g g'> \set stemLeftBeamCount = 1 <bes, bes> <d d'> <g, g> <bes, bes>]
\stemUp <d, d>16[ <g, g> <bes,, bes,> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <g,, g,> <aes,, aes,> <g,, g,> <f,, f,>] |
\key ees \major
\stemDown <ees, ees>16[ <bes, bes> <g, g> \set stemRightBeamCount = 1 <ees ees'> \set stemLeftBeamCount = 1 <bes, bes> <g g'> <ees ees'> <bes bes'>]
\stemUp \clef treble << { s16*7 s32 \clef bass s32 } { <g g'>16[ <ees' ees''> <bes bes'> \set stemRightBeamCount = 1 <ees' ees''> \set stemLeftBeamCount = 1 <g g'> <bes bes'> <ees ees'> <g g'>] } >> |
\stemDown <bes, bes>16[ <ees ees'> <g, g> \set stemRightBeamCount = 1 <bes, bes> \set stemLeftBeamCount = 1 <ees, ees> <f, f> <ees, ees> <d, d>]
\stemDown << { s16*7 s32 \clef treble s32 } { <c, c>16[ <g, g> <ees, ees> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <g, g> <ees ees'> <c c'> <g g'>] } >> |
\stemDown <ees ees'>16[ <c' c''> <g g'> \set stemRightBeamCount = 1 <c' c''> \set stemLeftBeamCount = 1 \clef bass <ees ees'> <g g'> <c c'> <ees ees'>]
\stemUp <g, g>16[ <c c'> <ees, ees> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <c, c> <des, des> <c, c> <bes,, bes,>] |
}

\noPageBreak
\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "57."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightArp } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftArp } }
  >>
  \layout {
    indent = 12.00\mm
    short-indent = 1.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##f }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

rightArpB = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.88) (alignment-distances . (13.79)))
\euterpes-bars "45.95 62.30 81.95 113.60"
\key aes \major
\bar ".|:"
\stemDown <aes aes'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.95 . 4.40) \fontsize #1.00 "A♭ major."[ <ees' ees''> <c' c''> \set stemRightBeamCount = 1 <aes' aes''> \set stemLeftBeamCount = 1 <ees' ees''> <c'' c'''> <aes' aes''> <ees'' ees'''>]
\stemUp \ottava #1 \set Staff.ottavation = #"8" <c'' c'''>16[ <aes'' aes'''> <ees'' ees'''> \set stemRightBeamCount = 1 <aes'' aes'''> \set stemLeftBeamCount = 1 <c'' c'''> <ees'' ees'''> <aes' aes''> <c'' c'''>] |
\noBreak
\partial 2 \ottava #0 \stemUp <ees' ees''>16[ <aes' aes''> <c' c''> \set stemRightBeamCount = 1 <ees' ees''> \set stemLeftBeamCount = 1 <aes aes'> <bes bes'> <aes aes'> <g g'>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <f' f''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.39 . 6.83) \fontsize #1.00 "F minor."[ <c'' c'''> <aes' aes''> \set stemRightBeamCount = 1 <f'' f'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <c'' c'''> <aes'' aes'''> <f'' f'''> <c''' c''''>] |
\noBreak
\stemDown <aes'' aes'''>16[ <f''' f''''> <c''' c''''> \set stemRightBeamCount = 1 <f''' f''''> \set stemLeftBeamCount = 1 <aes'' aes'''> <c''' c''''> <f'' f'''> <aes'' aes'''>]
\ottava #0 \stemDown <c'' c'''>16[ <f'' f'''> <aes' aes''> \set stemRightBeamCount = 1 <c'' c'''> \set stemLeftBeamCount = 1 <f' f''> <ges' ges''> <f' f''> <ees' ees''>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.44) (alignment-distances . (13.69)))
\euterpes-bars "49.99 66.21 85.45 113.60"
\key des \major
\stemDown <des' des''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.30 . 5.19) \fontsize #1.00 "D♭ major."[ <aes' aes''> <f' f''> \set stemRightBeamCount = 1 <des'' des'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <aes' aes''> <f'' f'''> <des'' des'''> <aes'' aes'''>]
\stemDown <f'' f'''>16[ <des''' des''''> <aes'' aes'''> \set stemRightBeamCount = 1 <des''' des''''> \set stemLeftBeamCount = 1 <f'' f'''> <aes'' aes'''> <des'' des'''> <f'' f'''>] |
\noBreak
\partial 2 \ottava #0 \stemDown <aes' aes''>16[ <des'' des'''> <f' f''> \set stemRightBeamCount = 1 <aes' aes''> \set stemLeftBeamCount = 1 <des' des''> <ees' ees''> <des' des''> <c' c''>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <bes bes'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.60 . 5.19) \fontsize #1.00 "B♭ minor."[ <f' f''> <des' des''> \set stemRightBeamCount = 1 <bes' bes''> \set stemLeftBeamCount = 1 <f' f''> <des'' des'''> <bes' bes''> <f'' f'''>] |
\noBreak
\stemDown \ottava #1 \set Staff.ottavation = #"8" <des'' des'''>16[ <bes'' bes'''> <f'' f'''> \set stemRightBeamCount = 1 <bes'' bes'''> \set stemLeftBeamCount = 1 <des'' des'''> <f'' f'''> <bes' bes''> <des'' des'''>]
\ottava #0 \stemUp <f' f''>16[ <bes' bes''> <des' des''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <bes bes'> <ces' ces''> <bes bes'> <aes aes'>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.80) (alignment-distances . (13.79)))
\euterpes-bars "48.22 64.14 84.29 113.60"
\key ges \major
\stemDown <ges ges'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.30 . 5.71) \fontsize #1.00 "G♭ major."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.49 . 2.95) \fontsize #0.00 "(1)"[ <des' des''> <bes bes'> \set stemRightBeamCount = 1 <ges' ges''> \set stemLeftBeamCount = 1 <des' des''> <bes' bes''> <ges' ges''> <des'' des'''>]
\stemDown <bes' bes''>16[ <ges'' ges'''> <des'' des'''> \set stemRightBeamCount = 1 <ges'' ges'''> \set stemLeftBeamCount = 1 <bes' bes''> <des'' des'''> <ges' ges''> <bes' bes''>] |
\noBreak
\partial 2 \stemUp <des' des''>16[ <ges' ges''> <bes bes'> \set stemRightBeamCount = 1 <des' des''> \set stemLeftBeamCount = 1 <ges ges'> <aes aes'> <ges ges'> <f f'>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <ees' ees''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.13 . 6.83) \fontsize #1.00 "E♭ minor."[ <bes' bes''> <ges' ges''> \set stemRightBeamCount = 1 <ees'' ees'''> \set stemLeftBeamCount = 1 <bes' bes''> <ges'' ges'''> <ees'' ees'''> \ottava #1 \set Staff.ottavation = #"8" <bes'' bes'''>] |
\noBreak
\stemDown <ges'' ges'''>16[ <ees''' ees''''> <bes'' bes'''> \set stemRightBeamCount = 1 <ees''' ees''''> \set stemLeftBeamCount = 1 <ges'' ges'''> <bes'' bes'''> <ees'' ees'''> <ges'' ges'''>]
\ottava #0 \stemDown <bes' bes''>16[ <ees'' ees'''> <ges' ges''> \set stemRightBeamCount = 1 <bes' bes''> \set stemLeftBeamCount = 1 <ees' ees''> <fes' fes''> <ees' ees''> <des' des''>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.65) (alignment-distances . (13.99)))
\euterpes-bars "48.35 66.18 84.61 113.60"
\key b \major
\stemDown <b b'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.08 . 5.71) \fontsize #1.00 "B major."[ <fis' fis''> <dis' dis''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <fis' fis''> <dis'' dis'''> <b' b''> <fis'' fis'''>]
\stemDown \ottava #1 \set Staff.ottavation = #"8" <dis'' dis'''>16[ <b'' b'''> <fis'' fis'''> \set stemRightBeamCount = 1 <b'' b'''> \set stemLeftBeamCount = 1 <dis'' dis'''> <fis'' fis'''> <b' b''> <dis'' dis'''>] |
\noBreak
\partial 2 \ottava #0 \stemUp <fis' fis''>16[ <b' b''> <dis' dis''> \set stemRightBeamCount = 1 <fis' fis''> \set stemLeftBeamCount = 1 <b b'> <cis' cis''> <b b'> <ais ais'>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <gis gis'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.52 . 4.40) \fontsize #1.00 "G♯ minor."[ <dis' dis''> <b b'> \set stemRightBeamCount = 1 <gis' gis''> \set stemLeftBeamCount = 1 <dis' dis''> <b' b''> <gis' gis''> <dis'' dis'''>] |
\noBreak
\stemDown <b' b''>16[ <gis'' gis'''> <dis'' dis'''> \set stemRightBeamCount = 1 <gis'' gis'''> \set stemLeftBeamCount = 1 <b' b''> <dis'' dis'''> <gis' gis''> <b' b''>]
\stemUp <dis' dis''>16[ <gis' gis''> <b b'> \set stemRightBeamCount = 1 <dis' dis''> \set stemLeftBeamCount = 1 <gis gis'> <a a'> <gis gis'> <fis fis'>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-107.50 . -25.55) \fontsize #0.14 "(1) As this arpeggio, and the next one in E♭ minor, are on black keys alone, it makes no difference whether the 4th"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-107.50 . -27.75) \fontsize #0.14 "or 5th finger be employed."] |
\bar ":|."
}

leftArpB = {
\key aes \major
\stemUp <aes,, aes,>16[ <ees, ees> <c, c> \set stemRightBeamCount = 1 <aes, aes> \set stemLeftBeamCount = 1 <ees, ees> <c c'> <aes, aes> <ees ees'>]
\stemDown <c c'>16[ <aes aes'> <ees ees'> \set stemRightBeamCount = 1 <aes aes'> \set stemLeftBeamCount = 1 <c c'> <ees ees'> <aes, aes> <c c'>] |
\stemUp <ees, ees>16[ <aes, aes> <c, c> \set stemRightBeamCount = 1 <ees, ees> \set stemLeftBeamCount = 1 <aes,, aes,> <bes,, bes,> <aes,, aes,> <g,, g,>]
\stemDown <f, f>16[ <c c'> <aes, aes> \set stemRightBeamCount = 1 <f f'> \set stemLeftBeamCount = 1 <c c'> <aes aes'> \clef treble <f f'> <c' c''>] |
\stemUp <aes aes'>16[ <f' f''> <c' c''> \set stemRightBeamCount = 1 <f' f''> \set stemLeftBeamCount = 1 <aes aes'> <c' c''> <f f'> <aes aes'>]
\stemDown \clef bass <c c'>16[ <f f'> <aes, aes> \set stemRightBeamCount = 1 <c c'> \set stemLeftBeamCount = 1 <f, f> <ges, ges> <f, f> <ees, ees>] |
\key des \major
\stemDown <des, des>16[ <aes, aes> <f, f> \set stemRightBeamCount = 1 <des des'> \set stemLeftBeamCount = 1 <aes, aes> <f f'> <des des'> <aes aes'>]
\stemUp \clef treble <f f'>16[ <des' des''> <aes aes'> \set stemRightBeamCount = 1 <des' des''> \set stemLeftBeamCount = 1 <f f'> <aes aes'> \clef bass <des des'> <f f'>] |
\stemUp <aes, aes>16[ <des des'> <f, f> \set stemRightBeamCount = 1 <aes, aes> \set stemLeftBeamCount = 1 <des, des> <ees, ees> <des, des> <c, c>]
\stemDown <bes,, bes,>16[ <f, f> <des, des> \set stemRightBeamCount = 1 <bes, bes> \set stemLeftBeamCount = 1 <f, f> <des des'> <bes, bes> <f f'>] |
\stemDown <des des'>16[ <bes bes'> <f f'> \set stemRightBeamCount = 1 <bes bes'> \set stemLeftBeamCount = 1 <des des'> <f f'> <bes, bes> <des des'>]
\stemUp <f, f>16[ <bes, bes> <des, des> \set stemRightBeamCount = 1 <f, f> \set stemLeftBeamCount = 1 <bes,, bes,> <ces, ces> <bes,, bes,> <aes,, aes,>] |
\key ges \major
\stemUp <ges,, ges,>16[ <des, des> <bes,, bes,> \set stemRightBeamCount = 1 <ges, ges> \set stemLeftBeamCount = 1 <des, des> <bes, bes> <ges, ges> <des des'>]
\stemDown <bes, bes>16[ <ges ges'> <des des'> \set stemRightBeamCount = 1 <ges ges'> \set stemLeftBeamCount = 1 <bes, bes> <des des'> <ges, ges> <bes, bes>] |
\stemUp <des, des>16[ <ges, ges> <bes,, bes,> \set stemRightBeamCount = 1 <des, des> \set stemLeftBeamCount = 1 <ges,, ges,> <aes,, aes,> <ges,, ges,> <f,, f,>]
\stemDown << { s16*7 s32 \clef treble s32 } { <ees, ees>16[ <bes, bes> <ges, ges> \set stemRightBeamCount = 1 <ees ees'> \set stemLeftBeamCount = 1 <bes, bes> <ges ges'> <ees ees'> <bes bes'>] } >> |
\stemDown <ges ges'>16[ <ees' ees''> <bes bes'> \set stemRightBeamCount = 1 <ees' ees''> \set stemLeftBeamCount = 1 <ges ges'> <bes bes'> \clef bass <ees ees'> <ges ges'>]
\stemDown <bes, bes>16[ <ees ees'> <ges, ges> \set stemRightBeamCount = 1 <bes, bes> \set stemLeftBeamCount = 1 <ees, ees> <fes, fes> <ees, ees> <des, des>] |
\key b \major
\stemDown <b,, b,>16[ <fis, fis> <dis, dis> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <fis, fis> <dis dis'> <b, b> <fis fis'>]
\stemDown <dis dis'>16[ <b b'> <fis fis'> \set stemRightBeamCount = 1 <b b'> \set stemLeftBeamCount = 1 <dis dis'> <fis fis'> <b, b> <dis dis'>] |
\stemUp <fis, fis>16[ <b, b> <dis, dis> \set stemRightBeamCount = 1 <fis, fis> \set stemLeftBeamCount = 1 <b,, b,> <cis, cis> <b,, b,> <ais,, ais,>]
\stemUp <gis,, gis,>16[ <dis, dis> <b,, b,> \set stemRightBeamCount = 1 <gis, gis> \set stemLeftBeamCount = 1 <dis, dis> <b, b> <gis, gis> <dis dis'>] |
\stemDown <b, b>16[ <gis gis'> <dis dis'> \set stemRightBeamCount = 1 <gis gis'> \set stemLeftBeamCount = 1 <b, b> <dis dis'> <gis, gis> <b, b>]
\stemUp <dis, dis>16[ <gis, gis> <b,, b,> \set stemRightBeamCount = 1 <dis, dis> \set stemLeftBeamCount = 1 <gis,, gis,> <a,, a,> <gis,, gis,> <fis,, fis,>] |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightArpB } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftArpB } }
  >>
  \layout {
    indent = 4.00\mm
    short-indent = 4.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible
      \override TimeSignature.stencil = ##f }
  }
}
\noPageBreak

\pageBreak

rightArpC = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.36) (alignment-distances . (14.05)))
\euterpes-bars "48.03 63.60 83.51 116.46"
\key e \major
\bar ".|:"
\stemDown <e' e''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.83 . 5.91) \fontsize #1.00 "E major."[ <b' b''> <gis' gis''> \set stemRightBeamCount = 1 <e'' e'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <b' b''> <gis'' gis'''> <e'' e'''> <b'' b'''>]
\stemDown <gis'' gis'''>16[ <e''' e''''> <b'' b'''> \set stemRightBeamCount = 1 <e''' e''''> \set stemLeftBeamCount = 1 <gis'' gis'''> <b'' b'''> <e'' e'''> <gis'' gis'''>] |
\noBreak
\partial 2 \stemDown \ottava #0 <b' b''>16[ <e'' e'''> <gis' gis''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <e' e''> <fis' fis''> <e' e''> <dis' dis''>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <cis' cis''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.30 . 6.43) \fontsize #1.00 "C♯ minor."[ <gis' gis''> <e' e''> \set stemRightBeamCount = 1 <cis'' cis'''> \set stemLeftBeamCount = 1 <gis' gis''> <e'' e'''> \ottava #1 \set Staff.ottavation = #"8" <cis'' cis'''> <gis'' gis'''>] |
\noBreak
\stemDown <e'' e'''>16[ <cis''' cis''''> <gis'' gis'''> \set stemRightBeamCount = 1 <cis''' cis''''> \set stemLeftBeamCount = 1 <e'' e'''> <gis'' gis'''> <cis'' cis'''> <e'' e'''>]
\stemDown \ottava #0 <gis' gis''>16[ <cis'' cis'''> <e' e''> \set stemRightBeamCount = 1 <gis' gis''> \set stemLeftBeamCount = 1 <cis' cis''> <d' d''> <cis' cis''> <b b'>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.63) (alignment-distances . (13.64)))
\euterpes-bars "43.34 59.90 80.89 116.46"
\key a \major
\stemUp <a a'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.10 . 6.96) \fontsize #1.00 "A major."[ <e' e''> <cis' cis''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <e' e''> <cis'' cis'''> \ottava #1 \set Staff.ottavation = #"8" <a' a''> <e'' e'''>]
\stemUp <cis'' cis'''>16[ <a'' a'''> <e'' e'''> \set stemRightBeamCount = 1 <a'' a'''> \set stemLeftBeamCount = 1 <cis'' cis'''> <e'' e'''> <a' a''> <cis'' cis'''>] |
\noBreak
\partial 2 \stemUp \ottava #0 <e' e''>16[ <a' a''> <cis' cis''> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <a a'> <b b'> <a a'> <gis gis'>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <fis fis'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.77 . 4.34) \fontsize #1.00 "F♯ minor."[ <cis' cis''> <a a'> \set stemRightBeamCount = 1 <fis' fis''> \set stemLeftBeamCount = 1 <cis' cis''> <a' a''> <fis' fis''> <cis'' cis'''>] |
\noBreak
\stemDown <a' a''>16[ <fis'' fis'''> <cis'' cis'''> \set stemRightBeamCount = 1 <fis'' fis'''> \set stemLeftBeamCount = 1 <a' a''> <cis'' cis'''> <fis' fis''> <a' a''>]
\stemUp <cis' cis''>16[ <fis' fis''> <a a'> \set stemRightBeamCount = 1 <cis' cis''> \set stemLeftBeamCount = 1 <fis fis'> <g g'> <fis fis'> <e e'>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.83) (alignment-distances . (13.70)))
\euterpes-bars "46.49 62.98 82.43 116.46"
\key d \major
\stemDown <d' d''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.83 . 4.73) \fontsize #1.00 "D major."[ <a' a''> <fis' fis''> \set stemRightBeamCount = 1 <d'' d'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <a' a''> <fis'' fis'''> <d'' d'''> <a'' a'''>]
\stemDown <fis'' fis'''>16[ <d''' d''''> <a'' a'''> \set stemRightBeamCount = 1 <d''' d''''> \set stemLeftBeamCount = 1 <fis'' fis'''> <a'' a'''> <d'' d'''> <fis'' fis'''>] |
\noBreak
\partial 2 \stemDown \ottava #0 <a' a''>16[ <d'' d'''> <fis' fis''> \set stemRightBeamCount = 1 <a' a''> \set stemLeftBeamCount = 1 <d' d''> <e' e''> <d' d''> <cis' cis''>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <b b'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.30 . 5.25) \fontsize #1.00 "B minor."[ <fis' fis''> <d' d''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <fis' fis''> <d'' d'''> <b' b''> <fis'' fis'''>] |
\noBreak
\stemDown \ottava #1 \set Staff.ottavation = #"8" <d'' d'''>16[ <b'' b'''> <fis'' fis'''> \set stemRightBeamCount = 1 <b'' b'''> \set stemLeftBeamCount = 1 <d'' d'''> <fis'' fis'''> \ottava #0 <b' b''> <d'' d'''>]
\stemUp <fis' fis''>16[ <b' b''> <d' d''> \set stemRightBeamCount = 1 <fis' fis''> \set stemLeftBeamCount = 1 <b b'> <c' c''> <b b'> <a a'>] |
\bar ":|.|:"
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.67) (alignment-distances . (13.78)))
\euterpes-bars "41.79 57.57 77.77 110.35 116.46"
\key g \major
\stemDown <g g'>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.23 . 4.47) \fontsize #1.00 "G major."[ <d' d''> <b b'> \set stemRightBeamCount = 1 <g' g''> \set stemLeftBeamCount = 1 <d' d''> <b' b''> <g' g''> <d'' d'''>]
\stemDown <b' b''>16[ <g'' g'''> <d'' d'''> \set stemRightBeamCount = 1 <g'' g'''> \set stemLeftBeamCount = 1 <b' b''> <d'' d'''> <g' g''> <b' b''>] |
\noBreak
\partial 2 \stemUp <d' d''>16[ <g' g''> <b b'> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <g g'> <a a'> <g g'> <fis fis'>]
\bar ":|.|:" \noBreak
\partial 2 \stemDown <e' e''>16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.30 . 6.17) \fontsize #1.00 "E minor."[ <b' b''> <g' g''> \set stemRightBeamCount = 1 <e'' e'''> \set stemLeftBeamCount = 1 \ottava #1 \set Staff.ottavation = #"8" <b' b''> <g'' g'''> <e'' e'''> <b'' b'''>] |
\noBreak
\stemDown <g'' g'''>16[ <e''' e''''> <b'' b'''> \set stemRightBeamCount = 1 <e''' e''''> \set stemLeftBeamCount = 1 <g'' g'''> <b'' b'''> <e'' e'''> <g'' g'''>]
\stemDown \ottava #0 <b' b''>16[ <e'' e'''> <g' g''> \set stemRightBeamCount = 1 <b' b''> \set stemLeftBeamCount = 1 <e' e''> <f' f''> <e' e''> <d' d''>] |
\bar ":|."
\stemNeutral <c' c''>1 \bar "|."
}

leftArpC = {
\key e \major
\stemDown <e, e>16[ <b, b> <gis, gis> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <b, b> <gis gis'> <e e'> <b b'>]
\stemDown \clef treble <gis gis'>16[ <e' e''> <b b'> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <gis gis'> <b b'> \clef bass <e e'> <gis gis'>] |
\stemDown <b, b>16[ <e e'> <gis, gis> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <e, e> <fis, fis> <e, e> <dis, dis>]
\stemDown << { s16*7 s32 \clef treble s32 } { <cis, cis>16[ <gis, gis> <e, e> \set stemRightBeamCount = 1 <cis cis'> \set stemLeftBeamCount = 1 <gis, gis> <e e'> <cis cis'> <gis gis'>] } >> |
\stemUp <e e'>16[ <cis' cis''> <gis gis'> \set stemRightBeamCount = 1 <cis' cis''> \set stemLeftBeamCount = 1 <e e'> <gis gis'> \clef bass <cis cis'> <e e'>]
\stemUp <gis, gis>16[ <cis cis'> <e, e> \set stemRightBeamCount = 1 <gis, gis> \set stemLeftBeamCount = 1 <cis, cis> <d, d> <cis, cis> <b,, b,>] |
\key a \major
\stemUp <a,, a,>16[ <e, e> <cis, cis> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <e, e> <cis cis'> <a, a> <e e'>]
\stemDown <cis cis'>16[ <a a'> <e e'> \set stemRightBeamCount = 1 <a a'> \set stemLeftBeamCount = 1 <cis cis'> <e e'> <a, a> <cis cis'>] |
\stemUp <e, e>16[ <a, a> <cis, cis> \set stemRightBeamCount = 1 <e, e> \set stemLeftBeamCount = 1 <a,, a,> <b,, b,> <a,, a,> <gis,, gis,>]
\stemUp <fis,, fis,>16[ <cis, cis> <a,, a,> \set stemRightBeamCount = 1 <fis, fis> \set stemLeftBeamCount = 1 <cis, cis> <a, a> <fis, fis> <cis cis'>] |
\stemDown <a, a>16[ <fis fis'> <cis cis'> \set stemRightBeamCount = 1 <fis fis'> \set stemLeftBeamCount = 1 <a, a> <cis cis'> <fis, fis> <a, a>]
\stemUp <cis, cis>16[ <fis, fis> <a,, a,> \set stemRightBeamCount = 1 <cis, cis> \set stemLeftBeamCount = 1 <fis,, fis,> <g,, g,> <fis,, fis,> <e,, e,>] |
\key d \major
\stemDown <d, d>16[ <a, a> <fis, fis> \set stemRightBeamCount = 1 <d d'> \set stemLeftBeamCount = 1 <a, a> <fis fis'> <d d'> <a a'>]
\stemUp \clef treble <fis fis'>16[ <d' d''> <a a'> \set stemRightBeamCount = 1 <d' d''> \set stemLeftBeamCount = 1 <fis fis'> <a a'> \clef bass <d d'> <fis fis'>] |
\stemUp <a, a>16[ <d d'> <fis, fis> \set stemRightBeamCount = 1 <a, a> \set stemLeftBeamCount = 1 <d, d> <e, e> <d, d> <cis, cis>]
\stemDown <b,, b,>16[ <fis, fis> <d, d> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <fis, fis> <d d'> <b, b> <fis fis'>] |
\stemDown <d d'>16[ <b b'> <fis fis'> \set stemRightBeamCount = 1 <b b'> \set stemLeftBeamCount = 1 <d d'> <fis fis'> <b, b> <d d'>]
\stemUp <fis, fis>16[ <b, b> <d, d> \set stemRightBeamCount = 1 <fis, fis> \set stemLeftBeamCount = 1 <b,, b,> <c, c> <b,, b,> <a,, a,>] |
\key g \major
\stemUp <g,, g,>16[ <d, d> <b,, b,> \set stemRightBeamCount = 1 <g, g> \set stemLeftBeamCount = 1 <d, d> <b, b> <g, g> <d d'>]
\stemDown <b, b>16[ <g g'> <d d'> \set stemRightBeamCount = 1 <g g'> \set stemLeftBeamCount = 1 <b, b> <d d'> <g, g> <b, b>] |
\stemUp <d, d>16[ <g, g> <b,, b,> \set stemRightBeamCount = 1 <d, d> \set stemLeftBeamCount = 1 <g,, g,> <a,, a,> <g,, g,> <fis,, fis,>]
\stemDown << { s16*7 s32 \clef treble s32 } { <e, e>16[ <b, b> <g, g> \set stemRightBeamCount = 1 <e e'> \set stemLeftBeamCount = 1 <b, b> <g g'> <e e'> <b b'>] } >> |
\stemUp <g g'>16[ <e' e''> <b b'> \set stemRightBeamCount = 1 <e' e''> \set stemLeftBeamCount = 1 <g g'> <b b'> <e e'> <g g'>]
\stemDown \clef bass <b, b>16[ <e e'> <g, g> \set stemRightBeamCount = 1 <b, b> \set stemLeftBeamCount = 1 <e, e> <f, f> <e, e> <d, d>] |
<c, c>1
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \new Voice = "rh" { \rightArpC } }
    \new Staff = "lower" { \clef bass \time 4/4 \new Voice = "lb" { \leftArpC } }
  >>
  \layout {
    indent = 0.00\mm
    short-indent = 0.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible
      \override TimeSignature.stencil = ##f }
  }
}
\noPageBreak

\pageBreak

rightOct = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.75) (alignment-distances . (13.36)))
\euterpes-bars "57.06 107.40"
\key c \major
<< { \stemUp <c' c''>4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(28.50 . 23.40) \fontsize #1.15 \bold "Sustained Octaves."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(24.55 . 19.45) \fontsize #-0.10 "accompanied by detached notes."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-14.70 . 14.20) \fontsize #0.80 "Strike the octaves vigorously without lifting the wrists, and hold them down while deftly executing the in-"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-16.40 . 11.40) \fontsize #0.40 "termediate notes with a good finger-movement"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.90 . 7.40) \fontsize #-0.60 \concat { "M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 60 to 92." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.70 . 5.45) \fontsize #0.80 \italic "ten." <d' d''>4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.65 . 5.45) \fontsize #0.80 \italic "simile." <e' e''>4 <f' f''>4 } \\ { r16 \stemDown \once \override Fingering.staff-padding = #'() <e'^2 g'^3>16[ <e' g'> <e' g'>] r16 \stemDown \once \override Fingering.staff-padding = #'() <f'^2 b'^4>16[ <f' b'> <f' b'>] r16 \stemDown <g' c''>16[ <g' c''> <g' c''>] r16 \stemDown <a' d''>16[ <a' d''> <a' d''>] } >> |
<< { \stemUp <g' g''>4 <a' a''>4 <b' b''>4 <c'' c'''>4 } \\ { r16 \stemDown <b' e''>16[ <b' e''> <b' e''>] r16 \stemDown <c'' f''>16[ <c'' f''> <c'' f''>] r16 \stemDown <d'' g''>16[ <d'' g''> <d'' g''>] r16 \stemDown <e'' a''>16[ <e'' a''> <e'' a''>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.86) (alignment-distances . (13.19)))
\euterpes-bars "62.61 116.46"
<< { \stemUp <d'' d'''>4 <e'' e'''>4 <f'' f'''>4 <g'' g'''>4 } \\ { r16 \stemDown <f'' b''>16[ <f'' b''> <f'' b''>] r16 \stemDown <g'' c'''>16[ <g'' c'''> <g'' c'''>] r16 \stemDown <a'' d'''>16[ <a'' d'''> <a'' d'''>] r16 \stemDown <b'' e'''>16[ <b'' e'''> <b'' e'''>] } >> |
\ottava #1 \set Staff.ottavation = #"8" << { \stemUp <a'' a'''>4 <b'' b'''>4 <c''' c''''>4 <d''' d''''>4 } \\ { r16 \stemDown <c''' f'''>16[ <c''' f'''> <c''' f'''>] r16 \stemDown <d''' g'''>16[ <d''' g'''> <d''' g'''>] r16 \stemDown <e''' a'''>16[ <e''' a'''> <e''' a'''>] r16 \stemDown <f''' b'''>16[ <f''' b'''> <f''' b'''>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.71) (alignment-distances . (11.93)))
\euterpes-bars "61.48 116.46"
<< { \stemUp <e''' e''''>4 <d''' d''''>4 <c''' c''''>4 <b'' b'''>4 } \\ { r16 \stemDown <g''' c''''>16[ <g''' c''''> <g''' c''''>] r16 \stemDown <f''' b'''>16[ <f''' b'''> <f''' b'''>] r16 \stemDown <e''' a'''>16[ <e''' a'''> <e''' a'''>] r16 \stemDown <d''' g'''>16[ <d''' g'''> <d''' g'''>] } >> |
<< { \stemUp <a'' a'''>4 <g'' g'''>4 <f'' f'''>4 <e'' e'''>4 } \\ { r16 \stemDown <c''' f'''>16[ <c''' f'''> <c''' f'''>] r16 \stemDown <b'' e'''>16[ <b'' e'''> <b'' e'''>] r16 \stemDown <a'' d'''>16[ <a'' d'''> <a'' d'''>] r16 \stemDown <g'' c'''>16[ <g'' c'''> <g'' c'''>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.58) (alignment-distances . (13.27)))
\euterpes-bars "61.44 116.46"
\ottava #0 << { \stemUp <d'' d'''>4 <c'' c'''>4 <b' b''>4 <a' a''>4 } \\ { r16 \stemDown <f'' b''>16[ <f'' b''> <f'' b''>] r16 \stemDown <e'' a''>16[ <e'' a''> <e'' a''>] r16 \stemDown <d'' g''>16[ <d'' g''> <d'' g''>] r16 \stemDown <c'' f''>16[ <c'' f''> <c'' f''>] } >> |
<< { \stemUp <g' g''>4 <f' f''>4 <e' e''>4 <d' d''>4 } \\ { r16 \stemDown <b' e''>16[ <b' e''> <b' e''>] r16 \stemDown <a' d''>16[ <a' d''> <a' d''>] r16 \stemDown <g' c''>16[ <g' c''> <g' c''>] r16 \stemDown <f' b'>16[ <f' b'> <f' b'>] } >> |
}

leftOct = {
\key c \major
<< { r16 \stemUp <e,_4 g,_2>16[ <e, g,> <e, g,>] r16 \stemUp <f,_4 b,_2>16[ <f, b,> <f, b,>] r16 \stemUp <g, c>16[ <g, c> <g, c>] r16 \stemUp <a, d>16[ <a, d> <a, d>] } \\ { \stemDown <c, c>4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.70 . 4.10) \fontsize #0.80 \italic "ten." <d, d>4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.65 . 4.10) \fontsize #0.80 \italic "simile." <e, e>4 <f, f>4 } >> |
<< { r16 \stemUp <b, e>16[ <b, e> <b, e>] r16 \stemUp <c f>16[ <c f> <c f>] r16 \stemUp <d g>16[ <d g> <d g>] r16 \stemUp <e a>16[ <e a> <e a>] } \\ { \stemDown <g, g>4 <a, a>4 <b, b>4 <c c'>4 } >> |
<< { r16 \stemUp <f b>16[ <f b> <f b>] r16 \stemUp <g c'>16[ <g c'> <g c'>] r16 \stemUp <a d'>16[ <a d'> <a d'>] r16 \stemUp <b e'>16[ <b e'> <b e'>] } \\ { \stemDown <d d'>4 <e e'>4 <f f'>4 <g g'>4 } \\ { s2. s8. s32 \clef treble s32 } >> |
<< { r16 \stemUp <c' f'>16[ <c' f'> <c' f'>] r16 \stemUp <d' g'>16[ <d' g'> <d' g'>] r16 \stemUp <e' a'>16[ <e' a'> <e' a'>] r16 \stemUp <f' b'>16[ <f' b'> <f' b'>] } \\ { \stemDown <a a'>4 <b b'>4 <c' c''>4 <d' d''>4 } >> |
<< { r16 \stemUp <g' c''>16[ <g' c''> <g' c''>] r16 \stemUp <f' b'>16[ <f' b'> <f' b'>] r16 \stemUp <e' a'>16[ <e' a'> <e' a'>] r16 \stemUp <d' g'>16[ <d' g'> <d' g'>] } \\ { \stemDown <e' e''>4 <d' d''>4 <c' c''>4 <b b'>4 } >> |
<< { r16 \stemUp <c' f'>16[ <c' f'> <c' f'>] r16 \stemUp <b e'>16[ <b e'> <b e'>] r16 \stemUp <a d'>16[ <a d'> <a d'>] r16 \stemUp <g c'>16[ <g c'> <g c'>] } \\ { \stemDown <a a'>4 <g g'>4 <f f'>4 <e e'>4 } \\ { s2. s8. s32 \clef bass s32 } >> |
<< { r16 \stemUp <f b>16[ <f b> <f b>] r16 \stemUp <e a>16[ <e a> <e a>] r16 \stemUp <d g>16[ <d g> <d g>] r16 \stemUp <c f>16[ <c f> <c f>] } \\ { \stemDown <d d'>4 <c c'>4 <b, b>4 <a, a>4 } >> |
<< { r16 \stemUp <b, e>16[ <b, e> <b, e>] r16 \stemUp <a, d>16[ <a, d> <a, d>] r16 \stemUp <g, c>16[ <g, c> <g, c>] r16 \stemUp <f, b,>16[ <f, b,> <f, b,>] } \\ { \stemDown <g, g>4 <f, f>4 <e, e>4 <d, d>4 } >> |
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6.6 "58."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \rightOct }
    \new Staff = "lower" { \clef bass \time 4/4 \leftOct }
  >>
  \layout {
    indent = 20.00\mm
    short-indent = 3.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

rightOct = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.92) (alignment-distances . (12.80)))
\euterpes-bars "59.81 112.09"
\key c \major
<< { \stemUp <c' c''>4 <d' d''>4 <e' e''>4 <f' f''>4 } \\ { r16 \stemDown \once \override Fingering.staff-padding = #'() <e'^2 g'^3>16[ <e' g'> <e' g'>] r16 \stemDown \once \override Fingering.staff-padding = #'() <g'^2 b'^4>16[ <g' b'> <g' b'>] r16 \stemDown <g' c''>16[ <g' c''> <g' c''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <a'^2 c''^3>16[ <a' c''> <a' c''>] } >> |
<< { \stemUp <g' g''>4 <a' a''>4 <b' b''>4 <c'' c'''>4 } \\ { r16 \stemDown \once \override Fingering.staff-padding = #'() <c''^2 e''^4>16[ <c'' e''> <c'' e''>] r16 \stemDown <c'' f''>16[ <c'' f''> <c'' f''>] r16 \stemDown <d'' g''>16[ <d'' g''> <d'' g''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <e''^2 g''^3>16[ <e'' g''> <e'' g''>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.47) (alignment-distances . (11.29)))
\euterpes-bars "58.31 112.20"
<< { \stemUp <d'' d'''>4 <e'' e'''>4 <f' f''>4 \once \override Staff.OttavaBracket.edge-height = #'(0 . 0) \ottava #1 \set Staff.ottavation = #"8" <g'' g'''>4 } \\ { r16 \stemDown \once \override Fingering.staff-padding = #'() <g''^2 b''^4>16[ <g'' b''> <g'' b''>] r16 \stemDown <g'' c'''>16[ <g'' c'''> <g'' c'''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <a'^2 c''^3>16[ <a' c''> <a' c''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <c'''^2 e'''^4>16[ <c''' e'''> <c''' e'''>] } >> |
<< { \stemUp <a'' a'''>4 <b'' b'''>4 <c''' c''''>2 } \\ { r16 \stemDown <c''' f'''>16[ <c''' f'''> <c''' f'''>] r16 \stemDown <d''' g'''>16[ <d''' g'''> <d''' g'''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <e'''^2 g'''^3>16[ <e''' g'''> \once \set stemRightBeamCount = #1 <e''' g'''> <e''' g'''> <e''' g'''> <e''' g'''> <e''' g'''>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.87) (alignment-distances . (12.60)))
\euterpes-bars "57.63 112.26"
\ottava #0 \ottava #1 \set Staff.ottavation = #"8" << { \stemUp <e''' e''''>4 <c''' c''''>4 <g'' g'''>4 <e'' e'''>4 } \\ { r16 \stemDown <g''' c''''>16[ <g''' c''''> <g''' c''''>] r16 \stemDown <e''' g'''>16[ <e''' g'''> <e''' g'''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <c'''^2 e'''^4>16[ <c''' e'''> <c''' e'''>] r16 \stemDown <g'' c'''>16[ <g'' c'''> <g'' c'''>] } >> |
\ottava #0 << { \stemUp <e'' e'''>4 <c'' c'''>4 <g' g''>4 <e' e''>4 } \\ { r16 \stemDown <g'' c'''>16[ <g'' c'''> <g'' c'''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <e''^2 g''^3>16[ <e'' g''> <e'' g''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <c''^2 e''^4>16[ <c'' e''> <c'' e''>] r16 \stemDown <g' c''>16[ <g' c''> <g' c''>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.89) (alignment-distances . (13.00)))
\euterpes-bars "58.44 112.33"
<< { \stemUp <e' e''>4 <g' g''>4 <e' e''>4 <g' g''>4 } \\ { r16 \stemDown <g' c''>16[ <g' c''> <g' c''>] r16 \stemDown <c'' e''>16[ <c'' e''> <c'' e''>] r16 \stemDown <g' c''>16[ <g' c''> <g' c''>] r16 \stemDown <c'' e''>16[ <c'' e''> <c'' e''>] } >> |
<< { \stemUp <d' d''>4 <g' g''>4 <d' d''>4 <g' g''>4 } \\ { r16 \stemDown \once \override Fingering.staff-padding = #'() <g'^2 b'^4>16[ <g' b'> <g' b'>] r16 \stemDown \once \override Fingering.staff-padding = #'() <b'^2 d''^3>16[ <b' d''> <b' d''>] r16 \stemDown \once \override Fingering.staff-padding = #'() <g'^2 b'^4>16[ <g' b'> <g' b'>] r16 \stemDown <b' d''>16[ <b' d''> <b' d''>] } >> |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.35) (alignment-distances . (10.69)))
\euterpes-bars "51.40 99.40 112.05"
\ottava #1 \set Staff.ottavation = #"8" << { \stemUp <e'' e'''>4 <g'' g'''>4 <e'' e'''>4 <g'' g'''>4 } \\ { r16 \stemDown <g'' c'''>16[ <g'' c'''> <g'' c'''>] r16 \stemDown <c''' e'''>16[ <c''' e'''> <c''' e'''>] r16 \stemDown <g'' c'''>16[ <g'' c'''> <g'' c'''>] r16 \stemDown <c''' e'''>16[ <c''' e'''> <c''' e'''>] } >> |
<< { \stemUp <d'' d'''>4 <g'' g'''>4 <d'' d'''>4 <g'' g'''>4 } \\ { r16 \stemDown <g'' b''>16[ <g'' b''> <g'' b''>] r16 \stemDown <b'' d'''>16[ <b'' d'''> <b'' d'''>] r16 \stemDown <g'' b''>16[ <g'' b''> <g'' b''>] r16 \stemDown <b'' d'''>16[ <b'' d'''> <b'' d'''>] } >> \bar ":|." |
<< { <c''' e''' g''' c''''>1 } \\ { s1 } >> \ottava #0 \bar "|."
}

leftOct = {
\key c \major
<< { r16 \stemUp <e,^4 g,^2>16[ <e, g,> <e, g,>] r16 \stemUp <b,^4 d^2>16[ <b, d> <b, d>] r16 \stemUp <e g>16[ <e g> <e g>] r16 \stemUp <c f>16[ <c f> <c f>] } \\ { \stemDown <c, c>4 <g, g>4 <c c'>4 <a, a>4 } >> |
<< { r16 \stemUp <g, c>16[ <g, c> <g, c>] r16 \stemUp <a, c>16[ <a, c> <a, c>] r16 \stemUp <g, b,>16[ <g, b,> <g, b,>] r16 \stemUp <g, c>16[ <g, c> <g, c>] } \\ { \stemDown <e, e>4 <f, f>4 <d, d>4 <e, e>4 } >> |
<< { r16 \stemUp <d, g,>16[ <d, g,> <d, g,>] r16 \stemUp <e, g,>16[ <e, g,> <e, g,>] r16 \stemUp <c, f,>16[ <c, f,> <c, f,>] r16 \stemUp <g,, c,>16[ <g,, c,> <g,, c,>] } \\ { \stemDown <b,, b,>4 <c, c>4 <a,, a,>4 <e,, e,>4 } >> |
\once \override Staff.OttavaBracket.edge-height = #'(0 . 0) \ottava #-1 \set Staff.ottavation = "8va bassa" << { r16 \stemUp <a,, c,>16[ <a,, c,> <a,, c,>] r16 \stemUp <g,, b,,>16[ <g,, b,,> <g,, b,,>] r16 \stemUp <e,, g,,>16[ <e,, g,,> \once \set stemRightBeamCount = #1 <e,, g,,> <e,, g,,> <e,, g,,> <e,, g,,> <e,, g,,>] } \\ { \stemDown <f,, f,>4 <d,, d,>4 <c,, c,>2 } >> |
\ottava #0 \ottava #-1 \set Staff.ottavation = #"8" << { r16 \stemUp <e,, g,,>16[ <e,, g,,> <e,, g,,>] r16 \stemUp <g,, c,>16[ <g,, c,> <g,, c,>] r16 \stemUp <c, e,>16[ <c, e,> <c, e,>] r16 \stemUp <e, g,>16[ <e, g,> <e, g,>] } \\ { \stemDown <c,, c,>4 <e,, e,>4 <g,, g,>4 <c, c>4 } >> |
\ottava #0 << { r16 \stemUp <e, g,>16[ <e, g,> <e, g,>] r16 \stemUp <g, c>16[ <g, c> <g, c>] r16 \stemUp <c e>16[ <c e> <c e>] r16 \stemUp <e g>16[ <e g> <e g>] } \\ { \stemDown <c, c>4 <e, e>4 <g, g>4 <c c'>4 } >> |
<< { r16 \stemUp <e g>16[ <e g> <e g>] r16 \stemUp <c e>16[ <c e> <c e>] r16 \stemUp <e g>16[ <e g> <e g>] r16 \stemUp <c e>16[ <c e> <c e>] } \\ { \stemDown <c c'>4 <g, g>4 <c c'>4 <g, g>4 } >> |
<< { r16 \stemUp <d g>16[ <d g> <d g>] r16 \stemUp <b, d>16[ <b, d> <b, d>] r16 \stemUp <d g>16[ <d g> <d g>] r16 \stemUp <b, d>16[ <b, d> <b, d>] } \\ { \stemDown <b, b>4 <g, g>4 <b, b>4 <g, g>4 } >> |
<< { r16 \stemUp <e, g,>16[ <e, g,> <e, g,>] r16 \stemUp <c, e,>16[ <c, e,> <c, e,>] r16 \stemUp <e, g,>16[ <e, g,> <e, g,>] r16 \stemUp <c, e,>16[ <c, e,> <c, e,>] } \\ { \stemDown <c, c>4 <g,, g,>4 <c, c>4 <g,, g,>4 } >> |
<< { r16 \stemUp <d, g,>16[ <d, g,> <d, g,>] r16 \stemUp <b,, d,>16[ <b,, d,> <b,, d,>] r16 \stemUp <d, g,>16[ <d, g,> <d, g,>] r16 \stemUp <b,, d,>16[ <b,, d,> <b,, d,>] } \\ { \stemDown <b,, b,>4 <g,, g,>4 <b,, b,>4 <g,, g,>4 } >> |
\once \override Staff.OttavaBracket.edge-height = #'(0 . 0) \ottava #-1 \set Staff.ottavation = "8va bassa" <c,, e,, g,, c,>1 \ottava #0
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \omit Staff.TimeSignature \time 4/4 \rightOct }
    \new Staff = "lower" { \clef bass \omit Staff.TimeSignature \time 4/4 \leftOct }
  >>
  \layout {
    indent = 0.00\mm
    short-indent = 0.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

rightOct = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.76) (alignment-distances . (13.55)))
\euterpes-bars "58.35 108.24"
\key c \major
\stemUp <e'_1 c''_4>16[^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(25.00 . 15.70) \fontsize #2.50 "Fourfold   Trill  in  Sixths,"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(3.00 . 12.15) \fontsize #0.75 "for the combination of the 1st and 4th, and  2nd  and  5th,fingers of each hand."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-13.60 . 9.25) \fontsize #0.80 "Neither hand nor wrist should be moved in the least while playing this exercise."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.70 . 4.85) \fontsize #0.10 \concat { "( M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 40 to 84 )" } <f'_2 d''_5> <e'_1 c''_4> \once \set stemRightBeamCount = #1 <f'_2 d''_5> <e' c''> <f' d''> <e' c''> <f' d''>] \stemUp <e' c''>16[ <f' d''> <e' c''> \once \set stemRightBeamCount = #1 <f' d''> <e' c''> <f' d''> <e' c''> <f' d''>] \bar ":..:" |
\grace { s32 } \stemUp <e'_1 c''_4>16[ <f'_2 d''_5> <e' c''> \once \set stemRightBeamCount = #1 <f' d''> <e' c''> <f' d''> <e' c''> <f' d''>] \stemUp <f'_1 d''_4>16[ <g'_2 e''_5> <f' d''> \once \set stemRightBeamCount = #1 <g' e''> <f' d''> <g' e''> <f' d''> <g' e''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.53) (alignment-distances . (12.41)))
\euterpes-bars "42.60 79.41 118.91"
\stemDown <g'^1 e''^4>16[ <a'^2 f''^5> <g' e''> \once \set stemRightBeamCount = #1 <a' f''> <g' e''> <a' f''> <g' e''> <a' f''>] \stemDown <a'^1 f''^4>16[ <b'^2 g''^5> <a' f''> \once \set stemRightBeamCount = #1 <b' g''> <a' f''> <b' g''> <a' f''> <b' g''>] |
\stemDown <b'^1 g''^4>16[ <c''^2 a''^5> <b' g''> \once \set stemRightBeamCount = #1 <c'' a''> <b' g''> <c'' a''> <b' g''> <c'' a''>] \stemDown <c''^1 a''^4>16[ <d''^2 b''^5> <c'' a''> \once \set stemRightBeamCount = #1 <d'' b''> <c'' a''> <d'' b''> <c'' a''> <d'' b''>] |
\stemDown <d''^1 b''^4>16[ <e''^2 c'''^5> <d'' b''> \once \set stemRightBeamCount = #1 <e'' c'''> <d'' b''> <e'' c'''> <d'' b''> <e'' c'''>] \ottava #1 \set Staff.ottavation = #"8" \stemUp <e''^1 c'''^4>16[ <f''^2 d'''^5> <e'' c'''> \once \set stemRightBeamCount = #1 <f'' d'''> <e'' c'''> <f'' d'''> <e'' c'''> <f'' d'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.50) (alignment-distances . (12.84)))
\euterpes-bars "45.13 81.60 119.07"
\stemDown <f''^1 d'''^4>16[ <g''^2 e'''^5> <f'' d'''> \once \set stemRightBeamCount = #1 <g'' e'''> <f'' d'''> <g'' e'''> <f'' d'''> <g'' e'''>] \stemDown <g''^1 e'''^4>16[ <a''^2 f'''^5> <g'' e'''> \once \set stemRightBeamCount = #1 <a'' f'''> <g'' e'''> <a'' f'''> <g'' e'''> <a'' f'''>] |
\stemDown <a''^1 f'''^4>16[ <b''^2 g'''^5> <a'' f'''> \once \set stemRightBeamCount = #1 <b'' g'''> <a'' f'''> <b'' g'''> <a'' f'''> <b'' g'''>] \stemDown <b''^1 g'''^4>16[ <c'''^2 a'''^5> <b'' g'''> \once \set stemRightBeamCount = #1 <c''' a'''> <b'' g'''> <c''' a'''> <b'' g'''> <c''' a'''>] |
\stemDown <c'''^1 a'''^4>16[ <d'''^2 b'''^5> <c''' a'''> \once \set stemRightBeamCount = #1 <d''' b'''> <c''' a'''> <d''' b'''> <c''' a'''> <d''' b'''>] \stemDown <d'''^1 b'''^4>16[ <e'''^2 c''''^5> <d''' b'''> \once \set stemRightBeamCount = #1 <e''' c''''> <d''' b'''> <e''' c''''> <d''' b'''> <e''' c''''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.00) (alignment-distances . (11.64)))
\euterpes-bars "60.83 119.20"
\stemDown <e'''^2 c''''^5>16[ <d'''^1 b'''^4> <e''' c''''> \once \set stemRightBeamCount = #1 <d''' b'''> <e''' c''''> <d''' b'''> <e''' c''''> <d''' b'''>] \stemDown <d'''^2 b'''^5>16[ <c'''^1 a'''^4> <d''' b'''> \once \set stemRightBeamCount = #1 <c''' a'''> <d''' b'''> <c''' a'''> <d''' b'''> <c''' a'''>] |
\stemDown <c'''^2 a'''^5>16[ <b''^1 g'''^4> <c''' a'''> \once \set stemRightBeamCount = #1 <b'' g'''> <c''' a'''> <b'' g'''> <c''' a'''> <b'' g'''>] \stemDown <b''^2 g'''^5>16[ <a''^1 f'''^4> <b'' g'''> \once \set stemRightBeamCount = #1 <a'' f'''> <b'' g'''> <a'' f'''> <b'' g'''> <a'' f'''>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.65) (alignment-distances . (12.50)))
\euterpes-bars "44.69 82.26 119.07"
\stemDown <a''^2 f'''^5>16[ <g''^1 e'''^4> <a'' f'''> \once \set stemRightBeamCount = #1 <g'' e'''> <a'' f'''> <g'' e'''> <a'' f'''> <g'' e'''>] \stemDown <g''^2 e'''^5>16[ <f''^1 d'''^4> <g'' e'''> \once \set stemRightBeamCount = #1 <f'' d'''> <g'' e'''> <f'' d'''> <g'' e'''> <f'' d'''>] |
\stemUp <f''_2 d'''_5>16[ <e''_1 c'''_4> <f'' d'''> \once \set stemRightBeamCount = #1 <e'' c'''> <f'' d'''> <e'' c'''> <f'' d'''> <e'' c'''>] \ottava #0 \stemDown <e''^2 c'''^5>16[ <d''^1 b''^4> <e'' c'''> \once \set stemRightBeamCount = #1 <d'' b''> <e'' c'''> <d'' b''> <e'' c'''> <d'' b''>] |
\stemDown <d''^2 b''^5>16[ <c''^1 a''^4> <d'' b''> \once \set stemRightBeamCount = #1 <c'' a''> <d'' b''> <c'' a''> <d'' b''> <c'' a''>] \stemDown <c''^2 a''^5>16[ <b'^1 g''^4> <c'' a''> \once \set stemRightBeamCount = #1 <b' g''> <c'' a''> <b' g''> <c'' a''> <b' g''>] |
}

leftOct = {
\key c \major
\stemUp <e,_5 c_2>16[^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.80 . 3.70) \fontsize #0.90 "Repeat this measure 4 times." <f,_4 d_1> <e,_5 c_2> \once \set stemRightBeamCount = #1 <f,_4 d_1> <e, c> <f, d> <e, c> <f, d>] \stemUp <e, c>16[ <f, d> <e, c> \once \set stemRightBeamCount = #1 <f, d> <e, c> <f, d> <e, c> <f, d>] |
\grace { s32 } \stemUp \set fingeringOrientations = #'(left) <e,-5 c-2>16[ <f,_4 d_1> <e, c> \once \set stemRightBeamCount = #1 <f, d> <e, c> <f, d> <e, c> <f, d>] \stemUp <f,_5 d_2>16[ <g,_4 e_1> <f, d> \once \set stemRightBeamCount = #1 <g, e> <f, d> <g, e> <f, d> <g, e>] |
\stemUp <g,_5 e_2>16[ <a,_4 f_1> <g, e> \once \set stemRightBeamCount = #1 <a, f> <g, e> <a, f> <g, e> <a, f>] \stemUp <a,_5 f_2>16[ <b,_4 g_1> <a, f> \once \set stemRightBeamCount = #1 <b, g> <a, f> <b, g> <a, f> <b, g>] |
\stemDown <b,^5 g^2>16[ <c^4 a^1> <b, g> \once \set stemRightBeamCount = #1 <c a> <b, g> <c a> <b, g> <c a>] \stemDown <c^5 a^2>16[ <d^4 b^1> <c a> \once \set stemRightBeamCount = #1 <d b> <c a> <d b> <c a> <d b>] |
\stemDown <d^5 b^2>16[ <e^4 c'^1> <d b> \once \set stemRightBeamCount = #1 <e c'> <d b> <e c'> <d b> <e c'>] \stemDown <e^5 c'^2>16[ <f^4 d'^1> <e c'> \once \set stemRightBeamCount = #1 <f d'> <e c'> <f d'> <e c'> <f d'>] |
\stemDown <f_5 d'_2>16[ <g_4 e'_1> <f d'> \once \set stemRightBeamCount = #1 <g e'> <f d'> <g e'> <f d'> <g e'>] \stemDown << { s16*7 s32 \clef treble s32 } { <g_5 e'_2>16[ <a_4 f'_1> <g e'> \once \set stemRightBeamCount = #1 <a f'> <g e'> <a f'> <g e'> <a f'>] } >> |
\stemUp <a^5 f'^2>16[ <b^4 g'^1> <a f'> \once \set stemRightBeamCount = #1 <b g'> <a f'> <b g'> <a f'> <b g'>] \stemUp <b^5 g'^2>16[ <c'^4 a'^1> <b g'> \once \set stemRightBeamCount = #1 <c' a'> <b g'> <c' a'> <b g'> <c' a'>] |
\stemUp <c'^5 a'^2>16[ <d'^4 b'^1> <c' a'> \once \set stemRightBeamCount = #1 <d' b'> <c' a'> <d' b'> <c' a'> <d' b'>] \stemUp <d'^5 b'^2>16[ <e'^4 c''^1> <d' b'> \once \set stemRightBeamCount = #1 <e' c''> <d' b'> <e' c''> <d' b'> <e' c''>] |
\stemUp <e'_4 c''_1>16[ <d'_5 b'_2> <e' c''> \once \set stemRightBeamCount = #1 <d' b'> <e' c''> <d' b'> <e' c''> <d' b'>] \stemUp <d'_4 b'_1>16[ <c'_5 a'_2> <d' b'> \once \set stemRightBeamCount = #1 <c' a'> <d' b'> <c' a'> <d' b'> <c' a'>] |
\stemUp <c'_4 a'_1>16[ <b_5 g'_2> <c' a'> \once \set stemRightBeamCount = #1 <b g'> <c' a'> <b g'> <c' a'> <b g'>] \stemUp << { s16*7 s32 \clef bass s32 } { <b_4 g'_1>16[ <a_5 f'_2> <b g'> \once \set stemRightBeamCount = #1 <a f'> <b g'> <a f'> <b g'> <a f'>] } >> |
\stemDown <a_4 f'_1>16[ <g_5 e'_2> <a f'> \once \set stemRightBeamCount = #1 <g e'> <a f'> <g e'> <a f'> <g e'>] \stemDown <g_4 e'_1>16[ <f_5 d'_2> <g e'> \once \set stemRightBeamCount = #1 <f d'> <g e'> <f d'> <g e'> <f d'>] |
\stemDown <f_4 d'_1>16[ <e_5 c'_2> <f d'> \once \set stemRightBeamCount = #1 <e c'> <f d'> <e c'> <f d'> <e c'>] \stemDown <e_4 c'_1>16[ <d_5 b_2> <e c'> \once \set stemRightBeamCount = #1 <d b> <e c'> <d b> <e c'> <d b>] |
\stemDown <d^4 b^1>16[ <c^5 a^2> <d b> \once \set stemRightBeamCount = #1 <c a> <d b> <c a> <d b> <c a>] \stemDown <c^4 a^1>16[ <b,^5 g^2> <c a> \once \set stemRightBeamCount = #1 <b, g> <c a> <b, g> <c a> <b, g>] |
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #7.9 "59."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.50) (minimum-distance . 12.50) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \rightOct }
    \new Staff = "lower" { \clef bass \time 4/4 \leftOct }
  >>
  \layout {
    indent = 20.50\mm
    short-indent = 0.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

rightNineA = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.09) (alignment-distances . (11.45)))
\euterpes-bars "52.45 101.80 112.35"
\key c \major
\stemDown <b'^2 g''^5>16[ <a'^1 f''^4> <b' g''> \once \set stemRightBeamCount = #1 <a' f''> \once \set stemLeftBeamCount = #1 <b' g''> <a' f''> <b' g''> <a' f''>] \stemDown <a'^2 f''^5>16[ <g'^1 e''^4> <a' f''> \once \set stemRightBeamCount = #1 <g' e''> \once \set stemLeftBeamCount = #1 <a' f''> <g' e''> <a' f''> <g' e''>] |
\stemUp <g'^2 e''^5>16[ <f'^1 d''^4> <g' e''> \once \set stemRightBeamCount = #1 <f' d''> \once \set stemLeftBeamCount = #1 <g' e''> <f' d''> <g' e''> <f' d''>] \stemUp <f'^2 d''^5>16[ <e'^1 c''^4> <f' d''> \once \set stemRightBeamCount = #1 <e' c''> \once \set stemLeftBeamCount = #1 <f' d''> <e' c''> <f' d''> <e' c''>] \bar ":|." |
<e'^2 c''^5>1 \bar "|." |
}

leftNineA = {
\key c \major
\stemUp <b,_4 g_1>16[ <a,_5 f_2> <b, g> \once \set stemRightBeamCount = #1 <a, f> \once \set stemLeftBeamCount = #1 <b, g> <a, f> <b, g> <a, f>] \stemUp <a,_4 f_1>16[ <g,_5 e_2> <a, f> \once \set stemRightBeamCount = #1 <g, e> \once \set stemLeftBeamCount = #1 <a, f> <g, e> <a, f> <g, e>] |
\stemUp <g,_4 e_1>16[ <f,_5 d_2> <g, e> \once \set stemRightBeamCount = #1 <f, d> \once \set stemLeftBeamCount = #1 <g, e> <f, d> <g, e> <f, d>] \stemUp <f,_4 d_1>16[ <e,_5 c_2> <f, d> \once \set stemRightBeamCount = #1 <e, c> \once \set stemLeftBeamCount = #1 <f, d> <e, c> <f, d> <e, c>] |
<e,_4 c_1>1 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.50) (minimum-distance . 12.50) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \omit Staff.TimeSignature \time 4/4 \rightNineA }
    \new Staff = "lower" { \clef bass \omit Staff.TimeSignature \time 4/4 \leftNineA }
  >>
  \layout {
    indent = 0.00\mm
    short-indent = 0.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

rightNineB = {
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.63) (alignment-distances . (13.25)))
\euterpes-bars "55.90 105.70"
\key c \major
\stemDown <e'^1 c''^4>16[^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.60 . 6.20) \fontsize #0.10 \concat { "( M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 40 to 84 )" } <f'^2 d''^5> <f'^1 d''^4> \once \set stemRightBeamCount = #1 <g'^2 e''^5>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.80 . 4.00) \fontsize #0.90 \italic "simile" \once \set stemLeftBeamCount = #1 <g' e''> <a' f''> <a' f''> <b' g''>] \stemDown <b' g''>16[ <c'' a''> <c'' a''> \once \set stemRightBeamCount = #1 <d'' b''> \once \set stemLeftBeamCount = #1 <d'' b''> <e'' c'''> <e'' c'''> <f'' d'''>] |
\ottava #1 \set Staff.ottavation = #"8" \stemDown <f'' d'''>16[ <g'' e'''> <g'' e'''> \once \set stemRightBeamCount = #1 <a'' f'''> \once \set stemLeftBeamCount = #1 <a'' f'''> <b'' g'''> <b'' g'''> <c''' a'''>] \stemDown <c''' a'''>16[ <d''' b'''> <d''' b'''> \once \set stemRightBeamCount = #1 <e''' c''''> \once \set stemLeftBeamCount = #1 <e''' c''''> <f''' d''''> <f''' d''''> <g'''_2 e''''_5>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.70) (alignment-distances . (12.84)))
\euterpes-bars "59.40 112.35"
\stemDown <g'''_2 e''''_5>16[ <f'''_1 d''''_4> <f'''_2 d''''_5> \once \set stemRightBeamCount = #1 <e'''_1 c''''_4> \once \set stemLeftBeamCount = #1 <e''' c''''> <d''' b'''> <d''' b'''> <c''' a'''>] \stemDown <c''' a'''>16[ <b'' g'''> <b'' g'''> \once \set stemRightBeamCount = #1 <a'' f'''> \once \set stemLeftBeamCount = #1 <a'' f'''> <g'' e'''> <g'' e'''> <f'' d'''>] |
\ottava #0 \stemDown <f'' d'''>16[ <e'' c'''> <e'' c'''> \once \set stemRightBeamCount = #1 <d'' b''> \once \set stemLeftBeamCount = #1 <d'' b''> <c'' a''> <c'' a''> <b' g''>] \stemDown <b' g''>16[ <a' f''> <a' f''> \once \set stemRightBeamCount = #1 <g' e''> \once \set stemLeftBeamCount = #1 <g' e''> <f' d''> <f' d''> <e' c''>] \bar ":..:" |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.15) (alignment-distances . (13.32)))
\euterpes-bars "59.75 112.35"
\stemDown <e'^1 c''^4>16[ <g'^2 e''^5> <f'^1 d''^4> \once \set stemRightBeamCount = #1 <a'^2 f''^5>^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.70 . 4.00) \fontsize #0.90 \italic "simile" \once \set stemLeftBeamCount = #1 <g' e''> <b' g''> <a' f''> <c'' a''>] \stemDown <b' g''>16[ <d'' b''> <c'' a''> \once \set stemRightBeamCount = #1 <e'' c'''> \once \set stemLeftBeamCount = #1 <d'' b''> <f'' d'''> <e'' c'''> <g'' e'''>] |
\ottava #1 \set Staff.ottavation = #"8" \stemDown <f'' d'''>16[ <a'' f'''> <g'' e'''> \once \set stemRightBeamCount = #1 <b'' g'''> \once \set stemLeftBeamCount = #1 <a'' f'''> <c''' a'''> <b'' g'''> <d''' b'''>] \stemDown <c''' a'''>16[ <e''' c''''> <d''' b'''> \once \set stemRightBeamCount = #1 <f''' d''''> \once \set stemLeftBeamCount = #1 <e''' c''''> <g''' e''''> <f''' d''''> \set fingeringOrientations = #'(right) <a'''-2 f''''-5>] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.52) (alignment-distances . (13.00)))
\euterpes-bars "53.85 102.95 112.35"
\stemDown \set fingeringOrientations = #'(left) <g'''-2 e''''-5>16[ \set fingeringOrientations = #'(up down) <e'''^1 c''''^4> <f'''^2 d''''^5> \once \set stemRightBeamCount = #1 <d'''^1 b'''^4> \once \set stemLeftBeamCount = #1 <e''' c''''> <c''' a'''> <d''' b'''> <b'' g'''>] \stemDown <c''' a'''>16[ <a'' f'''> <b'' g'''> \once \set stemRightBeamCount = #1 <g'' e'''> \once \set stemLeftBeamCount = #1 <a'' f'''> <f'' d'''> <g'' e'''> <e'' c'''>] |
\ottava #0 \stemDown <f'' d'''>16[ <d'' b''> <e'' c'''> \once \set stemRightBeamCount = #1 <c'' a''> \once \set stemLeftBeamCount = #1 <d'' b''> <b' g''> <c'' a''> <a' f''>] \stemDown <b' g''>16[ <g' e''> <a' f''> \once \set stemRightBeamCount = #1 <f' d''> \once \set stemLeftBeamCount = #1 <g' e''> <e' c''> <f' d''> <d' b'>] \bar ":|." |
<e' g' c''>1 \bar "|." |
}

leftNineB = {
\key c \major
\stemUp <e,_5 c_2>16[ <f,_4 d_1> <f,_5 d_2> \once \set stemRightBeamCount = #1 <g,_4 e_1>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(2.50 . -1.60) \fontsize #0.90 \italic "simile" \once \set stemLeftBeamCount = #1 <g, e> <a, f> <a, f> <b, g>] \stemDown <b, g>16[ <c a> <c a> \once \set stemRightBeamCount = #1 <d b> \once \set stemLeftBeamCount = #1 <d b> <e c'> <e c'> <f d'>] |
\stemDown <f d'>16[ <g e'> <g e'> \once \set stemRightBeamCount = #1 <a f'> \clef treble \once \set stemLeftBeamCount = #1 <a f'> <b g'> <b g'> <c' a'>] \stemUp <c' a'>16[ <d' b'> <d' b'> \once \set stemRightBeamCount = #1 <e' c''> \once \set stemLeftBeamCount = #1 <e' c''> <f' d''> <f' d''> <g'_4 e''_1>] |
\stemUp <g'_4 e''_1>16[ <f'_5 d''_2> <f'_4 d''_1> \once \set stemRightBeamCount = #1 <e'_5 c''_2> \once \set stemLeftBeamCount = #1 <e' c''> <d' b'> <d' b'> <c' a'>] \stemDown <c' a'>16[ <b g'> <b g'> \once \set stemRightBeamCount = #1 <a f'> \clef bass \once \set stemLeftBeamCount = #1 <a f'> <g e'> <g e'> <f d'>] |
\stemDown <f d'>16[ <e c'> <e c'> \once \set stemRightBeamCount = #1 <d b> \once \set stemLeftBeamCount = #1 <d b> <c a> <c a> <b, g>] \stemUp <b, g>16[ <a, f> <a, f> \once \set stemRightBeamCount = #1 <g, e> \once \set stemLeftBeamCount = #1 <g, e> <f, d> <f, d> <e, c>] |
\stemUp <e,_5 c_2>16[ <g,_4 e_1> <f,_5 d_2> \once \set stemRightBeamCount = #1 <a,_4 f_1> \once \set stemLeftBeamCount = #1 <g,_5 e_2> <b,_4 g_1> <a, f> <c a>] \stemDown <b, g>16[ <d b> <c a> \once \set stemRightBeamCount = #1 <e c'> \once \set stemLeftBeamCount = #1 <d b> <f d'> <e c'> <g e'>] |
\stemDown <f d'>16[ <a f'> <g e'> \once \set stemRightBeamCount = #1 <b g'> \clef treble \once \set stemLeftBeamCount = #1 <a f'> <c' a'> <b g'> <d' b'>] \stemUp <c' a'>16[ <e' c''> <d' b'> \once \set stemRightBeamCount = #1 <f' d''> \once \set stemLeftBeamCount = #1 <e' c''> <g' e''> <f' d''> <a'_4 f''_1>] |
\stemUp <g'_4 e''_1>16[ <e'_5 c''_2> <f'_4 d''_1> \once \set stemRightBeamCount = #1 <d'_5 b'_2> \once \set stemLeftBeamCount = #1 <e' c''> <c' a'> <d' b'> <b g'>] \stemDown <c' a'>16[ <a f'> <b g'> \once \set stemRightBeamCount = #1 <g e'> \clef bass \once \set stemLeftBeamCount = #1 <a f'> <f d'> <g e'> <e c'>] |
\stemDown <f d'>16[ <d b> <e c'> \once \set stemRightBeamCount = #1 <c a> \once \set stemLeftBeamCount = #1 <d b> <b, g> <c a> <a, f>] \stemUp <b, g>16[ <g, e> <a, f> \once \set stemRightBeamCount = #1 <f, d> \once \set stemLeftBeamCount = #1 <g, e> <e, c> <f, d> <d, b,>] |
<c, e, c>1 |
}

\noPageBreak
\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.50) (minimum-distance . 12.50) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \rightNineB }
    \new Staff = "lower" { \clef bass \time 4/4 \leftNineB }
  >>
  \layout {
    indent = 13.00\mm
    short-indent = 0.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

% ----- No. 60 -----
\markup \vspace #0.95
\noPageBreak
\markup \fill-line { \translate #'(3.3 . 0) \fontsize #3.20 "The Tremolo." }
\noPageBreak
\euterpes-space "0.40"
\markup \line { \hspace #2.6 \override #'(line-width . 106.0) \justify-line { "To" "properly" "execute" "the" "tremolo," "it" "should" "be" "played" "with" "the" "same" "rapidity" "as" "the" "roll" "on" "the" "drum." } }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #2.6 \override #'(line-width . 115.0) \justify-line { "Practise" "slowly" "at" "first;" "then" "gradually" "accelerate" "the" "tempo" "until" "the" "movement" "indicated" \concat { "( M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 72 )" } "is" } }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #0.6 \override #'(line-width . 117.0) \justify-line { "reached." "Finally," "by" "oscillations" "of" "the" "wrists," "the" "rapidity" "is" "still" "further" "augmented" "up" "to" "the" "tempo" "of" "the" } }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #0.6 \override #'(line-width . 117.0) \justify-line { "drum-roll." "This" "etude" "is" "long" "and" "difficult;" "but" "the" "excellent" "result" "will" "fully" "repay" "the" "pianist" "for" "the" "trou-" } }
\noPageBreak
\euterpes-space "-0.30"
\markup \line { \hspace #0.6 \override #'(line-width . 102.0) \justify-line { "ble" "and" "fatigue" "encountered." "Steibelt" "made" "his" "hearers" "shiver" "by" "his" "execution" "of" "the" "tremolo." } }
\noPageBreak
\euterpes-space "0.00"

rightSixty = {
\key c \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.17) (alignment-distances . (12.58)))
\euterpes-bars "59.6 107.8"
\stemUp \set fingeringOrientations = #'(left) <e'-2 g'-4>32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.00 . 4.00) \fontsize #0.10 \concat { "( M. M. " \fontsize #-2 \note-by-number #2 #0 #UP " = 48 to 72 )" }[_\tweak extra-offset #'(-1.10 . 0.60) \p \set fingeringOrientations = #'(up down) c'32_1 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <e' g'>32[ c'32 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <f'_3 g'_4>32[_\> d'32_1 <f' g'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <f' g'> d' <f' g'> d'] \stemUp <f' g'>32[ d'32 <f' g'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <f' g'> d' <f' g'> d'\!] |
\noBreak
\stemUp <e' g'>32[ c'32 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <e' g'>32[ c'32 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <a'^3 c''^5>32[_\> e'32^1 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] \stemUp <a' c''>32[ e'32 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'\!] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.34) (alignment-distances . (12.89)))
\euterpes-bars "59.5 117.4"
\stemUp <g'^3 b'^5>32[_\> d'32^1 <g' b'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <g' b'> d' <g' b'> d'] \stemUp <g' b'>32[ d'32 <g' b'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <g' b'> d' <g' b'> d'] \stemUp <d'^2 fis'^4 a'^5>32[ c'32^1 <d' fis' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <d' fis' a'> c' <d' fis' a'> c'] \stemUp <d' fis' a'>32[ c'32 <d' fis' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <d' fis' a'> c' <d' fis' a'> c'\!] |
\noBreak
\stemUp <d'^2 g'^5>32[_\tweak extra-offset #'(2.00 . 0.30) \p b32^1 <d' g'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d' g'> b <d' g'> b] \stemUp <d' g'>32[ b32 <d' g'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d' g'> b <d' g'> b] \stemUp <d' g'>32[_\tweak extra-offset #'(0.00 . 0.00) \pp b32 <d' g'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d' g'> b <d' g'> b] \stemUp <d' g'>32[ b32 <d' g'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d' g'> b <d' g'> b] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.30) (alignment-distances . (12.12)))
\euterpes-bars "59.9 117.4"
\stemUp <e'^2 g'^4>32[_\tweak extra-offset #'(-1.20 . 0.10) \p c'32^1 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <e' g'>32[_\< c'32 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <e'^2 gis'^4>32[ d'32^1 <e' gis'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <e' gis'> d' <e' gis'> d'] \stemUp <e' gis'>32[ d'32 <e' gis'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <e' gis'> d' <e' gis'> d'] |
\noBreak
\stemUp <e'^2 a'^5>32[ c'32^1 <e' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' a'> c' <e' a'> c'] \stemUp <e' a'>32[ c'32 <e' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' a'> c' <e' a'> c'] \stemUp <a'^2 d''^5>32[_\tweak extra-offset #'(0.60 . -1.40) \f f'32^1 <a' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' d''> f' <a' d''> f'] \stemUp <a' d''>32[ f'32 <a' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' d''> f' <a' d''> f'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.37) (alignment-distances . (11.66)))
\euterpes-bars "58.9 117.4"
\stemUp <g'^2 c''^5>32[_\> e'32^1 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g' c''>32[ e'32 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g'^2 b'^4>32[ f'32^1 <g' b'> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <g' b'> f' <g' b'> f'] \stemUp <g' b'>32[ f'32 <g' b'> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <g' b'> f' <g' b'> f'] |
\noBreak
\stemUp <g'^2 c''^5>32[ e'32^1 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g' c''>32[\! e'32 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g' c''>32[_\tweak extra-offset #'(-0.40 . -1.25) \p e'32 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g' c''>32[ e'32 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.04) (alignment-distances . (12.29)))
\euterpes-bars "62.9 117.4"
\stemDown \set fingeringOrientations = #'(left) <c''-2 e''-4 g''-5>32[_\tweak extra-offset #'(-3.70 . 0.20) \f_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.30 . -3.10) \fontsize #0.30 \italic "cresc." \set fingeringOrientations = #'(up down) g'32^1 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <c'' e'' g''>32[ g'32 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <d''^2 f''^4 g''^5>32[ g'32^1 <d'' f'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <d'' f'' g''> g' <d'' f'' g''> g'] \stemDown <d'' f'' g''>32[ g'32 <d'' f'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <d'' f'' g''> g' <d'' f'' g''> g'] |
\noBreak
\stemDown <c'' e'' g''>32[ g'32 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <c'' e'' g''>32[ g'32 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown \set fingeringOrientations = #'(left) <e''-2 a''-4 c'''-5>32[_\tweak extra-offset #'(-1.20 . -1.10) \ff \set fingeringOrientations = #'(up down) c''32^1 <e'' a'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' a'' c'''> c'' <e'' a'' c'''> c''] \stemDown <e'' a'' c'''>32[ c''32 <e'' a'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' a'' c'''> c'' <e'' a'' c'''> c''] |
}

leftSixty = {
\key c \major
\stemDown <c^4 e^2>32[ g32^1 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <b,^5 d^3>32[ g32^1 <b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <b, d> g <b, d> g] \stemDown <b, d>32[ g32 <b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <b, d> g <b, d> g] |
\stemDown <c^4 e^2>32[ g32^1 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] << { \stemUp e32[ a32 e \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 e a e a] \stemUp e32[ a32 e \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 e a e a] } \\ { \stemDown a,16_2_5_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.4 . -2.8) \fontsize #-2 \number "1"[ \once \set stemRightBeamCount = #1 a, \once \set stemLeftBeamCount = #1 a, a,] \stemDown c16_3_5_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.4 . -2.8) \fontsize #-2 \number "1"[ \once \set stemRightBeamCount = #1 c \once \set stemLeftBeamCount = #1 c c] } >> |
\stemDown <d^5 g^2>32[ b32^1 <d g> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d g> b <d g> b] \stemDown <d g>32[ b32 <d g> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d g> b <d g> b] \stemUp <d,>32[ d32 <d,> \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 <d,> d <d,> d] \stemUp <d,>32[ d32 <d,> \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 <d,> d <d,> d] |
\stemUp <g,>32[ g32 <g,> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g,> g <g,> g] \stemUp <g,>32[ g32 <g,> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g,> g <g,> g] \stemUp <g,>32[ f32 <g,> \once \set stemRightBeamCount = #2 f \once \set stemLeftBeamCount = #2 <g,> f <g,> f] \stemUp <g,>32[ f32 <g,> \once \set stemRightBeamCount = #2 f \once \set stemLeftBeamCount = #2 <g,> f <g,> f] |
\stemDown <c^4 e^2>32[ g32^1 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemUp <b,_4 d_2>32[ e32_1 <b, d> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <b, d> e <b, d> e] \stemUp <b, d>32[ e32 <b, d> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <b, d> e <b, d> e] |
\stemUp <a,_4 c_2>32[ e32_1 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <a, c>32[ e32 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <f,_5 a,_3>32[ d32_1 <f, a,> \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 <f, a,> d <f, a,> d] \stemUp <f, a,>32[ d32 <f, a,> \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 <f, a,> d <f, a,> d] |
\stemUp <g,_5 c_2>32[ e32_1 <g, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <g, c> e <g, c> e] \stemUp <g, c>32[ e32 <g, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <g, c> e <g, c> e] \stemUp <g,_5 d_2>32[ g32_1 <g, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, d> g <g, d> g] \stemUp <g, d>32[ g32 <g, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, d> g <g, d> g] |
\stemDown <c^5 e^3>32[ g32^1 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] |
\stemDown \set fingeringOrientations = #'(left) <c-5 e-4 g-2>32[ \set fingeringOrientations = #'(up down) c'32^1 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <b,^5 d^4 g^2>32[ b32^1 <b, d g> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <b, d g> b <b, d g> b] \stemDown <b, d g>32[ b32 <b, d g> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <b, d g> b <b, d g> b] |
\stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] << { \stemUp e32[ a32 e \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 e a e a] \stemUp e32[ a32 e \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 e a e a] } \\ { \stemDown a,16_2_5_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.4 . -2.8) \fontsize #-2 \number "1"[ \once \set stemRightBeamCount = #1 a, \once \set stemLeftBeamCount = #1 a, a,] \stemDown c16_3_5_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.4 . -2.8) \fontsize #-2 \number "1"[ \once \set stemRightBeamCount = #1 c \once \set stemLeftBeamCount = #1 c c] } >> |
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #7.9 "60."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.50) (minimum-distance . 12.50) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \rightSixty }
    \new Staff = "lower" { \clef bass \time 4/4 \leftSixty }
  >>
  \layout {
    indent = 18.80\mm
    short-indent = 0.00\mm
    line-width = 231.60\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override SpacingSpanner.packed-spacing = ##t }
    \context { \Staff
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

% ----- No. 60, p. 111 -----
rightSixtyB = {
\key c \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.17) (alignment-distances . (11.54)))
\euterpes-bars "59.8 114.2"
\stemDown <d''^2 g''^4 b''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.80 . -2.20) \italic "dim." b'32^1 <d'' g'' b''> \once \set stemRightBeamCount = #2 b' \once \set stemLeftBeamCount = #2 <d'' g'' b''> b' <d'' g'' b''> b'] \stemDown <d'' g'' b''>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.60 . -1.15) "-" b'32 <d'' g'' b''> \once \set stemRightBeamCount = #2 b' \once \set stemLeftBeamCount = #2 <d'' g'' b''> b' <d'' g'' b''> b'] \stemDown <d''^2 fis''^4 a''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.60 . -1.15) "-" c''32^1 <d'' fis'' a''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <d'' fis'' a''> c'' <d'' fis'' a''> c''] \stemDown <d'' fis'' a''>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.60 . -1.15) "-" c''32 <d'' fis'' a''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <d'' fis'' a''> c'' <d'' fis'' a''> c''] |
\noBreak
\stemDown <b'^2 d''^3 g''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.20 . -2.70) "-" g'32^1 <b' d'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <b' d'' g''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -2.7) "-" g' <b' d'' g''> g'] \stemDown <b' d'' g''>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.20 . -2.70) "-" g'32 <b' d'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <b' d'' g''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -2.7) "-" g' <b' d'' g''> g'] \stemDown <b' d'' g''>32[ g'32 <b' d'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <b' d'' g''> g' <b' d'' g''> g'] \stemDown <b' d'' g''>32[ g'32 <b' d'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <b' d'' g''> g' <b' d'' g''> g'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.60) (alignment-distances . (12.10)))
\euterpes-bars "61.8 114.2"
\stemDown <c''^2 e''^4 g''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(6.20 . -3.00) \italic "cresc." g'32^1 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <c'' e'' g''>32[ g'32 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <d''^2 e''^3 gis''^5>32[ gis'32^1 <d'' e'' gis''> \once \set stemRightBeamCount = #2 gis' \once \set stemLeftBeamCount = #2 <d'' e'' gis''> gis' <d'' e'' gis''> gis'] \stemDown <d'' e'' gis''>32[ gis'32 <d'' e'' gis''> \once \set stemRightBeamCount = #2 gis' \once \set stemLeftBeamCount = #2 <d'' e'' gis''> gis' <d'' e'' gis''> gis'] |
\noBreak
\stemDown <c''^2 e''^3 a''^5>32[_\tweak extra-offset #'(0.00 . 0.00) \f a'32^1 <c'' e'' a''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e'' a''> a' <c'' e'' a''> a'] \stemDown <c'' e'' a''>32[ a'32 <c'' e'' a''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e'' a''> a' <c'' e'' a''> a'] \stemDown \set fingeringOrientations = #'(left) <a''-2 d'''-4 f'''-5>32[ \set fingeringOrientations = #'(up down) f''32^1 <a'' d''' f'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <a'' d''' f'''> f'' <a'' d''' f'''> f''] \stemDown <a'' d''' f'''>32[ f''32 <a'' d''' f'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <a'' d''' f'''> f'' <a'' d''' f'''> f''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.21) (alignment-distances . (10.35)))
\euterpes-bars "68.2 114.3"
\stemDown \set fingeringOrientations = #'(left) <g''-2 c'''-4 e'''-5>32[ \set fingeringOrientations = #'(up down)  e''32 <g'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <g'' c''' e'''> e'' <g'' c''' e'''> e''] \stemDown <g'' c''' e'''>32[ e''32 <g'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <g'' c''' e'''> e'' <g'' c''' e'''> e''] \stemDown \set fingeringOrientations = #'(left) <g''-2 b''-4 d'''-5>32[ \set fingeringOrientations = #'(up down)  f''32^1 <g'' b'' d'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <g'' b'' d'''> f'' <g'' b'' d'''> f''] \stemDown <g'' b'' d'''>32[ f''32 <g'' b'' d'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <g'' b'' d'''> f'' <g'' b'' d'''> f''] |
\noBreak
\stemDown \set fingeringOrientations = #'(left) <e''-\tweak extra-offset #'(0.3 . 0) -2 g''-\tweak extra-offset #'(0.3 . 0) -3 c'''-\tweak extra-offset #'(0.3 . 0) -5>32[ \set fingeringOrientations = #'(up down)  c''32 <e'' g'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' g'' c'''> c'' <e'' g'' c'''> c''] \stemDown <e'' g'' c'''>32[ c''32 <e'' g'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' g'' c'''> c'' <e'' g'' c'''> c''_~] \stemDown <c'' e'' g'' c'''>4 r4 \bar "||" |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.36) (alignment-distances . (8.17)))
\euterpes-bars "59.0 114.6"
\stemUp <c''^3 e''^5>32[ e'32^1 <c'' e''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <c'' e''> e' <c'' e''> e'] \stemUp <c'' e''>32[ e'32 <c'' e''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <c'' e''> e' <c'' e''> e'] \stemUp <d''^4 f''^5>32[_\tweak extra-offset #'(0.00 . 0.00) \> f'32^1 <d'' f''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <d'' f''> f' <d'' f''> f'\!] \stemUp <c''^3 e''^5>32[ e'32^1 <c'' e''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <c'' e''> e' <c'' e''> e'] |
\noBreak
\stemUp <a'^2 d''^5>32[ d'32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.30 . -2.30) \fontsize #-2 \number "1" <a' d''> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <a' d''> d' <a' d''> d'] \stemUp <a' d''>32[ d'32 <a' d''> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <a' d''> d' <a' d''> d'] \stemUp <a' d''>32[ d'32 <a' d''> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <a' d''> d' <a' d''> d'] \stemUp <a' d''>32[ d'32 <a' d''> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <a' d''> d' <a' d''> d'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.96) (alignment-distances . (8.51)))
\euterpes-bars "60.5 114.7"
\stemUp <a'^3 c''^5>32[_\tweak extra-offset #'(0.00 . 0.00) \> c'32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.30 . -2.30) \fontsize #-2 \number "1" <a' c''> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <a' c''> c' <a' c''> c'] \stemUp <a' c''>32[ c'32 <a' c''> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <a' c''> c' <a' c''> c'] \stemUp b'32_5[ c'32 b' \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 b' c' b' c'] \stemUp a'32_5[ c'32 a' \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a' c' a' c'\!] |
\noBreak
\stemUp <e'^2 gis'^4>32[ b32^1 <e' gis'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <e' gis'> b <e' gis'> b] \stemUp <e' gis'>32[ b32 <e' gis'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <e' gis'> b <e' gis'> b] \stemUp gis'32^3[ e'32^1 gis'^2 \once \set stemRightBeamCount = #2 e'^1 \once \set stemLeftBeamCount = #2 gis' e' gis' e'] \stemUp gis'32[ e'32 gis' \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 gis' e' gis' e'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.81) (alignment-distances . (10.09)))
\euterpes-bars "58.6 114.9"
\stemUp <c''^3 e''^5>32[ e'32 <c'' e''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <c'' e''> e' <c'' e''> e'] \stemUp <c'' e''>32[ e'32 <c'' e''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <c'' e''> e' <c'' e''> e'] \stemUp <d''^4 f''^5>32[_\tweak extra-offset #'(0.00 . 0.00) \> f'32 <d'' f''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <d'' f''> f' <d'' f''> f'\!] \stemUp <c''^3 e''^5>32[ e'32 <c'' e''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <c'' e''> e' <c'' e''> e'] |
\noBreak
\stemUp <a'^2 d''^5>32[ d'32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.30 . -2.30) \fontsize #-2 \number "1" <a' d''> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <a' d''> d' <a' d''> d'] \stemUp <a' d''>32[ d'32 <a' d''> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <a' d''> d' <a' d''> d'] \stemUp <a'^3 c''^5>32[_\tweak extra-offset #'(0.00 . 0.00) \> dis'32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.30 . -2.30) \fontsize #-2 \number "1" <a' c''> \once \set stemRightBeamCount = #2 dis' \once \set stemLeftBeamCount = #2 <a' c''> dis' <a' c''> dis'] \stemUp <a' c''>32[ dis'32 <a' c''> \once \set stemRightBeamCount = #2 dis' \once \set stemLeftBeamCount = #2 <a' c''> dis' <a' c''> dis'\!] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 135.19) (alignment-distances . (10.05)))
\euterpes-bars "71.3 114.4"
\stemUp <a'^3 c''^5>32[ e'32^1 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] \stemUp <a' c''>32[ e'32 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] \stemUp <e'^2 gis'^3 c''^5>32[_\tweak extra-offset #'(0.00 . 0.00) \> d'32^1 <e' gis' c''> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <e' gis' c''> d' <e' gis' c''> d'] \stemUp <e'^2 gis'^3 b'^5>32[ d'32^1 <e' gis' b'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <e' gis' b'> d' <e' gis' b'> d'\!] |
\noBreak
\stemUp <e'^2 a'^5>32[ c'32^1 <e' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' a'> c' <e' a'> c'] \stemUp <e' a'>32[ c'32 <e' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' a'> c' <e' a'> c'_~] \stemUp <c' e' a'>4 r4 \bar "||" |
}

leftSixtyB = {
\key c \major
<< { \stemUp \set fingeringOrientations = #'(left) <g-3 b-2>32[ \set fingeringOrientations = #'(up down) d'32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . 3.8) \fontsize #-2 \number "1" <g b> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <g b> d' <g b> d'] } \\ { \stemDown \set fingeringOrientations = #'(left) <d-5>16[ \set fingeringOrientations = #'(up down) \once \set stemRightBeamCount = #1 d \once \set stemLeftBeamCount = #1 d d] } >> << { \stemUp <g b>32[ d'32 <g b> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <g b> d' <g b> d'] } \\ { \stemDown d16[ \once \set stemRightBeamCount = #1 d \once \set stemLeftBeamCount = #1 d d] } >> << { \stemUp <fis a>32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.1 . 5.4) \fontsize #-2 \number "2"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.1 . 4.05) \fontsize #-2 \number "3"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.1 . 2.7) \fontsize #-2 \number "5"[ d'32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . 3.8) \fontsize #-2 \number "1" <fis a> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <fis a> d' <fis a> d'] } \\ { \stemDown d16[ \once \set stemRightBeamCount = #1 d \once \set stemLeftBeamCount = #1 d d] } >> << { \stemUp <fis a>32[ d'32 <fis a> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <fis a> d' <fis a> d'] } \\ { \stemDown d16[ \once \set stemRightBeamCount = #1 d \once \set stemLeftBeamCount = #1 d d] } >> |
\stemUp \set fingeringOrientations = #'(left) <g,-\tweak extra-offset #'(0.3 . 0) -5 b,-\tweak extra-offset #'(0.3 . 0) -4 d-\tweak extra-offset #'(0.3 . 0) -2>32[ \set fingeringOrientations = #'(up down) g32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . 3.0) \fontsize #-2 \number "1" <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] \stemUp <g, b, d>32[ g32 <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] \stemUp <g, b, d>32_\tweak extra-offset #'(-0.40 . 11.80) \p[ f32 <g, b, d> \once \set stemRightBeamCount = #2 f \once \set stemLeftBeamCount = #2 <g, b, d> f <g, b, d> f] \stemUp <g, b, d>32[ f32 <g, b, d> \once \set stemRightBeamCount = #2 f \once \set stemLeftBeamCount = #2 <g, b, d> f <g, b, d> f] |
\stemDown c32^3[ e32^1 <c^5 e^4 g^2> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <b,^5 d^3 e^2>32[ b32^1 <b, d e> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <b, d e> b <b, d e> b] \stemDown <b, d e>32[ b32 <b, d e> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <b, d e> b <b, d e> b] |
\stemDown <a, c e>32[ a32 <a, c e> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <a, c e> a <a, c e> a] \stemDown <a, c e>32[ a32 <a, c e> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <a, c e> a <a, c e> a] << { \stemUp a,32_\tweak extra-offset #'(0.30 . 17.60) \ff^2[ d32^1 a, \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 a, d a, d] } \\ { \stemDown d,16_5[ \once \set stemRightBeamCount = #1 d, \once \set stemLeftBeamCount = #1 d, d,] } >> << { \stemUp a,32^3[ d32^1 a, \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 a, d a, d] } \\ { \stemDown f,16_5[ \once \set stemRightBeamCount = #1 f, \once \set stemLeftBeamCount = #1 f, f,] } >> |
<< { \stemUp \set fingeringOrientations = #'(left) <c-3 e-2>32[ \set fingeringOrientations = #'(up down)  g32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.20 . -1.60) \fontsize #-2 \number "1" <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] } \\ { \stemDown \set fingeringOrientations = #'(left) <g,-5>16[ \set fingeringOrientations = #'(up down)  \once \set stemRightBeamCount = #1 g, \once \set stemLeftBeamCount = #1 g, g,] } >> << { \stemUp <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] } \\ { \stemDown g,16[ \once \set stemRightBeamCount = #1 g, \once \set stemLeftBeamCount = #1 g, g,] } >> \stemUp \set fingeringOrientations = #'(left) <g,-5 b,-4 d-2>32[ \set fingeringOrientations = #'(up down)  g32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.20 . -1.60) \fontsize #-2 \number "1" <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] \stemUp <g, b, d>32[ g32 <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] |
\stemDown \set fingeringOrientations = #'(left) <c-\tweak extra-offset #'(0.3 . 0) -5 e-\tweak extra-offset #'(0.3 . 0) -4 g-\tweak extra-offset #'(0.3 . 0) -2>32[ \set fingeringOrientations = #'(up down) c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'^~] \stemDown <c e g c'>4 r4 \bar "||" |
\stemDown a32_\tweak extra-offset #'(0.00 . 9.00) \p_2[ c'32_1 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] \stemDown a32[ c'32 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] \stemDown gis32_3[ b32_1 gis \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 gis b gis b] \stemDown a32_2[ c'32_1 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] |
\stemDown f32^3[ a32^1 f \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 f a f a] \stemDown f32[ a32 f \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 f a f a] \stemDown f32^2[ a32^1 f \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 f a f a] \stemDown f32[ a32 f \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 f a f a] |
\stemDown dis32-\tweak extra-offset #'(0.00 . -0.60) ^3[ fis32^1 dis \once \set stemRightBeamCount = #2 fis \once \set stemLeftBeamCount = #2 dis fis dis fis] \stemDown dis32[ fis32 dis \once \set stemRightBeamCount = #2 fis \once \set stemLeftBeamCount = #2 dis fis dis fis] \stemDown dis32[ fis32 dis \once \set stemRightBeamCount = #2 fis \once \set stemLeftBeamCount = #2 dis fis dis fis] \stemDown dis32[ fis32 dis \once \set stemRightBeamCount = #2 fis \once \set stemLeftBeamCount = #2 dis fis dis fis] |
\stemDown e32^3[ gis32^1 e \once \set stemRightBeamCount = #2 gis \once \set stemLeftBeamCount = #2 e gis e gis] \stemDown e32[ gis32 e \once \set stemRightBeamCount = #2 gis \once \set stemLeftBeamCount = #2 e gis e gis] \stemDown <e_5 gis_3>32_\tweak extra-offset #'(0.30 . 12.00) \pp[ b32_1 <e gis> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <e gis> b <e gis> b] \stemDown <e gis>32[ b32 <e gis> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <e gis> b <e gis> b] |
\stemDown a32_\tweak extra-offset #'(-1.20 . 10.00) \p^2[ c'32^1 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] \stemDown a32[ c'32 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] \stemDown gis32^3[ b32^1 gis \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 gis b gis b] \stemDown a32^2[ c'32^1 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] |
\stemDown fis32^3[ a32^1 fis \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 fis a fis a] \stemDown fis32[ a32 fis \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 fis a fis a] \stemDown f32^4[ a32^1 f \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 f a f a] \stemDown f32[ a32 f \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 f a f a] |
\stemDown <e^5 a^2>32[ c'32^1 <e a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e a> c' <e a> c'] \stemDown <e a>32[ c'32 <e a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e a> c' <e a> c'] \stemUp e,32[ e32 e, \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 e, e e, e] \stemUp e,32[ e32 e, \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 e, e e, e] |
\stemDown \set fingeringOrientations = #'(left) <a,-\tweak extra-offset #'(0.3 . 0) -5 c-\tweak extra-offset #'(0.3 . 0) -4 e-\tweak extra-offset #'(0.3 . 0) -2>32[ \set fingeringOrientations = #'(up down)  a32^1 <a, c e> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <a, c e> a <a, c e> a] \stemDown <a, c e>32[ a32 <a, c e> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <a, c e> a <a, c e> a^~] \stemDown <a, c e a>4 r4 \bar "||" |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.00) (minimum-distance . 8.00) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \omit Staff.TimeSignature \rightSixtyB }
    \new Staff = "lower" { \clef bass \time 4/4 \omit Staff.TimeSignature \leftSixtyB }
  >>
  \layout {
    indent = -2.20\mm
    short-indent = -2.20\mm
    line-width = 226.30\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override SpacingSpanner.packed-spacing = ##t }
    \context { \Staff
      \omit TimeSignature
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

% ----- No. 60, p. 112 -----
rightSixtyC = {
\key c \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.12) (alignment-distances . (13.38)))
\euterpes-bars "114.8"
\stemUp <c''_3 e''_5>32[ e'32_1 <c'' e''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <c'' e''> e' <c'' e''> e'] \stemUp <c'' e''>32[ e'32 <c'' e''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <c'' e''> e' <c'' e''> e'] \stemDown <c''^2 f''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.00 . -4.20) \italic "cresc." f'32^1 <c'' f''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <c'' f''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.20 . -4.20) "-" f' <c'' f''> f'_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.20 . -4.20) "-"] \stemDown <c''^2 fis''^5>32[ fis'32^1 <c'' fis''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.40 . -4.20) "-" \once \set stemRightBeamCount = #2 fis' \once \set stemLeftBeamCount = #2 <c'' fis''> fis'_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.30 . -4.20) "-" <c'' fis''> fis'_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(2.90 . -4.20) "-"] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.37) (alignment-distances . (13.69)))
\euterpes-bars "114.8"
\stemDown <c''^2 g''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.70 . -3.00) "-" g'32^1 <c'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' g''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.10 . -3.00) "-" g' <c'' g''> g'] \stemDown <c'' g''>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-1.40 . -3.00) "-" g'32 <c'' g''> \once \set stemRightBeamCount = #2 g'_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.20 . -3.00) "-" \once \set stemLeftBeamCount = #2 <c'' g''> g' <c'' g''> g'_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.50 . -3.00) "-"] \stemDown <c''^2 a''^5>32[ a'32^1 <c'' a''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' a''> a' <c'' a''> a'] \stemDown <c'' a''>32[_\tweak extra-offset #'(0.00 . -1.00) \> a'32 <c'' a''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' a''> a' <c'' a''> a'\!] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.22) (alignment-distances . (13.50)))
\euterpes-bars "71.6 114.8"
\stemDown <c''^2 e''^4>32[ g'32^1 <c'' e''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e''> g' <c'' e''> g'] \stemDown <c'' e''>32[ g'32 <c'' e''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e''> g' <c'' e''> g'] \stemDown <g'^2 b'^3 e''^5>32[_\tweak extra-offset #'(0.00 . -1.50) \> f'32^1 <g' b' e''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <g' b' e''> f' <g' b' e''> f'] \stemUp <g'^2 b'^3 d''^5>32[ f'32^1 <g' b' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <g' b' d''> f' <g' b' d''> f'] |
\noBreak
\stemUp <e'^2 g'^3 c''^5>32[ c'32^1 <e' g' c''> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g' c''> c' <e' g' c''> c'\!] \stemUp <e' g' c''>32[ c'32 <e' g' c''> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g' c''> c' <e' g' c''> c'_~] \stemUp <c' e' g' c''>4 r4 \bar "||" |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.74) (alignment-distances . (12.32)))
\euterpes-bars "59.7 114.8"
\stemDown <a''^3 c'''^5>32[ c''32^1 <a'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <a'' c'''> c'' <a'' c'''> c''] \stemDown <a'' c'''>32[ c''32 <a'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <a'' c'''> c'' <a'' c'''> c''] \stemDown <a''^2 d'''^5>32[ d''32^1 <a'' d'''> \once \set stemRightBeamCount = #2 d'' \once \set stemLeftBeamCount = #2 <a'' d'''> d'' <a'' d'''> d''] \stemDown <a''^2 dis'''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.30 . -3.15) \italic "cresc." dis''32^1 <a'' dis'''> \once \set stemRightBeamCount = #2 dis'' \once \set stemLeftBeamCount = #2 <a'' dis'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.50 . -3.15) "-" dis'' <a'' dis'''> dis''_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.90 . -3.15) "-"] |
\noBreak
\stemDown <a''^2 e'''^5>32[ e''32^1 <a'' e'''> \once \set stemRightBeamCount = #2 e''_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.60 . -3.15) "-" \once \set stemLeftBeamCount = #2 <a'' e'''> e'' <a'' e'''> e''_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.60 . -3.15) "-"] \stemDown <a'' e'''>32[ e''32 <a'' e'''> \once \set stemRightBeamCount = #2 e''_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.20 . -3.15) "-" \once \set stemLeftBeamCount = #2 <a'' e'''> e'' <a'' e'''> e''] \stemDown <a''^2 f'''^5>32[_\tweak extra-offset #'(0.00 . -7.00) \> f''32^1 <a'' f'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <a'' f'''> f'' <a'' f'''> f''] \stemDown <a'' f'''>32[ f''32 <a'' f'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <a'' f'''> f'' <a'' f'''> f''\!] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.24) (alignment-distances . (12.34)))
\euterpes-bars "69.3 114.8"
\stemDown <a''^2 c'''^4 e'''^5>32[ e''32^1 <a'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <a'' c''' e'''> e'' <a'' c''' e'''> e''] \stemDown <a'' c''' e'''>32[ e''32 <a'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <a'' c''' e'''> e'' <a'' c''' e'''> e''] \stemDown <e''^2 gis''^3 c'''^5>32[_\tweak extra-offset #'(0.00 . -1.50) \> d''32^1 <e'' gis'' c'''> \once \set stemRightBeamCount = #2 d'' \once \set stemLeftBeamCount = #2 <e'' gis'' c'''> d'' <e'' gis'' c'''> d''] \stemDown <e''^2 gis''^3 b''^5>32[ d''32^1 <e'' gis'' b''> \once \set stemRightBeamCount = #2 d'' \once \set stemLeftBeamCount = #2 <e'' gis'' b''> d'' <e'' gis'' b''> d''\!] |
\noBreak
\stemDown <c''^2 e''^3 a''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.20 . -4.10) \italic "smorz." a'32^1 <c'' e'' a''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e'' a''> a' <c'' e'' a''> a'] \stemDown <c'' e'' a''>32[ a'32 <c'' e'' a''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e'' a''> a' <c'' e'' a''> a'_~] \stemDown <a' c'' e'' a''>4 r4 \bar "||" |
}

leftSixtyC = {
\key c \major
\stemDown <a^2>32_\tweak extra-offset #'(0.00 . 11.70) \p[ c'32^1 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] \stemDown a32[ c'32 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] \stemDown a32[ c'32 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] \stemDown <aes^3>32[ c'32^1 aes \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 aes c' aes c'] |
\stemDown <g^5 c'^2>32[ e'32^1 <g c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g c'> e' <g c'> e'] \stemDown <g c'>32[ e'32 <g c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g c'> e' <g c'> e'] \stemDown <fis^5 c'^2>32_\tweak extra-offset #'(-1.00 . 12.40) \f[ dis'32^1 <fis c'> \once \set stemRightBeamCount = #2 dis' \once \set stemLeftBeamCount = #2 <fis c'> dis' <fis c'> dis'] \stemDown <fis c'>32[ dis'32 <fis c'> \once \set stemRightBeamCount = #2 dis' \once \set stemLeftBeamCount = #2 <fis c'> dis' <fis c'> dis'] |
\stemDown <g^5 c'^2>32_\tweak extra-offset #'(-2.20 . 11.50) \p[ e'32^1 <g c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g c'> e' <g c'> e'] \stemDown <g c'>32[ e'32 <g c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g c'> e' <g c'> e'] \stemUp g,32[ g32 g, \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 g, g g, g] \stemUp g,32[ g32 g, \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 g, g g, g] |
\stemUp c,32[ c32 c, \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 c, c c, c] \stemUp c,32[ c32 c, \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 c, c c, c_~] \stemUp <c, c>4 r4 \bar "||" |
\stemDown <f^4 a^2>32_\tweak extra-offset #'(-2.90 . 12.00) \pp[ c'32^1 <f a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <f a> c' <f a> c'] \stemDown <f a>32[ c'32 <f a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <f a> c' <f a> c'] \stemDown <f a>32[ c'32 <f a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <f a> c' <f a> c'] \stemDown <f a>32[ c'32 <f a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <f a> c' <f a> c'] |
\stemDown <e^5 a^2>32[ c'32^1 <e a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e a> c' <e a> c'] \stemDown <e a>32[ c'32 <e a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e a> c' <e a> c'] \stemDown <dis^5 a^2>32_\tweak extra-offset #'(-2.80 . 14.80) \mf[ c'32^1 <dis a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <dis a> c' <dis a> c'] \stemDown <dis a>32[ c'32 <dis a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <dis a> c' <dis a> c'] |
\stemDown <e^5 a^2>32_\tweak extra-offset #'(-1.70 . 12.00) \pp[ c'32^1 <e a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e a> c' <e a> c'] \stemDown <e a>32[ c'32 <e a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e a> c' <e a> c'] \stemUp e,32[ e32 e, \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 e, e e, e] \stemUp e,32[ e32 e, \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 e, e e, e] |
\stemDown a,32[ a32 a, \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 a, a a, a] \stemDown a,32[ a32 a, \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 a, a a, a^~] \stemDown <a, a>4 r4 \bar "||" |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.00) (minimum-distance . 8.00) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \omit Staff.TimeSignature \rightSixtyC }
    \new Staff = "lower" { \clef bass \time 4/4 \omit Staff.TimeSignature \leftSixtyC }
  >>
  \layout {
    indent = -2.20\mm
    short-indent = -2.20\mm
    line-width = 226.30\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override SpacingSpanner.packed-spacing = ##t }
    \context { \Staff
      \omit TimeSignature
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

% ----- No. 60, p. 113 -----
rightSixtyD = {
\key c \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.76) (alignment-distances . (13.54)))
\euterpes-bars "57.3 112.5"
\stemDown <c''^2 e''^4>32[ a'32^1 <c'' e''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e''> a' <c'' e''> a'] \stemDown <c'' e''>32[ a'32 <c'' e''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e''> a' <c'' e''> a'] \stemDown <c''^2 f''^5>32[_\tweak extra-offset #'(0.00 . 0.50) \> a'32^1 <c'' f''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' f''> a' <c'' f''> a'\!] \stemDown <c''^2 e''^4>32[ a'32^1 <c'' e''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e''> a' <c'' e''> a'] |
\noBreak
\stemDown <e''^2 c'''^5>32[_\tweak extra-offset #'(0.00 . -0.50) \> c''32^1 <e'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' c'''> c'' <e'' c'''> c''] \stemDown <e''^2 a''^4>32[ c''32^1 <e'' a''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' a''> c'' <e'' a''> c''\!] \stemDown <a'^2 f''^5>32[_\tweak extra-offset #'(0.00 . 2.00) \< f'32^1 <a' f''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' f''> f' <a' f''> f'] \stemUp <a'^2 d''^4>32[ f'32^1 <a' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' d''> f' <a' d''> f'\!] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.25) (alignment-distances . (12.38)))
\euterpes-bars "56.9 112.5"
\stemUp <a'^3 c''^5>32[_\tweak extra-offset #'(0.00 . 0.30) \> e'32^1 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] \stemUp <a' c''>32[ e'32 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] \stemUp <gis'^2 b'^4>32[ e'32^1 <gis' b'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <gis' b'> e' <gis' b'> e'\!] \stemUp <gis' b'>32[ e'32 <gis' b'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <gis' b'> e' <gis' b'> e'] |
\noBreak
\stemUp <a'^2 d''^5>32[_\tweak extra-offset #'(0.00 . 0.00) \> f'32^1 <a' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' d''> f' <a' d''> f'] \stemUp <a' d''>32[ f'32 <a' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' d''> f' <a' d''> f'\!] \stemUp <a'^2 c''^4>32[ e'32^1 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] \stemUp <a' c''>32[ e'32 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.03) (alignment-distances . (13.44)))
\euterpes-bars "56.0 112.5"
\stemDown <c''^2 e''^4>32[ a'32^1 <c'' e''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e''> a' <c'' e''> a'] \stemDown <c'' e''>32[ a'32 <c'' e''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e''> a' <c'' e''> a'] \stemDown <c''^2 f''^5>32[_\tweak extra-offset #'(0.00 . -0.30) \> a'32^1 <c'' f''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' f''> a' <c'' f''> a'\!] \stemDown <c''^2 e''^4>32[ a'32^1 <c'' e''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e''> a' <c'' e''> a'] |
\noBreak
\stemDown <e''^2 c'''^5>32[_\tweak extra-offset #'(0.00 . -1.20) \> c''32^1 <e'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' c'''> c'' <e'' c'''> c''] \stemDown <e''^2 a''^4>32[ c''32^1 <e'' a''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' a''> c'' <e'' a''> c''\!] \stemDown <a'^2 f''^5>32[_\tweak extra-offset #'(0.00 . 1.20) \< f'32^1 <a' f''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' f''> f' <a' f''> f'] \stemDown <a'^2 d''^4>32[ f'32^1 <a' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' d''> f' <a' d''> f'\!] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.65) (alignment-distances . (12.93)))
\euterpes-bars "58.6 112.5"
\stemUp <a'^3 c''^5>32[_\tweak extra-offset #'(0.00 . -0.20) \> e'32^1 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'\!] \stemUp <a' c''>32[ e'32 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] \stemUp <e'^2 gis'^3 c''^5>32[_\> d'32^1 <e' gis' c''> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <e' gis' c''> d' <e' gis' c''> d'] \stemUp <e' gis' b'^5>32[ d'32 <e' gis' b'> \once \set stemRightBeamCount = #2 d'\! \once \set stemLeftBeamCount = #2 <e' gis' b'> d' <e' gis' b'> d'] |
\noBreak
\stemUp <c'^2 e'^3 a'^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.50 . -3.80) \italic "a tempo" a32^1 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a] \stemUp <c' e' a'>32[ a32 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a] \stemUp <c' e' a'>32[ a32_\tweak extra-offset #'(0.00 . 0.40) \> <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a] \stemUp <c' e' a'>32[ a32 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a\!] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.18) (alignment-distances . (13.55)))
\euterpes-bars "67.7 112.5"
\stemUp <c' e' a'>32[ a32 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a] \stemUp <c' e' a'>32[ a32 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a] \stemUp <c' e' a'>32[ a32 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a] \stemUp <c' e' a'>32[ a32 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a] |
\noBreak
\stemUp <c' e' a'>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.00 . -4.70) \italic "perdendosi" a32 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a] \stemUp <c' e' a'>32[ a32 <c' e' a'> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <c' e' a'> a <c' e' a'> a_~] \stemUp <a c' e' a'>4 r4 \bar "||" |
}

leftSixtyD = {
\key c \major
\stemDown <a^4 c'^2>32_\tweak extra-offset #'(-2.50 . 11.70) \p[ e'32^1 <a c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a c'> e' <a c'> e'] \stemDown <a c'>32[ e'32 <a c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a c'> e' <a c'> e'] \stemDown <a c'>32[ e'32 <a c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a c'> e' <a c'> e'] \stemDown <a c'>32[ e'32 <a c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a c'> e' <a c'> e'] |
\stemDown <a c'>32[ e'32 <a c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a c'> e' <a c'> e'] \stemDown <a c'>32[ e'32 <a c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a c'> e' <a c'> e'] \stemDown <d^5 a^2>32[ d'32^1 <d a> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <d a> d' <d a> d'] \stemDown <f^4 a^2>32[ d'32^1 <f a> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <f a> d' <f a> d'] |
\stemDown <e^5 a^2>32[ c'32^1 <e a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e a> c' <e a> c'] \stemDown <e a>32[ c'32 <e a> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e a> c' <e a> c'] \stemDown <e^5 gis^3>32[ b32^1 <e gis> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <e gis> b <e gis> b] \stemDown <e gis>32[ b32 <e gis> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <e gis> b <e gis> b] |
\stemDown <f^3>32[ a32^1 f \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 f a f a] \stemDown f32[ a32 f \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 f a f a] \stemDown <a^2>32[ c'32^1 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] \stemDown a32[ c'32 a \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 a c' a c'] |
\stemUp <a,_5 c_3>32_\tweak extra-offset #'(-3.20 . 14.60) \p[ e32_1 <a,_4 c_2> \once \set stemRightBeamCount = #2 e_1 \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <a, c>32[ e32 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <a, c>32[ e32 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <a, c>32[ e32 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] |
\stemUp <a, c>32[ e32 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <a, c>32[ e32 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <d,_5 a,_2>32[ d32_1 <d, a,> \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 <d, a,> d <d, a,> d] \stemUp <f, a,>32[ d32 <f, a,> \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 <f, a,> d <f, a,> d] |
\stemUp <e,_5 a,_2>32[ c32_1 <e, a,> \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 <e, a,> c <e, a,> c] \stemUp <e, a,>32_\tweak extra-offset #'(-2.60 . 13.40) \p[ c32 <e, a,> \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 <e, a,> c <e, a,> c] \stemUp <e,_5 gis,_3 b,_2>32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.90 . 4.40) \italic "poco"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(5.60 . 4.40) \italic "rit."[ e32_1 <e, gis, b,> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <e, gis, b,> e <e, gis, b,> e] \stemUp <e, gis, b,>32[ e32 <e, gis, b,> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <e, gis, b,> e <e, gis, b,> e] |
\stemUp <a,_4 c_2>32_\tweak extra-offset #'(12.10 . 13.80) \pp[ e32_1 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <a, c>32[ e32 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp e,32_\tweak extra-offset #'(0.30 . 13.30) \p[ e32 e, \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 e, e e, e] \stemUp c,32[ c32 c, \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 c, c c, c] |
\stemUp a,,32[ a,32 a,, \once \set stemRightBeamCount = #2 a, \once \set stemLeftBeamCount = #2 a,, a, a,, a,] \stemUp a,,32[ a,32 a,, \once \set stemRightBeamCount = #2 a, \once \set stemLeftBeamCount = #2 a,, a, a,, a,] \once \override Staff.OttavaBracket.style = #'dotted-line \ottava #-1 \set Staff.ottavation = "8" \stemUp e,,32_\tweak extra-offset #'(-2.50 . 13.10) \pp[ e,32 e,, \once \set stemRightBeamCount = #2 e, \once \set stemLeftBeamCount = #2 e,, e, e,, e,] \stemUp c,,32[ c,32 c,, \once \set stemRightBeamCount = #2 c, \once \set stemLeftBeamCount = #2 c,, c, c,, c,] |
\stemUp a,,,32[ a,,32 a,,, \once \set stemRightBeamCount = #2 a,, \once \set stemLeftBeamCount = #2 a,,, a,, a,,, a,,] \stemUp a,,,32[ a,,32 a,,, \once \set stemRightBeamCount = #2 a,, \once \set stemLeftBeamCount = #2 a,,, a,, a,,, a,,_~] \stemUp <a,,, a,,>4 \ottava #0 r4 \bar "||" |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.00) (minimum-distance . 8.00) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \omit Staff.TimeSignature \rightSixtyD }
    \new Staff = "lower" { \clef bass \time 4/4 \omit Staff.TimeSignature \leftSixtyD }
  >>
  \layout {
    indent = -2.20\mm
    short-indent = -2.20\mm
    line-width = 226.30\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override SpacingSpanner.packed-spacing = ##t }
    \context { \Staff
      \omit TimeSignature
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

% ----- No. 60, p. 114 -----
rightSixtyD = {
\key c \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.22) (alignment-distances . (10.86)))
\euterpes-bars "62.7 112.4"
\stemUp <e'^2 g'^4>32[_\tweak extra-offset #'(1.30 . 1.10) \p c'32^1 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <e' g'>32[ c'32 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <f'^3 g'^4>32[_\tweak extra-offset #'(0.00 . -0.70) \> d'32^1 <f' g'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <f' g'> d' <f' g'> d'] \stemUp <f' g'>32[ d'32 <f' g'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <f' g'> d' <f' g'> d'\!] |
\noBreak
\stemUp <e'^2 g'^4>32[ c'32^1 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <e' g'>32[ c'32 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <a'^3 c''^5>32[_\tweak extra-offset #'(0.00 . 1.10) \> e'32^1 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'] \stemUp <a' c''>32[ e'32 <a' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <a' c''> e' <a' c''> e'\!] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.14) (alignment-distances . (10.86)))
\euterpes-bars "60.4 112.4"
\stemUp <g'^3 b'^5>32[_\tweak extra-offset #'(0.00 . 0.40) \> d'32^1 <g' b'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <g' b'> d' <g' b'> d'] \stemUp <g' b'>32[ d'32 <g' b'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <g' b'> d' <g' b'> d'] \stemUp <d'^2 fis'^4 a'^5>32[ c'32^1 <d' fis' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <d' fis' a'> c' <d' fis' a'> c'] \stemUp <d' fis' a'>32[ c'32 <d' fis' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <d' fis' a'> c' <d' fis' a'> c'\!] |
\noBreak
\stemUp <d'^2 g'^5>32[ b32^1 <d' g'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d' g'> b <d' g'> b] \stemUp <d' g'>32[ b32 <d' g'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d' g'> b <d' g'> b] \stemUp <d' g'>32[ b32 <d' g'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d' g'> b <d' g'> b] \stemUp <d' g'>32[ b32 <d' g'> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d' g'> b <d' g'> b] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.79) (alignment-distances . (11.29)))
\euterpes-bars "60.5 112.4"
\stemUp <e'^2 g'^4>32[_\tweak extra-offset #'(-2.70 . 0.80) \p c'32^1 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <e' g'>32[_\tweak extra-offset #'(0.00 . 0.00) \< c'32 <e' g'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' g'> c' <e' g'> c'] \stemUp <e'^2 gis'^4>32[ d'32^1 <e' gis'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <e' gis'> d' <e' gis'> d'] \stemUp <e' gis'>32[ d'32 <e' gis'> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <e' gis'> d' <e' gis'> d'] |
\noBreak
\stemUp <e'^2 a'^5>32[ c'32^1 <e' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' a'> c' <e' a'> c'] \stemUp <e' a'>32[ c'32 <e' a'> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <e' a'> c' <e' a'> c'\!] \stemUp <a'^2 d''^5>32[_\tweak extra-offset #'(0.80 . -0.90) \f f'32^1 <a' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' d''> f' <a' d''> f'] \stemUp <a' d''>32[ f'32 <a' d''> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <a' d''> f' <a' d''> f'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.53) (alignment-distances . (11.50)))
\euterpes-bars "59.1 112.4"
\stemUp <g'^2 c''^5>32[_\tweak extra-offset #'(0.00 . 0.00) \> e'32^1 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g' c''>32[ e'32 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g'^2 b'^4>32[ f'32^1 <g' b'> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <g' b'> f' <g' b'> f'] \stemUp <g' b'>32[ f'32 <g' b'> \once \set stemRightBeamCount = #2 f' \once \set stemLeftBeamCount = #2 <g' b'> f' <g' b'> f'\!] |
\noBreak
\stemUp <g'^2 c''^5>32[ e'32^1 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g' c''>32[ e'32 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g' c''>32[_\tweak extra-offset #'(0.00 . -0.80) \p e'32 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] \stemUp <g' c''>32[ e'32 <g' c''> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <g' c''> e' <g' c''> e'] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.46) (alignment-distances . (11.80)))
\euterpes-bars "62.6 112.4"
\stemDown \set fingeringOrientations = #'(left) <c''-2 e''-4 g''-5>32[_\tweak extra-offset #'(-2.40 . 11.00) \f \set fingeringOrientations = #'(up down) g'32^1 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <c'' e'' g''>32[ g'32 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <d''^2 f''^4 g''^5>32[_\tweak extra-offset #'(0.00 . -0.80) \> g'32^1 <d'' f'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <d'' f'' g''> g' <d'' f'' g''> g'] \stemDown <d'' f'' g''>32[ g'32 <d'' f'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <d'' f'' g''> g' <d'' f'' g''> g'] |
\noBreak
\stemDown <c'' e'' g''>32[ g'32 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'\!] \stemDown <c'' e'' g''>32[ g'32 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <e''^2 a''^4 c'''^5>32[ c''32^1 <e'' a'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' a'' c'''> c'' <e'' a'' c'''> c''] \stemDown <e'' a'' c'''>32[ c''32 <e'' a'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' a'' c'''> c'' <e'' a'' c'''> c''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.18) (alignment-distances . (12.84)))
\euterpes-bars "59.9 112.4"
\stemDown \set fingeringOrientations = #'(left) <d''-2 g''-4 b''-5>32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.80 . -2.20) \italic "dim."[ \set fingeringOrientations = #'(up down) b'32^1 <d'' g'' b''> \once \set stemRightBeamCount = #2 b' \once \set stemLeftBeamCount = #2 <d'' g'' b''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -1.8) "-" b' <d'' g'' b''> b'] \stemDown <d'' g'' b''>32[ b'32 <d'' g'' b''> \once \set stemRightBeamCount = #2 b' \once \set stemLeftBeamCount = #2 <d'' g'' b''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -1.8) "-" b' <d'' g'' b''> b'] \stemDown <d''^2 fis''^4 a''^5>32[ c''32^1 <d'' fis'' a''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <d'' fis'' a''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -1.8) "-" c'' <d'' fis'' a''> c''] \stemDown <d'' fis'' a''>32[ c''32 <d'' fis'' a''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <d'' fis'' a''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -1.8) "-" c'' <d'' fis'' a''> c''] |
\noBreak
\stemDown <b'^2 d''^3 g''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.2 . -3.2) "-" g'32^1 <b' d'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <b' d'' g''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -3.2) "-" g' <b' d'' g''> g'] \stemDown <b' d'' g''>32[ g'32 <b' d'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <b' d'' g''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -3.2) "-" g' <b' d'' g''> g'] \stemDown <b' d'' g''>32[_\tweak extra-offset #'(0.20 . -0.80) \p g'32 <b' d'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <b' d'' g''> g' <b' d'' g''> g'] \stemDown <b' d'' g''>32[ g'32 <b' d'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <b' d'' g''> g' <b' d'' g''> g'] |
}

leftSixtyD = {
\key c \major
\stemDown <c^4 e^2>32[ g32^1 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <b,^3 d^5>32[ g32^1 <b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <b, d> g <b, d> g] \stemDown <b, d>32[ g32 <b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <b, d> g <b, d> g] |
\stemDown <c^4 e^2>32[ g32^1 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] << { \stemUp e32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.8 . 2.1) \fontsize #-2 \number "2"[ a32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . 3.0) \fontsize #-2 \number "1" e \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 e a e a] } \\ { a,16[ \once \set stemRightBeamCount = #1 a, \once \set stemLeftBeamCount = #1 a, a,] } >> << { \stemUp e32[ a32 e \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 e a e a] } \\ { c16_4[ \once \set stemRightBeamCount = #1 c \once \set stemLeftBeamCount = #1 c c] } >> |
\stemDown <d^5 g^2>32[ b32^1 <d g> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d g> b <d g> b] \stemDown <d g>32[ b32 <d g> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <d g> b <d g> b] \stemUp d,32[ d32 d, \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 d, d d, d] \stemUp d,32[ d32 d, \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 d, d d, d] |
\stemUp g,32^\tweak extra-offset #'(-0.80 . 1.50) \p[ g32 g, \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 g, g g, g] \stemUp g,32[ g32 g, \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 g, g g, g] \stemUp g,32^\tweak extra-offset #'(-0.50 . -8.60) \pp[ f32 g, \once \set stemRightBeamCount = #2 f \once \set stemLeftBeamCount = #2 g, f g, f] \stemUp g,32[ f32 g, \once \set stemRightBeamCount = #2 f \once \set stemLeftBeamCount = #2 g, f g, f] |
\stemDown <c^4 e^2>32[ g32^1 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemUp <b,_4 d_2>32[ e32_1 <b, d> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <b, d> e <b, d> e] \stemUp <b, d>32[ e32 <b, d> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <b, d> e <b, d> e] |
\stemUp <a,_4 c_2>32[ e32_1 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <a, c>32[ e32 <a, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <a, c> e <a, c> e] \stemUp <f,_5 a,_3>32[ d32_1 <f, a,> \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 <f, a,> d <f, a,> d] \stemUp <f, a,>32[ d32 <f, a,> \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 <f, a,> d <f, a,> d] |
\stemUp \set fingeringOrientations = #'(left) <g,-5 c-2>32[ \set fingeringOrientations = #'(up down) e32_1 <g, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <g, c> e <g, c> e] \stemUp <g, c>32[ e32 <g, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <g, c> e <g, c> e] \stemUp <g,_5 d_2>32[ g32_1 <g, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, d> g <g, d> g] \stemUp <g, d>32[ g32 <g, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, d> g <g, d> g] |
\stemDown <c^5 e^3>32[ g32^1 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] \stemDown <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] |
\stemDown <c^5 e^4 g^2>32[ c'32^1 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown \set fingeringOrientations = #'(left) <b,-5 d-4 g-2>32[ \set fingeringOrientations = #'(up down) b32^1 <b, d g> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <b, d g> b <b, d g> b] \stemDown <b, d g>32[ b32 <b, d g> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <b, d g> b <b, d g> b] |
\stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] << { \stemUp e32^\tweak extra-offset #'(-2.80 . 1.30) \ff^2[ a32^1 e \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 e a e a] } \\ { a,16_5[ \once \set stemRightBeamCount = #1 a, \once \set stemLeftBeamCount = #1 a, a,] } >> << { \stemUp e32^3[ a32^1 e \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 e a e a] } \\ { c16_5[ \once \set stemRightBeamCount = #1 c \once \set stemLeftBeamCount = #1 c c] } >> |
<< { \stemUp \set fingeringOrientations = #'(left) <g-3 b-2>32[ \set fingeringOrientations = #'(up down) d'32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . 3.8) \fontsize #-2 \number "1" <g b> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <g b> d' <g b> d'] } \\ { \set fingeringOrientations = #'(left) <d-5>16[ \set fingeringOrientations = #'(up down) \once \set stemRightBeamCount = #1 d \once \set stemLeftBeamCount = #1 d d] } >> << { \stemUp <g b>32[ d'32 <g b> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <g b> d' <g b> d'] } \\ { d16[ \once \set stemRightBeamCount = #1 d \once \set stemLeftBeamCount = #1 d d] } >> << { \stemUp <fis a>32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.1 . 5.4) \fontsize #-2 \number "2"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.1 . 4.05) \fontsize #-2 \number "3"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.1 . 2.7) \fontsize #-2 \number "5"[ d'32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . 3.8) \fontsize #-2 \number "1" <fis a> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <fis a> d' <fis a> d'] } \\ { d16[ \once \set stemRightBeamCount = #1 d \once \set stemLeftBeamCount = #1 d d] } >> << { \stemUp <fis a>32[ d'32 <fis a> \once \set stemRightBeamCount = #2 d' \once \set stemLeftBeamCount = #2 <fis a> d' <fis a> d'] } \\ { d16[ \once \set stemRightBeamCount = #1 d \once \set stemLeftBeamCount = #1 d d] } >> |
\stemUp <g,_5 b,_4 d_2>32[ g32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . 3.0) \fontsize #-2 \number "1" <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] \stemUp <g, b, d>32[ g32 <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] \stemUp <g, b, d>32[ g32 <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] \stemUp <g, b, d>32[ g32 <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.00) (minimum-distance . 8.00) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \omit Staff.TimeSignature \rightSixtyD }
    \new Staff = "lower" { \clef bass \time 4/4 \omit Staff.TimeSignature \leftSixtyD }
  >>
  \layout {
    indent = 0.95\mm
    short-indent = 0.95\mm
    line-width = 228.10\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override SpacingSpanner.packed-spacing = ##t }
    \context { \Staff
      \omit TimeSignature
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak

\pageBreak

% ----- No. 60, p. 115 (last page) -----
rightSixtyE = {
\key c \major
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.67) (alignment-distances . (13.20)))
\euterpes-bars "65.5 115.0"
\stemDown <c''^2 e''^4 g''^5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.60 . -2.50) \italic "cresc." g'32^1 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <c'' e'' g''>32[ g'32 <c'' e'' g''> \once \set stemRightBeamCount = #2 g' \once \set stemLeftBeamCount = #2 <c'' e'' g''> g' <c'' e'' g''> g'] \stemDown <d''^2 e''^3 gis''^5>32[ gis'32^1 <d'' e'' gis''> \once \set stemRightBeamCount = #2 gis' \once \set stemLeftBeamCount = #2 <d'' e'' gis''> gis' <d'' e'' gis''> gis'] \stemDown <d'' e'' gis''>32[ gis'32 <d'' e'' gis''> \once \set stemRightBeamCount = #2 gis' \once \set stemLeftBeamCount = #2 <d'' e'' gis''> gis' <d'' e'' gis''> gis'] |
\noBreak
\stemDown <c''^2 e''^3 a''^5>32[_\tweak extra-offset #'(-0.90 . 0.40) \f a'32^1 <c'' e'' a''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e'' a''> a' <c'' e'' a''> a'] \stemDown <c'' e'' a''>32[ a'32 <c'' e'' a''> \once \set stemRightBeamCount = #2 a' \once \set stemLeftBeamCount = #2 <c'' e'' a''> a' <c'' e'' a''> a'] \stemDown <a''^2 d'''^4 f'''^5>32[_\tweak extra-offset #'(0.60 . 0.40) \ff f''32^1 <a'' d''' f'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <a'' d''' f'''> f'' <a'' d''' f'''> f''] \stemDown <a'' d''' f'''>32[ f''32 <a'' d''' f'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <a'' d''' f'''> f'' <a'' d''' f'''> f''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.34) (alignment-distances . (13.05)))
\euterpes-bars "59.9 115.0"
\stemDown <g''^2 c'''^4 e'''^5>32[ e''32^1 <g'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <g'' c''' e'''> e'' <g'' c''' e'''> e''] \stemDown <g'' c''' e'''>32[ e''32 <g'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <g'' c''' e'''> e'' <g'' c''' e'''> e''] \stemDown <g''^2 b''^4 d'''^5>32[ f''32^1 <g'' b'' d'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <g'' b'' d'''> f'' <g'' b'' d'''> f''] \stemDown <g'' b'' d'''>32[ f''32 <g'' b'' d'''> \once \set stemRightBeamCount = #2 f'' \once \set stemLeftBeamCount = #2 <g'' b'' d'''> f'' <g'' b'' d'''> f''] |
\noBreak
\stemDown \set fingeringOrientations = #'(left) <e''-\tweak extra-offset #'(0.3 . 0) -2 g''-\tweak extra-offset #'(0.3 . 0) -3 c'''-\tweak extra-offset #'(0.3 . 0) -5>32[_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.30 . -2.20) \italic "cresc." \set fingeringOrientations = #'(up down) c''32^1 <e'' g'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' g'' c'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.4 . -3.0) "-" c'' <e'' g'' c'''> c''] \stemDown <e'' g'' c'''>32[ c''32 <e'' g'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' g'' c'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.4 . -3.0) "-" c'' <e'' g'' c'''> c''] \stemDown <e'' g'' c'''>32[ c''32 <e'' g'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' g'' c'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.4 . -3.0) "-" c'' <e'' g'' c'''> c''] \stemDown <e'' g'' c'''>32[ c''32 <e'' g'' c'''> \once \set stemRightBeamCount = #2 c'' \once \set stemLeftBeamCount = #2 <e'' g'' c'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.4 . -3.0) "-" c'' <e'' g'' c'''> c''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.38) (alignment-distances . (13.13)))
\euterpes-bars "60.9 115.0"
\stemDown \set fingeringOrientations = #'(left) <g''-2 c'''-4 e'''-5>32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.6 . -3.0) "-"[ \set fingeringOrientations = #'(up down) e''32^1 <g'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <g'' c''' e'''> e'' <g'' c''' e'''> e''] \stemDown <g'' c''' e'''>32_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.00 . -3.00) "-"[ e''32 <g'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <g'' c''' e'''> e'' <g'' c''' e'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.00 . -3.00) "-" e''] \stemDown <g'' c''' e'''>32[ e''32 <g'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <g'' c''' e'''> e'' <g'' c''' e'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.00 . -3.00) "-" e''] \stemDown <g'' c''' e'''>32[ e''32 <g'' c''' e'''> \once \set stemRightBeamCount = #2 e'' \once \set stemLeftBeamCount = #2 <g'' c''' e'''> e'' <g'' c''' e'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.00 . -3.00) "-" e''] |
\noBreak
\ottava #1 \set Staff.ottavation = #"8"
\stemDown \set fingeringOrientations = #'(left) <c'''-\tweak extra-offset #'(0.3 . 0) -2 e'''-\tweak extra-offset #'(0.3 . 0) -4 g'''-\tweak extra-offset #'(0.3 . 0) -5>32[ \set fingeringOrientations = #'(up down) g''32^1 <c''' e''' g'''>_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.00 . -3.00) "-" \once \set stemRightBeamCount = #2 g'' \once \set stemLeftBeamCount = #2 <c''' e''' g'''> g'' <c''' e''' g'''> g''] \stemDown <c''' e''' g'''>32[ g''32 <c''' e''' g'''> \once \set stemRightBeamCount = #2 g'' \once \set stemLeftBeamCount = #2 <c''' e''' g'''> g'' <c''' e''' g'''> g''] \stemDown <c''' e''' g'''>32[ g''32 <c''' e''' g'''> \once \set stemRightBeamCount = #2 g'' \once \set stemLeftBeamCount = #2 <c''' e''' g'''> g'' <c''' e''' g'''> g''] \stemDown <c''' e''' g'''>32[ g''32 <c''' e''' g'''> \once \set stemRightBeamCount = #2 g'' \once \set stemLeftBeamCount = #2 <c''' e''' g'''> g'' <c''' e''' g'''> g''] |
\break \noPageBreak
\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.32) (alignment-distances . (12.51)))
\euterpes-bars "97.6 115.0"
\stemDown \set fingeringOrientations = #'(left) <e'''-2 g'''-3 c''''-5>32[_\tweak extra-offset #'(-1.50 . 0.00) \fff \set fingeringOrientations = #'(up down) c'''32^1 <e''' g''' c''''> \once \set stemRightBeamCount = #2 c''' \once \set stemLeftBeamCount = #2 <e''' g''' c''''> c''' <e''' g''' c''''> c'''] \stemDown <e''' g''' c''''>32[ c'''32 <e''' g''' c''''> \once \set stemRightBeamCount = #2 c''' \once \set stemLeftBeamCount = #2 <e''' g''' c''''> c''' <e''' g''' c''''> c'''] \stemDown <e''' g''' c''''>32[ c'''32 <e''' g''' c''''> \once \set stemRightBeamCount = #2 c''' \once \set stemLeftBeamCount = #2 <e''' g''' c''''> c''' <e''' g''' c''''> c'''] \stemDown <e''' g''' c''''>32[ c'''32 <e''' g''' c''''> \once \set stemRightBeamCount = #2 c''' \once \set stemLeftBeamCount = #2 <e''' g''' c''''> c''' <e''' g''' c''''> c'''_~] |
\noBreak
\stemDown <c''' e''' g''' c''''>2^\fermata r2 \bar "|."
\ottava #0
}

leftSixtyE = {
\key c \major
\stemDown c32^3[ e32^1 <c^5 e^4 g^2> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <b,^5 d^3 e^2>32[ b32^1 <b, d e> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <b, d e> b <b, d e> b] \stemDown <b, d e>32[ b32 <b, d e> \once \set stemRightBeamCount = #2 b \once \set stemLeftBeamCount = #2 <b, d e> b <b, d e> b] |
\stemDown <a,^5 c^4 e^2>32[ a32^1 <a, c e> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <a, c e> a <a, c e> a] \stemDown <a, c e>32[ a32 <a, c e> \once \set stemRightBeamCount = #2 a \once \set stemLeftBeamCount = #2 <a, c e> a <a, c e> a] << { \stemUp a,32^5^2[ d32^1 a, \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 a, d a, d] } \\ { d,16[ \once \set stemRightBeamCount = #1 d, \once \set stemLeftBeamCount = #1 d, d,] } >> << { \stemUp a,32^5^3[ d32^1 a, \once \set stemRightBeamCount = #2 d \once \set stemLeftBeamCount = #2 a, d a, d] } \\ { f,16[ \once \set stemRightBeamCount = #1 f, \once \set stemLeftBeamCount = #1 f, f,] } >> |
<< { \stemUp \set fingeringOrientations = #'(left) <c-3 e-2>32[ \set fingeringOrientations = #'(up down) g32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . -1.6) \fontsize #-2 \number "1" <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] } \\ { \set fingeringOrientations = #'(left) <g,-5>16[ \set fingeringOrientations = #'(up down) \once \set stemRightBeamCount = #1 g, \once \set stemLeftBeamCount = #1 g, g,] } >> << { \stemUp <c e>32[ g32 <c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <c e> g <c e> g] } \\ { g,16[ \once \set stemRightBeamCount = #1 g, \once \set stemLeftBeamCount = #1 g, g,] } >> \stemUp \set fingeringOrientations = #'(left) <g,-5 b,-4 d-2>32[ \set fingeringOrientations = #'(up down) g32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . -1.6) \fontsize #-2 \number "1" <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] \stemUp <g, b, d>32[ g32 <g, b, d> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, b, d> g <g, b, d> g] |
\stemDown \set fingeringOrientations = #'(left) <c-\tweak extra-offset #'(0.3 . 0) -5 e-\tweak extra-offset #'(0.3 . 0) -4 g-\tweak extra-offset #'(0.3 . 0) -2>32[ \set fingeringOrientations = #'(up down) c'32^1 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemDown <e^5 g^4 c'^2>32[ e'32^1 <e g c'> \once \set stemRightBeamCount = #2 e' \once \set stemLeftBeamCount = #2 <e g c'> e' <e g c'> e'] \stemDown <c e g>32[ c'32 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] |
\stemUp \set fingeringOrientations = #'(left) <g,-5 c-3 e-2>32[ \set fingeringOrientations = #'(up down) g32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . -1.6) \fontsize #-2 \number "1" <g, c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, c e> g <g, c e> g] \stemUp <g, c e>32[ g32 <g, c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, c e> g <g, c e> g] \stemDown <c^5 e^4 g^2>32[ c'32^1 <c e g> \once \set stemRightBeamCount = #2 c' \once \set stemLeftBeamCount = #2 <c e g> c' <c e g> c'] \stemUp <g,_5 c_3 e_2>32[ g32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . -1.6) \fontsize #-2 \number "1" <g, c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, c e> g <g, c e> g] |
\stemUp \set fingeringOrientations = #'(left) <e,-\tweak extra-offset #'(0.3 . 0) -5 g,-\tweak extra-offset #'(0.3 . 0) -4 c-\tweak extra-offset #'(0.3 . 0) -2>32[ \set fingeringOrientations = #'(up down) e32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . -2.6) \fontsize #-2 \number "1" <e, g, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <e, g, c> e <e, g, c> e] \stemUp <e, g, c>32[ e32 <e, g, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <e, g, c> e <e, g, c> e] \stemUp <g,_5 c_3 e_2>32[ g32^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.2 . -1.6) \fontsize #-2 \number "1" <g, c e> \once \set stemRightBeamCount = #2 g \once \set stemLeftBeamCount = #2 <g, c e> g <g, c e> g] \stemUp <e, g, c>32[ e32 <e, g, c> \once \set stemRightBeamCount = #2 e \once \set stemLeftBeamCount = #2 <e, g, c> e <e, g, c> e] |
\stemUp \set fingeringOrientations = #'(left) <c,-5 e,-4 g,-2>32[ \set fingeringOrientations = #'(up down) c32_1 <c, e, g,> \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 <c, e, g,> c <c, e, g,> c] \stemUp <c, e, g,>32[ c32 <c, e, g,> \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 <c, e, g,> c <c, e, g,> c] \stemUp <c, e, g,>32[ c32 <c, e, g,> \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 <c, e, g,> c <c, e, g,> c] \stemUp <c, e, g,>32[ c32 <c, e, g,> \once \set stemRightBeamCount = #2 c \once \set stemLeftBeamCount = #2 <c, e, g,> c <c, e, g,> c~] |
\stemUp <c, e, g, c>2^\fermata r2 \bar "|."
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.00) (minimum-distance . 8.00) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" { \clef treble \time 4/4 \omit Staff.TimeSignature \rightSixtyE }
    \new Staff = "lower" { \clef bass \time 4/4 \omit Staff.TimeSignature \leftSixtyE }
  >>
  \layout {
    indent = -2.20\mm
    short-indent = -2.20\mm
    line-width = 232.00\mm
    ragged-last = ##f
    \context { \Score \omit BarNumber \override SpacingSpanner.packed-spacing = ##t }
    \context { \Staff
      \omit TimeSignature
      printKeyCancellation = ##f
      explicitKeySignatureVisibility = #begin-of-line-visible
      \override KeySignature.break-visibility = #begin-of-line-visible }
  }
}
\noPageBreak
\euterpes-space "4.30"
\markup \fill-line { \translate #'(0.00 . 0) \fontsize #2.60 \override #'(word-space . 2.00) \line { "Concluding" "Remarks." } }
\noPageBreak
\euterpes-space "1.80"
\noPageBreak
\markup \line { \hspace #1.60 \fontsize #0.53 \override #'(line-width . 112.00) \justify-line { "Now" "that" "the" "student" "has" "practised" "this" "entire" "volume," "he" "is" "acquainted" "with" "the" "chief" "mechanical" "diffi-" } }
\noPageBreak
\euterpes-space "-0.36"
\markup \line { \hspace #0.00 \fontsize #0.53 \override #'(line-width . 113.60) \justify-line { "culties;" "but," "if" "he" "would" "enjoy" "the" "fruit" "of" "his" "toil," "and" "become" "a" "real" "virtuoso," "he" "ought" "to" "play" "this" "entire" } }
\noPageBreak
\euterpes-space "-0.36"
\markup \line { \hspace #0.00 \fontsize #0.53 \override #'(line-width . 113.60) \justify-line { "book" "through" "every" "day" "for" "a" "certain" "time;" "only" "in" "this" "way" "can" "he" "familiarize" "himself" "with" "these" "great" "dif-" } }
\noPageBreak
\euterpes-space "-0.36"
\markup \line { \hspace #0.00 \fontsize #0.53 \override #'(word-space . 0.60) \line { "ficulties." "An" "hour" "is" "required" "to" "play" "the" "book" "through." } }
\noPageBreak
\euterpes-space "-0.36"
\markup \line { \hspace #1.60 \fontsize #0.53 \override #'(line-width . 112.00) \justify-line { "The" "greatest" "artists" "find" "it" "necessary" "to" "repeat" "daily" "exercises" "for" "several" "hours," "merely" "to" "“keep" "up" "their" } }
\noPageBreak
\euterpes-space "-0.36"
\markup \line { \hspace #0.00 \fontsize #0.30 \override #'(line-width . 113.60) \justify-line { "playing.”" "We" "should" "not," "therefore," "be" "accused" "of" "exaggerating" "the" "matter" "when" "we" "require" "of" "a" "student" "aspiring" } }
\noPageBreak
\euterpes-space "-0.36"
\markup \line { \hspace #0.00 \fontsize #0.53 \override #'(word-space . 0.60) \line { "to" "true" "virtuosity," "that" "he" "should" "play" "these" "exercises" "through" "every" "day." } }
