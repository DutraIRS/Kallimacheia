\version "2.24.0"

% euterpes-commands: begin
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
euterpes-bars =
#(define-void-function (widths) (string?)
   "Euterpes' own: where each bar of a line ends, in staff spaces. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Page measurements taken from the scan (300 dpi).
#(set-global-staff-size 23.05)

\paper {
  paper-width = 258.06\mm
  paper-height = 347.22\mm
  two-sided = ##t
  inner-margin = 4.40\mm
  outer-margin = 23.20\mm
  indent = 13.50\mm
  top-margin = 12\mm
  bottom-margin = 6\mm
  first-page-number = 22
  print-first-page-number = ##t
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  system-system-spacing = #'((basic-distance . 16.70) (minimum-distance . 16.70) (padding . 0) (stretchability . 0))
  oddHeaderMarkup = \markup \fill-line { "" \lower #1.6 \fromproperty #'page:page-number-string }
  evenHeaderMarkup = \markup \fill-line { \lower #1.6 \fromproperty #'page:page-number-string "" }
  oddFooterMarkup = \markup \with-dimensions-from \null \raise #4.6 \general-align #Y #DOWN \column { \if \on-first-page \column { \line { \hspace #3 \fontsize #-1 \override #'(line-width . 108.3) \justify-line { "Practise" "the" "exercises" "in" "Part" "II," "like" "those" "in" "Part" "I," "with" "the" "metronome" "at" "60;" "similarly" "practise" "all" "the" "follow-" } } \line { \fontsize #-1 \override #'(line-width . 111.3) \justify-line { "ing" "exercises" "where" "the" "tempo" "is" "not" "indicated," "and" "gradually" "increase" "the" "speed" "to" "108." "Wherever" "a" "different" "tempo" } } \line { \fontsize #-1 \line { "is" "required," "it" "will" "be" "indicated" "at" "the" "head" "of" "the" "exercise." } } \line { " " } \fontsize #-4.5 \line { " " } } \fill-line { \smaller "15538" "" } }
  evenFooterMarkup = \markup \with-dimensions-from \null \raise #4.6 \general-align #Y #DOWN \column { \if \on-first-page \column { \line { \hspace #3 \fontsize #-1 \override #'(line-width . 108.3) \justify-line { "Practise" "the" "exercises" "in" "Part" "II," "like" "those" "in" "Part" "I," "with" "the" "metronome" "at" "60;" "similarly" "practise" "all" "the" "follow-" } } \line { \fontsize #-1 \override #'(line-width . 111.3) \justify-line { "ing" "exercises" "where" "the" "tempo" "is" "not" "indicated," "and" "gradually" "increase" "the" "speed" "to" "108." "Wherever" "a" "different" "tempo" } } \line { \fontsize #-1 \line { "is" "required," "it" "will" "be" "indicated" "at" "the" "head" "of" "the" "exercise." } } \line { " " } \fontsize #-4.5 \line { " " } } \fill-line { \smaller "15538" "" } }
}

\header {
  tagline = ##f
}

% ----- No. 21 -----
\markup \vspace #1.2
\noPageBreak
\markup \fill-line { \fontsize #5 \line { "The" "Virtuoso-Pianist." "Part" "II" } }
\markup \vspace #0.8
\noPageBreak
\markup \fill-line { \fontsize #2.4 \line { "Transcendent" "Exercises" "for" "Preparing" "the" "Fingers" "for" "the" "Virtuoso" "Exercises." } }
\noPageBreak
\markup \vspace #1.2
\noPageBreak
\markup \line { \hspace #3 \override #'(line-width . 108.3) \justify-line { "Observe," "that" "the" "work" "done" "by" "the" \concat { "3" \raise #0.7 \fontsize #-4 \underline "rd" "," } \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "and" \concat { "5" \raise #0.7 \fontsize #-4 \underline "th" } "fingers" "of" "the" "left" "hand" "in" "the" "first" "beat" "of" "each" "meas-" } }
\markup \line { \line { "ure" "(A)" "is" "repeated" "inversely" "by" "the" "same" "fingers" "of" "the" "right" "hand" "in" "the" "third" "beat" "of" "the" "same" "measure" "(B)." } }
\noPageBreak
\markup \fill-line { "" \line { \fontsize #0.8 "C." "L." "HANON" \hspace #0.4 } }
\noPageBreak

rightXXI = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.15) (alignment-distances . (11.68)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 e^3 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 c^1 e^2 f^3 g^4] a^5-\tweak extra-offset #'(-0.2 . 0.6) ^\markup \fontsize #-2 "(B)"[ g^4 f^3 \set stemRightBeamCount = 1 g^4 \set stemLeftBeamCount = 1 a^5 g f e] |  % 1
  \noBreak
    d^1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^1 f^2 g^3 a^4] b^5-\tweak extra-offset #'(-0.2 . 0.6) ^\markup \fontsize #-2 "(B)"[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.99) (alignment-distances . (11.25)))
    e^1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^1 g^2 a^3 b^4] c^5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 3
  \noBreak
    f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^1 a^2 b c] d[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 4
  \noBreak
    g[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^1 b^2 c d] e[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.27) (alignment-distances . (11.68)))
    a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^1 c^2 d e] \change Staff = "upper" f[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 6
  \noBreak
    b[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_1 d_2 e f] g[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 7
  \noBreak
    c[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_1 e_2 f g] a[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f e] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.67) (alignment-distances . (9.79)))
    d[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_1 f_2 g a] b[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f] |  % 9
  \noBreak
    e[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_1 g_2 a b] c[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 10
  \noBreak
    f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_1 a_2 b c] d[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.25) (alignment-distances . (11.47)))
    \stemDown g[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^1 b^2 c d] e[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 12
  \noBreak
    a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^1 c^2 d e] f[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 13
  \noBreak
    b[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^1 d^2 e f] g[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.52) (alignment-distances . (12.18)))
    g^5[ f^4 e^3 \set stemRightBeamCount = 1 f^4 \set stemLeftBeamCount = 1 g^5 e^4 d^3 c^2] b^1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 15
  \noBreak
    f^5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^5 d^4 c b] a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 16
  \noBreak
    e^5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^5 c^4 b a] g^1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.86) (alignment-distances . (11.10)))
    \stemUp d_5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d_5 b_4 a g] f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 18
  \noBreak
    c[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c_5 a_4 g f] e[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 19
  \noBreak
    b[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_5 g_4 f e] d[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.89) (alignment-distances . (12.06)))
    a[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_5 f_4 e d] c[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 21
  \noBreak
    g[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g_5 e_4 d c] b[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 22
  \noBreak
    f[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f_5 d_4 c \change Staff = "lower" b] a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.02) (alignment-distances . (12.16)))
    e[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^5 c^4 b a] g[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 24
  \noBreak
    d[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d^5 b^4 a g] f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 25
  \noBreak
    c[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^5 a^4 g f] e[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.93) (alignment-distances . (11.42)))
  \euterpes-bars "48.9 92.5 111.3"
    b[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b^5 g^4 f e] d[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 27
  \noBreak
    a[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a^5 f^4 e d] c[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 28
  }
  \noBreak
  \partial 2
  c2 |  % 29
  \bar "|."
}

leftXXI = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.9 . -1.9) \fontsize #-2 "(A)"[ d_4 e_3 \set stemRightBeamCount = 1 d_4 \set stemLeftBeamCount = 1 c_5 e_4 f_3 g_2] a_1[ g_2 f_3 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 a_1 g f e] |  % 1
    d_5_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.9 . -1.9) \fontsize #-2 "(A)"[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_5 f_4 g_3 a_2] b_1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f] |  % 2
    e_5[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_5 g_4 a_3 b_2] c_1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 3
    f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_5 a_4 b c] d[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 4
    g[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_5 b_4 c d] e[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 5
    a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_5 c_4 d e] f[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 6
    b[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^5 d^4 e f] g[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 7
    c[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^5 e^4 f g] a[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f e] |  % 8
    d[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^5 f^4 g a] b[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f] |  % 9
    e[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^5 g^4 a b] c[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 10
    f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^5 a^4 b c] d[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 11
    g[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^5 b^4 c d] e[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 12
    a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^5 c^4 d e] f[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 13
    b[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^5 d^4 e f] g[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 14
    g^1[ f^2 e^3 \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 g^1 e^2 d^3 c^4] b^5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 15
    f^1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^1 d^2 c b] a^5[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 16
    e^1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^1 c^2 b a] g^5[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 17
    d^1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d^1 b^2 a g] f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 18
    c[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^1 a^2 g f] e[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 19
    b[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b^1 g^2 f e] d[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 20
    a[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a^1 f^2 e d] c[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 21
    g[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g^1 e^2 d c] \stemUp b[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 22
    \stemDown f[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^1 d^2 c b] a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 23
    e[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e_1 c_2 b a] g[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 24
    d[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d_1 b_2 a g] f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 25
    c[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c_1 a_2 g f] e[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 26
    b[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_1 g_2 f e] d[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 27
    a[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_1 f_2 e d] c[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "21."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.75) (minimum-distance . 11.75) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXI
      }
      \new Voice { s1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.5 . 2.3) \fontsize #-1 "(M. M. ♩ = 60 to 108.)" s1*27 \stopStaff s2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-7.0 . 1.9) \fontsize #-1 \column { \line { \hspace #0.5 "Having fully mas-" } "tered this exercise," "go on to the next" "without stopping on" "this note." } }
    >>
    \new Staff = "lower" <<
      \new Voice { \clef bass \key c \major \time 4/4 \leftXXI }
      \new Voice { s1*11 s1_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(1.9 . -10.8) \fontsize #-1.4 \bold \italic "Copyright, 1900, by G. Schirmer, Inc." _\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(54.6 . -10.8) \fontsize #-1.4 \bold \italic "Copyright renewal assigned, 1928, to G. Schirmer, Inc." _\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(26.4 . -13.0) \fontsize #-1.4 \bold \italic "Copyright renewed, 1939, by G. Schirmer, Inc." }
    >>
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 22 -----
\euterpes-space "6.7"
\markup \line { \hspace #2.5 \line { "Same" "object" "as" "Nº" "21." "(3-4-5)" } }
\noPageBreak

rightXXII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.04) (alignment-distances . (12.07)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^3 d^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 c^1 e^2 f^3 g^4] a^5[ f^3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g f e] |  % 1
  \noBreak
    d^1[ f^3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^1 f^2 g^3 a^4] b^5[ g^3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^5 a g f] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.08) (alignment-distances . (12.25)))
    e^1[ g^3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^1 g^2 a^3 b] c^5[ a^3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^5 b a g] |  % 3
  \noBreak
    f^1[ a^3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^1 a^2 b^3 c] d^5[ b^3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c b a] |  % 4
  \noBreak
    g^1[ b^3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^1 b^2 c d] \change Staff = "upper" e_5[ c_3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d c \change Staff = "lower" b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.01) (alignment-distances . (11.42)))
    a^1[ c^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^1 c^2 \change Staff = "upper" d e] f_5[ d_3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f_5 e d c] |  % 6
  \noBreak
    b_1[ d_3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b_1 d_2 e f] g_5[ e_3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f e d] |  % 7
  \noBreak
    c_1[ e_3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c_1 e_2 f g] a[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g f e] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.53) (alignment-distances . (11.17)))
    d_1[ f_3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d_1 f_2 g a] b[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a g f] |  % 9
  \noBreak
    e_1[ g_3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_1 g_2 a b] c[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b a g] |  % 10
  \noBreak
    f_1[ a_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_1 a_2 b c] d[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c b a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.80) (alignment-distances . (12.45)))
    \stemDown g^1[ b^3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^1 b^2 c d] e[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d c b] |  % 12
  \noBreak
    a^1[ c^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^1 c^2 d e] f[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e d c] |  % 13
  \noBreak
    b^1[ d^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^1 d^2 e f] g[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f e d] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.15) (alignment-distances . (12.71)))
    g^5[ e^3 f^4 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 g^5 e^4 d^3 c^2] b^1[ d^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^1 c^2 d^3 e^4] |  % 15
  \noBreak
    f^5[ d^3 e^4 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 f^5 d^4 c^3 b^2] a^1[ c^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^1 b c d] |  % 16
  \noBreak
    e^5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e^5 c^4 b^3 a^2] \stemUp g_1[ b_3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g_1 a b c] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.92) (alignment-distances . (12.17)))
    d_5[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d_5 b_4 a_3 g_2] f_1[ a_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_1 g a b] |  % 18
  \noBreak
    c_5[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c_5 a_4 g f] e_1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_1 f g a] |  % 19
  \noBreak
    b_5[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b_5 g_4 f e] d_1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d_1 e f g] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.02) (alignment-distances . (11.98)))
    a_5[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a_5 f_4 e d] c_1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c_1 d e f] |  % 21
  \noBreak
    g_5[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g_5 e_4 d c] b_1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c d e] |  % 22
  \noBreak
    f_5[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f_5 d_4 c b] \change Staff = "lower" a^1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b c d] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.06) (alignment-distances . (11.94)))
    \change Staff = "upper" e_5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e_5 c_4 \change Staff = "lower" b a] g[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a b c] |  % 24
  \noBreak
    d[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d^5 b^4 a g] f[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g a b] |  % 25
  \noBreak
    c[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^5 a^4 g f] e[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g a] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.13) (alignment-distances . (11.19)))
    b[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^5 g^4 f e] d[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f g] |  % 27
  \noBreak
    a[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^5 f^4 e d] c[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c f^4 e d] |  % 28
  }
  \noBreak
  \partial 2
  c2 |  % 29
  \bar "|."
}

leftXXII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_3 d_4 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 c_5 e_4 f_3 g_2] a_1[ f_3 g_2 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 a_1 g_2 f_3 e_4] |  % 1
    d_5[ f_3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d_5 f_4 g_3 a_2] b_1[ g_3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b_1 a g f] |  % 2
    e_5[ g_3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_5 g_4 a_3 b] c_1[ a_3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c_1 b a g] |  % 3
    f_5[ a_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_5 a_4 b_3 c] d_1[ b_3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c b a] |  % 4
    g_5[ b_3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g_5 b_4 c d] e_1[ c_3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d c b] |  % 5
    a_5[ c_3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a_5 c_4 d e] f^1[ d^3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^1 e d c] |  % 6
    b^5[ d^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^5 d^4 e f] g^1[ e^3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f e d] |  % 7
    c^5[ e^3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c^5 e^4 f g] a[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g f e] |  % 8
    d^5[ f^3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^5 f^4 g a] b[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a g f] |  % 9
    e^5[ g^3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^5 g^4 a b] c[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b a g] |  % 10
    f^5[ a^3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^5 a^4 b c] d[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c b a] |  % 11
    g^5[ b^3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^5 b^4 c d] e[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d c b] |  % 12
    a^5[ c^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^5 c^4 d e] f[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e d c] |  % 13
    b^5[ d^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^5 d^4 e f] g[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f e d] |  % 14
    g^1[ e^3 f^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 g^1 e^2 d^3 c^4] b^5[ d^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^5 c^4 d^3 e^2] |  % 15
    f^1[ d^3 e^2 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 f^1 d^2 c^3 b^4] a^5[ c^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^5 b c d] |  % 16
    e^1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e^1 c^2 b^3 a^4] g^5[ b^3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^5 a b c] |  % 17
    d^1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d^1 b^2 a^3 g^4] f^5[ a^3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^5 g a b] |  % 18
    c^1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^1 a^2 g f] e^5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^5 f g a] |  % 19
    b^1[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^1 g^2 f e] d^5[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^5 e f g] |  % 20
    a^1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^1 f^2 e d] c^5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c^5 d e f] |  % 21
    g^1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^1 e^2 d c] \stemUp b_5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c d e] |  % 22
    \stemDown f^1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^1 d^2 c b] a_5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b c d] |  % 23
    e_1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e_1 c_2 b a] g_5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a b c] |  % 24
    d[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d_1 b_2 a g] f[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g a b] |  % 25
    c[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c_1 a_2 g f] e[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g a] |  % 26
    b[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b_1 g_2 f e] d[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f g] |  % 27
    a[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a_1 f_2 e d] c[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c f_2 e d] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "22."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.16) (minimum-distance . 12.16) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXII
      }
    >>
    \new Staff = "lower" <<
      \new Voice { \clef bass \key c \major \time 4/4 \leftXXII }
      \new Voice { s1*11 s1_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.05 . -4.1) \fontsize #-1 \override #'(line-width . 108.2) \justify-line { "Practise" "the" "exercises" "of" "this" "Second" "Part" "as" "we" "directed" "for" "Part" "I" "(top" "of" "p." "4);" "thus," "in" "playing" "through" "the" } _\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.05 . -6.35) \fontsize #-1 \line { "exercises," "stop" "only" "on" "the" "last" "notes" "on" "pp." "24," "29," "33," "37," "41," "44," "46," "and" "49." } }
    >>
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 23 -----

rightXXIII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.38) (alignment-distances . (10.06)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 e^3 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 c^1 d e d] c^1[ a'^5 g^4 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 e^2 f^3 g^4 f^3] |  % 1
  \noBreak
    d^1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^1 e f e] d^1[ b'^5 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^2 g a g] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.52) (alignment-distances . (12.76)))
    e^1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^1 f g f] e^1[ c'^5 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] |  % 3
  \noBreak
    f^1[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] f^1[ d'^5 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] |  % 4
  \noBreak
    g^1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] g^1[ e'^5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.18) (alignment-distances . (11.48)))
    a^1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] a^1[ \change Staff = "upper" f'^5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 6
  \noBreak
    b_1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] b_1[ g'_5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] |  % 7
  \noBreak
    c_1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] c_1[ a'_5 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g f] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.49) (alignment-distances . (10.94)))
    d_1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] d_1[ b'_5 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] |  % 9
  \noBreak
    e_1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g f] e_1[ c'_5 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] |  % 10
  \noBreak
    f_1[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] f_1[ d'_5 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.31) (alignment-distances . (11.88)))
    g_1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] \stemDown g^1[ e'^5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] |  % 12
  \noBreak
    a^1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] a^1[ f'^5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 13
  \noBreak
    b^1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] b^1[ g'^5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.57) (alignment-distances . (12.88)))
    g^5[ f^4 e^3 \set stemRightBeamCount = 1 f^4 \set stemLeftBeamCount = 1 g^5 f e f] g^5[ b,^1 c^2 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 e^4 d^3 c^2 d^3] |  % 15
  \noBreak
    f^5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] f^5[ a,^1 b^2 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 d^4 c^3 b^2 c^3] |  % 16
  \noBreak
    e^5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] e^5[ g,^1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.21) (alignment-distances . (12.09)))
    d^5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] \stemUp d_5[ f,_1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] |  % 18
  \noBreak
    c_5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] c_5[ e,_1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] |  % 19
  \noBreak
    b_5[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] b_5[ d,_1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.56) (alignment-distances . (12.41)))
    a_5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] a_5[ c,_1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] |  % 21
  \noBreak
    g_5[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] g_5[ b,_1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] |  % 22
  \noBreak
    f_5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] f^5[ \change Staff = "lower" a,^1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.73) (alignment-distances . (12.20)))
    \change Staff = "upper" e_5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] e^5[ \change Staff = "lower" g,^1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] |  % 24
  \noBreak
    d^5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] d^5[ f,^1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] |  % 25
  \noBreak
    c^5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] c^5[ e,^1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.81) (alignment-distances . (11.61)))
    b^5[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] b^5[ d,^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 27
  \noBreak
    a^5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] a^5[ c,^1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] |  % 28
  }
  \noBreak
  \partial 2
  c2^1 |  % 29
  \bar "|."
}

leftXXIII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ d_4 e_3 \set stemRightBeamCount = 1 d_4 \set stemLeftBeamCount = 1 c_5 d e d] c_5[ a'_1 g_2 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 e_4 f_3 g_2 f_3] |  % 1
    d_5[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_5 e f e] d_5[ b'_1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_4 g a g] |  % 2
    e_5[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_5 f g f] e_5[ c'_1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] |  % 3
    f_5[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] f_5[ d'_1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] |  % 4
    g_5[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] g_5[ e'_1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] |  % 5
    a_5[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] a_5[ f'_1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 6
    \stemUp b_5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] \stemDown b^5[ g'^1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] |  % 7
    c^5[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] c^5[ a'^1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g f] |  % 8
    d^5[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] d^5[ b'^1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] |  % 9
    e^5[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g f] e^5[ c' b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] |  % 10
    f^5[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] f^5[ d'^1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] |  % 11
    g^5[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] g^5[ e'^1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] |  % 12
    a^5[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] a^5[ f'^1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 13
    b^5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] b^5[ g'^1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] |  % 14
    g^1[ f^2 e^3 \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 g^1 f e f] g^1[ b,^5 c^4 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 e^2 d^3 c^4 d^3] |  % 15
    f^1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] f^1[ a,^5 b^4 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 d^2 c^3 b^4 c^3] |  % 16
    e^1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] e^1[ g,^5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] |  % 17
    d^1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] d^1[ f,^5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] |  % 18
    c^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] c^1[ e,^5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] |  % 19
    b^1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] b^1[ d,^5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 20
    a^1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] a^1[ c,^5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] |  % 21
    g^1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] g^1[ b,^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] |  % 22
    f^1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] f_1[ a,_5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] |  % 23
    e^1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] e_1[ g, a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] |  % 24
    d_1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] d_1[ f,_5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] |  % 25
    c_1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] c_1[ e,_5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] |  % 26
    b_1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] b_1[ d,_5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 27
    a_1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] a_1[ c,_5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] |  % 28
  }
  c2-\tweak extra-offset #'(0.35 . 0) _5 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "23."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.23) (minimum-distance . 12.23) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXIII
      }
      \new Voice { s1^"(3-4-5)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXIII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 24 -----

rightXXIV = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.42) (alignment-distances . (11.83)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp e16^3[ d^2 e^3 \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 e^3 d e c] e^3[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a'^5 f^3 g^4 e^2] |  % 1
  \noBreak
    f^3[ e^2 f^3 \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 f e f d] f[ <e e> f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b'^5 g^3 a^4 f^2] |  % 2: notehead under a black patch, taken from the other hand an octave below, read from the scan by eye
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.36) (alignment-distances . (12.68)))
    g^3[ f^2 g^3 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 g f g e] g[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c'^5 a^3 b^4 g^2] |  % 3
  \noBreak
    a^3[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g a f] a[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d'^5 b^3 c^4 a^2] |  % 4
  \noBreak
    b^3[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a b g] b[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e'^5 c d b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.88) (alignment-distances . (11.78)))
    c^3[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b c a] c[ b c \set stemRightBeamCount = 1 a \change Staff = "upper" \set stemLeftBeamCount = 1 f'_5 d e c] |  % 6
  \noBreak
    d_3[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c d b] d[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g'_5 e f d] |  % 7
  \noBreak
    e_3[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d e c] e[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a'_5 f g e] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.30) (alignment-distances . (11.06)))
    f_3[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e f d] f[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b'_5 g a f] |  % 9
  \noBreak
    g_3[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f g e] g[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c'_5 a b g] |  % 10
  \noBreak
    a_3[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g a f] a[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d'_5 b c a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.93) (alignment-distances . (11.76)))
    b_3[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a b g] \stemDown b[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e'^5 c d b] |  % 12
  \noBreak
    c^3[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b c a] c[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f'^5 d e c] |  % 13
  \noBreak
    d^3[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c d b] d[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g'^5 e f d] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.47) (alignment-distances . (12.69)))
    e^3[ g^5 f^4 \set stemRightBeamCount = 1 g^5 \set stemLeftBeamCount = 1 e g f g] e[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b,^1 d^3 c^2 e^4] |  % 15
  \noBreak
    d^3[ f^5 e^4 \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 d f e f] d[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a,^1 c^3 b^2 d^4] |  % 16
  \noBreak
    c^3[ e^5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e d e] c[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g,^1 b^3 a^2 c^4] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.30) (alignment-distances . (12.14)))
    b^3[ d^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d c d] \stemUp b[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f,_1 a_3 g b] |  % 18
  \noBreak
    a_3[ c_5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c b c] a[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e,_1 g_3 f a] |  % 19
  \noBreak
    g_3[ b_5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b a b] g[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d,_1 f_3 e g] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.53) (alignment-distances . (12.33)))
    f_3[ a_5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a g a] f[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c,_1 e_3 d f] |  % 21
  \noBreak
    e_3[ g_5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g f g] e[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b,_1 d_3 c e] |  % 22
  \noBreak
    d_3[ f_5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d f e f] d[ f e \set stemRightBeamCount = 1 f \change Staff = "lower" \set stemLeftBeamCount = 1 a,^1 c^3 b d] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.83) (alignment-distances . (12.09)))
    \change Staff = "upper" c_3[ e_5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e d e] c[ e d \set stemRightBeamCount = 1 e \change Staff = "lower" \set stemLeftBeamCount = 1 g,^1 b^3 a c] |  % 24
  \noBreak
    b^3[ d^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d c d] b[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f,^1 a^3 g b] |  % 25
  \noBreak
    a^3[ c^5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c b c] a[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e,^1 g^3 f a] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.89) (alignment-distances . (11.99)))
    g^3[ b^5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b a b] g[ b a b d,^1 f^3 e g] |  % 27: notehead under a black patch, taken from the other hand an octave below, read from the scan by eye
  \noBreak
    f^3[ a^5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a g a] f[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c,^1 e^3 d f] |  % 28
  }
  \noBreak
  \partial 2
  c2^1 |  % 29
  \bar "|."
}

leftXXIV = \relative c, {
  \repeat volta 2 {
    \stemDown e16_3[ d_4 e_3 \set stemRightBeamCount = 1 c_5 \set stemLeftBeamCount = 1 e_3 d e c] e_3[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a'_1 f_3 g_2 e_4] |  % 1
    f_3[ e_4 f_3 \set stemRightBeamCount = 1 d_5 \set stemLeftBeamCount = 1 f e f d] f[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b'_1 g_3 a_2 f_4] |  % 2
    g_3[ f_4 g_3 \set stemRightBeamCount = 1 e_5 \set stemLeftBeamCount = 1 g f g e] g[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c'_1 a_3 b_2 g_4] |  % 3
    a_3[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g a f] a[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d'_1 b_3 c_2 a_4] |  % 4
    b_3[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a b g] b[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e'_1 c d b] |  % 5
    c_3[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b c a] c[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f'_1 d e c] |  % 6
    \stemUp d_3[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c d b] d[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g'_1 e f d] |  % 7
    \stemDown e^3[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d e c] e[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a'^1 f g e] |  % 8
    f^3[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e f d] f[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b'^1 g a f] |  % 9
    g^3[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f g e] g[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c'^1 a b g] |  % 10
    a^3[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g a f] a[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d'^1 b c a] |  % 11
    b^3[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a b g] b[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e'^1 c d b] |  % 12
    c^3[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b c a] c[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f'^1 d e c] |  % 13
    d^3[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c d b] d[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g'^1 e f d] |  % 14
    e^3[ g^1 f^2 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 e g f g] e[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b,^5 d^3 c^4 e^2] |  % 15
    d^3[ f^1 e^2 \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 d f e f] d[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a,^5 c^3 b^4 d^2] |  % 16
    c^3[ e^1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e d e] c[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g,^5 b^3 a^4 c^2] |  % 17
    b^3[ d^1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d c d] b[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f,^5 a^3 g b] |  % 18
    a^3[ c^1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c b c] a[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e,^5 g^3 f a] |  % 19
    g^3[ b^1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b a b] g[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d,^5 f^3 e g] |  % 20
    f^3[ a^1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a g a] f[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c,^5 e^3 d f] |  % 21
    e^3[ g^1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g f g] e[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b,^5 d^3 c e] |  % 22
    d^3[ f^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d f e f] d[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a,_5 c_3 b d] |  % 23
    c^3[ e^1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e d e] c[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g,_5 b_3 a c] |  % 24
    b_3[ d_1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d c d] b[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f,_5 a_3 g b] |  % 25
    a_3[ c_1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c b c] a[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e,_5 g_3 f a] |  % 26
    g_3[ b_1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b a b] g[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d,_5 f_3 e g] |  % 27
    f_3[ a_1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a g a] f[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c,_5 e_3 d f] |  % 28
  }
  c2-\tweak extra-offset #'(0.35 . 0) _5 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "24."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.22) (minimum-distance . 12.22) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXIV
      }
      \new Voice { s1^"(3-4-5)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXIV
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 25 -----

rightXXV = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.07) (alignment-distances . (12.61)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 e^3 \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 d^2 e f d] e^3[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^3 g^5 f^4 e^3] |  % 1
  \noBreak
    d^1[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^2 f g e] f^3[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^3 a^5 g^4 f^3] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.31) (alignment-distances . (12.45)))
    e^1[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^2 g a f] g^3[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b^5 a^4 g^3] |  % 3
  \noBreak
    f^1[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g^2 a b g] a^3[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c^5 b^4 a^3] |  % 4
  \noBreak
    g^1[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a^2 b c a] b^3[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c^4 b^3] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.16) (alignment-distances . (10.84)))
    a^1[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b^2 c d b] \change Staff = "upper" c_3[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d_4 c_3] |  % 6
  \noBreak
    b_1[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c_2 d e c] d_3[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e_4 d_3] |  % 7
  \noBreak
    c_1[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e f d] e[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g f_4 e_3] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.74) (alignment-distances . (10.92)))
    d_1[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f g e] f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a g_4 f_3] |  % 9
  \noBreak
    e_1[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g a f] g[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a_4 g_3] |  % 10
  \noBreak
    f_1[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a b g] a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b_4 a_3] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.29) (alignment-distances . (12.02)))
    g_1[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b c a] \stemDown b[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c^4 b^3] |  % 12
  \noBreak
    a^1[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c d b] c[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d^4 c^3] |  % 13
  \noBreak
    b^1[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d e c] d[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e^3 d^2] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.22) (alignment-distances . (12.64)))
    g^5[ f^4 e^3 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e d f^4] e[ d c \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 d^2 c^1 d^3 e^4] |  % 15
  \noBreak
    f^5[ e d \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 e d c e^4] d[ c b \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 c b^1 c^3 d^4] |  % 16
  \noBreak
    e^5[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c b d^4] c[ b a \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 b a^1 b^3 c^4] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.18) (alignment-distances . (12.18)))
    d^5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b a c] \stemUp b[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g_1 a_3 b_4] |  % 18
  \noBreak
    c_5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a g b_4] a[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f_1 g_3 a_4] |  % 19
  \noBreak
    b_5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g f a] g[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e f_3 g_4] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.29) (alignment-distances . (12.22)))
    a_5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e g] f[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d e_3 f_4] |  % 21
  \noBreak
    g_5[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e d f] e[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c d_3 e_4] |  % 22
  \noBreak
    f_5[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d c e] d[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b c_3 d_4] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.45) (alignment-distances . (12.11)))
    e_5[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c b d] \change Staff = "lower" c[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a b^3 c^4] |  % 24
  \noBreak
    d^5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b a c] b[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g a^3 b^4] |  % 25
  \noBreak
    c^5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a g b] a[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f g^3 a^4] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.47) (alignment-distances . (11.58)))
    b^5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g f a] g[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e f^3 g^4] |  % 27
  \noBreak
    a^5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e g] f[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d e^3 f^4] |  % 28
  }
  \noBreak
  \partial 2
  c2^1 |  % 29
  \bar "|."
}

leftXXV = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ d_4 e_3 \set stemRightBeamCount = 1 c_5 \set stemLeftBeamCount = 1 d_4 e f d] e_3[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_3 g_1 f_3 e_4] |  % 1
    d_5[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e_4 f g e] f_3[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_3 a_1 g_3 f_4] |  % 2
    e_5[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f_4 g a f] g_3[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b_1 a_3 g_4] |  % 3
    f_5[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g_4 a b g] a_3[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c_1 b_3 a_4] |  % 4
    g_5[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_4 b c a] b_3[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c_3 b_4] |  % 5
    a_5[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c d b] c^3[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d^3 c^4] |  % 6
    b^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^4 d e c] d^3[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e^3 d^4] |  % 7
    c^5[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e f d] e[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g f^3 e^4] |  % 8
    d^5[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f g e] f[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a g^3 f^4] |  % 9
    e^5[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g a f] g[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a^3 g^4] |  % 10
    f^5[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a b g] a[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b^3 a^4] |  % 11
    g^5[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b c a] b[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c^3 b^4] |  % 12
    a^5[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c d b] c[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d^3 c^4] |  % 13
    b^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d e c] d[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e^3 d^4] |  % 14
    g^1[ f^2 e^3 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e d f^2] e[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^4 c^5 d^4 e^3] |  % 15
    f^1[ e d \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 e d c e^2] d[ c b \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 c b^5 c^4 d^3] |  % 16
    e^1[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c b d^2] c[ b a \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 b a^5 b^4 c^3] |  % 17
    d^1[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b a c^2] b[ a g \set stemRightBeamCount = 1 b^3 \set stemLeftBeamCount = 1 a g^5 a^4 b^3] |  % 18
    c^1[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a g b^2] a[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f^5 g^4 a^3] |  % 19
    b^1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g f a] g[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e f g] |  % 20
    a^1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e g] f[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d e f] |  % 21
    g^1[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e d f] e[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c d e] |  % 22
    f^1[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d c e] \stemUp d[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b c d] |  % 23
    \stemDown e^1[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c b d] c[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a b c] |  % 24
    d[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b a c] b[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g a b] |  % 25
    c[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a g b] a[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f g a] |  % 26
    b_1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g f a] g[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e f g] |  % 27
    a_1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e g] f[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d e_3 f_2] |  % 28
  }
  c2-\tweak extra-offset #'(0.35 . 0) _5 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "25."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 12.20) (minimum-distance . 12.20) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXV
      }
      \new Voice { s1^"(1-2-3-4-5)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXV
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 26 -----

rightXXVI = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.27) (alignment-distances . (11.43)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp e16^3[ f^4 g^5 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 d^2 e^3 f^4 d^2] c^1[ d^2 e^3 \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 a'^5 g^4 a^5 g^4] |  % 1
  \noBreak
    f^3[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^2 f g e] d^1[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b'^5 a b a] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.53) (alignment-distances . (12.02)))
    g^3[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^2 g a f] e^1[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c'^5 b c b] |  % 3
  \noBreak
    a^3[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^2 a b g] f^1[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d'^5 c d c] |  % 4
  \noBreak
    b^3[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^2 b c a] g^1[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e'^5 d e d] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.84) (alignment-distances . (11.96)))
    c^3[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^2 c d b] a^1[ b c \set stemRightBeamCount = 1 a \change Staff = "upper" \set stemLeftBeamCount = 1 f'_5 e f e] |  % 6
  \noBreak
    d_3[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_2 d e c] b_1[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g'_5 f g f] |  % 7
  \noBreak
    e_3[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_2 e f d] c_1[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a'_5 g a g] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.16) (alignment-distances . (10.26)))
    f_3[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_2 f g e] d_1[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b'_5 a b a] |  % 9
  \noBreak
    g_3[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_2 g a f] e_1[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c'_5 b c b] |  % 10
  \noBreak
    a_3[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_2 a b g] f_1[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d'_5 c d c] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.47) (alignment-distances . (11.34)))
    \stemDown b^3[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^2 b c a] g^1[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e' d e d] |  % 12
  \noBreak
    c^3[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d b] a^1[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f' e f e] |  % 13
  \noBreak
    d^3[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e c] b^1[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g' f g f] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.33) (alignment-distances . (11.50)))
    g^5[ e^3 f^4 \set stemRightBeamCount = 1 g^5 \set stemLeftBeamCount = 1 f^4 d^2 e f] e^3[ c^1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^2 c^1 d c] |  % 15
  \noBreak
    f^5[ d^3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^4 c^2 d e] d^3[ b^1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^2 b^1 c b] |  % 16
  \noBreak
    e^5[ c^3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^4 b^2 c d] c^3[ a^1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^2 a^1 b a] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.03) (alignment-distances . (11.77)))
    d^5[ b^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^4 a^2 b c] \stemUp b_3[ g_1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_2 g_1 a g] |  % 18
  \noBreak
    c_5[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_4 g a b] a_3[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_2 f g f] |  % 19
  \noBreak
    b_5[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_4 f g a] g_3[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_2 e f e] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.69) (alignment-distances . (11.78)))
    a_5[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_4 e f g] f_3[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_2 d e d] |  % 21
  \noBreak
    g_5[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_4 d e f] e_3[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_2 c d c] |  % 22
  \noBreak
    f_5[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_4 c d e] d_3[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_2 b c b] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.41) (alignment-distances . (12.13)))
    e_5[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_4 b c d] \change Staff = "lower" c^3[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^2 a b a] |  % 24
  \noBreak
    d^5[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^4 a b c] b^3[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^2 g a g] |  % 25
  \noBreak
    c^5[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^4 g a b] a^3[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^2 f g f] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.85) (alignment-distances . (11.39)))
    b^5[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^4 f g a] g^3[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^2 e f e] |  % 27
  \noBreak
    a^5[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^4 e f g] f^3[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^2 d e^3 d^2] |  % 28
  }
  \noBreak
  \partial 2
  c2^1 |  % 29
  \bar "|."
}

leftXXVI = \relative c, {
  \repeat volta 2 {
    \stemDown e16_3[ f_2 g_1 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 d_4 e_3 f_2 d_4] c_5[ d_4 e_3 \set stemRightBeamCount = 1 c_5 \set stemLeftBeamCount = 1 a'_1 g_2 a_1 g_2] |  % 1
    f_3[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_4 f g e] d_5[ e_4 f_3 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b'_1 a b a] |  % 2
    g_3[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_4 g a f] e_5[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c'_1 b c b] |  % 3
    a_3[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_4 a b g] f_5[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d'_1 c d c] |  % 4
    b_3[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_4 b c a] g_5[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e'_1 d e d] |  % 5
    c_3[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_4 c d b] a_5[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f'_1 e f e] |  % 6
    d^3[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^4 d e c] b^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g'^1 f g f] |  % 7
    e^3[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^4 e f d] c^5[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a'^1 g a g] |  % 8
    f^3[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^4 f g e] d^5[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b'^1 a b a] |  % 9
    g^3[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^4 g a f] e^5[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c'^1 b c b] |  % 10
    a^3[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^4 a b g] f^5[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d'^1 c d c] |  % 11
    b^3[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^4 b c a] g^5[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e' d e d] |  % 12
    c^3[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d b] a^5[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f' e f e] |  % 13
    d^3[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e c] b^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g' f g f] |  % 14
    g^1[ e^3 f^2 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 f^2 d^4 e^3 f^2] e^3[ c^5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^4 c^5 d c] |  % 15
    f^1[ d^3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^2 c^4 d e] d^3[ b^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^4 b^5 c b] |  % 16
    e^1[ c^3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^2 b^4 c d] c^3[ a^5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^4 a^5 b a] |  % 17
    d^1[ b^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^2 a^4 b c] b^3[ g^5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^4 g^5 a g] |  % 18
    c^1[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^2 g a b] a^3[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^4 f g f] |  % 19
    b^1[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^2 f g a] g^3[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^4 e f e] |  % 20
    a^1[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^2 e f g] f^3[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^4 d e d] |  % 21
    g^1[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^2 d e f] e^3[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^4 c d c] |  % 22
    f^1[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^2 c d e] \stemUp d_3[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_4 b c b] |  % 23
    \stemDown e^1[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^2 b c d] c_3[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_4 a b a] |  % 24
    d_1[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_2 a b c] b_3[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_4 g a g] |  % 25
    c_1[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_2 g a b] a_3[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_4 f g f] |  % 26
    b_1[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_2 f g a] g_3[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_4 e f e] |  % 27
    a_1[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_2 e f g] f_3[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_4 d e_3 d_4] |  % 28
  }
  c2-\tweak extra-offset #'(0.35 . 0) _5 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "26."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.78) (minimum-distance . 11.78) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXVI
      }
      \new Voice { s1^"(1-2-3-4-5)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXVI
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 27 -----
\euterpes-space "7.1"
\markup \line { \hspace #2 \line { "(1-2-3-4-5):" "Prepares" "the" \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "and" \concat { "5" \raise #0.7 \fontsize #-4 \underline "th" } "fingers" "for" "the" "trill" "given" "further" "on." } }
\noPageBreak

rightXXVII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.62) (alignment-distances . (11.64)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp e16^3[ f^4 d^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 c^1 e^2 f^3 g^4] a^5[ g^4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a^5 g^4 f^3 e^2] |  % 1
  \noBreak
    f^3[ g^4 e^2 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 d^1 f^2 g a] b^5[ a^4 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b^5 a g f] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.58) (alignment-distances . (12.19)))
    g^3[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^1 g^2 a b] c^5[ b^4 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 3
  \noBreak
    a^3[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^1 a^2 b c] d^5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 4
  \noBreak
    b^3[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^1 b^2 c d] e^5[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.77) (alignment-distances . (12.24)))
    c^3[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^1 c^2 d e] \change Staff = "upper" f_5[ e_4 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 6
  \noBreak
    d_3[ e c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b_1 d_2 e f] g_5[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 7
  \noBreak
    e_3[ f d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c_1 e_2 f g] a_5[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f e] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.49) (alignment-distances . (10.88)))
    f_3[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d_1 f_2 g a] b_5[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f] |  % 9
  \noBreak
    g_3[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_1 g_2 a b] c_5[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 10
  \noBreak
    a_3[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_1 a_2 b c] \stemDown d^5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.99) (alignment-distances . (11.44)))
    b^3[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^1 b^2 c d] e^5[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 12
  \noBreak
    c^3[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^1 c^2 d e] f^5[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 13
  \noBreak
    d^3[ e c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^1 d^2 e f] g^5[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.63) (alignment-distances . (12.41)))
    g^5[ f^4 g^5 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 f^5 e^4 d^3 c^2] b^1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 15
  \noBreak
    f^5[ e^4 f^5 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 e^5 d^4 c b] a^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 16
  \noBreak
    e^5[ d e \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 d^5 c^4 b a] \stemUp g_1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.33) (alignment-distances . (11.58)))
    \stemDown d^5[ c d \set stemRightBeamCount = 1 b^3 \set stemLeftBeamCount = 1 c^5 b^4 a g] \stemUp f_1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 18
  \noBreak
    c_5[ b c \set stemRightBeamCount = 1 a_3 \set stemLeftBeamCount = 1 b_5 a_4 g f] e_1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 19
  \noBreak
    b_5[ a b \set stemRightBeamCount = 1 g_3 \set stemLeftBeamCount = 1 a_5 g_4 f e] d_1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.84) (alignment-distances . (11.66)))
    a_5[ g a \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 g_5 f_4 e d] c_1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 21
  \noBreak
    g_5[ f g \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 f_5 e d c] b_1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 22
  \noBreak
    f_5[ e f \set stemRightBeamCount = 1 d_3 \set stemLeftBeamCount = 1 e_5 d c b] \change Staff = "lower" a^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.85) (alignment-distances . (12.35)))
    e^5[ d e \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 d^5 c b a] g^1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 24
  \noBreak
    d^5[ c d \set stemRightBeamCount = 1 b^3 \set stemLeftBeamCount = 1 c^5 b a g] f^1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 25
  \noBreak
    c^5[ b c \set stemRightBeamCount = 1 a^3 \set stemLeftBeamCount = 1 b^5 a g f] e^1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.83) (alignment-distances . (11.79)))
    b^5[ a b \set stemRightBeamCount = 1 g^3 \set stemLeftBeamCount = 1 a^5 g f e] d^1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 27
  \noBreak
    a^5[ g a \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 g^5 f e d] c^1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 28
  }
  \noBreak
  \partial 2
  c2 |  % 29
  \bar "|."
}

leftXXVII = \relative c, {
  \repeat volta 2 {
    \stemDown e16_3[ f_2 d_4 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 c_5 e_4 f_3 g_2] a_1[ g_2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_1 g_2 f_3 e_4] |  % 1
    f_3[ g_2 e_4 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 d_5 f_4 g_3 a_2] b_1[ a_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_1 a g f] |  % 2
    g_3[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_5 g_4 a b] c_1[ b_2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 3
    a_3[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_5 a_4 b c] d_1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 4
    b_3[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g_5 b_4 c d] e_1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 5
    c_3[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a_5 c_4 d e] f_1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 6
    d^3[ e c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^5 d^4 e f] g^1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 7
    e^3[ f d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c^5 e^4 f g] a^1[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f e] |  % 8
    f^3[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^5 f^4 g a] b^1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f] |  % 9
    g^3[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^5 g^4 a b] c^1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 10
    a^3[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^5 a^4 b c] d^1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 11
    b^3[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^5 b^4 c d] e^1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 12
    c^3[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^5 c^4 d e] f^1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 13
    d^3[ e c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^5 d^4 e f] g^1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 14
    g^1[ f^2 g^1 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 f^1 e^2 d^3 c^4] b^5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 15
    f^1[ e^2 f^1 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 e^1 d^2 c b] a^5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 16
    e^1[ d e \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 d^1 c^2 b a] g^5[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 17
    d^1[ c d \set stemRightBeamCount = 1 b^3 \set stemLeftBeamCount = 1 c^1 b^2 a g] f^5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 18
    c^1[ b c \set stemRightBeamCount = 1 a^3 \set stemLeftBeamCount = 1 b^1 a^2 g f] e^5[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 19
    b^1[ a b \set stemRightBeamCount = 1 g^3 \set stemLeftBeamCount = 1 a^1 g^2 f e] d^5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 20
    a^1[ g a \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 g^1 f e d] c^5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 21
    g^1[ f g \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 f^1 e d c] \stemUp b_5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 22
    \stemDown f^1[ e f \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 e^1 d c b] a_5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 23
    e_1[ d e \set stemRightBeamCount = 1 c_3 \set stemLeftBeamCount = 1 d_1 c b a] g_5[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 24
    d_1[ c d \set stemRightBeamCount = 1 b_3 \set stemLeftBeamCount = 1 c_1 b a g] f_5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 25
    c_1[ b c \set stemRightBeamCount = 1 a_3 \set stemLeftBeamCount = 1 b_1 a g f] e_5[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 26
    b_1[ a b \set stemRightBeamCount = 1 g_3 \set stemLeftBeamCount = 1 a_1 g f e] d_5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 27
    a_1[ g a \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 g_1 f e d] c_5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "27."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.82) (minimum-distance . 11.82) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXVII
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXVII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 28 -----

rightXXVIII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.10) (alignment-distances . (11.45)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^3 d^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 c^1 e d e] c^1[ a'^5 g^4 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 f^3 g^4 e^2 f^3] |  % 1
  \noBreak
    d^1[ f^3 e^2 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 d^1 f e f] d^1[ b'^5 a^4 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 g^3 a^4 f^2 g^3] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.55) (alignment-distances . (13.44)))
    e^1[ g^3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^1 g f g] e^1[ c'^5 b^4 \set stemRightBeamCount = 1 c^5 \set stemLeftBeamCount = 1 a^3 b^4 g^2 a^3] |  % 3
  \noBreak
    f^1[ a^3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a g a] f^1[ d'^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^3 c^4 a^2 b^3] |  % 4
  \noBreak
    g^1[ b^3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b a b] g^1[ e'^5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.80) (alignment-distances . (12.21)))
    a^1[ c^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c b c] a^1[ \change Staff = "upper" f'^5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 6
  \noBreak
    b_1[ d_3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d c d] b_1[ g'_5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 7
  \noBreak
    c_1[ e_3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e d e] c_1[ a'_5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.09) (alignment-distances . (10.92)))
    d_1[ f_3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d f e f] d_1[ b'_5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 9
  \noBreak
    e_1[ g_3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g f g] e_1[ c'_5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 10
  \noBreak
    f_1[ a_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a g a] f_1[ d'_5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.42) (alignment-distances . (11.68)))
    g_1[ b_3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b a b] \stemDown g^1[ e'^5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 12
  \noBreak
    a^1[ c^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c b c] a^1[ f'^5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 13
  \noBreak
    b^1[ d^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d c d] b^1[ g'^5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.04) (alignment-distances . (12.26)))
    g^5[ e^3 f^4 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 g^5 e f e] g^5[ b,^1 c^2 \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 d^3 c^2 e^4 d^3] |  % 15
  \noBreak
    f^5[ d^3 e^4 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 f^5 d e d] f^5[ a,^1 b^2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^3 b d^4 c] |  % 16
  \noBreak
    e^5[ c^3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c d c] e^5[ g,^1 a^2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^3 a c^4 b] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.20) (alignment-distances . (11.71)))
    d^5[ b^3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d b c b] \stemUp d_5[ f,_1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g b a] |  % 18
  \noBreak
    c_5[ a_3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a b a] c_5[ e,_1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 19
  \noBreak
    b_5[ g_3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g a g] b[ d, e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.14) (alignment-distances . (11.60)))
    a_5[ f_3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f g f] a_5[ c,_1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 21
  \noBreak
    g_5[ e_3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g e f e] g_5[ b,_1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c e d] |  % 22
  \noBreak
    f_5[ d_3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f d e d] f_5[ a,_1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b d c] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.60) (alignment-distances . (12.02)))
    e_5[ c_3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c d c] e^5[ \change Staff = "lower" g,^1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a c b] |  % 24
  \noBreak
    d^5[ b^3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d b c b] d^5[ f,^1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g b a] |  % 25
  \noBreak
    c^5[ a^3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a b a] c^5[ e,^1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.32) (alignment-distances . (11.88)))
    b^5[ g^3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g a g] b^5[ d,^1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 27
  \noBreak
    a^5[ f^3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f g f] a^5[ c,^1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 28
  }
  \noBreak
  \partial 2
  c2 |  % 29
  \bar "|."
}

leftXXVIII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_3 d_4 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 c_5 e d e] c_5[ a'_1 g_2 \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 f_3 g_2 e_4 f_3] |  % 1
    d_5[ f_3 e_4 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 d_5 f e f] d_5[ b'_1 a_2 \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 g_3 a_2 f_4 g_3] |  % 2
    e_5[ g_3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_5 g f g] e[ c'_1 b_2 \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 a_3 b_2 g_4 a_3] |  % 3
    f_5[ a_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a g a] f[ d'_1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b_3 c_2 a_4 b_3] |  % 4
    g_5[ b_3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b a b] g_5[ e'_1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 5
    a_5[ c_3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c b c] a_5[ f'_1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 6
    \stemUp b_5[ d_3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d c d] \stemDown b^5[ g'^1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 7
    c^5[ e^3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e d e] c^5[ a'^1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 8
    d^5[ f^3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d f e f] d^5[ b'^1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 9
    e^5[ g^3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g f g] e^5[ c'^1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 10
    f^5[ a^3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a g a] f^5[ d'^1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 11
    g^5[ b^3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b a b] g^5[ e'^1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 12
    a^5[ c^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c b c] a^5[ f'^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 13
    b^5[ d^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d c d] b^5[ g'^1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 14
    g^1[ e^3 f^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 g^1 e f e] g^1[ b,^5 c^4 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 d^3 c^4 e^2 d^3] |  % 15
    f^1[ d^3 e^2 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 f^1 d e d] f^1[ a,^5 b^4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^3 b d^2 c] |  % 16
    e^1[ c^3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c d c] e^1[ g,^5 a^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^3 a c^2 b] |  % 17
    d^1[ b^3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d b c b] d^1[ f,^5 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g b a] |  % 18
    c^1[ a^3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a b a] c^1[ e,^5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 19
    b^1[ g^3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g a g] b^1[ d,^5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 20
    a^1[ f^3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f g f] a^1[ c,^5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 21
    g^1[ e^3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g e f e] g^1[ b,^5 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c e d] |  % 22
    f^1[ d^3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f d e d] \stemUp f_1[ a,_5 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b d c] |  % 23
    \stemDown e^1[ c^3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c d c] e_1[ g,_5 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a c b] |  % 24
    d_1[ b_3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d b c b] d_1[ f,_5 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g b a] |  % 25
    c_1[ a_3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a b a] c_1[ e,_5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 26
    b_1[ g_3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g a g] b_1[ d,_5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 27
    a_1[ f_3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f g f] a_1[ c,_5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "28."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.91) (minimum-distance . 11.91) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXVIII
      }
      \new Voice { s1^"(3-4-5)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXVIII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 29 -----
\euterpes-space "8.2"
\markup \line { \hspace #2 \line { "(1-2-3-4-5)" "Preparation" "for" "the" "Trill," "for" "all" "five" "fingers." } }
\noPageBreak

rightXXIX = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.24) (alignment-distances . (10.64)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 c^1 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 d^2 e^3 d^2 f^4] e^3[ f e^3 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^4 g^5 f g] |  % 1
  \noBreak
    d^1[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^2 f e g] f^3[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^4 a^5 g a] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.92) (alignment-distances . (12.56)))
    e^1[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^2 g f a] g^3[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^4 b^5 a b] |  % 3
  \noBreak
    f^1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^2 a g b] a^3[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^4 c^5 b c] |  % 4
  \noBreak
    g^1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^2 b a c] b^3[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^4 d^5 c d] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.23) (alignment-distances . (12.55)))
    a^1[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^2 c b d] \change Staff = "upper" c_3[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_4 e_5 d e] |  % 6
  \noBreak
    b_1[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_2 d c e] d_3[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_4 f_5 e f] |  % 7
  \noBreak
    c_1[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_2 e d f] e_3[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_4 g_5 f g] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.53) (alignment-distances . (11.33)))
    d_1[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_2 f e g] f_3[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_4 a_5 g a] |  % 9
  \noBreak
    e_1[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_2 g f a] g_3[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_4 b_5 a b] |  % 10
  \noBreak
    f_1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_2 a g b] a_3[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_4 c_5 b c] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.71) (alignment-distances . (11.45)))
    g_1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_2 b a c] \stemDown b^3[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^4 d c d] |  % 12
  \noBreak
    a^1[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^2 c b d] c^3[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^4 e d e] |  % 13
  \noBreak
    b^1[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^2 d c e] d^3[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^3 f^4 e^3 f^4] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.76) (alignment-distances . (11.60)))
    g^5[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^4 e f d] e^3[ d e \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 d^3 e^4 d e] |  % 15
  \noBreak
    f^5[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^4 d e c] d^3[ c d \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 c^3 d^4 c d] |  % 16
  \noBreak
    e^5[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d^4 c d b] c^3[ b c \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b^3 c^4 b c] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.40) (alignment-distances . (11.11)))
    d^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^4 b c a] \stemUp b_3[ a b \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 a_3 b_4 a b] |  % 18
  \noBreak
    c_5[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_4 a b g] a_3[ g a \set stemRightBeamCount = 1 f_1 \set stemLeftBeamCount = 1 g_3 a_4 g a] |  % 19
  \noBreak
    b_5[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_4 g a f] g_3[ f g \set stemRightBeamCount = 1 e_1 \set stemLeftBeamCount = 1 f_3 g_4 f g] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.76) (alignment-distances . (11.74)))
    a_5[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g_4 f g e] f_3[ e f \set stemRightBeamCount = 1 d_1 \set stemLeftBeamCount = 1 e_3 f_4 e f] |  % 21
  \noBreak
    g_5[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f_4 e f d] e_3[ d e \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 d_3 e_4 d e] |  % 22
  \noBreak
    f_5[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e_4 d e c] d_3[ c d \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 c_3 d_4 c d] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.29) (alignment-distances . (12.25)))
    e_5[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d_4 c d b] c^3[ b c \change Staff = "lower" \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b^3 c^4 b c] |  % 24
  \noBreak
    d^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^4 b c a] b^3[ a b \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 a^3 b^4 a b] |  % 25
  \noBreak
    c^5[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b^4 a b g] a^3[ g a \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g^3 a^4 g a] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.38) (alignment-distances . (11.71)))
    b^5[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a^4 g a f] g^3[ f g \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 f^3 g^4 f g] |  % 27
  \noBreak
    a^5[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g^4 f g e] f^3[ e f \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e^3 f^4 e d] |  % 28
  }
  \noBreak
  \partial 2
  c2 |  % 29
  \bar "|."
}

leftXXIX = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ d_4 c_5 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 d_4 e_3 d_4 f_2] e_3[ f e_3 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_2 g_1 f g] |  % 1
    d_5[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_4 f e g] f_3[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_2 a_1 g a] |  % 2
    e_5[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_4 g f a] g_3[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_2 b_1 a b] |  % 3
    f_5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_4 a g b] a_3[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_2 c_1 b c] |  % 4
    g_5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_4 b a c] b_3[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_2 d_1 c d] |  % 5
    a_5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_4 c b d] c_3[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_2 e_1 d e] |  % 6
    b^5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^4 d c e] d^3[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^2 f^1 e f] |  % 7
    c^5[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^4 e d f] e^3[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^2 g^1 f g] |  % 8
    d^5[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^4 f e g] f^3[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^2 a^1 g a] |  % 9
    e^5[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^4 g f a] g^3[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^2 b^1 a b] |  % 10
    f^5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^4 a g b] a^3[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^2 c^1 b c] |  % 11
    g^5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^4 b a c] b^3[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^2 d c d] |  % 12
    a^5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^4 c b d] c^3[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^2 e d e] |  % 13
    b^5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^4 d c e] d^3[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^3 f^2 e^3 f^2] |  % 14
    g^1[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^2 e f d] e^3[ d e \set stemRightBeamCount = 1 c^5 \set stemLeftBeamCount = 1 d^4 e^3 d e] |  % 15
    f^1[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^2 d e c] d^3[ c d \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 c^4 d^3 c d] |  % 16
    e^1[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d^2 c d b] c^3[ b c \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 b^4 c^3 b c] |  % 17
    d^1[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^2 b c a] b^3[ a b \set stemRightBeamCount = 1 g^5 \set stemLeftBeamCount = 1 a^4 b^3 a b] |  % 18
    c^1[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b^2 a b g] a^3[ g a \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 g^4 a^3 g a] |  % 19
    b^1[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a^2 g a f] g^3[ f g \set stemRightBeamCount = 1 e^5 \set stemLeftBeamCount = 1 f^4 g^3 f g] |  % 20
    a^1[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g^2 f g e] f^3[ e f \set stemRightBeamCount = 1 d^5 \set stemLeftBeamCount = 1 e^4 f^3 e f] |  % 21
    g^1[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^2 e f d] e^3[ d e \set stemRightBeamCount = 1 c^5 \set stemLeftBeamCount = 1 d^4 e^3 d e] |  % 22
    f^1[ e f d e^2 d e c] \stemUp d_3[ c d \set stemRightBeamCount = 1 b_5 \set stemLeftBeamCount = 1 c_4 d_3 c d] |  % 23
    \stemDown e^1[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d^2 c d b] c_3[ b c \set stemRightBeamCount = 1 a_5 \set stemLeftBeamCount = 1 b_4 c_3 b c] |  % 24
    d_1[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c_2 b c a] b_3[ a b \set stemRightBeamCount = 1 g_5 \set stemLeftBeamCount = 1 a_4 b_3 a b] |  % 25
    c_1[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_2 a b g] a_3[ g a \set stemRightBeamCount = 1 f_5 \set stemLeftBeamCount = 1 g_4 a_3 g a] |  % 26
    b_1[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_2 g a f] g_3[ f g \set stemRightBeamCount = 1 e_5 \set stemLeftBeamCount = 1 f_4 g_3 f g] |  % 27
    a_1[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g_2 f g e] f_3[ e f \set stemRightBeamCount = 1 d_5 \set stemLeftBeamCount = 1 e_3 f_2 e d] |  % 28: a flaw beside the notehead looks like a ledger line through it, read from the scan by eye
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "29."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.77) (minimum-distance . 11.77) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXIX
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXIX
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 30 -----
\euterpes-space "6.5"
\markup \line { \hspace #2.6 \line { "Trill" "alternating" "between" "1-2" "and" "4-5." } }
\noPageBreak

rightXXX = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.92) (alignment-distances . (11.53)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c^1 e^2] a^5[ g^4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a^5 f^3] |  % 1
  \noBreak
    d^1[ e^2 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d^1 f^2] b^5[ a^4 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b^5 g^3] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.91) (alignment-distances . (12.44)))
    e^1[ f^2 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e^1 g^2] c^5[ b^4 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c^5 a^3] |  % 3
  \noBreak
    f^1[ g^2 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f^1 a^2] d^5[ c^4 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d^5 b^3] |  % 4
  \noBreak
    g^1[ a^2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^1 a^2 g b] \change Staff = "upper" e_5[ d_4 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e_5 c_3] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.39) (alignment-distances . (12.18)))
    \change Staff = "lower" a^1[ b^2 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a^1 c^2] \change Staff = "upper" f_5[ e_4 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f_5 d_3] |  % 6
  \noBreak
    b_1[ c_2 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b_1 d_2] g_5[ f_4 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g e] |  % 7
  \noBreak
    c_1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c e] a_5[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a f] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.00) (alignment-distances . (11.09)))
    d_1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d f] b_5[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b g] |  % 9
  \noBreak
    e_1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e g] \stemDown c^5[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c a] |  % 10
  \noBreak
    \stemUp f_1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f a] \stemDown d^5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d b] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.13) (alignment-distances . (11.13)))
    \stemUp g_1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g b] \stemDown e^5[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e c] |  % 12
  \noBreak
    a^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a c] f^5[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f d] |  % 13
  \noBreak
    b^1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b d] g^5[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g e] |  % 14
  \bar "||"
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.95) (alignment-distances . (11.60)))
    g^5[ f^4 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g^5 e^3] b^1[ c^2 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b^1 d^3] |  % 15
  \noBreak
    f^5[ e^4 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f^5 d^3] a^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a^1 c^3] |  % 16
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.07) (alignment-distances . (11.49)))
    e^5[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e^5 c^3] \stemUp g_1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g_1 b_3] |  % 17
  \noBreak
    \stemDown d^5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d^5 b^3] \stemUp f_1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f_1 a_3] |  % 18
  \noBreak
    \stemDown c^5[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c^5 a^3] \stemUp e_1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e g] |  % 19
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.56) (alignment-distances . (10.89)))
    b_5[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b_5 g_3] d_1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d f] |  % 20
  \noBreak
    a_5[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a_5 f_3] c_1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c e] |  % 21
  \noBreak
    g_5[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g e] b_1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b d] |  % 22
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.40) (alignment-distances . (11.65)))
    f_5[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f d] \change Staff = "lower" a^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a c] |  % 23
  \noBreak
    \change Staff = "upper" e_5[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e c] \change Staff = "lower" g^1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g b] |  % 24
  \noBreak
    d^5[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d b] f^1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f a] |  % 25
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.29) (alignment-distances . (12.49)))
    c^5[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c a] e^1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e g] |  % 26
  \noBreak
    b^5[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b g] d^1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d^1 e^3] |  % 27
  }
  \noBreak
  \partial 2
  c2^1 |  % 28
  \bar "|."
}

leftXXX = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ d_4 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c_5 e_3] a_1[ g_2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a_1 f_3] |  % 1
    d_5[ e_4 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d_5 f_3] b_1[ a_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b_1 g_3] |  % 2
    e_5[ f_4 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e_5 g_3] c_1[ b_2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c_1 a_3] |  % 3
    f_5[ g_4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f_5 a_3] d_1[ c_2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d_1 b_3] |  % 4
    g_5[ a_4 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g_5 b_3] e_1[ d_2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e_1 c_3] |  % 5
    a_5[ b_4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a_5 c_3] f_1[ e_2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f_1 d_3] |  % 6
    \stemUp b_5[ c_4 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b_5 d_3] \stemDown g^1[ f^2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g e] |  % 7
    c^5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c e] a^1[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a f] |  % 8
    d^5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d f] b^1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b g] |  % 9
    e^5[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e g] c^1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c a] |  % 10
    f^5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f a] d^1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d b] |  % 11
    g^5[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g b] e^1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e c] |  % 12
    a^5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a c] f^1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f d] |  % 13
    b^5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b d] g^1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g e] |  % 14
    g^1[ f^2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g^1 e^2] b^5[ c^4 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b^5 d^3] |  % 15
    f^1[ e^2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f^1 d^2] a^5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a^5 c^3] |  % 16
    e^1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e^1 c^2] g^5[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g^5 b^3] |  % 17
    d^1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d^1 b^2] f^5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f^5 a^3] |  % 18
    c^1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c^1 a^2] e^5[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e g] |  % 19
    b^1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b^1 g^2] d^5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d f] |  % 20
    a^1[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a^1 f^2] c^5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c e] |  % 21
    g^1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g^1 e^2] \stemUp b_5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b d] |  % 22
    \stemDown f_1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f_1 d_2] a_5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a c] |  % 23
    e_1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e_1 c_2] g_5[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g b] |  % 24
    d_1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d_1 b_2] f_5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f a] |  % 25
    c_1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c_1 a_2] e_5[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e g] |  % 26
    b_1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b_1 g_2] d_5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d_5 e_3] |  % 27
  }
  c2-\tweak extra-offset #'(0.35 . 0) _5 |  % 28
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "30."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.74) (minimum-distance . 11.74) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXX
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXX
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 31 -----
\euterpes-space "5.3"
\markup \line { \hspace #3 \line { "(1-2-3-4-5," "and" "extensions)" } }
\noPageBreak

rightXXXI = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.93) (alignment-distances . (9.69)))
  \change Staff = "lower" \stemUp e16-\tweak extra-offset #'(0 . 0.6) ^1[ \change Staff = "upper" e'^5 d^4 \set stemRightBeamCount = 1 e^5 \set stemLeftBeamCount = 1 c^3 e^5 b^2 \set stemRightBeamCount = 1 e^5 \change Staff = "lower" \set stemLeftBeamCount = 1 a,-\tweak extra-offset #'(0 . 0.6) ^1 \change Staff = "upper" e'^5 \change Staff = "lower" g,-\tweak extra-offset #'(0 . 0.6) ^1 \change Staff = "upper" e'^5] |  % 1
  \noBreak
  \change Staff = "lower" f,-\tweak extra-offset #'(0 . 0.6) ^1[ \change Staff = "upper" f'^5 e^4 \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 d^3 f^5 c^2 \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 b,^1 f'^5 \change Staff = "lower" a,-\tweak extra-offset #'(0 . 0.6) ^1 \change Staff = "upper" f'^5] |  % 2
  \noBreak
  \change Staff = "lower" g,[ \change Staff = "upper" g' f_4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_3 g d_2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c,_1 g' b,_1 g'] |  % 3
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.03) (alignment-distances . (9.38)))
  \change Staff = "lower" a,[ \change Staff = "upper" a' g_4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_3 a e_2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d,_1 a' c,_1 a'] |  % 4
  \noBreak
  b,_1[ b' a_4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g_3 b f_2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e,_1 b' d,_1 b'] |  % 5
  \noBreak
  c,_1[ c' b_4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a_3 c g_2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f,_1 c' e,_1 c'] |  % 6
  \noBreak
  d,_1[ d' c_4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b_3 d a_2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g,_1 d' f,_1 d'] |  % 7
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.06) (alignment-distances . (11.34)))
  e,_1[ e' d_4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c_3 e b_2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a,_1 e' g,_1 e'] |  % 8
  \noBreak
  \stemDown f,^1[ f' e^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^3 f c^2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b,^1 f' a,^1 f'] |  % 9
  \noBreak
  g,^1[ g' f^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^3 g d^2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c,^1 g' b,^1 g'] |  % 10
  \noBreak
  a,^1[ a' g^4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^3 a e^2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d,^1 a' c,^1 a'] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.98) (alignment-distances . (9.44)))
  \stemUp b,^1[ b' a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b f \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e, b' d, b'] |  % 12
  \noBreak
  c,^1[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c g \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f, c' e, c'] |  % 13
  \noBreak
  d,^1[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d a \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g, d' f, d'] |  % 14
  \noBreak
  e,2. |  % 15
  \bar "||"
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.46) (alignment-distances . (9.69)))
  e'16^5[ e,^1 f^2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^3 e a^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 b'^5 e, c'^5 e,] |  % 16
  \noBreak
  d'^5[ d,^1 e^2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^3 d g^4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 a'^5 d, b'^5 d,] |  % 17
  \noBreak
  c'^5[ c, d^2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e^3 c f^4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 g'^5 c, a'^5 c,] |  % 18
  \noBreak
  b'^5[ b,^1 c^2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d^3 b e^4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 f'^5 b, g'^5 b,] |  % 19
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.09) (alignment-distances . (9.99)))
  \stemDown a'^5[ a, b^2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^3 a d^4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 e'^5 a, f'^5 a,] |  % 20
  \noBreak
  g'^5[ g, a^2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^3 g c^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 d'^5 g, e'^5 g,] |  % 21
  \noBreak
  f'^5[ f, g^2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^3 f b^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 c'^5 f, d'^5 f,] |  % 22
  \noBreak
  \stemUp e'^5[ e, f^2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^3 e a^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 b'^5 e, c'^5 e,] |  % 23
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.29) (alignment-distances . (10.41)))
  d'^5[ d, e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f d g \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 a'^5 d, b'^5 d,] |  % 24
  \noBreak
  c'^5[ c, d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c f \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 g'^5 c, a'^5 c,] |  % 25
  \noBreak
  b'^5[ b, c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d b e \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 f'^5 b, g'^5 b,] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.01) (alignment-distances . (10.04)))
  a'^5[ a, b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a d \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 e'^5 a, f'^5 a,] |  % 27
  \noBreak
  g'^5[ \change Staff = "lower" g, a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g c \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 d'^5 g, e'^5 g,] |  % 28
  \noBreak
  \change Staff = "upper" f'^5[ \change Staff = "lower" f, g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f b \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 c'^5 f, d'^5 f,^2] |  % 29
  \noBreak
  \voiceOne <e e'>2 a4\rest |  % 30
  \bar "|."
}

leftXXXI = \relative c, {
  \stemDown c16_5[ c'_1 b_2 \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 a_3 c g_4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f,_5 c' e,_5 c'] |  % 1
  d,_5[ d'_1 c_2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b_3 d a_4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g,_5 d' f,_5 d'] |  % 2
  e,_5[ e'_1 d_2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c_3 e b_4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a,_5 e' g,_5 e'] |  % 3
  f,_5[ f'_1 e_2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d_3 f c_4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b,_5 f' a,_5 f'] |  % 4
  g,_5[ g'_1 f_2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_3 g d_4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c,_5 g' b,_5 g'] |  % 5
  a,_5[ a'_1 g_2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_3 a e_4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d,_5 a' c,_5 a'] |  % 6
  b,_5[ b'_1 a_2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g_3 b f_4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e,_5 b' d,_5 b'] |  % 7
  c,^5[ c' b^2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^3 c g^4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f,^5 c' e,^5 c'] |  % 8
  d,^5[ d' c^2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^3 d a^4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g,^5 d' f,^5 d'] |  % 9
  e,^5[ e' d^2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c^3 e b^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a,^5 e' g,^5 e'] |  % 10
  f,^5[ f' e^2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^3 f c^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b,^5 f' a,^5 f'] |  % 11
  g,_5[ \change Staff = "upper" g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g d \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c, g' b, g'] |  % 12
  \change Staff = "lower" a,_5[ \change Staff = "upper" a' g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a e \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d, a' c, a'] |  % 13
  b,_5[ b' a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b f \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e, b' d, b'] |  % 14
  c,2. |  % 15
  c'16_1[ c,_5 d_4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e_3 c f_2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 g'_1 c, a'_1 c,] |  % 16
  b'_1[ b,_5 c_4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d_3 b e_2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 f'_1 b, g'_1 b,] |  % 17
  a'-\tweak extra-offset #'(0 . -1.4) _1[ \change Staff = "lower" a,_5 b_4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c_3 a d_2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 e'_1 a, f'_1 a,] |  % 18
  g'_1[ g,_5 a_4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b_3 g c_2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 d'_1 g, e'_1 g,] |  % 19
  f'_1[ f,_5 g_4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a_3 f b_2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 c'_1 f, d'_1 f,] |  % 20
  e'_1[ e,_5 f_4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g_3 e a_2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 b'_1 e, c'_1 e,] |  % 21
  d'_1[ d,_5 e_4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f_3 d g_2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 a'_1 d, b'_1 d,] |  % 22
  c'_1[ c,_5 d_4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e_3 c f_2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 g'_1 c, a'_1 c,] |  % 23
  b'^1[ b, c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d b e \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 f'^1 b, g'^1 b,] |  % 24
  a'^1[ a, b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a d \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 e'^1 a, f'^1 a,] |  % 25
  \stemUp g'_1[ g, a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g c \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 d'_1 g, e'_1 g,] |  % 26
  \stemDown f'^1[ f, g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f b \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 c'^1 f, d'^1 f,] |  % 27
  e'_1[ e, f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g e a \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 b'_1 e, c'_1 e,] |  % 28
  d'[ d, e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f d g \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 a' d, b'_1 d,_4] |  % 29
  \voiceTwo <c c'>2 e,4\rest |  % 30
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "31."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.95) (minimum-distance . 9.95) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \rightXXXI
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \leftXXXI
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

% ----- No. 32 -----
\euterpes-space "2.5"
\markup \fill-line { \fontsize #2.1 \line { "Turning" "the" "thumb" "under." } }
\noPageBreak
\euterpes-space "2.4"
\markup \line { \hspace #3.2 \line { "Turning" "the" "thumb" "under" "the" \concat { "2" \raise #0.7 \fontsize #-4 \underline "nd" } "finger." } }
\noPageBreak

rightXXXII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.92) (alignment-distances . (11.31)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 c^1 b^2 c^1 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 c^1 b^2 c^1 d^2 c^1 b^2] |  % 1
  }
  \noBreak
  \repeat volta 2 {
    \grace { s32 } c16^1[ d^2 e^1 f^2 e^1 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 e^1 f^2 g^1 a^2 g^1 f^2] |  % 2
  \noBreak
    g^1[ a^2 b^1 c^2 b^1 \set stemRightBeamCount = 1 a^2 \set stemLeftBeamCount = 1 b^1 c^2 d^1 e^2 d^1 c^2] |  % 3: the ledger line under the notehead is broken off, read from the scan by eye
  \noBreak
    \change Staff = "upper" d^1[ e^2 f^1 g^2 f^1 \set stemRightBeamCount = 1 e^2 \set stemLeftBeamCount = 1 f^1 g a^1 b a^1 g] |  % 4
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.27) (alignment-distances . (10.82)))
    \stemDown a^1[ b c^1 d c^1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^1 d e^1 f e^1 d] |  % 5
  \noBreak
    \stemUp e^1[ f g^1 a g^1 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g^1 a b^1 c b^1 a] |  % 6
  \noBreak
    \ottava #1 \set Staff.ottavation = "8" b^1[ c d^1 e d^1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d^1 e f^1 g f^1 e] |  % 7
  \noBreak
    d^1[ c d^1 e d^1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^1 a b^1 c b^1 a] \ottava #0 |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.98) (alignment-distances . (10.32)))
    g^1[ f g^1 a g^1 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^1 d e^1 f e^1 d] |  % 9
  \noBreak
    c^1[ b c^1 d c^1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^1 g a^1 b a^1 g] |  % 10
  \noBreak
    f^1[ e f^1 g f^1 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^1 c d^1 e d^1 c] |  % 11
  \noBreak
    \change Staff = "lower" b^1[ a b^1 c b^1 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^1 f g^1 f e^1 d] |  % 12
  }
  \noBreak
  c2.^1 |  % 13
  \bar "|."
}

leftXXXII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_1[ d_2 c_1 b_2 c_1 \set stemRightBeamCount = 1 d_2 \set stemLeftBeamCount = 1 c_1 b_2 c_1 d_2 c_1 b_2] |  % 1
  }
  \repeat volta 2 {
    \grace { s32 } c16_1[ d_2 e_1 f_2 e_1 \set stemRightBeamCount = 1 d_2 \set stemLeftBeamCount = 1 e_1 f_2 g_1 a_2 g_1 f_2] |  % 2
    g_1[ a_2 b_1 c_2 b_1 \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 b_1 c_2 d_1 e_2 d_1 c_2] |  % 3
    d_1[ e_2 f_1 g_2 f_1 \set stemRightBeamCount = 1 e_2 \set stemLeftBeamCount = 1 f_1 g a_1 b a_1 g] |  % 4
    a_1[ b c_1 d c_1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c_1 d e_1 f e_1 d] |  % 5
    \change Staff = "upper" e_1[ f g_1 a g_1 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g_1 a b_1 c b_1 a] |  % 6
    b_1[ c d_1 e d_1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d_1 e f_1 g f_1 e] |  % 7
    d_1[ c d_1 e d_1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_1 a b_1 c b_1 a] |  % 8
    g_1[ f g_1 a g_1 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_1 d e_1 f e_1 d] |  % 9
    \change Staff = "lower" c^1[ b c^1 d c^1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^1 g a^1 b a^1 g] |  % 10
    f^1[ e f g f^1 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^1 c d e d^1 c] |  % 11
    b_1[ a b c b_1 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_1 f g f e_1 d] |  % 12
  }
  c2.-\tweak extra-offset #'(0.35 . 0) _1 |  % 13
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "32."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.88) (minimum-distance . 10.88) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 6/8
        \rightXXXII
      }
      \new Voice { s2.^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.5 . 2.3) \fontsize #-1 "M. M. ♩ = 40 to 72." ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(4.4 . -0.3) \whiteout \fontsize #-1 \center-column { "Repeat this" "measure 4 times." } }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 6/8
      \leftXXXII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 33 -----
\euterpes-space "6.25"
\markup \line { \hspace #3 \line { "Turning" "the" "thumb" "under" "the" \concat { "3" \raise #0.7 \fontsize #-4 \underline "rd" } "finger." } }
\noPageBreak

rightXXXIII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.84) (alignment-distances . (10.09)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 e^3 f^1 e^3 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 c^1 d^2 e^3 f^1 e^3 d^2] |  % 1
  }
  \noBreak
  \repeat volta 2 {
    c^1[ d^2 e^3 f^1 e^3 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 d^1 e^2 f^3 g^1 f^3 e^2] |  % 2
  \noBreak
    e^1[ f g a^1 g^3 \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 f^1 g a b^1 a^3 g^2] |  % 3
  \noBreak
    g^1[ a b c^1 b^3 \set stemRightBeamCount = 1 a^2 \set stemLeftBeamCount = 1 a^1 b c d^1 c^3 b^2] |  % 4
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.86) (alignment-distances . (9.43)))
    b^1[ c \change Staff = "upper" d e^1 d^3 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 c^1 d e f^1 e^3 d] |  % 5
  \noBreak
    d^1[ e f g^1 f^3 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 e^1 f g a^1 g^3 f] |  % 6
  \noBreak
    f^1[ g a b^1 a^3 \set stemRightBeamCount = 1 g^2 \set stemLeftBeamCount = 1 g^1 a b c^1 b^3 a] |  % 7
  \noBreak
    \stemDown a^1[ b c d^1 c^3 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 b^1 c d e^1 d^3 c] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.90) (alignment-distances . (10.22)))
    \stemUp c^1[ d e f^1 e^3 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 d^1 e f g^1 f^3 e] |  % 9
  \noBreak
    e^1[ f g a^1 g^3 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 f^1 g a b^1 a^3 g] |  % 10
  \noBreak
    g^1[ a b c^1 b^3 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 a^1 b c d^1 c^3 b] |  % 11
  \noBreak
    \ottava #1 \set Staff.ottavation = "8" b^1[ c d e^1 d^3 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 c^1 d e f^1 e^3 d] \ottava #0 |  % 12
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.59) (alignment-distances . (10.36)))
    \ottava #1 \set Staff.ottavation = "8" d^1[ e f g^1 f^3 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 e^1 f g a^1 g^3 f^2] |  % 13
  \noBreak
    f^1[ e^3 d^2 c^1 d^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 e^1 d^3 c b^1 c^2 d^3] \ottava #0 |  % 14
  \noBreak
    d^1[ c^3 b a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 c^1 b^3 a g a b] |  % 15
  \noBreak
    b^1[ a^3 g f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 a^1 g^3 f e f g] |  % 16
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.00) (alignment-distances . (10.85)))
    g^1[ f^3 e d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 f^1 e^3 d c d e] |  % 17
  \noBreak
    e^1[ d^3 c b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 d^1 c^3 b a b c] |  % 18
  \noBreak
    c^1[ b^3 a g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 b^1 a^3 g f g a] |  % 19
  \noBreak
    a^1[ g^3 f e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 g^1 f^3 e d e f] |  % 20
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.47) (alignment-distances . (10.27)))
    f^1[ e^3 d c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 e^1 d^3 c b c d] |  % 21
  \noBreak
    \change Staff = "lower" d^1[ c^3 b a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 c^1 b^3 a g a b] |  % 22
  \noBreak
    b^1[ a^3 g f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 a^1 g^3 f e f g] |  % 23
  \noBreak
    g^1[ f^3 e d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 f^1 e^3 d c d e] |  % 24
  }
  \noBreak
  c2.^1 |  % 25
  \bar "|."
}

leftXXXIII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_1[ d_3 e_2 f_1 e_2 \set stemRightBeamCount = 1 d_3 \set stemLeftBeamCount = 1 c_1 d_3 e_2 f_1 e_2 d_3] |  % 1
  }
  \repeat volta 2 {
    c_1[ d_3 e_2 f_1 e_2 \set stemRightBeamCount = 1 d_3 \set stemLeftBeamCount = 1 d_1 e_3 f_2 g_1 f_2 e_3] |  % 2
    e_1[ f_3 g_2 a_1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 f_1 g_3 a_2 b_1 a g] |  % 3
    g_1[ a_3 b_2 c_1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 a_1 b_3 c_2 d_1 c b] |  % 4
    b_1[ c_3 d e_1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 c_1 d_3 e f_1 e d] |  % 5
    d_1[ e_3 f g_1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 e_1 f_3 g a_1 g f] |  % 6
    f_1[ g_3 a b_1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 g_1 a_3 b c_1 b a] |  % 7
    a_1[ b_3 c d_1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 b_1 c_3 d e_1 d c] |  % 8
    \change Staff = "upper" c_1[ d_3 e f_1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 d_1 e_3 f g_1 f e] |  % 9
    e_1[ f_3 g a_1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 f_1 g_3 a b_1 a g] |  % 10
    g_1[ a_3 b c_1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 a_1 b_3 c d_1 c b] |  % 11
    b_1[ c_3 d e_1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 c_1 d_3 e f_1 e d] |  % 12
    d_1[ e_3 f g_1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 e_1 f_3 g a_1 g_2 f_3] |  % 13
    f_1[ e_2 d_3 c_1 d_3 \set stemRightBeamCount = 1 e_2 \set stemLeftBeamCount = 1 e_1 d c b_1 c_3 d_2] |  % 14
    d_1[ c b a_1 b_3 \set stemRightBeamCount = 1 c_2 \set stemLeftBeamCount = 1 c_1 b a g_1 a_3 b_2] |  % 15
    b_1[ a g f_1 g_3 \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 a_1 g f e_1 f_3 g_2] |  % 16
    g_1[ f e d_1 e_3 \set stemRightBeamCount = 1 f_2 \set stemLeftBeamCount = 1 f_1 e d c_1 d_3 e_2] |  % 17
    e_1[ d c b_1 c_3 \set stemRightBeamCount = 1 d_2 \set stemLeftBeamCount = 1 d_1 c b a_1 b_3 c_2] |  % 18
    \change Staff = "lower" c_1[ b a g_1 a_3 \set stemRightBeamCount = 1 b_2 \set stemLeftBeamCount = 1 b_1 a g f_1 g_3 a_2] |  % 19
    a_1[ g f e_1 f_3 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 g_1 f e d_1 e_3 f_2] |  % 20
    f_1[ e d c_1 d_3 \set stemRightBeamCount = 1 e_2 \set stemLeftBeamCount = 1 e_1 d c b_1 c_3 d_2] |  % 21
    d_1[ c b a_1 b_3 \set stemRightBeamCount = 1 c_2 \set stemLeftBeamCount = 1 c_1 b a g_1 a_3 b_2] |  % 22
    b_1[ a g f_1 g_3 \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 a_1 g f e_1 f_3 g_2] |  % 23
    g_1[ f e d_1 e_3 \set stemRightBeamCount = 1 f_2 \set stemLeftBeamCount = 1 f_1 e d c_1 d_3 e_2] |  % 24
  }
  c2.-\tweak extra-offset #'(0.35 . 0) _1 |  % 25
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "33."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.37) (minimum-distance . 10.37) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 6/8
        \rightXXXIII
      }
      \new Voice { s2.^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.5 . 2.3) \fontsize #-1 "M. M. ♩ = 40 to 72." ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(4.4 . -0.3) \whiteout \fontsize #-1 \center-column { "Repeat this" "measure 4 times." } }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 6/8
      \leftXXXIII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 34 -----
\euterpes-space "5.4"
\markup \line { \hspace #3 \line { "Turning" "the" "thumb" "under" "the" \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "finger." } }
\noPageBreak

rightXXXIV = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.05) (alignment-distances . (9.80)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 e^3 \set stemRightBeamCount = 1 f^4 \set stemLeftBeamCount = 1 g^1 f^4 e^3 d^2] |  % 1
  \bar "||"
  \noBreak
    d^1[ e^2 f^3 \set stemRightBeamCount = 1 g^4 \set stemLeftBeamCount = 1 a^1 g^4 f^3 e^2] |  % 2
  \noBreak
    e^1[ f^2 g^3 \set stemRightBeamCount = 1 a^4 \set stemLeftBeamCount = 1 b^1 a^4 g f^2] |  % 3
  \noBreak
    f^1[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^1 b^4 a g^2] |  % 4
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.48) (alignment-distances . (10.64)))
    g^1[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d^1 c^4 b a^2] |  % 5
  \noBreak
    a^1[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^1 d^4 c b^2] |  % 6
  \noBreak
    \change Staff = "upper" b_1[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f_1 e_4 d c_2] |  % 7
  \noBreak
    c_1[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g_1 f_4 e d_2] |  % 8
  \noBreak
    d_1[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_1 g_4 f e] |  % 9
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.53) (alignment-distances . (8.98)))
    e_1[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_1 a_4 g f] |  % 10
  \noBreak
    f_1[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c_1 b_4 a g] |  % 11
  \noBreak
    g_1[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d_1 c_4 b a] |  % 12
  \noBreak
    a_1[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e_1 d_4 c b] |  % 13
  \noBreak
    b^1[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^1 e^4 d c] |  % 14
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.10) (alignment-distances . (10.31)))
    c^1[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g^1 f^4 e d] |  % 15
  \noBreak
    c^1[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 f^1 e^4 d^3 c^2] |  % 16
  \noBreak
    b^1[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 e^1 d^4 c^3 b^2] |  % 17
  \noBreak
    a^1[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 d^1 c^4 b a] |  % 18
  \noBreak
    g^1[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 c^1 b^4 a g] |  % 19
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.81) (alignment-distances . (9.87)))
    f_1[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 b_1 a_4 g f] |  % 20
  \noBreak
    e_1[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 a_1 g_4 f e] |  % 21
  \noBreak
    d_1[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 g_1 f_4 e d] |  % 22
  \noBreak
    c_1[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 f_1 e_4 d c] |  % 23
  \noBreak
    b_1[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 e_1 d_4 c b] |  % 24
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.54) (alignment-distances . (10.15)))
    \change Staff = "lower" a^1[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 d^1 c^4 b a] |  % 25
  \noBreak
    g^1[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 c^1 b^4 a g] |  % 26
  \noBreak
    f^1[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 b^1 a^4 g f] |  % 27
  \noBreak
    e^1[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 a^1 g^4 f e] |  % 28
  \noBreak
    d^1[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 g^1 f^4 e d] |  % 29
  }
  \noBreak
  c2^1 |  % 30
  \bar "|."
}

leftXXXIV = \relative c, {
  \repeat volta 2 {
    \stemDown c16_1[ d_4 e_3 \set stemRightBeamCount = 1 f_2 \set stemLeftBeamCount = 1 g_1 f_2 e_3 d_4] |  % 1
    d_1[ e_4 f_3 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 a_1 g f e_4] |  % 2
    e_1[ f_4 g_3 \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 b_1 a g f_4] |  % 3
    f_1[ g_4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c_1 b a g_4] |  % 4
    g_1[ a_4 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a_4] |  % 5
    a_1[ b_4 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b_4] |  % 6
    b^1[ c^4 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c^4] |  % 7
    c^1[ d^4 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d^4] |  % 8
    d^1[ e^4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f e^4] |  % 9
    e^1[ f^4 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f^4] |  % 10
    f^1[ g^4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g^4] |  % 11
    g^1[ a^4 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a^4] |  % 12
    a^1[ b^4 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b^4] |  % 13
    b_1[ c_4 \change Staff = "upper" d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c_4] |  % 14
    c_1[ d_4 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d_4] |  % 15
    c_1[ d_4 e \set stemRightBeamCount = 1 f_2 \set stemLeftBeamCount = 1 f_1 e d c_4] |  % 16
    b_1[ c_4 d \set stemRightBeamCount = 1 e_2 \set stemLeftBeamCount = 1 e_1 d c b_4] |  % 17
    \change Staff = "lower" a^1[ b^4 c \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 d^1 c b a] |  % 18
    g^1[ a^4 b \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 c^1 b a g] |  % 19
    f^1[ g^4 a \set stemRightBeamCount = 1 b^2 \set stemLeftBeamCount = 1 b^1 a g f] |  % 20
    e^1[ f^4 g \set stemRightBeamCount = 1 a^2 \set stemLeftBeamCount = 1 a^1 g f e] |  % 21
    d^1[ e^4 f \set stemRightBeamCount = 1 g^2 \set stemLeftBeamCount = 1 g^1 f e d] |  % 22
    c^1[ d^4 e \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 f^1 e d c] |  % 23
    b^1[ c^4 d \set stemRightBeamCount = 1 e^2 \set stemLeftBeamCount = 1 e^1 d c b] |  % 24
    a_1[ b_4 c \set stemRightBeamCount = 1 d_2 \set stemLeftBeamCount = 1 d_1 c b a] |  % 25
    g_1[ a_4 b \set stemRightBeamCount = 1 c_2 \set stemLeftBeamCount = 1 c_1 b a g] |  % 26
    f_1[ g_4 a \set stemRightBeamCount = 1 b_2 \set stemLeftBeamCount = 1 b_1 a g f] |  % 27
    e_1[ f_4 g \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 a_1 g f e] |  % 28
    d_1[ e_4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 g_1 f e d] |  % 29
  }
  c2-\tweak extra-offset #'(0.35 . 0) _1 |  % 30
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "34."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.15) (minimum-distance . 10.15) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXXXIV
      }
      \new Voice { s2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.5 . 2.3) \fontsize #-1 "M. M. ♩ = 60 to 108." ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(3.7 . -0.4) \whiteout \fontsize #-1 \center-column { "Repeat this" "measure 10 times." } }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXXXIV
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 35 -----
\euterpes-space "5.3"
\markup \line { \hspace #1.3 \line { "Turning" "the" "thumb" "under" "the" "5th" "finger." "This" "exercise" "is" "of" "the" "highest" "importance." } }
\noPageBreak

rightXXXV = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.73) (alignment-distances . (10.76)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^3 f^4 g^5 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 g^5 f^4 e^3 d^2] |  % 1
  \bar "||"
  \noBreak
    d^1[ e^2 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g a^5 \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 a^5 g^4 f^3 e^2] |  % 2
  \noBreak
    e^1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a b^5 \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 b^5 a^4 g^3 f^2] |  % 3: notehead under a black patch, taken from the other hand an octave below, read from the scan by eye
  \noBreak
    f^1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b c^5 \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 c^5 b^4 a^3 g^2] |  % 4: notehead under a black patch, taken from the other hand an octave below, read from the scan by eye
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.83) (alignment-distances . (10.45)))
    g^1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c d^5 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 d^5 c^4 b^3 a^2] |  % 5
  \noBreak
    a^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d e \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 e^5 d^4 c^3 b^2] |  % 6
  \noBreak
    b^1[ c b c \change Staff = "upper" d e f \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 f_5 e d c_2] |  % 7
  \noBreak
    c_1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f g \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 g_5 f e d_2] |  % 8
  \noBreak
    d_1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g a \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 a_5 g f e_2] |  % 9
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.62) (alignment-distances . (8.83)))
    e_1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a b \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 b_5 a g f_2] |  % 10
  \noBreak
    f_1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b c \set stemRightBeamCount = 1 d_1 \set stemLeftBeamCount = 1 c_5 b a g_2] |  % 11
  \noBreak
    g_1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c d \set stemRightBeamCount = 1 e_1 \set stemLeftBeamCount = 1 d_5 c b a_2] |  % 12
  \noBreak
    \stemDown a^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d e \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 e^5 d c b^2] |  % 13
  \noBreak
    \stemUp b^1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e f \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 f^5 e d c^2] |  % 14
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.56) (alignment-distances . (10.59)))
    c^1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f g \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 g^5 f e f] |  % 15
  \noBreak
    g^1[ f^5 g^1 \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 e^4 d^3 c^2 \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 c^2 d^3 e^4 f^5] |  % 16
  \noBreak
    f^1[ e^5 f^1 \set stemRightBeamCount = 1 e^5 \set stemLeftBeamCount = 1 d^4 c^3 b^2 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b c d e^5] |  % 17
  \noBreak
    e^1[ d^5 e^1 \set stemRightBeamCount = 1 d^5 \set stemLeftBeamCount = 1 c^4 b^3 a^2 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 a b c d^5] |  % 18
  \noBreak
    d^1[ c^5 d^1 \set stemRightBeamCount = 1 c^5 \set stemLeftBeamCount = 1 b^4 a^3 g^2 \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g a b c^5] |  % 19
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.39) (alignment-distances . (9.07)))
    c^1[ b^5 c^1 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 a^4 g f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g a b^5] |  % 20
  \noBreak
    b^1[ a^5 b^1 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 g^4 f e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f g a^5] |  % 21
  \noBreak
    a^1[ g^5 a^1 \set stemRightBeamCount = 1 g^5 \set stemLeftBeamCount = 1 f^4 e d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e f g^5] |  % 22
  \noBreak
    g^1[ f^5 g^1 \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 e^4 d c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d e f^5] |  % 23
  \noBreak
    f^1[ e^5 f^1 \set stemRightBeamCount = 1 e^5 \set stemLeftBeamCount = 1 d^4 c b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c d e^5] |  % 24
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.03) (alignment-distances . (10.49)))
    e^1[ d^5 e^1 \set stemRightBeamCount = 1 d^5 \change Staff = "lower" \set stemLeftBeamCount = 1 c^4 b a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b c d^5] |  % 25
  \noBreak
    d^1[ c^5 d^1 \set stemRightBeamCount = 1 c^5 \set stemLeftBeamCount = 1 b^4 a g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a b c^5] |  % 26
  \noBreak
    c^1[ b^5 c^1 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 a^4 g f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g a b^5] |  % 27
  \noBreak
    b^1[ a^5 b^1 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 g^4 f e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f g a^5] |  % 28
  \noBreak
    a^1[ g^5 a^1 \set stemRightBeamCount = 1 g^5 \set stemLeftBeamCount = 1 f^4 e d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e f g^5] |  % 29
  }
  \noBreak
  c,2. |  % 30
  \bar "|."
}

leftXXXV = \relative c, {
  \repeat volta 2 {
    \stemDown c16_1[ d_5 c_1 \set stemRightBeamCount = 1 d_5 \set stemLeftBeamCount = 1 e_4 f_3 g_2 \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 g_2 f_3 e_4 d_5] |  % 1
    d_1[ e_5 d_1 \set stemRightBeamCount = 1 e_5 \set stemLeftBeamCount = 1 f_4 g_3 a_2 \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 a g f e_5] |  % 2
    e_1[ f_5 e_1 \set stemRightBeamCount = 1 f_5 \set stemLeftBeamCount = 1 g_4 a_3 b_2 \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 b a g f_5] |  % 3
    f_1[ g_5 f_1 \set stemRightBeamCount = 1 g_5 \set stemLeftBeamCount = 1 a_4 b_3 c_2 \set stemRightBeamCount = 1 d_1 \set stemLeftBeamCount = 1 c b a g_5] |  % 4
    g_1[ a_5 g_1 \set stemRightBeamCount = 1 a_5 \set stemLeftBeamCount = 1 b_4 c_3 d_2 \set stemRightBeamCount = 1 e_1 \set stemLeftBeamCount = 1 d c b a_5] |  % 5
    a_1[ b_5 a_1 \set stemRightBeamCount = 1 b_5 \set stemLeftBeamCount = 1 c_4 d_5 e_2 \set stemRightBeamCount = 1 f_1 \set stemLeftBeamCount = 1 e d c b_5] |  % 6
    b_1[ c_5 b_1 \set stemRightBeamCount = 1 c_5 \set stemLeftBeamCount = 1 d_4 e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e d c_5] |  % 7
    c_1[ d_5 c_1 \set stemRightBeamCount = 1 d_5 \set stemLeftBeamCount = 1 e_4 f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e d_5] |  % 8
    d_1[ e_5 d_1 \set stemRightBeamCount = 1 e_5 \set stemLeftBeamCount = 1 f_4 g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g f e_5] |  % 9
    e^1[ f^5 e^1 \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 g^4 a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a g f^5] |  % 10
    f^1[ g^5 f^1 \set stemRightBeamCount = 1 g^5 \set stemLeftBeamCount = 1 a^4 b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b a g^5] |  % 11
    g^1[ a^5 g^1 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 b^4 c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c b a^5] |  % 12
    a^1[ b^5 a^1 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 c^4 d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d c b^5] |  % 13
    b^1[ c^5 b^1 \set stemRightBeamCount = 1 c^5 \change Staff = "upper" \set stemLeftBeamCount = 1 d_4 e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e d c_5] |  % 14
    c_1[ d_5 c_1 \set stemRightBeamCount = 1 d_5 \set stemLeftBeamCount = 1 e_4 f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e f] |  % 15
    g_1[ f_2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d c_5 \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 c_5 d e f_2] |  % 16
    f_1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c b_5 \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 b_5 c d e_2] |  % 17
    e_1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b a_5 \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 a_5 b c d_2] |  % 18
    \change Staff = "lower" d^1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a g^5 \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g^5 a b c^2] |  % 19
    c^1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g f^5 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 f^5 g a b^2] |  % 20
    b^1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e^5 \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e^5 f g a^2] |  % 21
    a^1[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e d^5 \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 d^5 e f g^2] |  % 22
    g^1[ f g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d c^5 \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 c^5 d e f^2] |  % 23
    f^1[ e f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c b^5 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b^5 c d e^2] |  % 24
    e_1[ d e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b a_5 \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 a_5 b c d_2] |  % 25
    d_1[ c d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a g_5 \set stemRightBeamCount = 1 f_1 \set stemLeftBeamCount = 1 g_5 a b c_2] |  % 26
    c_1[ b c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g f_5 \set stemRightBeamCount = 1 e_1 \set stemLeftBeamCount = 1 f_5 g a b_2] |  % 27
    b_1[ a b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e_5 \set stemRightBeamCount = 1 d_1 \set stemLeftBeamCount = 1 e_5 f g a_2] |  % 28
    a_1[ g a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e d_5 \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 d_5 e f g_2] |  % 29
  }
  c,2. |  % 30
  \bar "|."
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "35."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.62) (minimum-distance . 10.62) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \rightXXXV
      }
      \new Voice { s2.^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.5 . 2.3) \fontsize #-1 "M. M. ♩ = 40 to 72." ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.2 . -4.6) \whiteout \fontsize #-1.7 \center-column { "Repeat this measure 10 times." } }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \leftXXXV
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\pageBreak

% ----- No. 36 -----
\euterpes-space "4"
\markup \line { \hspace #4 \line { "Another" "example" "of" "turning" "the" "thumb" "under." } }
\noPageBreak

rightXXXVI = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.13) (alignment-distances . (10.70)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^4 c^3 \set stemRightBeamCount = 1 b^2 \set stemLeftBeamCount = 1 c^1 e^4 d^3 c^2] |  % 1
  \noBreak
    d^1[ f^4 e^3 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 e^1 g^4 f^3 e^2] |  % 2
  \noBreak
    f^1[ a^4 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g^1 b^4 a g] |  % 3
  \noBreak
    a^1[ c^4 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b^1 d^4 c b] |  % 4
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.65) (alignment-distances . (10.19)))
    \change Staff = "upper" c_1[ e_4 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d_1 f_4 e d] |  % 5
  \noBreak
    e_1[ g_4 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f_1 a_4 g f] |  % 6
  \noBreak
    g_1[ b_4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_1 c_4 b a] |  % 7
  \noBreak
    \stemDown b^1[ d^4 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^1 e^4 d c] |  % 8
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.39) (alignment-distances . (10.61)))
    d^1[ f^4 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^1 d^4 c^3 b^2] |  % 9
  \noBreak
    \stemUp c_1[ a_2 b_3 \set stemRightBeamCount = 1 c_4 \set stemLeftBeamCount = 1 b_1 g_2 a_3 b_4] |  % 10
  \noBreak
    a_1[ f_2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_1 e_2 f g] |  % 11
  \noBreak
    f_1[ d_2 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e_1 c_2 d e] |  % 12
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.32) (alignment-distances . (10.54)))
    d_1[ b_2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_1 a_2 b c] |  % 13
  \noBreak
    \change Staff = "lower" b^1[ g^2 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^1 f^2 g a] |  % 14
  \noBreak
    g^1[ e^2 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^1 d^2 e f] |  % 15
  \noBreak
    e^1[ c^2 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^1 b^2 c d] |  % 16
  }
  \noBreak
  c2^1 |  % 17
  \bar "|."
}

leftXXXVI = \relative c, {
  \repeat volta 2 {
    \stemDown c16_1[ d_2 c_3 \set stemRightBeamCount = 1 b_4 \set stemLeftBeamCount = 1 c_1 e_2 d_3 c_4] |  % 1
    d_1[ f_2 e_3 \set stemRightBeamCount = 1 d_4 \set stemLeftBeamCount = 1 e_1 g_2 f_3 e_4] |  % 2
    f_1[ a_2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g_1 b_2 a g] |  % 3
    a_1[ c_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_1 d_2 c b] |  % 4
    c_1[ e_2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d_1 f_2 e d] |  % 5
    e_1[ g_2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f_1 a_2 g f] |  % 6
    g_1[ b_2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_1 c_2 b a] |  % 7
    b_1[ d_2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c_1 e_2 d c] |  % 8
    d^1[ f^2 e^3 \set stemRightBeamCount = 1 d^4 \set stemLeftBeamCount = 1 c^1 d^2 c^3 b^4] |  % 9
    c^1[ a^4 b^3 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 b^1 g^4 a^3 b^2] |  % 10
    a^1[ f^4 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^1 e^4 f g] |  % 11
    f^1[ d^4 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^1 c^4 d e] |  % 12
    d^1[ b^4 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^1 a^4 b c] |  % 13
    b_1[ g_4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_1 f_4 g a] |  % 14
    g_1[ e_4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_1 d_4 e f] |  % 15
    e_1[ c_4 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_1 b_4 c d] |  % 16
  }
  c2-\tweak extra-offset #'(0.35 . 0) _1 |  % 17
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "36."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.57) (minimum-distance . 10.57) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXXXVI
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXXXVI
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- No. 37 -----
\markup \line { \hspace #3.2 \line { "Special" "exercise" "for" "turning" "the" "thumb" "under." } }
\noPageBreak
\markup \line { \hspace #7.4 \fontsize #-1 \line { "Play" "this" "whole" "exercise" "with" "the" "two" "thumbs" "only." } }
\noPageBreak

rightXXXVII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.07) (alignment-distances . (9.48)))
  \euterpes-bars "24.3 41.3 61.1 80.5 104.3"
  \repeat volta 2 {
    \stemDown \set fingeringOrientations = #'(left) \grace <d''\harmonic-2 f\harmonic-4 a\harmonic-5>1 c4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.1 . 4.3) \fontsize #-1 "(1)"^1 e^1 c^1 e^1 |  % 1
  }
  \noBreak
  \repeat volta 2 {
    g4^1 e^1 g^1 e^1 |  % 2
  }
  \noBreak
  \repeat volta 2 {
    c4^1 e8^1[ e] c4 e8[ e] |  % 3
  }
  \noBreak
  \repeat volta 2 {
    g4 e8[ e] g4 e8[ e] |  % 4
  }
  \noBreak
  \repeat volta 2 {
    c8[ c e e] c[ c e e] |  % 5
  }
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.76) (alignment-distances . (9.23)))
  \euterpes-bars "25.6 44.9 64.2 79.6 93.0 103.7 111.3"
  \repeat volta 2 {
    g8[ g e e] g[ g e e] |  % 6
  }
  \noBreak
  \repeat volta 2 {
    g8[ g e e] c[ c e e] |  % 7
  }
  \noBreak
  \repeat volta 2 {
    g8[ e c e] g[ e c e] |  % 8
  }
  \noBreak
  \repeat volta 2 {
    g4 e8[ e] g4 e8[ e] |  % 9
  }
  \noBreak
  \repeat volta 2 {
    c4 e c e |  % 10
  }
  \noBreak
  \repeat volta 2 {
    c2 c |  % 11
  }
  \noBreak
  \stemUp c1 |  % 12
  \bar "|."
}

leftXXXVII = \relative c, {
  \repeat volta 2 {
    \stemDown \set fingeringOrientations = #'(left) \grace <b'\harmonic-5 d\harmonic-4 f\harmonic-2>1 c4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.1 . 2.7) \fontsize #-1 "(1)"^1 e^1 c^1 e^1 |  % 1
  }
  \repeat volta 2 {
    g4^1 e^1 g^1 e^1 |  % 2
  }
  \repeat volta 2 {
    \stemUp c4^1 \stemDown e8^1[ e] \stemUp c4 \stemDown e8[ e] |  % 3
  }
  \repeat volta 2 {
    g4 e8[ e] g4 e8[ e] |  % 4
  }
  \repeat volta 2 {
    c8[ c e e] c[ c e e] |  % 5
  }
  \repeat volta 2 {
    g8[ g e e] g[ g e e] |  % 6
  }
  \repeat volta 2 {
    g8[ g e e] c[ c e e] |  % 7
  }
  \repeat volta 2 {
    g8[ e c e] g[ e c e] |  % 8
  }
  \repeat volta 2 {
    g4 e8[ e] g4 e8[ e] |  % 9
  }
  \repeat volta 2 {
    \stemUp c4 \stemDown e \stemUp c \stemDown e |  % 10
  }
  \repeat volta 2 {
    \stemUp c2 c |  % 11
  }
  \stemDown c1 |  % 12
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "37."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.36) (minimum-distance . 9.36) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 4/4
        \rightXXXVII
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 4/4
      \leftXXXVII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak
\euterpes-space "-3.5"
\markup \line { \fontsize #-0.8 \line { "(1)" "Hold" "down" "these" "three" "notes" "with" "each" "hand" "without" "striking" "them," "while" "executing" "these" "12" "measures." } }
\pageBreak

% ----- No. 38 -----
\euterpes-space "4"
\markup \line { \hspace #3.5 \line { "Preparatory" "exercise" "for" "the" "study" "of" "scales." } }
\noPageBreak

rightXXXVIII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.65) (alignment-distances . (10.90)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 e^3 \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g^2 a^3 b^4 c^5] |  % 1
  \noBreak
    d,^1[ e^2 f^3 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 a^2 b^3 c^4 d^5] |  % 2
  \noBreak
    e,^1[ f g \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b c d e] |  % 3
  \noBreak
    f,^1[ g a \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 c d e f] |  % 4
  \noBreak
    g,^1[ a b \set stemRightBeamCount = 1 c^1 \change Staff = "upper" \set stemLeftBeamCount = 1 d e f g] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.76) (alignment-distances . (10.49)))
    \change Staff = "lower" a,^1[ b c \change Staff = "upper" \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e f g a] |  % 6
  \noBreak
    b,^1[ c d \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 f g a b] |  % 7
  \noBreak
    c,_1[ d e \set stemRightBeamCount = 1 f_1 \set stemLeftBeamCount = 1 g a b c] |  % 8
  \noBreak
    d,_1[ e f \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 a b c d] |  % 9
  \noBreak
    e,_1[ f g \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 b c d e] |  % 10
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.35) (alignment-distances . (10.58)))
    f,_1[ g a \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 c d e f] |  % 11
  \noBreak
    g,^1[ a b \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 d e f g] |  % 12
  \noBreak
    a,^1[ b c \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e f g a] |  % 13
  \noBreak
    b,^1[ c d \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 f g a b] |  % 14
  \noBreak
    c,^1[ d e \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g a b c] |  % 15
  \noBreak
    c,2^1 |  % 16
  \bar "||"
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.79) (alignment-distances . (10.21)))
    c'16^5[ b^4 a^3 \set stemRightBeamCount = 1 g^2 \set stemLeftBeamCount = 1 f^1 e^3 d^2 c^1] |  % 17
  \noBreak
    b'^5[ a g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d^3 c b] |  % 18
  \noBreak
    a'^5[ g f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c^3 b a] |  % 19
  \noBreak
    g'^5[ f e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b^3 a g] |  % 20
  \noBreak
    f'^5[ e d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a^3 g f] |  % 21
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.79) (alignment-distances . (9.83)))
    e'^5[ d c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g^3 f e] |  % 22
  \noBreak
    d'^5[ c b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f^3 e d] |  % 23
  \noBreak
    c'^5[ b a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e^3 d c] |  % 24
  \noBreak
    b'^5[ a g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d^3 c b] |  % 25
  \noBreak
    a'^5[ g f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c^3 b a] |  % 26
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.24) (alignment-distances . (9.78)))
    g'^5[ f e \set stemRightBeamCount = 1 d \change Staff = "lower" \set stemLeftBeamCount = 1 c b^3 a g] |  % 27
  \noBreak
    \change Staff = "upper" f'^5[ e d \change Staff = "lower" \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a^3 g f] |  % 28
  \noBreak
    \change Staff = "upper" e'^5[ d \change Staff = "lower" c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g^3 f e] |  % 29
  \noBreak
    d'^5[ c b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f^3 e d] |  % 30
  \noBreak
    c'^5[ b a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e^3 d c] |  % 31
  \noBreak
    \set fingeringOrientations = #'(left) \grace { s32 } <c'-5>2 |  % 32
  }
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.00) (alignment-distances . (9.25)))
  \repeat volta 2 {
    \change Staff = "upper" c16_1[ d e \set stemRightBeamCount = 1 f_1 \set stemLeftBeamCount = 1 g a b c] |  % 33
  \noBreak
    d,_1[ e f \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 a b c d] |  % 34
  \noBreak
    e,_1[ f g \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 b c d e] |  % 35
  \noBreak
    f,_1[ g a \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 c d e f] |  % 36
  \noBreak
    \stemDown g,^1[ a b \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 d e f g] |  % 37
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.23) (alignment-distances . (9.96)))
    a,^1[ b c \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e f g a] |  % 38
  \noBreak
    b,^1[ c d \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 f g a b] |  % 39
  \noBreak
    c,^1[ d e \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g a b c] |  % 40
  \noBreak
    d,^1[ e f \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 a b c d] |  % 41
  \noBreak
    e,^1[ f g \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b c d e] |  % 42
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.96) (alignment-distances . (11.33)))
    f,^1[ g a \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 c d e f] |  % 43
  \noBreak
    g,^1[ a b \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 d e f g] |  % 44
  \noBreak
    \ottava #1 \set Staff.ottavation = "8" a,^1[ b c \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e f g a] |  % 45
  \noBreak
    b,^1[ c d \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 f g a b] |  % 46
  \noBreak
    c,^1[ d e \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g a b c] |  % 47
  \noBreak
    \grace { s32 } <c,-1>2 \ottava #0 |  % 48
  \bar "||"
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.14) (alignment-distances . (10.94)))
    \ottava #1 \set Staff.ottavation = "8" c'16^5[ b a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e^3 d c] |  % 49
  \noBreak
    b'^5[ a g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d^3 c b] |  % 50
  \noBreak
    a'^5[ g f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c^3 b a] |  % 51
  \noBreak
    g'^5[ f e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b^3 a g] |  % 52
  \noBreak
    f'^5[ e d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a^3 g f] \ottava #0 |  % 53
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.08) (alignment-distances . (9.61)))
    \stemUp \ottava #1 \set Staff.ottavation = "8" e'^5[ d c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g_3 f e] \ottava #0 |  % 54
  \noBreak
    \stemDown d'^5[ c b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f^3 e d] |  % 55
  \noBreak
    c'^5[ b a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e^3 d c] |  % 56
  \noBreak
    b'^5[ a g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d^3 c b] |  % 57
  \noBreak
    a'^5[ g f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c^3 b a] |  % 58
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.25) (alignment-distances . (10.30)))
    g'^5[ f e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b^3 a g] |  % 59
  \noBreak
    f'^5[ e d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a^3 g f] |  % 60
  \noBreak
    \stemUp e'_5[ d c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g_3 f e] |  % 61
  \noBreak
    d'_5[ c b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f_3 e d] |  % 62
  \noBreak
    c'_5[ b a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e_3 d c] |  % 63
  \noBreak
    \stemDown c'2^5 |  % 64
  }
}

leftXXXVIII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ d_4 e_3 \set stemRightBeamCount = 1 f_2 \set stemLeftBeamCount = 1 g_1 a_3 b_2 c_1] |  % 1
    d,_5[ e_4 f_3 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 a_1 b_3 c_2 d_1] |  % 2
    e,_5[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c_3 d e] |  % 3
    f,_5[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d_3 e f] |  % 4
    g,_5[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e_3 f g] |  % 5
    a,_5[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f_3 g a] |  % 6
    b,_5[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g_3 a b] |  % 7
    c,^5[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a^3 b c] |  % 8
    d,^5[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b^3 c d] |  % 9
    e,^5[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c^3 d e] |  % 10
    f,^5[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d^3 e f] |  % 11
    g,^5[ a b \set stemRightBeamCount = 1 c \change Staff = "upper" \set stemLeftBeamCount = 1 d e_3 f g] |  % 12
    \change Staff = "lower" a,_5[ b c \change Staff = "upper" \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f_3 g a] |  % 13
    b,_5[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g_3 a b] |  % 14
    c,_5[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a_3 b c] |  % 15
    c,2-\tweak extra-offset #'(0.55 . 0) _5 |  % 16
    c'16_1[ b_2 a_3 \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 f_2 e_3 d_4 c_5] |  % 17
    b'_1[ a g \set stemRightBeamCount = 1 f_1 \set stemLeftBeamCount = 1 e d c b] |  % 18
    a'_1[ g f \set stemRightBeamCount = 1 e_1 \set stemLeftBeamCount = 1 d c b a] |  % 19
    g'_1[ f e \set stemRightBeamCount = 1 d_1 \change Staff = "lower" \set stemLeftBeamCount = 1 c b a g] |  % 20
    \change Staff = "upper" f'_1[ e d \set stemRightBeamCount = 1 c_1 \change Staff = "lower" \set stemLeftBeamCount = 1 b a g f] |  % 21
    \change Staff = "upper" e'_1[ d \change Staff = "lower" c \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 a g f e] |  % 22
    d'^1[ c b \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 g f e d] |  % 23
    c'^1[ b a \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 f e d c] |  % 24
    b'^1[ a g \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 e d c b] |  % 25
    a'^1[ g f \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 d c b a] |  % 26
    g'_1[ f e \set stemRightBeamCount = 1 d_1 \set stemLeftBeamCount = 1 c b a g] |  % 27
    f'_1[ e d \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 b a g f] |  % 28
    e'_1[ d c \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 a g f e] |  % 29
    d'_1[ c b \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 g f e d] |  % 30
    c'_1[ b a \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 f e d c] |  % 31
    \set fingeringOrientations = #'(left) \grace { s32 } <c'-1>2 |  % 32
  }
  \repeat volta 2 {
    \stemUp c16_1[ b a \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 f e d c] |  % 33
    d'_1[ c b \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 g f e d] |  % 34
    e'_1[ d c \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 a g f e] |  % 35
    f'_1[ e d \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 b a g f] |  % 36
    g'_1[ f e \set stemRightBeamCount = 1 d_1 \set stemLeftBeamCount = 1 c b a g] |  % 37
    \stemDown a'^1[ g f \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 d c b a] |  % 38
    b'^1[ a g \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 e d c b] |  % 39
    c'^1[ b a \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 f e d c] |  % 40
    d'^1[ c b \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 g f e d] |  % 41
    e'^1[ d c \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 a g f e] |  % 42
    f'^1[ e d \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 b a g f] |  % 43
    g'^1[ f e \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 c b a g] |  % 44
    a'^1[ g f \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 d c b a] |  % 45
    b'^1[ a g \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 e d c b] |  % 46
    c'^1[ b a \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 f e d c] |  % 47
    \grace { s32 } <c'-1>2 |  % 48
    c,16^5[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a^3 b c] |  % 49
    b,^5[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g^3 a b] |  % 50
    a,^5[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f^3 g a] |  % 51
    g,^5[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e^3 f g] |  % 52
    f,^5[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d^3 e f] |  % 53
    e,^5[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c^3 d e] |  % 54
    d,^5[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b^3 c d] |  % 55
    c,^5[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a^3 b c] |  % 56
    b,^5[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g^3 a b] |  % 57
    a,^5[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f^3 g a] |  % 58
    \stemUp g,_5[ a b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e_3 f g] |  % 59
    f,_5[ g a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d_3 e f] |  % 60
    e,_5[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c_3 d e] |  % 61
    d,_5[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b_3 c d] |  % 62
    c,_5[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a_3 b c] |  % 63
    c,2_5 |  % 64
  }
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "38."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.25) (minimum-distance . 10.25) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXXXVIII
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXXXVIII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 39: Cmaj -----
\markup \fill-line { \bold \fontsize #0.8 \line { "The" "12" "Major" "Scales," "and" "the" "12" "Minor" "Scales." } }
\noPageBreak
\euterpes-space "0.4"
\markup \fill-line { \fontsize #0.8 \line { "Each" "major" "scale" "is" "followed" "by" "its" "relative" "minor." } }
\noPageBreak
\euterpes-space "0.6"
\markup \line { \hspace #3.4 \override #'(line-width . 107.9) \justify-line { "There" "are" "two" "ways" "of" "playing" "the" "minor" "scale;" "we" "thought" "it" "best" "to" "give" "them" "here" "after" "each" "major" } }
\noPageBreak
\euterpes-space "-0.3"
\markup \line { \override #'(line-width . 111.3) \justify-line { "scale," "leaving" "it" "to" "the" "instructor" "to" "teach" "them" "as" "he" "sees" "fit." "We" "mark" "by" "a" "figure" "1" "the" "first" "(modern)" } }
\noPageBreak
\euterpes-space "-0.3"
\markup \line { \override #'(line-width . 111.3) \justify-line { "minor" "scale," "also" "termed" "the" "“harmonic" "minor" "scale;”" "and" "by" "a" "figure" "2" "the" "second" "(ancient)" "minor" } }
\noPageBreak
\euterpes-space "-0.3"
\markup \line { "scale," "also" "termed" "the" "“melodic" "minor" "scale.”" }
\noPageBreak
\euterpes-space "-0.2"
\markup \line { \hspace #3.4 \override #'(line-width . 107.9) \justify-line { "We" "know," "that" "the" "modern" "or" "harmonic" "minor" "scale" "has" "a" "minor" "sixth" "and" "the" "leading-note" "both" "a-" } }
\noPageBreak
\euterpes-space "-0.3"
\markup \line { \override #'(line-width . 111.3) \justify-line { "scending" "and" "descending;" "whereas" "the" "ancient" "or" "melodic" "minor" "scale" "has" "a" "major" "sixth" "and" "the" "leading" } }
\noPageBreak
\euterpes-space "-0.3"
\markup \line { "note" "is" "ascending," "and" "a" "minor" "seventh" "and" "minor" "sixth" "in" "descending." }
\noPageBreak

scaleACmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.7) (alignment-distances . (8.14)))
  \euterpes-bars "28.9 52.8 76.7 102.4"
  \change Staff = "lower" \stemUp c16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 11.70) \fontsize #1 \line { "C" "major." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.40 . 14.30) \fontsize #-2 \line { "M.M." \note-by-number #2 #0 #1 "= 60 to 120." }[ d^2 e^3 \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g^2 a^3 b^4 c'^1] |
  \noBreak
  \change Staff = "upper" d'16[ e' f'_1 \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 a' b' c''_1 d''] |
  \noBreak
  e''16[ f''^1 g'' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 b'' c'''^1 d''' e'''] |
  \noBreak
  f'''16^1[ g''' a''' \set stemRightBeamCount = 1 b''' \set stemLeftBeamCount = 1 c''''^5 b''' a''' g'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.6) (alignment-distances . (7.78)))
  \euterpes-bars "27.9 51.1 75.5 88.9 102.3 111.3"
  f'''16[ e'''^3 d''' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 \set fingeringOrientations = #'(left) <b''-4> a'' g'' f''] |
  \noBreak
  e''16^3[ d'' c'' \set stemRightBeamCount = 1 b'^4 \set stemLeftBeamCount = 1 a' g' f' e'^3] |
  \noBreak
  \change Staff = "lower" d'16[ c' b^4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f e^3 d] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <d'-1 a'-3 c''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <e'-1 g'-2 c''-5>4 \stemUp <d'-1 f'-2 g'-3 b'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <c'-1 e'-2 g'-3 c''-5>2
  \bar "|."
}

scaleACmajLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <c,-5>16[ <d,-\tweak extra-offset #'(1.15 . 1.45) -4> <e,-\tweak extra-offset #'(1.15 . 1.45) -3> \set stemRightBeamCount = 1 <f,-\tweak extra-offset #'(1.15 . 1.45) -2> \set stemLeftBeamCount = 1 <g,-\tweak extra-offset #'(1.15 . 1.45) -1> <a,-\tweak extra-offset #'(1.15 . 1.45) -3> b, <c-\tweak extra-offset #'(1.15 . 1.45) -1>] |
  \noBreak
  d16_4[ e f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_3 b c' d'_4] |
  \noBreak
  \change Staff = "upper" e'16[ f' g' \set stemRightBeamCount = 1 a'_3 \set stemLeftBeamCount = 1 b' c'' d''_4 e''] |
  \noBreak
  f''16[ g'' a''_3 \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 c'''_1 b'' a'' g''_1] |
  \break \noPageBreak
  f''16[ e'' d'' \set stemRightBeamCount = 1 c''_1 \set stemLeftBeamCount = 1 b' a' g'_1 f'] |
  \noBreak
  e'16[ d' \change Staff = "lower" c'_1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g_1 f e] |
  \noBreak
  d16[ c_1 b, \set stemRightBeamCount = 1 a, \set stemLeftBeamCount = 1 g,_1 f, e, d,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp c4^1 } \\ { \stemDown <c,-5>4 } >> \stemUp <f, f>4 |
  \stemUp <g, g>4 \stemUp <g,, g,>4 |
  \stemUp <c, c>2
  \bar "|."
}

scaleACmajSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*12 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "39."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \scaleACmajRight
      }
      \new Voice { \scaleACmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \scaleACmajLeft
    }
  >>
  \layout {
    indent = 18\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Amin1 -----
scaleAAminOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.0) (alignment-distances . (7.81)))
  \euterpes-bars "30.9 57.3 84.1 111.3"
  \change Staff = "lower" \stemUp a,16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 11.70) \fontsize #1 \line { "1." "A" "minor," "relative" "to" "C" "major." }[ b,^2 c^3 \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e^2 f^3 gis^4 a^1] |
  \noBreak
  b16[ c' \change Staff = "upper" d'_1 \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 f' gis' a'_1 b'] |
  \noBreak
  c''16[ d''^1 e'' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 gis'' a''^1 b'' c'''] |
  \noBreak
  d'''16^1[ e''' f''' \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 a'''^5 gis''' f''' e'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.4) (alignment-distances . (7.97)))
  \euterpes-bars "27.7 51.1 75.2 88.7 102.2 111.3"
  \set fingeringOrientations = #'(left) d'''16[ <c'''-3> b'' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 gis''^4 f'' e'' d''] |
  \noBreak
  c''16^3[ b' a' \set stemRightBeamCount = 1 gis'^4 \set stemLeftBeamCount = 1 f' e' d' c'^3] |
  \noBreak
  \change Staff = "lower" b16[ a gis^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d c^3 b,] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <b'-1 f''-3 a''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <c''-1 e''-2 a''-5>4 \stemDown <b'-1 d''-2 e''-3 gis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <a'-1 c''-2 e''-3 a''-5>2
  \bar "|."
}

scaleAAminOneLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <a,,-5>16[ <b,,-4> <c,-3> \set stemRightBeamCount = 1 <d,-2> \set stemLeftBeamCount = 1 <e,-1> <f,-3> <gis,-\tweak extra-offset #'(2.25 . 1.45) -2> <a,-1>] |
  \noBreak
  b,16_4[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f_3 gis a b_4] |
  \noBreak
  \change Staff = "upper" c'16[ d' e' \set stemRightBeamCount = 1 f'_3 \set stemLeftBeamCount = 1 gis' a' b'_4 c''] |
  \noBreak
  d''16[ e'' f''_3 \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 a'' gis'' f'' e''_1] |
  \break \noPageBreak
  d''16[ c'' b' \set stemRightBeamCount = 1 a'_1 \set stemLeftBeamCount = 1 gis' f' e'_1 d'] |
  \noBreak
  \change Staff = "lower" c'16[ b a_1 \set stemRightBeamCount = 1 gis \set stemLeftBeamCount = 1 f e_1 d c] |
  \noBreak
  b,16[ a,_1 gis, \set stemRightBeamCount = 1 f, \set stemLeftBeamCount = 1 e,_1 d, c, b,,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp a,4^1 } \\ { \stemDown <a,,-5>4 } >> \stemDown <d d'>4 |
  \stemDown <e e'>4 \stemUp <e, e>4 |
  \stemDown <a, a>2
  \bar "|."
}

scaleAAminOneSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key a \minor \time 2/4
        \scaleAAminOneRight
      }
      \new Voice { \scaleAAminOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key a \minor \time 2/4
      \scaleAAminOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Amin2 -----
scaleAAminTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.0) (alignment-distances . (7.91)))
  \euterpes-bars "30.8 57.2 84.0 111.3"
  \change Staff = "lower" \stemUp a,16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 11.70) \fontsize #1 \line { "2." "A" "minor," "relative" "to" "C" "major." }[ b,^2 c^3 \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e^2 fis^3 gis^4 a^1] |
  \noBreak
  b16[ c' \change Staff = "upper" d'_1 \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 fis' gis' a'_1 b'] |
  \noBreak
  c''16[ d''^1 e'' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 gis'' a''^1 b'' c'''] |
  \noBreak
  d'''16^1[ e''' fis''' \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 a'''^5 g''' f''' e'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.4) (alignment-distances . (7.85)))
  \euterpes-bars "27.5 50.9 75.2 88.8 102.1 111.3"
  \set fingeringOrientations = #'(left) d'''16[ <c'''-3> b'' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 g''^4 f'' e'' d''] |
  \noBreak
  c''16^3[ b' a' \set stemRightBeamCount = 1 g'^4 \set stemLeftBeamCount = 1 f' e' d' c'^3] |
  \noBreak
  \change Staff = "lower" b16[ a g^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d c^3 b,] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <b'-1 f''-3 a''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <c''-1 e''-2 a''-5>4 \stemDown <b'-1 d''-2 e''-3 gis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <a'-1 c''-2 e''-3 a''-5>2
  \bar "|."
}

scaleAAminTwoLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <a,,-5>16[ <b,,-4> <c,-3> \set stemRightBeamCount = 1 <d,-2> \set stemLeftBeamCount = 1 <e,-\tweak extra-offset #'(1.15 . 1.45) -1> <fis,-\tweak extra-offset #'(2.25 . 1.45) -3> <gis,-\tweak extra-offset #'(2.25 . 1.45) -2> <a,-\tweak extra-offset #'(1.15 . 1.45) -1>] |
  \noBreak
  b,16_4[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 fis_3 gis a b_4] |
  \noBreak
  \change Staff = "upper" c'16[ d' e' \set stemRightBeamCount = 1 fis'_3 \set stemLeftBeamCount = 1 gis' a' b'_4 c''] |
  \noBreak
  d''16[ e'' fis''_3 \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 a''_1 g'' f'' e''_1] |
  \break \noPageBreak
  d''16[ c'' b' \set stemRightBeamCount = 1 a'_1 \set stemLeftBeamCount = 1 g' f' e'_1 d'] |
  \noBreak
  \change Staff = "lower" c'16[ b a^1 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e^1 d c] |
  \noBreak
  b,16[ a,_1 g, \set stemRightBeamCount = 1 f, \set stemLeftBeamCount = 1 e,_1 d, c, b,,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp a,4^1 } \\ { \stemDown <a,,-5>4 } >> \stemDown <d d'>4 |
  \stemDown <e e'>4 \stemUp <e, e>4 |
  \stemDown <a, a>2
  \bar "|."
}

scaleAAminTwoSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key a \minor \time 2/4
        \scaleAAminTwoRight
      }
      \new Voice { \scaleAAminTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key a \minor \time 2/4
      \scaleAAminTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 39: Fmaj -----
scaleAFmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.76) (alignment-distances . (8.91)))
  \euterpes-bars "34.1 60.7 86.0 111.3"
  \change Staff = "lower" \stemUp f16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "F" "major." }[ g^2 a^3 \set stemRightBeamCount = 1 bes^4 \set stemLeftBeamCount = 1 c'^1 \change Staff = "upper" d'^2 e'^3 f'^1] |
  \noBreak
  g'16[ a' bes' \set stemRightBeamCount = 1 c''^1 \set stemLeftBeamCount = 1 d'' e'' f''^1 g''] |
  \noBreak
  a''16[ bes'' c'''^1 \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 e''' f'''^1 g''' a'''] |
  \noBreak
  bes'''16[ c''''^1 d'''' \set stemRightBeamCount = 1 e'''' \set stemLeftBeamCount = 1 f''''^4 e'''' d'''' c''''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.41) (alignment-distances . (8.77)))
  \euterpes-bars "31.5 55.3 78.3 91.2 103.4 111.3"
  bes'''16^4[ a''' g''' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 e'''^3 d''' c''' bes''^4] |
  \noBreak
  a''16[ g'' f'' \set stemRightBeamCount = 1 e''^3 \set stemLeftBeamCount = 1 d'' c'' bes'^4 a'] |
  \noBreak
  g'16[ f' e'^3 \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 c' \change Staff = "lower" bes^4 a g] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <g'-1 d''-3 f''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <a'-1 c''-2 f''-5>4 \stemDown <g'-1 bes'-2 c''-3 e''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <f'-1 a'-2 c''-3 f''-5>2
  \bar "|."
}

scaleAFmajLeft = {
  \change Staff = "lower" \stemDown f,16_5[ g,_4 a,_3 \set stemRightBeamCount = 1 bes,_2 \set stemLeftBeamCount = 1 c_1 d_3 e_2 f_1] |
  \noBreak
  g16_4[ a bes \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 \change Staff = "upper" d'_3 e' f' g'_4] |
  \noBreak
  a'16[ bes' c'' \set stemRightBeamCount = 1 d''_3 \set stemLeftBeamCount = 1 e'' f'' g''_4 a''] |
  \noBreak
  bes''16[ c''' d'''_3 \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 f'''_1 e''' d''' c'''_1] |
  \break \noPageBreak
  bes''16[ a'' g'' \set stemRightBeamCount = 1 f''_1 \set stemLeftBeamCount = 1 e'' d'' c''_1 bes'] |
  \noBreak
  a'16[ g' f'_1 \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 d' \change Staff = "lower" c'_1 bes a] |
  \noBreak
  g16[ f_1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_1 bes, a, g,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp f4^1 } \\ { \stemDown <f,-5>4 } >> \stemDown <bes, bes>4 |
  \stemDown <c c'>4 \stemUp <c, c>4 |
  \stemUp <f, f>2
  \bar "|."
}

scaleAFmajSpace = { s16*20 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key f \major \time 2/4
        \scaleAFmajRight
      }
      \new Voice { \scaleAFmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key f \major \time 2/4
      \scaleAFmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Dmin1 -----
scaleADminOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.76) (alignment-distances . (8.69)))
  \euterpes-bars "33.9 60.4 85.9 111.3"
  \change Staff = "lower" \stemUp d16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "1." "D" "minor." }[ e^2 f^3 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 a^2 bes^3 cis'^4 d'^1] |
  \noBreak
  \change Staff = "upper" e'16[ f' g'^1 \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 bes' cis'' d''^1 e''] |
  \noBreak
  f''16[ g''^1 a'' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 cis''' d'''^1 e''' f'''] |
  \noBreak
  g'''16^1[ a''' bes''' \set stemRightBeamCount = 1 cis'''' \set stemLeftBeamCount = 1 d''''^5 cis'''' bes''' a'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.76) (alignment-distances . (8.89)))
  \euterpes-bars "31.4 55.2 78.1 91.4 103.6 111.3"
  g'''16[ f'''^3 e''' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 cis'''^4 bes'' a'' g''] |
  \noBreak
  f''16^3[ e'' d'' \set stemRightBeamCount = 1 cis''^4 \set stemLeftBeamCount = 1 bes' a' g' f'^3] |
  \noBreak
  e'16[ d' cis'^4 \set stemRightBeamCount = 1 \change Staff = "lower" bes \set stemLeftBeamCount = 1 a g f^3 e] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <e'-1 bes'-3 d''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <f'-1 a'-2 d''-5>4 \stemUp <e'-1 g'-2 a'-3 cis''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <d'-1 f'-2 a'-3 d''-5>2
  \bar "|."
}

scaleADminOneLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <d,-5>16[ <e,-4> <f,-3> \set stemRightBeamCount = 1 <g,-2> \set stemLeftBeamCount = 1 <a,-1> bes,_3 cis_2 d_1] |
  \noBreak
  e16_4[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 bes_3 cis' \change Staff = "upper" d' e'_4] |
  \noBreak
  f'16[ g' a' \set stemRightBeamCount = 1 bes'_3 \set stemLeftBeamCount = 1 cis'' d'' e''_4 f''] |
  \noBreak
  g''16[ a'' bes''_3 \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 d'''_1 cis''' bes'' a''_1] |
  \break \noPageBreak
  g''16[ f'' e'' \set stemRightBeamCount = 1 d''_1 \set stemLeftBeamCount = 1 cis'' bes' a'_1 g'] |
  \noBreak
  f'16[ e' d'_1 \set stemRightBeamCount = 1 cis' \set stemLeftBeamCount = 1 \change Staff = "lower" bes a_1 g f] |
  \noBreak
  e16[ d_1 cis \set stemRightBeamCount = 1 bes, \set stemLeftBeamCount = 1 a,_1 g, f, e,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp d4^1 } \\ { \stemDown <d,-5>4 } >> \stemUp <g, g>4 |
  \stemDown <a, a>4 \stemUp <a,, a,>4 |
  \stemUp <d, d>2
  \bar "|."
}

scaleADminOneSpace = { s16*22 \ottava #1 \set Staff.ottavation = "8" s16*14 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key d \minor \time 2/4
        \scaleADminOneRight
      }
      \new Voice { \scaleADminOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key d \minor \time 2/4
      \scaleADminOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Dmin2 -----
scaleADminTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.62) (alignment-distances . (8.81)))
  \euterpes-bars "34.0 60.5 86.2 111.3"
  \change Staff = "lower" \stemUp d16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "2." "D" "minor." }[ e^2 f^3 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 a^2 b^3 cis'^4 d'^1] |
  \noBreak
  \change Staff = "upper" e'16[ f' g'_1 \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 b' cis'' d''^1 e''] |
  \noBreak
  f''16[ g''^1 a'' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 cis''' d'''^1 e''' f'''] |
  \noBreak
  g'''16^1[ a''' b''' \set stemRightBeamCount = 1 cis'''' \set stemLeftBeamCount = 1 d''''^5 c'''' bes''' a'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.71) (alignment-distances . (8.83)))
  \euterpes-bars "30.8 54.8 78.0 91.2 103.5 111.3"
  g'''16[ f'''^3 e''' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 c'''^4 bes'' a'' g''] |
  \noBreak
  f''16^3[ e'' d'' \set stemRightBeamCount = 1 c''^4 \set stemLeftBeamCount = 1 bes' a' g' f'^3] |
  \noBreak
  e'16[ d' c'^4 \set stemRightBeamCount = 1 \change Staff = "lower" bes \set stemLeftBeamCount = 1 a g f^3 e] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <e'-1 bes'-3 d''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <f'-1 a'-2 d''-5>4 \stemUp <e'-1 g'-2 a'-3 cis''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <d'-1 f'-2 a'-3 d''-5>2
  \bar "|."
}

scaleADminTwoLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <d,-5>16[ <e,-4> <f,-3> \set stemRightBeamCount = 1 <g,-2> \set stemLeftBeamCount = 1 <a,-1> <b,-\tweak extra-offset #'(2.25 . 1.45) -3> <cis-\tweak extra-offset #'(2.25 . 1.45) -2> <d-\tweak extra-offset #'(1.15 . 1.45) -1>] |
  \noBreak
  e16_4[ f g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_3 cis' \change Staff = "upper" d' e'_4] |
  \noBreak
  f'16[ g' a' \set stemRightBeamCount = 1 b'_3 \set stemLeftBeamCount = 1 cis'' d'' e''_4 f''] |
  \noBreak
  g''16[ a'' b''_3 \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 d'''_1 c''' bes'' a''_1] |
  \break \noPageBreak
  g''16[ f'' e'' \set stemRightBeamCount = 1 d''_1 \set stemLeftBeamCount = 1 c'' bes' a'_1 g'] |
  \noBreak
  f'16[ e' d'_1 \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 \change Staff = "lower" bes a_1 g f] |
  \noBreak
  e16[ d_1 c \set stemRightBeamCount = 1 bes, \set stemLeftBeamCount = 1 a,_1 g, f, e,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp d4^1 } \\ { \stemDown <d,-5>4 } >> \stemUp <g, g>4 |
  \stemDown <a, a>4 \stemUp <a,, a,>4 |
  \stemUp <d, d>2
  \bar "|."
}

scaleADminTwoSpace = { s16*20 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key d \minor \time 2/4
        \scaleADminTwoRight
      }
      \new Voice { \scaleADminTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key d \minor \time 2/4
      \scaleADminTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 39: Bbmaj -----
scaleABbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.58) (alignment-distances . (8.78)))
  \euterpes-bars "34.4 59.8 85.7 111.3"
  \change Staff = "lower" \stemUp bes,16^2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "B♭" "major." }[ c^1 d^2 \set stemRightBeamCount = 1 ees^3 \set stemLeftBeamCount = 1 f^1 g^2 a^3 bes^4] |
  \noBreak
  \change Staff = "upper" c'16^1[ d' ees' \set stemRightBeamCount = 1 f'^1 \set stemLeftBeamCount = 1 g' a' bes' c''^1] |
  \noBreak
  d''16[ ees'' f''^1 \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 a'' bes'' c'''^1 d'''] |
  \noBreak
  ees'''16[ f'''^1 g''' \set stemRightBeamCount = 1 a''' \set stemLeftBeamCount = 1 bes'''^4 a''' g''' f'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.79) (alignment-distances . (8.60)))
  \euterpes-bars "32.1 56.9 80.3 92.9 103.5 111.3"
  ees'''16^3[ d''' c''' \set stemRightBeamCount = 1 bes''^4 \set stemLeftBeamCount = 1 a'' g'' f'' ees''^3] |
  \noBreak
  d''16[ c'' bes'^4 \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 g' f' ees'^3 d'] |
  \noBreak
  \change Staff = "lower" c'16[ bes^4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f ees^3 d c] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <c'-1 g'-3 bes'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <d'-1 f'-2 bes'-5>4 \stemUp <c'-1 ees'-2 f'-3 a'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <bes-1 d'-2 f'-3 bes'-5>2
  \bar "|."
}

scaleABbmajLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <bes,,-3>16[ <c,-2> <d,-1> \set stemRightBeamCount = 1 <ees,-4> \set stemLeftBeamCount = 1 f,_3 g,_2 a,_1 bes,_3] |
  \noBreak
  c16[ d ees_4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a bes_3 c'] |
  \noBreak
  \change Staff = "upper" d'16[ ees'_4 f' \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 a' bes'_3 c'' d''] |
  \noBreak
  ees''16_4[ f'' g'' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 bes''_2 a''_1 g'' f''] |
  \break \noPageBreak
  ees''16[ d''_1 c'' \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 a'_1 g' f' ees'] |
  \noBreak
  d'16_1[ c' \change Staff = "lower" bes \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 g f ees d_1] |
  \noBreak
  c16[ bes, a,_1 \set stemRightBeamCount = 1 g, \set stemLeftBeamCount = 1 f, ees, d,_1 c,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp bes,4^2 } \\ { \stemDown <bes,,-3>4 } >> \stemUp <ees, ees>4 |
  \stemUp <f, f>4 \stemUp <f,, f,>4 |
  \stemUp <bes,, bes,>2
  \bar "|."
}

scaleABbmajSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key bes \major \time 2/4
        \scaleABbmajRight
      }
      \new Voice { \scaleABbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key bes \major \time 2/4
      \scaleABbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Gmin1 -----
scaleAGminOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.77) (alignment-distances . (8.77)))
  \euterpes-bars "34.6 60.1 85.6 111.3"
  \change Staff = "lower" \stemUp g16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "1." "G" "minor." }[ a^2 bes^3 \set stemRightBeamCount = 1 c'^1 \set stemLeftBeamCount = 1 \change Staff = "upper" d'^2 ees'^3 fis'^4 g'^1] |
  \noBreak
  a'16[ bes' c''^1 \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 ees'' fis'' g''^1 a''] |
  \noBreak
  bes''16[ c'''^1 d''' \set stemRightBeamCount = 1 ees''' \set stemLeftBeamCount = 1 fis''' g'''^1 a''' bes'''] |
  \noBreak
  c''''16^1[ d'''' ees'''' \set stemRightBeamCount = 1 fis'''' \set stemLeftBeamCount = 1 g''''^5 fis'''' ees'''' d''''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.76) (alignment-distances . (8.74)))
  \euterpes-bars "32.1 57.0 80.4 92.9 103.5 111.3"
  c''''16[ bes'''^3 a''' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 fis'''^4 ees''' d''' c'''] |
  \noBreak
  bes''16^3[ a'' g'' \set stemRightBeamCount = 1 fis''^4 \set stemLeftBeamCount = 1 ees'' d'' c'' bes'^3] |
  \noBreak
  a'16[ g' fis'^4 \set stemRightBeamCount = 1 ees' \set stemLeftBeamCount = 1 d' c' \change Staff = "lower" bes^3 a] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <a'-1 ees''-3 g''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <bes'-1 d''-2 g''-5>4 \stemDown <a'-1 c''-2 d''-3 fis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <g'-1 bes'-2 d''-3 g''-5>2
  \bar "|."
}

scaleAGminOneLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <g,-5>16[ <a,-4> <bes,-3> \set stemRightBeamCount = 1 <c-2> \set stemLeftBeamCount = 1 <d-1> <ees-3> fis^2 g^1] |
  \noBreak
  a16^4[ bes c' \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 \change Staff = "upper" ees'_3 fis' g' a'_4] |
  \noBreak
  bes'16[ c'' d'' \set stemRightBeamCount = 1 ees''_3 \set stemLeftBeamCount = 1 fis'' g'' a''_4 bes''] |
  \noBreak
  c'''16[ d''' ees'''_3 \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 g'''_1 fis''' ees''' d'''_1] |
  \break \noPageBreak
  c'''16[ bes'' a'' \set stemRightBeamCount = 1 g''_1 \set stemLeftBeamCount = 1 fis'' ees'' d''_1 c''] |
  \noBreak
  bes'16[ a' g'_1 \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 ees' d'_1 c' bes] |
  \noBreak
  \change Staff = "lower" a16[ g^1 fis \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 d^1 c bes, a,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp g4^1 } \\ { \stemDown <g,-5>4 } >> \stemDown <c c'>4 |
  \stemDown <d d'>4 \stemUp <d, d>4 |
  \stemUp <g, g>2
  \bar "|."
}

scaleAGminOneSpace = { s16*20 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key g \minor \time 2/4
        \scaleAGminOneRight
      }
      \new Voice { \scaleAGminOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key g \minor \time 2/4
      \scaleAGminOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Gmin2 -----
scaleAGminTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.44) (alignment-distances . (8.94)))
  \euterpes-bars "34.6 60.2 85.7 111.3"
  \change Staff = "lower" \stemUp g16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "2." "G" "minor." }[ a^2 bes^3 \set stemRightBeamCount = 1 c'^1 \set stemLeftBeamCount = 1 \change Staff = "upper" d'^2 e'^3 fis'^4 g'^1] |
  \noBreak
  a'16[ bes' c''^1 \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 e'' fis'' g''^1 a''] |
  \noBreak
  bes''16[ c'''^1 d''' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 fis''' g'''^1 a''' bes'''] |
  \noBreak
  c''''16^1[ d'''' e'''' \set stemRightBeamCount = 1 fis'''' \set stemLeftBeamCount = 1 g''''^5 f'''' ees'''' d''''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.62) (alignment-distances . (8.86)))
  \euterpes-bars "29.8 55.4 79.9 92.8 103.7 111.3"
  c''''16[ bes'''^3 a''' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 f'''^4 ees''' d''' c'''] |
  \noBreak
  bes''16^3[ a'' g'' \set stemRightBeamCount = 1 f''^4 \set stemLeftBeamCount = 1 ees'' d'' c'' bes'^3] |
  \noBreak
  a'16[ g' f'^4 \set stemRightBeamCount = 1 ees' \set stemLeftBeamCount = 1 d' c' \change Staff = "lower" bes^3 a] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <a'-1 ees''-3 g''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <bes'-1 d''-2 g''-5>4 \stemDown <a'-1 c''-2 d''-3 fis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <g'-1 bes'-2 d''-3 g''-5>2
  \bar "|."
}

scaleAGminTwoLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <g,-5>16[ <a,-4> <bes,-3> \set stemRightBeamCount = 1 <c-2> \set stemLeftBeamCount = 1 <d-1> e^3 fis g] |
  \noBreak
  a16_4[ bes c' \set stemRightBeamCount = 1 d' \set stemLeftBeamCount = 1 \change Staff = "upper" e'_3 fis' g' a'_4] |
  \noBreak
  bes'16[ c'' d'' \set stemRightBeamCount = 1 e''_3 \set stemLeftBeamCount = 1 fis'' g'' a''_4 bes''] |
  \noBreak
  c'''16[ d''' e'''_3 \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 g'''_1 f''' ees''' d'''_1] |
  \break \noPageBreak
  c'''16[ bes'' a'' \set stemRightBeamCount = 1 g''_1 \set stemLeftBeamCount = 1 f'' ees'' d''_1 c''] |
  \noBreak
  bes'16[ a' g'_1 \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 ees' d'_1 c' bes] |
  \noBreak
  \change Staff = "lower" a16[ g^1 f \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 d^1 c bes, a,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp g4^1 } \\ { \stemDown <g,-5>4 } >> \stemDown <c c'>4 |
  \stemDown <d d'>4 \stemUp <d, d>4 |
  \stemUp <g, g>2
  \bar "|."
}

scaleAGminTwoSpace = { s16*20 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key g \minor \time 2/4
        \scaleAGminTwoRight
      }
      \new Voice { \scaleAGminTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key g \minor \time 2/4
      \scaleAGminTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 39: Ebmaj -----
scaleAEbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.46) (alignment-distances . (8.71)))
  \euterpes-bars "34.0 59.5 85.8 111.3"
  \change Staff = "lower" \stemUp ees16^2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "E♭" "major." }[ f^1 g^2 \set stemRightBeamCount = 1 aes^3 \set stemLeftBeamCount = 1 bes^4 c'^1 \change Staff = "upper" d'^2 ees'^3] |
  \noBreak
  f'16^1[ g' aes' \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 c''^1 d'' ees'' f''^1] |
  \noBreak
  g''16[ aes'' bes'' \set stemRightBeamCount = 1 c'''^1 \set stemLeftBeamCount = 1 d''' ees''' f'''^1 g'''] |
  \noBreak
  aes'''16[ bes''' c''''^1 \set stemRightBeamCount = 1 d'''' \set stemLeftBeamCount = 1 ees''''^3 d'''' c'''' bes'''^4] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.63) (alignment-distances . (8.74)))
  \euterpes-bars "32.5 56.5 80.2 92.1 103.7 111.3"
  aes'''16[ g''' f''' \set stemRightBeamCount = 1 ees'''^3 \set stemLeftBeamCount = 1 d''' c''' bes''^4 aes''] |
  \noBreak
  g''16[ f'' ees''^3 \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 c'' bes'^4 aes' g'] |
  \noBreak
  f'16[ ees'^3 d' \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 \change Staff = "lower" bes^4 aes g f] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <f'-1 c''-3 ees''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <g'-1 bes'-2 ees''-5>4 \stemUp <f'-1 aes'-2 bes'-3 d''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <ees'-1 g'-2 bes'-3 ees''-5>2
  \bar "|."
}

scaleAEbmajLeft = {
  \change Staff = "lower" \stemDown ees,16_3[ f,_2 g,_1 \set stemRightBeamCount = 1 aes,_4 \set stemLeftBeamCount = 1 bes,_3 c_2 d_1 ees_3] |
  \noBreak
  f16[ g aes_4 \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 \change Staff = "upper" c' d' ees'_3 f'] |
  \noBreak
  g'16[ aes'_4 bes' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 d'' ees''_3 f'' g''] |
  \noBreak
  aes''16_4[ bes'' c''' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 ees'''_2 d'''_1 c''' bes''] |
  \break \noPageBreak
  aes''16[ g''_1 f'' \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 d''_1 c'' bes' aes'] |
  \noBreak
  g'16_1[ f' ees' \set stemRightBeamCount = 1 d'_1 \set stemLeftBeamCount = 1 \change Staff = "lower" c' bes aes g_1] |
  \noBreak
  f16[ ees d_1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 bes, aes, g,_1 f,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp ees4^2 } \\ { \stemDown <ees,-3>4 } >> \stemDown <aes, aes>4 |
  \stemDown <bes, bes>4 \stemUp <bes,, bes,>4 |
  \stemUp <ees, ees>2
  \bar "|."
}

scaleAEbmajSpace = { s16*20 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key ees \major \time 2/4
        \scaleAEbmajRight
      }
      \new Voice { \scaleAEbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key ees \major \time 2/4
      \scaleAEbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Cmin1 -----
scaleACminOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.54) (alignment-distances . (8.39)))
  \euterpes-bars "34.2 59.5 85.9 111.3"
  \change Staff = "lower" \stemUp c16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "1." "C" "minor." }[ d^2 ees^3 \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g^2 aes^3 b^4 c'^1] |
  \noBreak
  \change Staff = "upper" d'16[ ees' f'^1 \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 aes' b' c''^1 d''] |
  \noBreak
  ees''16[ f''^1 g'' \set stemRightBeamCount = 1 aes'' \set stemLeftBeamCount = 1 b'' c'''^1 d''' ees'''] |
  \noBreak
  f'''16^1[ g''' aes''' \set stemRightBeamCount = 1 b''' \set stemLeftBeamCount = 1 c''''^5 b''' aes''' g'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.42) (alignment-distances . (8.73)))
  \euterpes-bars "32.4 56.6 80.3 92.1 103.9 111.3"
  f'''16[ ees'''^3 d''' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 b''^4 aes'' g'' f''] |
  \noBreak
  ees''16^3[ d'' c'' \set stemRightBeamCount = 1 b'^4 \set stemLeftBeamCount = 1 aes' g' f' ees'^3] |
  \noBreak
  d'16[ c' \change Staff = "lower" b^4 \set stemRightBeamCount = 1 aes \set stemLeftBeamCount = 1 g f ees^3 d] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <d'-1 aes'-3 c''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <ees'-1 g'-2 c''-5>4 \stemUp <d'-1 f'-2 g'-3 b'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <c'-1 ees'-2 g'-3 c''-5>2
  \bar "|."
}

scaleACminOneLeft = {
  \change Staff = "lower" \stemDown c,16_5[ d,_4 ees,_3 \set stemRightBeamCount = 1 f,_2 \set stemLeftBeamCount = 1 g,_1 aes,_3 b,_2 c_1] |
  \noBreak
  d16_4[ ees f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 aes_3 b c' d'_4] |
  \noBreak
  \change Staff = "upper" ees'16[ f' g' \set stemRightBeamCount = 1 aes'_3 \set stemLeftBeamCount = 1 b' c'' d''_4 ees''] |
  \noBreak
  f''16[ g'' aes''_3 \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 c'''_1 b'' aes'' g''_1] |
  \break \noPageBreak
  f''16[ ees'' d'' \set stemRightBeamCount = 1 c''_1 \set stemLeftBeamCount = 1 b' aes' g'_1 f'] |
  \noBreak
  ees'16[ d' c'_1 \set stemRightBeamCount = 1 \change Staff = "lower" b \set stemLeftBeamCount = 1 aes g_1 f ees] |
  \noBreak
  d16[ c_1 b, \set stemRightBeamCount = 1 aes, \set stemLeftBeamCount = 1 g,_1 f, ees, d,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp c4^1 } \\ { \stemDown <c,-5>4 } >> \stemUp <f, f>4 |
  \stemUp <g, g>4 \stemUp <g,, g,>4 |
  \stemUp <c, c>2
  \bar "|."
}

scaleACminOneSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*12 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \minor \time 2/4
        \scaleACminOneRight
      }
      \new Voice { \scaleACminOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \minor \time 2/4
      \scaleACminOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Cmin2 -----
scaleACminTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.33) (alignment-distances . (8.74)))
  \euterpes-bars "34.0 59.6 85.6 111.3"
  \change Staff = "lower" \stemUp c16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "2." "C" "minor." }[ d^2 ees^3 \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 g^2 a^3 b^4 c'^1] |
  \noBreak
  \change Staff = "upper" d'16[ ees' f'^1 \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 a' b' c''^1 d''] |
  \noBreak
  ees''16[ f''^1 g'' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 b'' c'''^1 d''' ees'''] |
  \noBreak
  f'''16^1[ g''' a''' \set stemRightBeamCount = 1 b''' \set stemLeftBeamCount = 1 c'''' bes''' aes''' g'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.50) (alignment-distances . (8.32)))
  \euterpes-bars "32.4 56.5 80.2 92.0 103.9 111.3"
  f'''16[ ees'''^3 d''' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 bes''^4 aes'' g'' f''] |
  \noBreak
  ees''16^3[ d'' c'' \set stemRightBeamCount = 1 bes'^4 \set stemLeftBeamCount = 1 aes' g' f' ees'^3] |
  \noBreak
  d'16[ c' \change Staff = "lower" bes^4 \set stemRightBeamCount = 1 aes \set stemLeftBeamCount = 1 g f ees^3 d] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <d'-1 aes'-3 c''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <ees'-1 g'-2 c''-5>4 \stemUp <d'-1 f'-2 g'-3 b'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <c'-1 ees'-2 g'-3 c''-5>2
  \bar "|."
}

scaleACminTwoLeft = {
  \change Staff = "lower" \stemDown c,16_5[ d,_4 ees,_3 \set stemRightBeamCount = 1 f,_2 \set stemLeftBeamCount = 1 g,_1 a,_3 b,_2 c_1] |
  \noBreak
  d16_4[ ees f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a_3 b c' d'_4] |
  \noBreak
  \change Staff = "upper" ees'16[ f' g' \set stemRightBeamCount = 1 a'_3 \set stemLeftBeamCount = 1 b' c'' d''_4 ees''] |
  \noBreak
  f''16[ g'' a''_3 \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 c'''_1 bes'' aes'' g''_1] |
  \break \noPageBreak
  f''16[ ees'' d'' \set stemRightBeamCount = 1 c''_1 \set stemLeftBeamCount = 1 bes' aes' g'_1 f'] |
  \noBreak
  ees'16[ d' c'_1 \set stemRightBeamCount = 1 \change Staff = "lower" bes \set stemLeftBeamCount = 1 aes g_1 f ees] |
  \noBreak
  d16[ c_1 bes, \set stemRightBeamCount = 1 aes, \set stemLeftBeamCount = 1 g,_1 f, ees, d,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp c4^1 } \\ { \stemDown <c,-5>4 } >> \stemUp <f, f>4 |
  \stemUp <g, g>4 \stemUp <g,, g,>4 |
  \stemUp <c, c>2
  \bar "|."
}

scaleACminTwoSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*12 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \minor \time 2/4
        \scaleACminTwoRight
      }
      \new Voice { \scaleACminTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \minor \time 2/4
      \scaleACminTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 39: Abmaj -----
scaleAAbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.52) (alignment-distances . (8.84)))
  \euterpes-bars "34.9 60.0 85.4 111.3"
  \change Staff = "lower" \stemUp aes,16^2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "A♭" "major." }[ bes,^3 c^1 \set stemRightBeamCount = 1 des^2 \set stemLeftBeamCount = 1 ees^3 f^1 g aes] |
  \noBreak
  bes16[ c'^1 \change Staff = "upper" des' \set stemRightBeamCount = 1 ees' \set stemLeftBeamCount = 1 f'^1 g' aes' bes'] |
  \noBreak
  c''16^1[ des'' ees'' \set stemRightBeamCount = 1 f''^1 \set stemLeftBeamCount = 1 g'' aes'' bes'' c'''^1] |
  \noBreak
  des'''16[ ees''' f'''^1 \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 aes'''^3 g''' f''' ees'''^3] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.28) (alignment-distances . (9.13)))
  \euterpes-bars "33.3 56.7 80.7 91.2 102.2 111.3"
  des'''16[ c''' bes''^4 \set stemRightBeamCount = 1 aes'' \set stemLeftBeamCount = 1 g'' f'' ees''^3 des''] |
  \noBreak
  c''16[ bes'^4 aes' \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 f' ees'^3 des' c'] |
  \noBreak
  \change Staff = "lower" bes16^4[ aes g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 ees^3 des c bes,^3] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <bes'-1 f''-3 aes''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <c''-1 ees''-2 aes''-5>4 \stemDown <bes'-1 des''-2 ees''-3 g''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <aes'-1 c''-2 ees''-3 aes''-5>2
  \bar "|."
}

scaleAAbmajLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <aes,,-3>16[ <bes,,-2> <c,-1> \set stemRightBeamCount = 1 <des,-4> \set stemLeftBeamCount = 1 <ees,-3> <f,-2> <g,-1> <aes,-3>] |
  \noBreak
  bes,16[ c des_4 \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 f g aes_3 bes] |
  \noBreak
  \change Staff = "upper" c'16[ des'_4 ees' \set stemRightBeamCount = 1 f' \set stemLeftBeamCount = 1 g' aes'_3 bes' c''] |
  \noBreak
  des''16_4[ ees'' f'' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 aes''_2 g''_1 f'' ees''] |
  \break \noPageBreak
  des''16[ c''_1 bes' \set stemRightBeamCount = 1 aes' \set stemLeftBeamCount = 1 g'_1 f' ees' des'] |
  \noBreak
  \change Staff = "lower" c'16^1[ bes aes \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 f ees des <c-1>] |
  \noBreak
  bes,16[ aes, <g,-1> \set stemRightBeamCount = 1 f, \set stemLeftBeamCount = 1 ees, des, <c,-1> bes,,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp aes,4^2 } \\ { \stemDown <aes,,-3>4 } >> \stemDown <des des'>4 |
  \stemDown <ees ees'>4 \stemUp <ees, ees>4 |
  \stemDown <aes, aes>2
  \bar "|."
}

scaleAAbmajSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key aes \major \time 2/4
        \scaleAAbmajRight
      }
      \new Voice { \scaleAAbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key aes \major \time 2/4
      \scaleAAbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Fmin1 -----
scaleAFminOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.85) (alignment-distances . (8.56)))
  \euterpes-bars "34.7 60.0 85.7 111.3"
  \change Staff = "lower" \stemUp f16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "1." "F" "minor." }[ g^2 aes^3 \set stemRightBeamCount = 1 bes^4 \set stemLeftBeamCount = 1 \change Staff = "upper" c'^1 des'^2 e'^3 f'^1] |
  \noBreak
  g'16[ aes' bes' \set stemRightBeamCount = 1 c''^1 \set stemLeftBeamCount = 1 des'' e'' f''^1 g''] |
  \noBreak
  aes''16[ bes'' c'''^1 \set stemRightBeamCount = 1 des''' \set stemLeftBeamCount = 1 e''' f'''^1 g''' aes'''] |
  \noBreak
  bes'''16[ c''''^1 des'''' \set stemRightBeamCount = 1 e'''' \set stemLeftBeamCount = 1 f''''^4 e'''' des'''' c''''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.02) (alignment-distances . (8.95)))
  \euterpes-bars "33.1 56.7 80.5 91.8 102.7 111.3"
  bes'''16^4[ aes''' g''' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 e'''^3 des''' c''' bes''^4] |
  \noBreak
  aes''16[ g'' f'' \set stemRightBeamCount = 1 e''^3 \set stemLeftBeamCount = 1 des'' c'' bes'^4 aes'] |
  \noBreak
  g'16[ f' e'^3 \set stemRightBeamCount = 1 des' \set stemLeftBeamCount = 1 c' \change Staff = "lower" bes^4 aes g] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <g'-1 des''-3 f''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <aes'-1 c''-2 f''-5>4 \stemDown <g'-1 bes'-2 c''-3 e''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <f'-1 aes'-2 c''-3 f''-5>2
  \bar "|."
}

scaleAFminOneLeft = {
  \change Staff = "lower" \stemDown f,16_5[ g,_4 aes,_3 \set stemRightBeamCount = 1 bes,_2 \set stemLeftBeamCount = 1 c_1 des_3 e_2 f_1] |
  \noBreak
  g16_4[ aes bes \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 \change Staff = "upper" des'_3 e' f' g'_4] |
  \noBreak
  aes'16[ bes' c'' \set stemRightBeamCount = 1 des''_3 \set stemLeftBeamCount = 1 e'' f'' g''_4 aes''] |
  \noBreak
  bes''16[ c''' des'''_3 \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 f'''_1 e''' des''' c'''_1] |
  \break \noPageBreak
  bes''16[ aes'' g'' \set stemRightBeamCount = 1 f''_1 \set stemLeftBeamCount = 1 e'' des'' c''_1 bes'] |
  \noBreak
  aes'16[ g' f'_1 \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 des' c'_1 \change Staff = "lower" bes aes] |
  \noBreak
  g16[ f_1 e \set stemRightBeamCount = 1 des \set stemLeftBeamCount = 1 c_1 bes, aes, g,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp f4^1 } \\ { \stemDown <f,-5>4 } >> \stemDown <bes, bes>4 |
  \stemDown <c c'>4 \stemUp <c, c>4 |
  \stemUp <f, f>2
  \bar "|."
}

scaleAFminOneSpace = { s16*20 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key f \minor \time 2/4
        \scaleAFminOneRight
      }
      \new Voice { \scaleAFminOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key f \minor \time 2/4
      \scaleAFminOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Fmin2 -----
scaleAFminTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.10) (alignment-distances . (8.88)))
  \euterpes-bars "34.5 59.8 85.7 111.3"
  \change Staff = "lower" \stemUp f16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "2." "F" "minor." }[ g^2 aes^3 \set stemRightBeamCount = 1 bes^4 \set stemLeftBeamCount = 1 \change Staff = "upper" c'^1 d'^2 e'^3 f'^1] |
  \noBreak
  g'16[ aes' bes' \set stemRightBeamCount = 1 c''^1 \set stemLeftBeamCount = 1 d'' e'' f''^1 g''] |
  \noBreak
  aes''16[ bes'' c'''^1 \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 e''' f'''^1 g''' aes'''] |
  \noBreak
  bes'''16[ c''''^1 d'''' \set stemRightBeamCount = 1 e'''' \set stemLeftBeamCount = 1 f''''^4 ees'''' des'''' c''''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.34) (alignment-distances . (9.04)))
  \euterpes-bars "32.8 56.4 80.1 91.8 102.5 111.3"
  bes'''16^4[ aes''' g''' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 ees'''^3 des''' c''' bes''^4] |
  \noBreak
  aes''16[ g'' f'' \set stemRightBeamCount = 1 ees''^3 \set stemLeftBeamCount = 1 des'' c'' bes'^4 aes'] |
  \noBreak
  g'16[ f' ees'^3 \set stemRightBeamCount = 1 des' \set stemLeftBeamCount = 1 \change Staff = "lower" c' bes^4 aes g] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <g'-1 des''-3 f''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <aes'-1 c''-2 f''-5>4 \stemDown <g'-1 bes'-2 c''-3 e''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <f'-1 aes'-2 c''-3 f''-5>2
  \bar "|."
}

scaleAFminTwoLeft = {
  \change Staff = "lower" \stemDown f,16_5[ g,_4 aes,_3 \set stemRightBeamCount = 1 bes,_2 \set stemLeftBeamCount = 1 c_1 d_3 e_2 f_1] |
  \noBreak
  g16_4[ aes bes \set stemRightBeamCount = 1 c' \set stemLeftBeamCount = 1 \change Staff = "upper" d'_3 e' f' g'_4] |
  \noBreak
  aes'16[ bes' c'' \set stemRightBeamCount = 1 d''_3 \set stemLeftBeamCount = 1 e'' f'' g''_4 aes''] |
  \noBreak
  bes''16[ c''' d'''_3 \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 f'''_1 ees''' des''' c'''_1] |
  \break \noPageBreak
  bes''16[ aes'' g'' \set stemRightBeamCount = 1 f''_1 \set stemLeftBeamCount = 1 ees'' des'' c''_1 bes'] |
  \noBreak
  aes'16[ g' f'_1 \set stemRightBeamCount = 1 ees' \set stemLeftBeamCount = 1 des' c'_1 \change Staff = "lower" bes aes] |
  \noBreak
  g16[ f_1 ees \set stemRightBeamCount = 1 des \set stemLeftBeamCount = 1 c_1 bes, aes, g,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp f4^1 } \\ { \stemDown <f,-5>4 } >> \stemDown <bes, bes>4 |
  \stemDown <c c'>4 \stemUp <c, c>4 |
  \stemUp <f, f>2
  \bar "|."
}

scaleAFminTwoSpace = { s16*20 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key f \minor \time 2/4
        \scaleAFminTwoRight
      }
      \new Voice { \scaleAFminTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key f \minor \time 2/4
      \scaleAFminTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 39: Dbmaj -----
scaleADbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.80) (alignment-distances . (9.37)))
  \euterpes-bars "36.9 61.4 84.8 111.3"
  \change Staff = "lower" \stemUp des16^2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "D♭" "major." }[ ees^3 f^1 \set stemRightBeamCount = 1 ges^2 \set stemLeftBeamCount = 1 aes^3 bes^4 c'^1 des'] |
  \noBreak
  \change Staff = "upper" ees'16[ f'^1 ges' \set stemRightBeamCount = 1 aes' \set stemLeftBeamCount = 1 bes' c''^1 des'' ees''] |
  \noBreak
  f''16^1[ ges'' aes'' \set stemRightBeamCount = 1 bes'' \set stemLeftBeamCount = 1 c'''^1 des''' ees''' f'''^1] |
  \noBreak
  ges'''16[ aes''' bes''' \set stemRightBeamCount = 1 c''''^1 \set stemLeftBeamCount = 1 des''''^2 c''''^1 bes'''^4 aes'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.51) (alignment-distances . (8.67)))
  \euterpes-bars "34.9 58.6 81.8 93.8 104.7 111.3"
  ges'''16[ f''' ees'''^3 \set stemRightBeamCount = 1 des''' \set stemLeftBeamCount = 1 c''' bes''^4 aes'' ges''] |
  \noBreak
  f''16[ ees''^3 des'' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 bes'^4 aes' ges' f'] |
  \noBreak
  ees'16^3[ des' c' \set stemRightBeamCount = 1 \change Staff = "lower" bes^4 \set stemLeftBeamCount = 1 aes ges f ees^3] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <ees'-1 bes'-3 des''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <f'-1 aes'-2 des''-5>4 \stemUp <ees'-1 ges'-2 aes'-3 c''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <des'-1 f'-2 aes'-3 des''-5>2
  \bar "|."
}

scaleADbmajLeft = {
  \change Staff = "lower" \stemDown des,16_3[ ees,_2 f,_1 \set stemRightBeamCount = 1 ges,_4 \set stemLeftBeamCount = 1 aes,_3 bes,_2 c_1 des_3] |
  \noBreak
  ees16[ f ges_4 \set stemRightBeamCount = 1 aes \set stemLeftBeamCount = 1 bes c' \change Staff = "upper" des'_3 ees'] |
  \noBreak
  f'16[ ges'_4 aes' \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 c'' des''_3 ees'' f''] |
  \noBreak
  ges''16_4[ aes'' bes'' \set stemRightBeamCount = 1 c'''_1 \set stemLeftBeamCount = 1 des'''_2 c'''_1 bes'' aes''] |
  \break \noPageBreak
  ges''16[ f''_1 ees'' \set stemRightBeamCount = 1 des'' \set stemLeftBeamCount = 1 c''_1 bes' aes' ges'] |
  \noBreak
  f'16_1[ ees' des' \set stemRightBeamCount = 1 c'_1 \set stemLeftBeamCount = 1 \change Staff = "lower" bes aes ges f_1] |
  \noBreak
  ees16[ des c_1 \set stemRightBeamCount = 1 bes, \set stemLeftBeamCount = 1 aes, ges, f,_1 ees,] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp des4^2 } \\ { \stemDown <des,-3>4 } >> \stemUp <ges, ges>4 |
  \stemDown <aes, aes>4 \stemUp <aes,, aes,>4 |
  \stemUp <des, des>2
  \bar "|."
}

scaleADbmajSpace = { s16*22 \ottava #1 \set Staff.ottavation = "8" s16*14 \ottava #0 s16*20 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key des \major \time 2/4
        \scaleADbmajRight
      }
      \new Voice { \scaleADbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key des \major \time 2/4
      \scaleADbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Bbmin1 -----
scaleABbminOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.72) (alignment-distances . (8.49)))
  \euterpes-bars "36.8 61.4 85.0 111.3"
  \change Staff = "lower" \stemUp bes,16^2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "1." "B♭" "minor." }[ c^1 des^2 \set stemRightBeamCount = 1 ees^3 \set stemLeftBeamCount = 1 f^1 ges^2 a^3 bes^4] |
  \noBreak
  \change Staff = "upper" c'16^1[ des' ees' \set stemRightBeamCount = 1 f'^1 \set stemLeftBeamCount = 1 ges' a' bes' c''^1] |
  \noBreak
  des''16[ ees'' f''^1 \set stemRightBeamCount = 1 ges'' \set stemLeftBeamCount = 1 a'' bes'' c'''^1 des'''] |
  \noBreak
  ees'''16[ f'''^1 ges''' \set stemRightBeamCount = 1 a''' \set stemLeftBeamCount = 1 bes'''^4 a''' ges''' f'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.21) (alignment-distances . (8.71)))
  \euterpes-bars "35.0 58.7 81.5 93.9 104.9 111.3"
  ees'''16^3[ des''' c''' \set stemRightBeamCount = 1 bes''^4 \set stemLeftBeamCount = 1 a'' ges'' f'' ees''^3] |
  \noBreak
  des''16[ c'' bes'^4 \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 ges' f' ees'^3 des'] |
  \noBreak
  \change Staff = "lower" c'16[ bes^4 a \set stemRightBeamCount = 1 ges \set stemLeftBeamCount = 1 f ees^3 des c] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <c'-1 ges'-3 bes'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <des'-1 f'-2 bes'-5>4 \stemUp <c'-1 ees'-2 f'-3 a'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <bes-1 des'-2 f'-3 bes'-5>2
  \bar "|."
}

scaleABbminOneLeft = {
  \change Staff = "lower" \stemDown bes,,16_2[ c,_1 des,_3 \set stemRightBeamCount = 1 ees,_2 \set stemLeftBeamCount = 1 f,_1 ges,_4 a,_3 bes,_2] |
  \noBreak
  c16_1[ des_3 ees \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 ges_4 a bes c'] |
  \noBreak
  \change Staff = "upper" des'16_3[ ees' f' \set stemRightBeamCount = 1 ges'_4 \set stemLeftBeamCount = 1 a' bes' c'' des''_3] |
  \noBreak
  ees''16[ f'' ges''_4 \set stemRightBeamCount = 1 a''_3 \set stemLeftBeamCount = 1 bes''_2 a''_3 ges''_4 f''_1] |
  \break \noPageBreak
  ees''16[ des'' c''_1 \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 a' ges' f'_1 ees'] |
  \noBreak
  des'16[ c'_1 \change Staff = "lower" bes \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 ges f_1 ees des] |
  \noBreak
  c16_1[ bes, a, \set stemRightBeamCount = 1 ges, \set stemLeftBeamCount = 1 f,_1 ees, des, c,_1] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp bes,4^2 } \\ { \stemDown <bes,,-2>4 } >> \stemUp <ees, ees>4 |
  \stemUp <f, f>4 \stemUp <f,, f,>4 |
  \stemUp <bes,, bes,>2
  \bar "|."
}

scaleABbminOneSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key bes \minor \time 2/4
        \scaleABbminOneRight
      }
      \new Voice { \scaleABbminOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key bes \minor \time 2/4
      \scaleABbminOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 39: Bbmin2 -----
scaleABbminTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.66) (alignment-distances . (8.57)))
  \euterpes-bars "36.6 61.4 85.1 111.3"
  \change Staff = "lower" \stemUp bes,16^2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.30) \fontsize #1 \line { "2." "B♭" "minor." }[ c^1 des^2 \set stemRightBeamCount = 1 ees^3 \set stemLeftBeamCount = 1 f^1 g^2 a^3 bes^4] |
  \noBreak
  \change Staff = "upper" c'16^1[ des' ees' \set stemRightBeamCount = 1 f'^1 \set stemLeftBeamCount = 1 g' a' bes' c''^1] |
  \noBreak
  des''16[ ees'' f''^1 \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 a'' bes'' c'''^1 des'''] |
  \noBreak
  ees'''16[ f'''^1 g''' \set stemRightBeamCount = 1 a''' \set stemLeftBeamCount = 1 bes'''^4 aes''' ges''' f'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.62) (alignment-distances . (8.75)))
  \euterpes-bars "32.8 57.1 80.6 93.3 104.7 111.3"
  ees'''16^3[ des''' c''' \set stemRightBeamCount = 1 bes''^4 \set stemLeftBeamCount = 1 aes'' ges'' f'' ees''^3] |
  \noBreak
  des''16[ c'' bes'^4 \set stemRightBeamCount = 1 aes' \set stemLeftBeamCount = 1 ges' f' ees'^3 des'] |
  \noBreak
  \change Staff = "lower" c'16[ bes^4 aes \set stemRightBeamCount = 1 ges \set stemLeftBeamCount = 1 f ees^3 des c] |
  \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <c'-1 ges'-3 bes'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <des'-1 f'-2 bes'-5>4 \stemUp <c'-1 ees'-2 f'-3 a'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <bes-1 des'-2 f'-3 bes'-5>2
  \bar "|."
}

scaleABbminTwoLeft = {
  \change Staff = "lower" \stemDown \set fingeringOrientations = #'(left) <bes,,-2>16[ <c,-1> <des,-3> \set stemRightBeamCount = 1 <ees,-2> \set stemLeftBeamCount = 1 f,_1 g,_4 a,_3 bes,_2] |
  \noBreak
  c16_1[ des_3 ees \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g_4 a bes c'] |
  \noBreak
  \change Staff = "upper" des'16_3[ ees' f' \set stemRightBeamCount = 1 g'_4 \set stemLeftBeamCount = 1 a' bes' c'' des''_3] |
  \noBreak
  ees''16[ f'' g''_4 \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 bes''_2 aes''_3 ges''_4 f''_1] |
  \break \noPageBreak
  ees''16[ des'' c''_1 \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 aes' ges' f'_1 ees'] |
  \noBreak
  des'16[ c'_1 \change Staff = "lower" bes \set stemRightBeamCount = 1 aes \set stemLeftBeamCount = 1 ges f_1 ees des] |
  \noBreak
  c16_1[ bes, aes, \set stemRightBeamCount = 1 ges, \set stemLeftBeamCount = 1 f,_1 ees, des, c,_1] |
  \bar ":|."
  \change Staff = "lower" \set fingeringOrientations = #'(left) << { \stemUp bes,4^2 } \\ { \stemDown <bes,,-2>4 } >> \stemUp <ees, ees>4 |
  \stemUp <f, f>4 \stemUp <f,, f,>4 |
  \stemUp <bes,, bes,>2
  \bar "|."
}

scaleABbminTwoSpace = { s16*24 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s4 s4 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.0) (minimum-distance . 9.0) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key bes \minor \time 2/4
        \scaleABbminTwoRight
      }
      \new Voice { \scaleABbminTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key bes \minor \time 2/4
      \scaleABbminTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

\pageBreak


% ----- G♭ major. -----
scaleBGbRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 1.32) (alignment-distances . (8.56)))
  \euterpes-bars "37.0 61.6 86.7 111.3"
  \stemUp \change Staff = "lower" ges16^2[ aes^3 bes^4 \set stemRightBeamCount = 1 ces'^1 \change Staff = "upper" \set stemLeftBeamCount = 1 des'^2 ees'^3 f'^1 ges'^2] |
  \noBreak
  aes'[ bes' ces''^1 \set stemRightBeamCount = 1 des'' \set stemLeftBeamCount = 1 ees'' f''^1 ges'' aes''] |
  \noBreak
  bes''[ ces'''^1 des''' \set stemRightBeamCount = 1 ees''' \set stemLeftBeamCount = 1 f'''^1 ges''' aes''' bes'''] |
  \noBreak
  ces''''^1[ des'''' ees'''' \set stemRightBeamCount = 1 f''''^1 \set stemLeftBeamCount = 1 ges''''^3 f''''^1 ees''''^3 des''''^2] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.69) (alignment-distances . (8.54)))
  \euterpes-bars "35.8 60.5 85.1 95.0 104.9 111.3"
  ces''''[ bes'''^4 aes''' \set stemRightBeamCount = 1 ges''' \set stemLeftBeamCount = 1 f''' ees'''^3 des''' ces'''] |
  \noBreak
  bes''^4[ aes'' ges'' \set stemRightBeamCount = 1 f'' \set stemLeftBeamCount = 1 ees''^3 des'' ces'' bes'^4] |
  \noBreak
  aes'[ ges' f' \set stemRightBeamCount = 1 ees'^3 \set stemLeftBeamCount = 1 des' ces' \change Staff = "lower" bes^4 aes] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <aes'-1 ees''-3 ges''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <bes'-1 des''-2 ges''-5>4 \stemDown <aes'-1 ces''-2 des''-3 f''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <ges'-1 bes'-2 des''-3 ges''-5>2
  \bar "|."
}

scaleBGbLeft = {
  \stemDown ges,16_4[ aes,_3 bes,_2 \set stemRightBeamCount = 1 ces_1 \set stemLeftBeamCount = 1 des_3 ees_2 f_1 ges_4] |
  aes[ bes ces' \set stemRightBeamCount = 1 des'_3 \change Staff = "upper" \set stemLeftBeamCount = 1 ees' f' ges'_4 aes'] |
  bes'[ ces'' des''_3 \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 f'' ges''_4 aes'' bes''] |
  ces'''[ des'''_3 ees''' \set stemRightBeamCount = 1 f''' \set stemLeftBeamCount = 1 ges'''_2 f'''_1 ees'''_2 des'''] |
  ces'''_1[ bes'' aes'' \set stemRightBeamCount = 1 ges'' \set stemLeftBeamCount = 1 f''_1 ees'' des'' ces''_1] |
  bes'[ aes' ges' \set stemRightBeamCount = 1 f'_1 \set stemLeftBeamCount = 1 ees' des' ces'_1 bes] |
  \change Staff = "lower" aes[ ges f_1 \set stemRightBeamCount = 1 ees \set stemLeftBeamCount = 1 des ces_1 bes, aes,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp ges4^2 } \\ { \stemDown ges,4_4 } >> \stemDown <ces ces'>4 |
  \stemDown <des des'>4 \stemUp <des, des>4 |
  \stemUp <ges, ges>2
  \bar "|."
}

scaleBGbSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "G♭ major." s16*19 \ottava #1 \set Staff.ottavation = "8" s16*20 \ottava #0 s16*16 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.56) (minimum-distance . 8.56) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key ges \major \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBGbRight
      }
      \new Voice { \scaleBGbSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key ges \major \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBGbLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 1. E♭ minor. -----
scaleBEbmOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.71) (alignment-distances . (8.66)))
  \euterpes-bars "37.1 61.5 86.7 111.3"
  \stemUp \change Staff = "lower" ees16^2[ f^1 ges^2 \set stemRightBeamCount = 1 aes^3 \set stemLeftBeamCount = 1 bes^4 ces'^1 \change Staff = "upper" d' ees'] |
  \noBreak
  f'^1[ ges' aes' \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 ces''^1 d'' ees'' f''^1] |
  \noBreak
  ges''[ aes'' bes'' \set stemRightBeamCount = 1 ces'''^1 \set stemLeftBeamCount = 1 d''' ees''' f'''^1 ges'''] |
  \noBreak
  aes'''[ bes''' ces''''^1 \set stemRightBeamCount = 1 d'''' \set stemLeftBeamCount = 1 ees''''^3 d'''' ces'''' bes'''^4] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.78) (alignment-distances . (8.66)))
  \euterpes-bars "35.9 60.4 85.2 95.2 105.1 111.3"
  aes'''[ ges''' f''' \set stemRightBeamCount = 1 ees'''^3 \set stemLeftBeamCount = 1 d''' ces''' bes''^4 aes''] |
  \noBreak
  ges''[ f'' ees''^3 \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 ces'' bes'^4 aes' ges'] |
  \noBreak
  f'[ ees'^3 d' \set stemRightBeamCount = 1 ces' \change Staff = "lower" \set stemLeftBeamCount = 1 bes^4 aes ges f] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <f'-1 ces''-3 ees''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <ges'-1 bes'-2 ees''-5>4 \stemUp <f'-1 aes'-2 bes'-3 d''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <ees'-1 ges'-2 bes'-3 ees''-5>2
  \bar "|."
}

scaleBEbmOneLeft = {
  \stemDown ees,16_2[ f,_1 ges,_4 \set stemRightBeamCount = 1 aes,_3 \set stemLeftBeamCount = 1 bes,_2 ces_1 d_3 ees] |
  f[ ges_4 aes \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 ces' \change Staff = "upper" d'_3 ees' f'] |
  ges'_4[ aes' bes' \set stemRightBeamCount = 1 ces'' \set stemLeftBeamCount = 1 d''_3 ees'' f'' ges''_4] |
  aes''[ bes'' ces''' \set stemRightBeamCount = 1 d'''_3 \set stemLeftBeamCount = 1 ees'''_2 d'''_3 ces'''_1 bes''] |
  aes''[ ges'' f''_1 \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 d'' ces''_1 bes' aes'] |
  ges'[ f'_1 ees' \set stemRightBeamCount = 1 d' \change Staff = "lower" \set stemLeftBeamCount = 1 ces'_1 bes aes ges] |
  f_1[ ees d \set stemRightBeamCount = 1 ces_1 \set stemLeftBeamCount = 1 bes, aes, ges, \set fingeringOrientations = #'(left) <f,-1>] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp ees4^2 } \\ { \stemDown ees,4_2 } >> \stemDown <aes, aes>4 |
  \stemDown <bes, bes>4 \stemUp <bes,, bes,>4 |
  \stemUp <ees, ees>2
  \bar "|."
}

scaleBEbmOneSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "1. E♭ minor." s16*21 \ottava #1 \set Staff.ottavation = "8" s16*14 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.66) (minimum-distance . 8.66) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key ees \minor \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBEbmOneRight
      }
      \new Voice { \scaleBEbmOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key ees \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBEbmOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 2. E♭ minor. -----
scaleBEbmTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.90) (alignment-distances . (8.66)))
  \euterpes-bars "37.3 61.8 86.8 111.3"
  \stemUp \change Staff = "lower" ees16^2[ f^1 ges^2 \set stemRightBeamCount = 1 aes^3 \set stemLeftBeamCount = 1 bes^4 c'^1 \change Staff = "upper" d'^2 ees'^3] |
  \noBreak
  f'^1[ ges' aes' \set stemRightBeamCount = 1 bes' \set stemLeftBeamCount = 1 c''^1 d'' ees'' f''^1] |
  \noBreak
  ges''[ aes'' bes'' \set stemRightBeamCount = 1 c'''^1 \set stemLeftBeamCount = 1 d''' ees''' f'''^1 ges'''] |
  \noBreak
  aes'''[ bes''' c''''^1 \set stemRightBeamCount = 1 d'''' \set stemLeftBeamCount = 1 ees''''^3 des'''' ces''''^1 bes'''^4] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.97) (alignment-distances . (8.79)))
  \euterpes-bars "35.7 60.2 84.8 95.2 104.9 111.3"
  aes'''[ ges''' f''' \set stemRightBeamCount = 1 ees'''^3 \set stemLeftBeamCount = 1 des''' ces''' bes''^4 aes''] |
  \noBreak
  ges''[ f'' ees''^3 \set stemRightBeamCount = 1 des'' \set stemLeftBeamCount = 1 ces'' bes'^4 aes' ges'] |
  \noBreak
  f'[ ees'^3 des' \set stemRightBeamCount = 1 ces' \change Staff = "lower" \set stemLeftBeamCount = 1 bes^4 aes ges f] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <f'-1 ces''-3 ees''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <ges'-1 bes'-2 ees''-5>4 \stemUp <f'-1 aes'-2 bes'-3 d''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <ees'-1 ges'-2 bes'-3 ees''-5>2
  \bar "|."
}

scaleBEbmTwoLeft = {
  \stemDown ees,16_2[ f,_1 ges,_4 \set stemRightBeamCount = 1 aes,_3 \set stemLeftBeamCount = 1 bes,_2 c_1 d_3 ees_2] |
  f_1[ ges_4 aes \set stemRightBeamCount = 1 bes \set stemLeftBeamCount = 1 c' \change Staff = "upper" d'_3 ees' f'] |
  ges'_4[ aes' bes' \set stemRightBeamCount = 1 c'' \set stemLeftBeamCount = 1 d''_3 ees'' f'' ges''_4] |
  aes''[ bes'' c''' \set stemRightBeamCount = 1 d'''_3 \set stemLeftBeamCount = 1 ees'''_2 des'''_3 ces'''_1 bes''] |
  aes''[ ges'' f''_1 \set stemRightBeamCount = 1 ees'' \set stemLeftBeamCount = 1 des'' ces''_1 bes' aes'] |
  ges'[ f'_1 ees' \set stemRightBeamCount = 1 des' \change Staff = "lower" \set stemLeftBeamCount = 1 ces'_1 bes aes ges] |
  f_1[ ees des \set stemRightBeamCount = 1 ces_1 \set stemLeftBeamCount = 1 bes, aes, ges, f,_1] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp ees4^2 } \\ { \stemDown ees,4_2 } >> \stemDown <aes, aes>4 |
  \stemDown <bes, bes>4 \stemUp <bes,, bes,>4 |
  \stemUp <ees, ees>2
  \bar "|."
}

scaleBEbmTwoSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "2. E♭ minor." s16*21 \ottava #1 \set Staff.ottavation = "8" s16*14 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.66) (minimum-distance . 8.66) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key ees \minor \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBEbmTwoRight
      }
      \new Voice { \scaleBEbmTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key ees \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBEbmTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- B major. -----
scaleBBRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.71) (alignment-distances . (8.71)))
  \euterpes-bars "34.3 59.5 85.3 111.3"
  \stemUp \change Staff = "lower" b,16^1[ cis^2 dis^3 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 fis^2 gis^3 ais^4 b^1] |
  \noBreak
  \change Staff = "upper" cis'[ dis' e'_1 \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 gis' ais' b'_1 cis''] |
  \noBreak
  dis''[ e''^1 fis'' \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 ais'' b''^1 cis''' dis'''] |
  \noBreak
  e'''^1[ fis''' gis''' \set stemRightBeamCount = 1 ais''' \set stemLeftBeamCount = 1 b'''^5 ais''' gis''' fis'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.30) (alignment-distances . (8.50)))
  \euterpes-bars "34.2 58.7 83.1 92.9 103.8 111.3"
  e'''[ dis'''^3 cis''' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 ais''^4 gis'' fis'' e''] |
  \noBreak
  dis''^3[ cis'' b' \set stemRightBeamCount = 1 ais'^4 \set stemLeftBeamCount = 1 gis' fis' e' dis'^3] |
  \noBreak
  \change Staff = "lower" cis'[ b ais^4 \set stemRightBeamCount = 1 gis \set stemLeftBeamCount = 1 fis e dis^3 cis] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <cis'-1 gis'-3 b'-5>4 \bar "" |
  \noBreak
  \grace { s32 } \stemUp <dis'-1 fis'-2 b'-5>4 \stemUp <cis'-1 e'-2 fis'-3 ais'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <b-1 dis'-2 fis'-3 b'-5>2
  \bar "|."
}

scaleBBLeft = {
  \stemDown \set fingeringOrientations = #'(left) <b,,-4>16[ <cis,-3> <dis,-2> \set stemRightBeamCount = 1 <e,-1> \set stemLeftBeamCount = 1 fis,_4 gis,_3 ais,_2 b,_1] |
  cis_3[ dis e \set stemRightBeamCount = 1 fis_4 \set stemLeftBeamCount = 1 gis ais b cis'_3] |
  \change Staff = "upper" dis'[ e' fis'_4 \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 ais' b' cis''_3 dis''] |
  e''[ fis''_4 gis'' \set stemRightBeamCount = 1 ais'' \set stemLeftBeamCount = 1 b''_1 ais'' gis'' fis''] |
  e''_1[ dis'' cis'' \set stemRightBeamCount = 1 b'_1 \set stemLeftBeamCount = 1 ais' gis' fis' e'_1] |
  \change Staff = "lower" dis'[ cis' b_1 \set stemRightBeamCount = 1 ais \set stemLeftBeamCount = 1 gis fis e_1 dis] |
  cis[ b,_1 ais, \set stemRightBeamCount = 1 gis, \set stemLeftBeamCount = 1 fis, <e,-1> dis, cis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp b,4^1 } \\ { \stemDown b,,4_4 } >> \stemUp <e, e>4 \bar "" |
  \stemUp <fis, fis>4 \stemUp <fis,, fis,>4 |
  \stemUp <b,, b,>2
  \bar "|."
}

scaleBBSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "B major." s16*23 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.71) (minimum-distance . 8.71) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key b \major \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBBRight
      }
      \new Voice { \scaleBBSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key b \major \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBBLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 1. G♯ minor. -----
scaleBGsmOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.45) (alignment-distances . (8.56)))
  \euterpes-bars "34.8 59.6 85.2 111.3"
  \stemUp \change Staff = "lower" gis16^2[ ais^3 b^1 \set stemRightBeamCount = 1 cis'^2 \change Staff = "upper" \set stemLeftBeamCount = 1 dis'^3 e'^1 fisis'^2 gis'^3] |
  \noBreak
  ais'[ b'^1 cis'' \set stemRightBeamCount = 1 dis'' \set stemLeftBeamCount = 1 e''^1 fisis'' gis'' ais''] |
  \noBreak
  b''^1[ cis''' dis''' \set stemRightBeamCount = 1 e'''^1 \set stemLeftBeamCount = 1 fisis''' gis''' ais''' b'''^1] |
  \noBreak
  cis''''[ dis'''' e''''^1 \set stemRightBeamCount = 1 fisis'''' \set stemLeftBeamCount = 1 gis''''^3 fisis'''' e'''' dis''''^3] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.27) (alignment-distances . (8.58)))
  \euterpes-bars "33.9 58.3 82.8 92.3 103.3 111.3"
  cis''''[ b''' ais'''^4 \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 fisis''' e''' dis'''^3 cis'''] |
  \noBreak
  b''[ ais''^4 gis'' \set stemRightBeamCount = 1 fisis'' \set stemLeftBeamCount = 1 e'' dis''^3 cis'' b'] |
  \noBreak
  ais'^4[ gis' fisis' \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 dis'^3 cis' \change Staff = "lower" b ais^3] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <ais'-1 e''-3 gis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <b'-1 dis''-2 gis''-5>4 \stemDown <ais'-1 cis''-2 dis''-3 fisis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <gis'-1 b'-2 dis''-3 gis''-5>2
  \bar "|."
}

scaleBGsmOneLeft = {
  \stemDown gis,16_3[ ais,_2 b,_1 \set stemRightBeamCount = 1 cis_4 \set stemLeftBeamCount = 1 dis_3 e_2 fisis_1 gis_3] |
  ais[ b cis'_4 \change Staff = "upper" \set stemRightBeamCount = 1 dis' \set stemLeftBeamCount = 1 e' fisis' gis'_3 ais'] |
  b'[ cis''_4 dis'' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 fisis'' gis''_3 ais'' b''] |
  cis'''_4[ dis''' e''' \set stemRightBeamCount = 1 fisis'''_1 \set stemLeftBeamCount = 1 gis'''_2 fisis'''_1 e''' dis'''] |
  cis'''[ b''_1 ais'' \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 fisis''_1 e'' dis'' cis''] |
  b'_1[ ais' gis' \set stemRightBeamCount = 1 fisis'_1 \set stemLeftBeamCount = 1 e' dis' cis' b_1] |
  \change Staff = "lower" ais[ gis fisis_1 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 dis cis b,_1 ais,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp gis4^2 } \\ { \stemDown gis,4_3 } >> \stemDown <cis cis'>4 |
  \stemDown <dis dis'>4 \stemUp <dis, dis>4 |
  \stemUp <gis, gis>2
  \bar "|."
}

scaleBGsmOneSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "1. G♯ minor." s16*19 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.56) (minimum-distance . 8.56) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key gis \minor \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBGsmOneRight
      }
      \new Voice { \scaleBGsmOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key gis \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBGsmOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 2. G♯ minor. -----
scaleBGsmTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.06) (alignment-distances . (8.54)))
  \euterpes-bars "33.9 59.5 85.1 111.3"
  \stemUp \change Staff = "lower" gis16^2[ ais^3 b^1 \set stemRightBeamCount = 1 cis'^2 \change Staff = "upper" \set stemLeftBeamCount = 1 dis'^3 eis'^1 fisis'^2 gis'^3] |
  \noBreak
  ais'^4[ b'^1 cis'' \set stemRightBeamCount = 1 dis'' \set stemLeftBeamCount = 1 eis''^1 fisis'' gis'' ais''] |
  \noBreak
  b''^1[ cis''' dis''' \set stemRightBeamCount = 1 eis'''^1 \set stemLeftBeamCount = 1 fisis''' gis''' ais''' b'''^1] |
  \noBreak
  cis''''[ dis'''' eis''''^1 \set stemRightBeamCount = 1 fisis'''' \set stemLeftBeamCount = 1 gis''''^3 fis''''^2 e''''^1 dis''''^3] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.81) (alignment-distances . (8.69)))
  \euterpes-bars "33.5 58.3 82.5 92.6 103.7 111.3"
  cis''''[ b'''^1 ais'''^4 \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 fis''' e''' dis'''^3 cis'''] |
  \noBreak
  b''[ ais''^4 gis'' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 e'' dis''^3 cis'' b'] |
  \noBreak
  ais'^4[ gis' fis' \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 dis'^3 cis' \change Staff = "lower" b ais^3] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <ais'-1 e''-3 gis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <b'-1 dis''-2 gis''-5>4 \stemDown <ais'-1 cis''-2 dis''-3 fisis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <gis'-1 b'-2 dis''-3 gis''-5>2
  \bar "|."
}

scaleBGsmTwoLeft = {
  \stemDown gis,16_3[ ais,_2 b,_1 \set stemRightBeamCount = 1 cis_4 \set stemLeftBeamCount = 1 dis_3 eis_2 fisis_1 gis_3] |
  ais_2[ b_1 cis'_4 \change Staff = "upper" \set stemRightBeamCount = 1 dis'_3 \set stemLeftBeamCount = 1 eis'_2 fisis'_1 gis'_3 ais'_2] |
  b'_1[ cis''_4 dis''_3 \set stemRightBeamCount = 1 eis''_2 \set stemLeftBeamCount = 1 fisis''_1 gis''_3 ais''_2 b''_1] |
  cis'''_4[ dis'''_3 eis'''_2 \set stemRightBeamCount = 1 fisis'''_1 \set stemLeftBeamCount = 1 gis'''_2 fis'''_3 e'''_1 dis'''] |
  cis'''[ b''_1 ais'' \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 fis'' e''_1 dis'' cis''] |
  b'_1[ ais' gis' \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 e'_1 dis' \change Staff = "lower" cis' b_1] |
  ais[ gis fis \set stemRightBeamCount = 1 e_1 \set stemLeftBeamCount = 1 dis cis b,_1 ais,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp gis4^2 } \\ { \stemDown gis,4_3 } >> \stemDown <cis cis'>4 |
  \stemDown <dis dis'>4 \stemUp <dis, dis>4 |
  \stemUp <gis, gis>2
  \bar "|."
}

scaleBGsmTwoSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "2. G♯ minor." s16*19 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.54) (minimum-distance . 8.54) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key gis \minor \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBGsmTwoRight
      }
      \new Voice { \scaleBGsmTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key gis \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBGsmTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- E major. -----
scaleBERight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.42) (alignment-distances . (8.62)))
  \euterpes-bars "37.0 61.7 86.5 111.3"
  \stemUp \change Staff = "lower" e16^1[ fis^2 gis^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b^2 cis'^3 \change Staff = "upper" dis'^4 e'^1] |
  \noBreak
  fis'[ gis' a'^1 \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 cis'' dis'' e''^1 fis''] |
  \noBreak
  gis''[ a''^1 b'' \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 dis''' e'''^1 fis''' gis'''] |
  \noBreak
  a'''^1[ b''' cis'''' \set stemRightBeamCount = 1 dis'''' \set stemLeftBeamCount = 1 e''''^5 dis'''' cis'''' b'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.49) (alignment-distances . (8.62)))
  \euterpes-bars "34.2 59.1 83.8 93.8 104.2 111.3"
  a'''[ gis'''^3 fis''' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 dis'''^4 cis''' b'' a''] |
  \noBreak
  gis''^3[ fis'' e'' \set stemRightBeamCount = 1 dis''^4 \set stemLeftBeamCount = 1 cis'' b' a' gis'^3] |
  \noBreak
  fis'[ e' dis'^4 \set stemRightBeamCount = 1 cis' \change Staff = "lower" \set stemLeftBeamCount = 1 b a gis^3 fis] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <fis'-1 cis''-3 e''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <gis'-1 b'-2 e''-5>4 \stemUp <fis'-1 a'-2 b'-3 dis''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <e'-1 gis'-2 b'-3 e''-5>2
  \bar "|."
}

scaleBELeft = {
  \stemDown e,16_5[ fis,_4 gis,_3 \set stemRightBeamCount = 1 a,_2 \set stemLeftBeamCount = 1 b,_1 cis_3 dis_2 e_1] |
  fis_4[ gis a \set stemRightBeamCount = 1 b \change Staff = "upper" \set stemLeftBeamCount = 1 cis'_3 dis' e' fis'_4] |
  gis'[ a' b' \set stemRightBeamCount = 1 cis''_3 \set stemLeftBeamCount = 1 dis'' e'' fis''_4 gis''] |
  a''[ b'' cis'''_3 \set stemRightBeamCount = 1 dis''' \set stemLeftBeamCount = 1 e'''_1 dis''' cis''' b''_1] |
  a''[ gis'' fis'' \set stemRightBeamCount = 1 e''_1 \set stemLeftBeamCount = 1 dis'' cis'' b'_1 a'] |
  gis'[ fis' e'_1 \set stemRightBeamCount = 1 dis' \set stemLeftBeamCount = 1 cis' \change Staff = "lower" b_1 a gis] |
  fis[ e_1 dis \set stemRightBeamCount = 1 cis \set stemLeftBeamCount = 1 b,_1 a, gis, fis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp e4^1 } \\ { \stemDown e,4_5 } >> \stemDown <a, a>4 |
  \stemDown <b, b>4 \stemUp <b,, b,>4 |
  \stemUp <e, e>2
  \bar "|."
}

scaleBESpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "E major." s16*21 \ottava #1 \set Staff.ottavation = "8" s16*14 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.62) (minimum-distance . 8.62) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key e \major \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBERight
      }
      \new Voice { \scaleBESpace }
    >>
    \new Staff = "lower" {
      \clef bass \key e \major \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBELeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 1. C♯ minor. -----
scaleBCsmOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.21) (alignment-distances . (8.69)))
  \euterpes-bars "36.9 61.6 86.1 111.3"
  \stemUp \change Staff = "lower" cis16^2[ dis^3 e^1 \set stemRightBeamCount = 1 fis^2 \set stemLeftBeamCount = 1 gis^3 a^1 bis^2 cis'^3] |
  \noBreak
  \change Staff = "upper" dis'^4[ e'^1 fis' \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 a'^1 bis' cis'' dis''] |
  \noBreak
  e''^1[ fis'' gis'' \set stemRightBeamCount = 1 a''^1 \set stemLeftBeamCount = 1 bis'' cis''' dis''' e'''^1] |
  \noBreak
  fis'''[ gis''' a'''^1 \set stemRightBeamCount = 1 bis''' \set stemLeftBeamCount = 1 cis''''^3 bis''' a''' gis'''^3] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.33) (alignment-distances . (8.73)))
  \euterpes-bars "34.6 59.1 83.7 93.9 104.6 111.3"
  fis'''[ e''' dis'''^4 \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 bis'' a'' gis''^3 fis''] |
  \noBreak
  e''[ dis''^4 cis'' \set stemRightBeamCount = 1 bis' \set stemLeftBeamCount = 1 a' gis'^3 fis' e'] |
  \noBreak
  dis'^4[ cis' \change Staff = "lower" bis \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 gis^3 fis e dis^3] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <dis'-1 a'-3 cis''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <e'-1 gis'-2 cis''-5>4 \stemUp <dis'-1 fis'-2 gis'-3 bis'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <cis'-1 e'-2 gis'-3 cis''-5>2
  \bar "|."
}

scaleBCsmOneLeft = {
  \stemDown cis,16_3[ dis,_2 e,_1 \set stemRightBeamCount = 1 fis,_4 \set stemLeftBeamCount = 1 gis,_3 a,_2 bis,_1 cis_3] |
  dis[ e fis_4 \set stemRightBeamCount = 1 gis \set stemLeftBeamCount = 1 a bis cis'_3 dis'] |
  \change Staff = "upper" e'[ fis'_4 gis' \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 bis' cis''_3 dis'' e''] |
  fis''_4[ gis'' a'' \set stemRightBeamCount = 1 bis''_1 \set stemLeftBeamCount = 1 cis'''_2 bis''_1 a'' gis''] |
  fis''[ e''_1 dis'' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 bis'_1 a' gis' fis'] |
  e'_1[ dis' cis' \change Staff = "lower" \set stemRightBeamCount = 1 bis_1 \set stemLeftBeamCount = 1 a gis fis e_1] |
  dis[ cis bis,_1 \set stemRightBeamCount = 1 a, \set stemLeftBeamCount = 1 gis, fis, e,_1 dis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp cis4^2 } \\ { \stemDown cis,4_3 } >> \stemUp <fis, fis>4 |
  \stemUp <gis, gis>4 \stemUp <gis,, gis,>4 |
  \stemUp <cis, cis>2
  \bar "|."
}

scaleBCsmOneSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "1. C♯ minor." s16*23 \ottava #1 \set Staff.ottavation = "8" s16*12 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.69) (minimum-distance . 8.69) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key cis \minor \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBCsmOneRight
      }
      \new Voice { \scaleBCsmOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key cis \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBCsmOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 2. C♯ minor. -----
scaleBCsmTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.24) (alignment-distances . (8.54)))
  \euterpes-bars "36.8 61.5 86.2 111.3"
  \stemUp \change Staff = "lower" cis16^2[ dis^3 e^1 \set stemRightBeamCount = 1 fis^2 \set stemLeftBeamCount = 1 gis^3 ais^4 bis^1 cis'] |
  \noBreak
  \change Staff = "upper" dis'[ e'^1 fis' \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 ais' bis'^1 cis'' dis''] |
  \noBreak
  e''^1[ fis'' gis'' \set stemRightBeamCount = 1 ais'' \set stemLeftBeamCount = 1 bis''^1 cis''' dis''' e'''^1] |
  \noBreak
  fis'''[ gis''' ais''' \set stemRightBeamCount = 1 bis'''^1 \set stemLeftBeamCount = 1 cis''''^3 b'''^2 a'''^1 gis'''^3] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.11) (alignment-distances . (8.60)))
  \euterpes-bars "34.3 58.9 83.7 93.9 104.2 111.3"
  fis'''[ e''' dis'''^4 \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 b'' a'' gis''^3 fis''] |
  \noBreak
  e''[ dis''^4 cis'' \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 a' gis'^3 fis' e'] |
  \noBreak
  dis'^4[ cis' \change Staff = "lower" b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 gis^3 fis e dis^3] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <dis'-1 a'-3 cis''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <e'-1 gis'-2 cis''-5>4 \stemUp <dis'-1 fis'-2 gis'-3 bis'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <cis'-1 e'-2 gis'-3 cis''-5>2
  \bar "|."
}

scaleBCsmTwoLeft = {
  \stemDown cis,16_3[ dis,_2 e,_1 \set stemRightBeamCount = 1 fis,_4 \set stemLeftBeamCount = 1 gis,_3 ais,_2 bis,_1 cis_3] |
  dis[ e fis_4 \set stemRightBeamCount = 1 gis_3 \set stemLeftBeamCount = 1 ais bis cis'_3 dis'] |
  \change Staff = "upper" e'[ fis'_4 gis' \set stemRightBeamCount = 1 ais' \set stemLeftBeamCount = 1 bis' cis''_3 dis'' e''] |
  fis''_4[ gis'' ais'' \set stemRightBeamCount = 1 bis'' \set stemLeftBeamCount = 1 cis'''_2 b''_1 a'' gis''] |
  fis''[ e''_1 dis'' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 b'_1 a' gis' fis'] |
  e'_1[ dis' cis' \change Staff = "lower" \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 a gis fis e_1] |
  dis[ cis b,_1 \set stemRightBeamCount = 1 a, \set stemLeftBeamCount = 1 gis, fis, e,_1 dis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp cis4^2 } \\ { \stemDown cis,4_3 } >> \stemUp <fis, fis>4 |
  \stemUp <gis, gis>4 \stemUp <gis,, gis,>4 |
  \stemUp <cis, cis>2
  \bar "|."
}

scaleBCsmTwoSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "2. C♯ minor." s16*23 \ottava #1 \set Staff.ottavation = "8" s16*12 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.54) (minimum-distance . 8.54) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key cis \minor \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBCsmTwoRight
      }
      \new Voice { \scaleBCsmTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key cis \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBCsmTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- A major. -----
scaleBARight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.09) (alignment-distances . (8.66)))
  \euterpes-bars "34.6 59.4 85.1 111.3"
  \stemUp \change Staff = "lower" a,16^1[ b,^2 cis^3 \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 e^2 fis^3 gis^4 a^1] |
  \noBreak
  b[ cis' \change Staff = "upper" d'^1 \set stemRightBeamCount = 1 e' \set stemLeftBeamCount = 1 fis' gis' a'^1 b'] |
  \noBreak
  cis''[ d''^1 e'' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 gis'' a''^1 b'' cis'''] |
  \noBreak
  d'''^1[ e''' fis''' \set stemRightBeamCount = 1 gis''' \set stemLeftBeamCount = 1 a'''^5 gis''' fis''' e'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.27) (alignment-distances . (8.69)))
  \euterpes-bars "33.0 57.4 82.3 92.1 103.1 111.3"
  d'''[ cis'''^3 b'' \set stemRightBeamCount = 1 a'' \set stemLeftBeamCount = 1 gis''^4 fis'' e'' d''] |
  \noBreak
  cis''^3[ b' a' \set stemRightBeamCount = 1 gis'^4 \set stemLeftBeamCount = 1 fis' e' d' cis'^3] |
  \noBreak
  \change Staff = "lower" b[ a gis^4 \set stemRightBeamCount = 1 fis \set stemLeftBeamCount = 1 e d cis^3 b,] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <b'-1 fis''-3 a''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <cis''-1 e''-2 a''-5>4 \stemDown <b'-1 d''-2 e''-3 gis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <a'-1 cis''-2 e''-3 a''-5>2
  \bar "|."
}

scaleBALeft = {
  \stemDown \set fingeringOrientations = #'(left) <a,,-5>16[ <b,,-4> <cis,-3> \set stemRightBeamCount = 1 <d,-2> \set stemLeftBeamCount = 1 e,_1 fis,_3 gis,_2 a,_1] |
  b,_4[ cis d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 fis_3 gis a b_4] |
  \change Staff = "upper" cis'[ d' e' \set stemRightBeamCount = 1 fis'_3 \set stemLeftBeamCount = 1 gis' a' b'_4 cis''] |
  d''[ e'' fis''_3 \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 a''_1 gis'' fis'' e''_1] |
  d''[ cis'' b' \set stemRightBeamCount = 1 a'_1 \set stemLeftBeamCount = 1 gis' fis' e'_1 d'] |
  \change Staff = "lower" cis'[ b a^1 \set stemRightBeamCount = 1 gis \set stemLeftBeamCount = 1 fis e^1 d cis] |
  b,[ <a,-1> gis, \set stemRightBeamCount = 1 fis, \set stemLeftBeamCount = 1 <e,-1> d, cis, b,,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp a,4^1 } \\ { \stemDown a,,4_5 } >> \stemDown <d d'>4 |
  \stemDown <e e'>4 \stemUp <e, e>4 |
  \stemDown <a, a>2
  \bar "|."
}

scaleBASpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "A major." s16*23 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.66) (minimum-distance . 8.66) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key a \major \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBARight
      }
      \new Voice { \scaleBASpace }
    >>
    \new Staff = "lower" {
      \clef bass \key a \major \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBALeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 1. F♯ minor. -----
scaleBFsmOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.56) (alignment-distances . (8.71)))
  \euterpes-bars "34.3 59.5 84.9 111.3"
  \stemUp \change Staff = "lower" fis16^2[ gis^3 a^1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 cis' \change Staff = "upper" d'^1 eis' fis'] |
  \noBreak
  gis'[ a'^1 b' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 d''^1 eis'' fis'' gis''] |
  \noBreak
  a''^1[ b'' cis''' \set stemRightBeamCount = 1 d'''^1 \set stemLeftBeamCount = 1 eis''' fis''' gis''' a'''^1] |
  \noBreak
  b'''[ cis'''' d''''^1 \set stemRightBeamCount = 1 eis'''' \set stemLeftBeamCount = 1 fis''''^3 eis'''' d'''' cis''''^3] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.75) (alignment-distances . (8.54)))
  \euterpes-bars "32.9 57.4 81.8 92.1 102.9 111.3"
  b'''[ a''' gis'''^4 \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 eis''' d''' cis'''^3 b''] |
  \noBreak
  a''[ gis''^4 fis'' \set stemRightBeamCount = 1 eis'' \set stemLeftBeamCount = 1 d'' cis''^3 b' a'] |
  \noBreak
  gis'^4[ fis' eis' \set stemRightBeamCount = 1 d' \change Staff = "lower" \set stemLeftBeamCount = 1 cis'^3 b a gis^3] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <gis'-1 d''-3 fis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <a'-1 cis''-2 fis''-5>4 \stemDown <gis'-1 b'-2 cis''-3 eis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <fis'-1 a'-2 cis''-3 fis''-5>2
  \bar "|."
}

scaleBFsmOneLeft = {
  \stemDown fis,16_4[ gis,_3 a,_2 \set stemRightBeamCount = 1 b,_1 \set stemLeftBeamCount = 1 cis_3 d_2 eis_1 fis_4] |
  gis[ a b \set stemRightBeamCount = 1 cis'_3 \change Staff = "upper" \set stemLeftBeamCount = 1 d' eis' fis'_4 gis'] |
  a'[ b' cis''_3 \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 eis'' fis''_4 gis'' a''] |
  b''[ cis'''_3 d''' \set stemRightBeamCount = 1 eis''' \set stemLeftBeamCount = 1 fis'''_2 eis'''_1 d''' cis'''] |
  b''_1[ a'' gis'' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 eis''_1 d'' cis'' b'_1] |
  a'[ gis' fis' \set stemRightBeamCount = 1 eis'_1 \set stemLeftBeamCount = 1 d' cis' \change Staff = "lower" b_1 a] |
  gis[ fis eis_1 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 cis b,_1 a, gis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp fis4^2 } \\ { \stemDown fis,4_4 } >> \stemDown <b, b>4 |
  \stemDown <cis cis'>4 \stemUp <cis, cis>4 |
  \stemUp <fis, fis>2
  \bar "|."
}

scaleBFsmOneSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "1. F♯ minor." s16*19 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.71) (minimum-distance . 8.71) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key fis \minor \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBFsmOneRight
      }
      \new Voice { \scaleBFsmOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key fis \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBFsmOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 2. F♯ minor. -----
scaleBFsmTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.73) (alignment-distances . (8.66)))
  \euterpes-bars "34.0 58.9 85.0 111.3"
  \stemUp \change Staff = "lower" fis16^2[ gis^3 a^1 \set stemRightBeamCount = 1 b^2 \set stemLeftBeamCount = 1 cis'^3 \change Staff = "upper" dis'^4 eis'^1 fis'] |
  \noBreak
  gis'[ a'^1 b' \set stemRightBeamCount = 1 cis'' \set stemLeftBeamCount = 1 dis'' eis''^1 fis'' gis''] |
  \noBreak
  a''^1[ b'' cis''' \set stemRightBeamCount = 1 dis''' \set stemLeftBeamCount = 1 eis'''^1 fis''' gis''' a'''^1] |
  \noBreak
  b'''[ cis'''' dis'''' \set stemRightBeamCount = 1 eis''''^1 \set stemLeftBeamCount = 1 fis''''^3 e''''^2 d''''^1 cis''''^3] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.90) (alignment-distances . (8.52)))
  \euterpes-bars "32.3 56.7 81.9 92.0 102.9 111.3"
  b'''[ a''' gis'''^4 \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 e''' d''' cis'''^3 b''] |
  \noBreak
  a''[ gis''^4 fis'' \set stemRightBeamCount = 1 e'' \set stemLeftBeamCount = 1 d'' cis''^3 b' a'] |
  \noBreak
  gis'^4[ fis' e' \set stemRightBeamCount = 1 d' \change Staff = "lower" \set stemLeftBeamCount = 1 cis'^3 b a gis^3] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <gis'-1 d''-3 fis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <a'-1 cis''-2 fis''-5>4 \stemDown <gis'-1 b'-2 cis''-3 eis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <fis'-1 a'-2 cis''-3 fis''-5>2
  \bar "|."
}

scaleBFsmTwoLeft = {
  \stemDown fis,16_4[ gis,_3 a,_2 \set stemRightBeamCount = 1 b,_1 \set stemLeftBeamCount = 1 cis_3 dis_2 eis_1 fis_4] |
  gis[ a b \set stemRightBeamCount = 1 cis'_3 \change Staff = "upper" \set stemLeftBeamCount = 1 dis' eis' fis'_4 gis'] |
  a'[ b' cis''_3 \set stemRightBeamCount = 1 dis'' \set stemLeftBeamCount = 1 eis'' fis''_4 gis'' a''] |
  b''[ cis'''_3 dis''' \set stemRightBeamCount = 1 eis'''_1 \set stemLeftBeamCount = 1 fis'''_2 e'''_1 d''' cis'''] |
  b''_1[ a'' gis'' \set stemRightBeamCount = 1 fis'' \set stemLeftBeamCount = 1 e''_1 d'' cis'' b'_1] |
  a'[ gis' fis' \set stemRightBeamCount = 1 e'_1 \set stemLeftBeamCount = 1 d' cis' \change Staff = "lower" b_1 a] |
  gis[ fis e_1 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 cis b,_1 a, gis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp fis4^2 } \\ { \stemDown fis,4_4 } >> \stemDown <b, b>4 |
  \stemDown <cis cis'>4 \stemUp <cis, cis>4 |
  \stemUp <fis, fis>2
  \bar "|."
}

scaleBFsmTwoSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "2. F♯ minor." s16*19 \ottava #1 \set Staff.ottavation = "8" s16*16 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.66) (minimum-distance . 8.66) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key fis \minor \time 2/4
        \set fingeringOrientations = #'(left)
        \scaleBFsmTwoRight
      }
      \new Voice { \scaleBFsmTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key fis \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBFsmTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- D major. -----
scaleBDRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.76) (alignment-distances . (8.58)))
  \euterpes-bars "34.0 59.4 85.5 111.3"
  \stemUp \change Staff = "lower" d16^1[ e^2 fis^3 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 a^2 b^3 cis'^4 d'^1] |
  \noBreak
  \change Staff = "upper" e'[ fis' g'^1 \set stemRightBeamCount = 1 a' \set stemLeftBeamCount = 1 b' cis'' d''^1 e''] |
  \noBreak
  fis''[ g''^1 a'' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 cis''' d'''^1 e''' fis'''] |
  \noBreak
  g'''^1[ a''' b''' \set stemRightBeamCount = 1 cis'''' \set stemLeftBeamCount = 1 d''''^5 cis'''' b''' a'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.14) (alignment-distances . (8.52)))
  \euterpes-bars "31.6 56.1 80.6 93.0 104.9 111.3"
  g'''[ fis'''^3 e''' \set stemRightBeamCount = 1 d''' \set stemLeftBeamCount = 1 cis'''^4 b'' a'' g''] |
  \noBreak
  fis''^3[ e'' d'' \set stemRightBeamCount = 1 cis''^4 \set stemLeftBeamCount = 1 b' a' g' fis'^3] |
  \noBreak
  \change Staff = "lower" e'[ d' cis'^4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g fis^3 e] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <e'-1 b'-3 d''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <fis'-1 a'-2 d''-5>4 \stemUp <e'-1 g'-2 a'-3 cis''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <d'-1 fis'-2 a'-3 d''-5>2
  \bar "|."
}

scaleBDLeft = {
  \stemDown d,16_5[ e,_4 fis,_3 \set stemRightBeamCount = 1 g,_2 \set stemLeftBeamCount = 1 a,_1 b,_3 cis_2 d_1] |
  e_4[ fis g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b_3 cis' d' e'_4] |
  \change Staff = "upper" fis'[ g' a' \set stemRightBeamCount = 1 b'_3 \set stemLeftBeamCount = 1 cis'' d'' e''_4 fis''] |
  g''[ a'' b''_3 \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 d'''_1 cis''' b'' a''_1] |
  g''[ fis'' e'' \set stemRightBeamCount = 1 d''_1 \set stemLeftBeamCount = 1 cis'' b' a'_1 g'] |
  fis'[ e' d'_1 \set stemRightBeamCount = 1 cis' \change Staff = "lower" \set stemLeftBeamCount = 1 b a_1 g fis] |
  e[ d_1 cis \set stemRightBeamCount = 1 b, \set stemLeftBeamCount = 1 a,_1 g, fis, e,_1] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp d4^1 } \\ { \stemDown d,4_5 } >> \stemUp <g, g>4 |
  \stemUp <a, a>4 \stemUp <a,, a,>4 |
  \stemUp <d, d>2
  \bar "|."
}

scaleBDSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 3.56) \fontsize #1.4 "D major." s16*23 \ottava #1 \set Staff.ottavation = "8" s16*12 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.58) (minimum-distance . 8.58) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key d \major \time 2/4
        \set fingeringOrientations = #'(up)
        \scaleBDRight
      }
      \new Voice { \scaleBDSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key d \major \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBDLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 1. B minor. -----
scaleBBmOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 54.28) (alignment-distances . (8.56)))
  \euterpes-bars "34.3 59.6 84.9 111.3"
  \stemUp \change Staff = "lower" b,16^1[ cis^2 d^3 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 fis^2 g^3 ais^4 b^1] |
  \noBreak
  \change Staff = "upper" cis'[ d' e'^1 \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 g' ais' b'^1 cis''] |
  \noBreak
  d''[ e''^1 fis'' \set stemRightBeamCount = 1 g'' \set stemLeftBeamCount = 1 ais'' b''^1 cis''' d'''] |
  \noBreak
  e'''^1[ fis''' g''' \set stemRightBeamCount = 1 ais''' \set stemLeftBeamCount = 1 b'''^5 ais''' g''' fis'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.67) (alignment-distances . (8.52)))
  \euterpes-bars "31.5 55.2 79.3 91.4 103.2 111.3"
  e'''[ d'''^3 cis''' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 ais''^4 g'' fis'' e''] |
  \noBreak
  d''^3[ cis'' b' \set stemRightBeamCount = 1 ais'^4 \set stemLeftBeamCount = 1 g' fis' e' d'^3] |
  \noBreak
  \change Staff = "lower" cis'[ b ais^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 fis e d^3 cis] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <cis'-1 g'-3 b'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <d'-1 fis'-2 b'-5>4 \stemUp <cis'-1 e'-2 fis'-3 ais'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <b-1 d'-2 fis'-3 b'-5>2
  \bar "|."
}

scaleBBmOneLeft = {
  \stemDown \set fingeringOrientations = #'(left) <b,,-4>16[ cis,_3 d,_2 \set stemRightBeamCount = 1 e,_1 \set stemLeftBeamCount = 1 fis,_4 g,_3 ais,_2 b,_1] |
  cis_3[ d e \set stemRightBeamCount = 1 fis_4 \set stemLeftBeamCount = 1 g ais b cis'_3] |
  \change Staff = "upper" d'[ e' fis'_4 \set stemRightBeamCount = 1 g' \set stemLeftBeamCount = 1 ais' b' cis''_3 d''] |
  e''[ fis''_4 g'' \set stemRightBeamCount = 1 ais'' \set stemLeftBeamCount = 1 b''_1 ais'' g'' fis''] |
  e''_1[ d'' cis'' \set stemRightBeamCount = 1 b'_1 \set stemLeftBeamCount = 1 ais' g' fis' e'_1] |
  d'[ cis' \change Staff = "lower" b_1 \set stemRightBeamCount = 1 ais \set stemLeftBeamCount = 1 g fis e_1 d] |
  cis[ b,_1 ais, \set stemRightBeamCount = 1 g, \set stemLeftBeamCount = 1 fis, e,_1 d, cis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp b,4^1 } \\ { \stemDown b,,4_4 } >> \stemUp <e, e>4 |
  \stemUp <fis, fis>4 \stemUp <fis,, fis,>4 |
  \stemUp <b,, b,>2
  \bar "|."
}

scaleBBmOneSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "1. B minor." s16*23 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.56) (minimum-distance . 8.56) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key b \minor \time 2/4
        \set fingeringOrientations = #'(up)
        \scaleBBmOneRight
      }
      \new Voice { \scaleBBmOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key b \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBBmOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 2. B minor. -----
scaleBBmTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.02) (alignment-distances . (8.46)))
  \euterpes-bars "34.5 60.0 85.2 111.3"
  \stemUp \change Staff = "lower" b,16^1[ cis^2 d^3 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 fis^2 gis^3 ais^4 b^1] |
  \noBreak
  \change Staff = "upper" cis'[ d' e'^1 \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 gis' ais' b'^1 cis''] |
  \noBreak
  d''[ e''^1 fis'' \set stemRightBeamCount = 1 gis'' \set stemLeftBeamCount = 1 ais'' b''^1 cis''' d'''] |
  \noBreak
  e'''^1[ fis''' gis''' \set stemRightBeamCount = 1 ais''' \set stemLeftBeamCount = 1 b'''^5 a''' g''' fis'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.27) (alignment-distances . (8.66)))
  \euterpes-bars "31.6 55.7 80.8 93.2 105.3 111.3"
  e'''^1[ d'''^3 cis''' \set stemRightBeamCount = 1 b'' \set stemLeftBeamCount = 1 a''^4 g'' fis'' e''] |
  \noBreak
  d''^3[ cis'' b' \set stemRightBeamCount = 1 a'^4 \set stemLeftBeamCount = 1 g' fis' e' d'^3] |
  \noBreak
  \change Staff = "lower" cis'[ b a^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 fis e d^3 cis] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemUp <cis'-1 g'-3 b'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <d'-1 fis'-2 b'-5>4 \stemUp <cis'-1 e'-2 fis'-3 ais'-5>4 |
  \noBreak
  \grace { s32 } \stemUp <b-1 d'-2 fis'-3 b'-5>2
  \bar "|."
}

scaleBBmTwoLeft = {
  \stemDown \set fingeringOrientations = #'(left) <b,,-4>16[ cis,_3 d,_2 \set stemRightBeamCount = 1 e,_1 \set stemLeftBeamCount = 1 fis,_4 gis,_3 ais,_2 b,_1] |
  cis_3[ d e \set stemRightBeamCount = 1 fis_4 \set stemLeftBeamCount = 1 gis ais b cis'_3] |
  \change Staff = "upper" d'[ e' fis'_4 \set stemRightBeamCount = 1 gis' \set stemLeftBeamCount = 1 ais' b' cis''_3 d''] |
  e''[ fis''_4 gis'' \set stemRightBeamCount = 1 ais'' \set stemLeftBeamCount = 1 b''_1 a'' g'' fis''] |
  e''_1[ d'' cis'' \set stemRightBeamCount = 1 b'_1 \set stemLeftBeamCount = 1 a' g' fis' e'_1] |
  d'[ cis' \change Staff = "lower" b_1 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g fis e_1 d] |
  cis[ b,_1 a, \set stemRightBeamCount = 1 g, \set stemLeftBeamCount = 1 fis, e,_1 d, cis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp b,4^1 } \\ { \stemDown b,,4_4 } >> \stemUp <e, e>4 |
  \stemUp <fis, fis>4 \stemUp <fis,, fis,>4 |
  \stemUp <b,, b,>2
  \bar "|."
}

scaleBBmTwoSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.14) \fontsize #1.4 "2. B minor." s16*23 \ottava #1 \set Staff.ottavation = "8" s16*8 \ottava #0 s16*24 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.46) (minimum-distance . 8.46) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key b \minor \time 2/4
        \set fingeringOrientations = #'(up)
        \scaleBBmTwoRight
      }
      \new Voice { \scaleBBmTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key b \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBBmTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- G major. -----
scaleBGRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.32) (alignment-distances . (7.81)))
  \euterpes-bars "33.9 60.2 86.1 111.3"
  \stemUp \change Staff = "lower" g16^1[ a^2 b^3 \set stemRightBeamCount = 1 c'^1 \change Staff = "upper" \set stemLeftBeamCount = 1 d'^2 e'^3 fis'^4 g'^1] |
  \noBreak
  a'[ b' c''^1 \set stemRightBeamCount = 1 d'' \set stemLeftBeamCount = 1 e'' fis'' g''^1 a''] |
  \noBreak
  b''[ c'''^1 d''' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 fis''' g'''^1 a''' b'''] |
  \noBreak
  c''''^1[ d'''' e'''' \set stemRightBeamCount = 1 fis'''' \set stemLeftBeamCount = 1 g''''^5 fis'''' e'''' d''''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.90) (alignment-distances . (9.23)))
  \euterpes-bars "31.2 55.7 80.2 92.5 103.9 111.3"
  c''''[ b'''^3 a''' \set stemRightBeamCount = 1 g''' \set stemLeftBeamCount = 1 fis'''^4 e''' d''' c'''] |
  \noBreak
  b''^3[ a'' g'' \set stemRightBeamCount = 1 fis''^4 \set stemLeftBeamCount = 1 e'' d'' c'' b'^3] |
  \noBreak
  a'[ g' fis'^4 \set stemRightBeamCount = 1 e' \change Staff = "lower" \set stemLeftBeamCount = 1 d' c' b^3 a] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <a'-1 e''-3 g''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <b'-1 d''-2 g''-5>4 \stemDown <a'-1 c''-2 d''-3 fis''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <g'-1 b'-2 d''-3 g''-5>2
  \bar "|."
}

scaleBGLeft = {
  \stemDown g,16_5[ a,_4 b,_3 \set stemRightBeamCount = 1 c_2 \set stemLeftBeamCount = 1 d_1 e_3 fis_2 g_1] |
  a_4[ b c' \set stemRightBeamCount = 1 d' \change Staff = "upper" \set stemLeftBeamCount = 1 e'_3 fis' g' a'_4] |
  b'[ c'' d'' \set stemRightBeamCount = 1 e''_3 \set stemLeftBeamCount = 1 fis'' g'' a''_4 b''] |
  c'''[ d''' e'''_3 \set stemRightBeamCount = 1 fis''' \set stemLeftBeamCount = 1 g'''_1 fis''' e''' d'''_1] |
  c'''[ b'' a'' \set stemRightBeamCount = 1 g''_1 \set stemLeftBeamCount = 1 fis'' e'' d''_1 c''] |
  b'[ a' g'_1 \set stemRightBeamCount = 1 fis' \set stemLeftBeamCount = 1 e' d'_1 c' b] |
  \change Staff = "lower" a[ g_1 fis \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d_1 c b, a,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp g4^1 } \\ { \stemDown g,4_5 } >> \stemDown <c c'>4 |
  \stemDown <d d'>4 \stemUp <d, d>4 |
  \stemUp <g, g>2
  \bar "|."
}

scaleBGSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.83) \fontsize #1.4 "G major." s16*19 \ottava #1 \set Staff.ottavation = "8" s16*20 \ottava #0 s16*16 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 7.81) (minimum-distance . 7.81) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key g \major \time 2/4
        \set fingeringOrientations = #'(up)
        \scaleBGRight
      }
      \new Voice { \scaleBGSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key g \major \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBGLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 1. E minor. -----
scaleBEmOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.51) (alignment-distances . (8.31)))
  \euterpes-bars "33.2 59.3 85.4 111.3"
  \stemUp \change Staff = "lower" e16^1[ fis^2 g^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b^2 c'^3 \change Staff = "upper" dis'^4 e'^1] |
  \noBreak
  fis'[ g' a'^1 \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 c'' dis'' e''^1 fis''] |
  \noBreak
  g''[ a''^1 b'' \set stemRightBeamCount = 1 c''' \set stemLeftBeamCount = 1 dis''' e'''^1 fis''' g'''] |
  \noBreak
  a'''^1[ b''' c'''' \set stemRightBeamCount = 1 dis'''' \set stemLeftBeamCount = 1 e''''^5 dis'''' c'''' b'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.25) (alignment-distances . (8.56)))
  \euterpes-bars "30.5 55.1 80.4 92.1 104.5 111.3"
  a'''[ g'''^3 fis''' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 dis'''^4 c''' b'' a''] |
  \noBreak
  g''^3[ fis'' e'' \set stemRightBeamCount = 1 dis''^4 \set stemLeftBeamCount = 1 c'' b' a' g'^3] |
  \noBreak
  fis'[ e' dis'^4 \set stemRightBeamCount = 1 c' \change Staff = "lower" \set stemLeftBeamCount = 1 b a g^3 fis] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <fis'-1 c''-3 e''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <g'-1 b'-2 e''-5>4 \stemUp <fis'-1 a'-2 b'-3 dis''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <e'-1 g'-2 b'-3 e''-5>2
  \bar "|."
}

scaleBEmOneLeft = {
  \stemDown e,16_5[ fis,_4 g,_3 \set stemRightBeamCount = 1 a,_2 \set stemLeftBeamCount = 1 b,_1 c_3 dis_2 e_1] |
  fis_4[ g a \set stemRightBeamCount = 1 b \change Staff = "upper" \set stemLeftBeamCount = 1 c'_3 dis' e' fis'_4] |
  g'[ a' b' \set stemRightBeamCount = 1 c''_3 \set stemLeftBeamCount = 1 dis'' e'' fis''_4 g''] |
  a''[ b'' c'''_3 \set stemRightBeamCount = 1 dis''' \set stemLeftBeamCount = 1 e'''_1 dis''' c''' b''_1] |
  a''[ g'' fis'' \set stemRightBeamCount = 1 e''_1 \set stemLeftBeamCount = 1 dis'' c'' b'_1 a'] |
  g'[ fis' e'_1 \set stemRightBeamCount = 1 dis' \change Staff = "lower" \set stemLeftBeamCount = 1 c' b_1 a g] |
  fis[ e_1 dis \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b,_1 a, g, fis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp e4^1 } \\ { \stemDown e,4_5 } >> \stemDown <a, a>4 |
  \stemDown <b, b>4 \stemUp <b,, b,>4 |
  \stemUp <e, e>2
  \bar "|."
}

scaleBEmOneSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.43) \fontsize #1.4 "1. E minor." s16*21 \ottava #1 \set Staff.ottavation = "8" s16*14 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.31) (minimum-distance . 8.31) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key e \minor \time 2/4
        \set fingeringOrientations = #'(up)
        \scaleBEmOneRight
      }
      \new Voice { \scaleBEmOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key e \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBEmOneLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- 2. E minor. -----
scaleBEmTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.09) (alignment-distances . (7.75)))
  \euterpes-bars "34.4 60.3 85.3 111.3"
  \stemUp \change Staff = "lower" e16^1[ fis^2 g^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 b^2 cis'^3 \change Staff = "upper" dis'^4 e'^1] |
  \noBreak
  fis'[ g' a'^1 \set stemRightBeamCount = 1 b' \set stemLeftBeamCount = 1 cis'' dis'' e''^1 fis''] |
  \noBreak
  g''[ a''^1 b'' \set stemRightBeamCount = 1 cis''' \set stemLeftBeamCount = 1 dis''' e'''^1 fis''' g'''] |
  \noBreak
  a'''^1[ b''' cis'''' \set stemRightBeamCount = 1 dis'''' \set stemLeftBeamCount = 1 e''''^5 d'''' c'''' b'''] |
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.28) (alignment-distances . (8.33)))
  \euterpes-bars "30.0 53.4 77.3 90.2 102.6 111.3"
  a'''^1[ g'''^3 fis''' \set stemRightBeamCount = 1 e''' \set stemLeftBeamCount = 1 d'''^4 c''' b'' a''] |
  \noBreak
  g''^3[ fis'' e'' \set stemRightBeamCount = 1 d''^4 \set stemLeftBeamCount = 1 c'' b' a' g'^3] |
  \noBreak
  fis'[ e' d'^4 \set stemRightBeamCount = 1 c' \change Staff = "lower" \set stemLeftBeamCount = 1 b a g^3 fis] | \bar ":|."
  \noBreak
  \change Staff = "upper" \set fingeringOrientations = #'(left) s4 \stemDown <fis'-1 c''-3 e''-5>4 |
  \noBreak
  \grace { s32 } \stemDown <g'-1 b'-2 e''-5>4 \stemUp <fis'-1 a'-2 b'-3 dis''-5>4 |
  \noBreak
  \grace { s32 } \stemUp <e'-1 g'-2 b'-3 e''-5>2
  \bar "|."
}

scaleBEmTwoLeft = {
  \stemDown e,16_5[ fis,_4 g,_3 \set stemRightBeamCount = 1 a,_2 \set stemLeftBeamCount = 1 b,_1 cis_3 dis_2 e_1] |
  fis_4[ g a \set stemRightBeamCount = 1 b \change Staff = "upper" \set stemLeftBeamCount = 1 cis'_3 dis' e' fis'_4] |
  g'[ a' b' \set stemRightBeamCount = 1 cis''_3 \set stemLeftBeamCount = 1 dis'' e'' fis''_4 g''] |
  a''[ b'' cis'''_3 \set stemRightBeamCount = 1 dis''' \set stemLeftBeamCount = 1 e'''_1 d''' c''' b''_1] |
  a''[ g'' fis'' \set stemRightBeamCount = 1 e''_1 \set stemLeftBeamCount = 1 d'' c'' b'_1 a'] |
  g'[ fis' e'_1 \set stemRightBeamCount = 1 d' \change Staff = "lower" \set stemLeftBeamCount = 1 c' b_1 a g] |
  fis[ e_1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b,_1 a, g, fis,] | \bar ":|."
  \set fingeringOrientations = #'(left) << { \stemUp e4^1 } \\ { \stemDown e,4_5 } >> \stemDown <a, a>4 |
  \stemDown <b, b>4 \stemUp <b,, b,>4 |
  \stemUp <e, e>2
  \bar "|."
}

scaleBEmTwoSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 4.43) \fontsize #1.4 "2. E minor." s16*21 \ottava #1 \set Staff.ottavation = "8" s16*14 \ottava #0 s16*20 s2 s8 s8 s4 s2 }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 7.75) (minimum-distance . 7.75) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key e \minor \time 2/4
        \set fingeringOrientations = #'(up)
        \scaleBEmTwoRight
      }
      \new Voice { \scaleBEmTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key e \minor \time 2/4
      \set fingeringOrientations = #'(down)
      \scaleBEmTwoLeft
    }
  >>
  \layout {
    indent = 0\mm
    short-indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

\pageBreak
chromOctaveR = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.80) (alignment-distances . (9.02)))
  \euterpes-bars "38.6 72.9 105.5"
  \repeat volta 2 {
  \change Staff = "lower" \stemUp c16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(28.93 . 21.79) \fontsize #2.45 \line { "Chromatic" "Scales." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.70 . 15.05) \fontsize #-1.3 \line { "M.M." "60" "to" "120." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 12.55) \fontsize #0 \line { "At" "an" "octave." }[ cis^3 d^1 \set stemRightBeamCount = 1 dis^3 \set stemLeftBeamCount = 1 e^1 f^2 fis^3 g^1 gis^3 a^1 ais^3 b^1] |  % 1
  \noBreak
  \change Staff = "upper" c'16^2[ cis'^3 d'^1 \set stemRightBeamCount = 1 dis'^3 \set stemLeftBeamCount = 1 e'^1 f'^2 fis'^3 g'^1 gis'^3 a'^1 ais'^3 b'^1] |  % 2
  \noBreak
  \stemDown c''16^2[ cis''^3 d''^1 \set stemRightBeamCount = 1 dis''^3 \set stemLeftBeamCount = 1 e''^1 f''^2 fis''^3 g''^1 gis''^3 a''^1 ais''^3 b''^1] |  % 3
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.92) (alignment-distances . (8.79)))
  \euterpes-bars "42.4 76.8 111.3"
  \stemDown \ottava #1 \set Staff.ottavation = "8" c'''16^2[ cis'''^3 d'''^1 \set stemRightBeamCount = 1 dis'''^3 \set stemLeftBeamCount = 1 e'''^1 f'''^2 fis'''^3 g'''^1 gis'''^3 a'''^1 ais'''^3 b'''^4] |  % 4
  \noBreak
  c''''16^5[ b'''^4 bes'''^3 \set stemRightBeamCount = 1 a'''^1 \set stemLeftBeamCount = 1 aes'''^3 g'''^1 ges'''^3 f'''^2 e'''^1 ees'''^3 d'''^1 des'''^3] \ottava #0 |  % 5
  \noBreak
  c'''16^2[ b''^1 bes''^3 \set stemRightBeamCount = 1 a''^1 \set stemLeftBeamCount = 1 aes''^3 g''^1 ges''^3 f''^2 e''^1 ees''^3 d''^1 des''^3] |  % 6
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.73) (alignment-distances . (9.50)))
  \euterpes-bars "52.1 98.9 111.3"
  \stemUp c''16_2[ b'_1 bes'_3 \set stemRightBeamCount = 1 a'_1 \set stemLeftBeamCount = 1 aes'_3 g'_1 ges'_3 f'_2 e'_1 ees'_3 d'_1 des'_3] |  % 7
  \noBreak
  \change Staff = "lower" c'16^2[ b^1 bes^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 aes^3 g^1 ges^3 f^2 e^1 ees^3 d^1 des^3] |  % 8
  }
  \change Staff = "lower" \stemUp c2^1 \change Staff = "upper" r4 |  % 9
  \bar "|."
}

chromOctaveL = {
  \repeat volta 2 {
  \change Staff = "lower" \stemDown c,16_4[ cis,_3 d,_1 \set stemRightBeamCount = 1 dis,_3 \set stemLeftBeamCount = 1 e,_2 f,_1 fis,_3 g,_1 gis,_3 a,_1 ais,_3 b,_2] |  % 1
  \noBreak
  << { s16*11 s32 \clef treble s32 } { c16^1[ cis^3 d^1 \set stemRightBeamCount = 1 dis^3 \set stemLeftBeamCount = 1 e^2 f^1 fis^3 g^1 gis^3 a^1 ais^3 b^2] } >> |  % 2
  \noBreak
  \stemUp c'16_1[ cis'_3 d'_1 \set stemRightBeamCount = 1 dis'_3 \set stemLeftBeamCount = 1 e'_2 f'_1 fis'_3 g'_1 gis'_3 a'_1 ais'_3 b'_2] |  % 3
  \break \noPageBreak
  \stemDown c''16^1[ cis''^3 d''^1 \set stemRightBeamCount = 1 dis''^3 \set stemLeftBeamCount = 1 e''^2 f''^1 fis''^3 g''^1 gis''^3 a''^1 ais''^3 b''^2] |  % 4
  \noBreak
  c'''16^1[ b''^2 bes''^3 \set stemRightBeamCount = 1 a''^1 \set stemLeftBeamCount = 1 aes''^3 g''^1 ges''^3 f''^1 e''^2 ees''^3 d''^1 des''^3] |  % 5
  \noBreak
  \stemUp << { s16*11 s32 \clef bass s32 } { c''16_1[ b'_2 bes'_3 \set stemRightBeamCount = 1 a'_1 \set stemLeftBeamCount = 1 aes'_3 g'_1 ges'_3 f'_1 e'_2 ees'_3 d'_1 des'_3] } >> |  % 6
  \break \noPageBreak
  \stemDown c'16^1[ b^2 bes^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 aes^3 g^1 ges^3 f^1 e^2 ees^3 d^1 des^3] |  % 7
  \noBreak
  c16_1[ b,_2 bes,_3 \set stemRightBeamCount = 1 a,_1 \set stemLeftBeamCount = 1 aes,_3 g,_1 ges,_3 f,_1 e,_2 ees,_3 d,_1 des,_3] |  % 8
  }
  \stemDown \voiceTwo c,2_4 e,4\rest |  % 9
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "40."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.5) (minimum-distance . 10.5) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \chromOctaveR
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \chromOctaveL
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak
chromMinThirdR = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.31) (alignment-distances . (8.75)))
  \euterpes-bars "40.9 77.6 111.3"
  \repeat volta 2 {
  \change Staff = "lower" \stemUp ees,16^3^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.30 . 12.10) \fontsize #0 \line { "At" "a" "minor" "third." }[ e,^1 f,^2 \set stemRightBeamCount = 1 fis,^3 \set stemLeftBeamCount = 1 g,^1 gis,^3 a,^1 bes,^3 b,^1 c^2 cis^3 d^1] |  % 1
  \noBreak
  ees16^3[ e^1 f^2 \set stemRightBeamCount = 1 fis^3 \set stemLeftBeamCount = 1 g^1 gis^3 a^1 bes^3 b^1 c'^2 cis'^3 d'^1] |  % 2
  \noBreak
  \change Staff = "upper" ees'16^3[ e'^1 f'^2 \set stemRightBeamCount = 1 fis'^3 \set stemLeftBeamCount = 1 g'^1 gis'^3 a'^1 bes'^3 b'^1 c''^2 cis''^3 d''^1] |  % 3
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.07) (alignment-distances . (8.87)))
  \euterpes-bars "39.7 75.5 111.3"
  ees''16^3[ e''^1 f''^2 \set stemRightBeamCount = 1 fis''^3 \set stemLeftBeamCount = 1 g''^1 gis''^3 a''^1 bes''^3 b''^1 c'''^2 cis'''^3 d'''^1] |  % 4
  \noBreak
  ees'''16^3[ d'''^1 des'''^3 \set stemRightBeamCount = 1 c'''^2 \set stemLeftBeamCount = 1 b''^1 bes''^3 a''^1 aes''^3 g''^1 ges''^3 f''^2 e''^1] |  % 5
  \noBreak
  ees''16^3[ d''^1 des''^3 \set stemRightBeamCount = 1 c''^2 \set stemLeftBeamCount = 1 b'^1 bes'^3 a'^1 aes'^3 g'^1 ges'^3 f'^2 e'^1] |  % 6
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.21) (alignment-distances . (9.23)))
  \euterpes-bars "49.4 96.9 111.3"
  \change Staff = "lower" ees'16^3[ d'^1 des'^3 \set stemRightBeamCount = 1 c'^2 \set stemLeftBeamCount = 1 b^1 bes^3 a^1 aes^3 g^1 ges^3 f^2 e^1] |  % 7
  \noBreak
  ees16^3[ d^1 des^3 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 b,^1 bes,^3 a,^1 aes,^3 g,^1 ges,^3 f,^2 e,^1] |  % 8
  }
  \change Staff = "lower" \stemUp \grace { s32 } ees,2^3 \change Staff = "upper" r4 |  % 9
  \bar "|."
}

chromMinThirdL = {
  \repeat volta 2 {
  \change Staff = "lower" \stemDown c,16_4[ cis,_3 d,_1 \set stemRightBeamCount = 1 dis,_3 \set stemLeftBeamCount = 1 e,_2 eis,_1 fis,_3 g,_1 gis,_3 a,_1 ais,_3 b,_2] |  % 1
  \noBreak
  c16_1[ cis_3 d_1 \set stemRightBeamCount = 1 dis_3 \set stemLeftBeamCount = 1 e_2 eis_1 fis_3 g_1 gis_3 a_1 ais_3 b_2] |  % 2
  \noBreak
  \change Staff = "upper" c'16_1[ cis'_3 d'_1 \set stemRightBeamCount = 1 dis'_3 \set stemLeftBeamCount = 1 e'_2 eis'_1 fis'_3 g'_1 gis'_3 a'_1 ais'_3 b'_2] |  % 3
  \break \noPageBreak
  c''16_1[ cis''_3 d''_1 \set stemRightBeamCount = 1 dis''_3 \set stemLeftBeamCount = 1 e''_2 eis''_1 fis''_3 g''_1 gis''_3 a''_1 ais''_3 b''_2] |  % 4
  \noBreak
  c'''!16_1[ b''_2 bes''_3 \set stemRightBeamCount = 1 a''_1 \set stemLeftBeamCount = 1 gis''_3 g''_1 fis''_3 f''_1 e''_2 ees''_3 d''_1 cis''_3] |  % 5
  \noBreak
  c''!16_1[ b'_2 bes'_3 \set stemRightBeamCount = 1 a'_1 \set stemLeftBeamCount = 1 gis'_3 g'_1 fis'_3 f'_1 e'_2 ees'_3 d'_1 cis'_3] |  % 6
  \break \noPageBreak
  \change Staff = "lower" c'!16_1[ b_2 bes_3 \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 gis_3 g_1 fis_3 f_1 e_2 ees_3 d_1 cis_3] |  % 7
  \noBreak
  c!16_1[ b,_2 bes,_3 \set stemRightBeamCount = 1 a,_1 \set stemLeftBeamCount = 1 gis,_3 g,_1 fis,_3 f,_1 e,_2 ees,_3 d,_1 cis,_3] |  % 8
  }
  \voiceTwo c,!2_4 e,4\rest |  % 9
}

chromMinThirdSpace = {  % silent: it only makes room for the accidentals of both hands
  \repeat volta 2 {
  s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 s16 |
  s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 s16 |
  s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 s16 |
  s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 |
  }
  s2. |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.5) (minimum-distance . 10.5) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \chromMinThirdR
      }
      \new Voice { \chromMinThirdSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \chromMinThirdL
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak
\pageBreak
chromMajSixthR = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.06) (alignment-distances . (9.16)))
  \euterpes-bars "42.7 76.5 111.3"
  \repeat volta 2 {
  \change Staff = "lower" \stemUp c16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.80 . 12.50) \fontsize #0 \line { "At" "a" "major" "sixth." }[ cis^3 d^1 \set stemRightBeamCount = 1 dis^3 \set stemLeftBeamCount = 1 e^1 f^2 fis^3 g^1 gis^3 a^1 ais^3 b^1] |  % 1
  \noBreak
  \change Staff = "upper" c'16^2[ cis'^3 d'^1 \set stemRightBeamCount = 1 dis'^3 \set stemLeftBeamCount = 1 e'^1 f'^2 fis'^3 g'^1 gis'^3 a'^1 ais'^3 b'^1] |  % 2
  \noBreak
  c''16^2[ cis''^3 d''^1 \set stemRightBeamCount = 1 dis''^3 \set stemLeftBeamCount = 1 e''^1 f''^2 fis''^3 g''^1 gis''^3 a''^1 ais''^3 b''^1] |  % 3
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.36) (alignment-distances . (9.63)))
  \euterpes-bars "40.2 75.2 111.3"
  \ottava #1 \set Staff.ottavation = "8" c'''16^2[ cis'''^3 d'''^1 \set stemRightBeamCount = 1 dis'''^3 \set stemLeftBeamCount = 1 e'''^1 f'''^2 fis'''^3 g'''^1 gis'''^3 a'''^1 ais'''^3 b'''^4] |  % 4
  \noBreak
  c''''16^5[ b'''^4 bes'''^3 \set stemRightBeamCount = 1 a'''^1 \set stemLeftBeamCount = 1 aes'''^3 g'''^1 fis'''^3 f'''^2 e'''^1 ees'''^3 d'''^1 cis'''^3] \ottava #0 |  % 5
  \noBreak
  \grace { s32 } c'''!16^2[ b''^1 bes''^3 \set stemRightBeamCount = 1 a''^1 \set stemLeftBeamCount = 1 aes''^3 g''^1 fis''^3 f''^2 e''^1 ees''^3 d''^1 cis''^3] |  % 6
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.96) (alignment-distances . (9.44)))
  \euterpes-bars "50.1 98.5 111.3"
  c''!16^2[ b'^1 bes'^3 \set stemRightBeamCount = 1 a'^1 \set stemLeftBeamCount = 1 aes'^3 g'^1 fis'^3 f'^2 e'^1 ees'^3 d'^1 cis'^3] |  % 7
  \noBreak
  \change Staff = "lower" c'!16^2[ b^1 bes^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 aes^3 g^1 fis^3 f^2 e^1 ees^3 d^1 cis^3] |  % 8
  }
  \change Staff = "lower" \stemUp \grace { s32 } c!2^1 \change Staff = "upper" r4 |  % 9
  \bar "|."
}

chromMajSixthL = {
  \repeat volta 2 {
  \change Staff = "lower" \stemDown ees,16_3[ e,_2 f,_1 \set stemRightBeamCount = 1 fis,_3 \set stemLeftBeamCount = 1 g,_1 aes,_3 a,_1 bes,_3 b,_2 c_1 cis_3 d_1] |  % 1
  \noBreak
  ees16^3[ e^2 f^1 \set stemRightBeamCount = 1 fis^3 \set stemLeftBeamCount = 1 g^1 aes^3 a^1 bes^3 b^2 c'^1 cis'^3 d'^1] |  % 2
  \noBreak
  \change Staff = "upper" ees'16_3[ e'_2 f'_1 \set stemRightBeamCount = 1 fis'_3 \set stemLeftBeamCount = 1 g'_1 aes'_3 a'_1 bes'_3 b'_2 c''_1 cis''_3 d''_1] |  % 3
  \break \noPageBreak
  ees''16_3[ e''_2 f''_1 \set stemRightBeamCount = 1 fis''_3 \set stemLeftBeamCount = 1 g''_1 aes''_3 a''_1 bes''_3 b''_2 c'''_1 cis'''_3 d'''_1] |  % 4
  \noBreak
  ees'''16_3[ d'''_1 des'''_3 \set stemRightBeamCount = 1 c'''_1 \set stemLeftBeamCount = 1 ces'''_2 bes''_3 a''_1 aes''_3 g''_1 ges''_3 f''_1 e''_2] |  % 5
  \noBreak
  ees''16_3[ d''_1 des''_3 \set stemRightBeamCount = 1 c''_1 \set stemLeftBeamCount = 1 ces''_2 bes'_3 a'_1 aes'_3 g'_1 ges'_3 f'_1 e'!_2] |  % 6
  \break \noPageBreak
  \change Staff = "lower" ees'16_3[ d'_1 des'_3 \set stemRightBeamCount = 1 c'_1 \set stemLeftBeamCount = 1 ces'_2 bes_3 a_1 aes_3 g_1 ges_3 f_1 e!_2] |  % 7
  \noBreak
  ees16_3[ d_1 des_3 \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 ces_2 bes,_3 a,_1 aes,_3 g,_1 ges,_3 f,_1 e,!_2] |  % 8
  }
  \voiceTwo ees,2_3 e,4\rest |  % 9
}

chromMajSixthSpace = {  % silent: it only makes room for the accidentals of both hands
  \repeat volta 2 {
  s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16 |
  s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 |
  s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16 |
  s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16 |
  s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 |
  s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 |
  s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 |
  }
  s2. |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.5) (minimum-distance . 10.5) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \chromMajSixthR
      }
      \new Voice { \chromMajSixthSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \chromMajSixthL
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak
chromMinSixthR = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.06) (alignment-distances . (9.69)))
  \euterpes-bars "43.9 76.8 111.3"
  \repeat volta 2 {
  \change Staff = "lower" \stemUp c16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.50 . 13.00) \fontsize #0 \line { "At" "a" "minor" "sixth." }[ cis^3 d^1 \set stemRightBeamCount = 1 ees^3 \set stemLeftBeamCount = 1 e^1 f^2 ges^3 g^1 aes^3 a^1 bes^3 b^1] |  % 1
  \noBreak
  \change Staff = "upper" c'16^2[ cis'^3 d'^1 \set stemRightBeamCount = 1 ees'^3 \set stemLeftBeamCount = 1 e'^1 f'^2 ges'^3 g'^1 aes'^3 a'^1 bes'^3 b'^1] |  % 2
  \noBreak
  c''16^2[ cis''^3 d''^1 \set stemRightBeamCount = 1 ees''^3 \set stemLeftBeamCount = 1 e''^1 f''^2 ges''^3 g''^1 aes''^3 a''^1 bes''^3 b''^1] |  % 3
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.96) (alignment-distances . (9.36)))
  \euterpes-bars "40.4 76.4 111.3"
  \ottava #1 \set Staff.ottavation = "8" c'''16^2[ cis'''^3 d'''^1 \set stemRightBeamCount = 1 ees'''^3 \set stemLeftBeamCount = 1 e'''^1 f'''^2 ges'''^3 g'''^1 aes'''^3 a'''^1 bes'''^3 b'''^4] |  % 4
  \noBreak
  c''''16^5[ b'''^4 bes'''^3 \set stemRightBeamCount = 1 a'''^1 \set stemLeftBeamCount = 1 aes'''^3 g'''^1 ges'''^3 f'''^2 e'''^1 ees'''^3 d'''^1 des'''^3] \ottava #0 |  % 5
  \noBreak
  c'''16^2[ b''^1 bes''^3 \set stemRightBeamCount = 1 a''^1 \set stemLeftBeamCount = 1 aes''^3 g''^1 ges''^3 f''^2 e''^1 ees''^3 d''^1 des''^3] |  % 6
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.84) (alignment-distances . (9.36)))
  \euterpes-bars "48.0 98.8 111.3"
  c''16^2[ b'^1 bes'^3 \set stemRightBeamCount = 1 a'^1 \set stemLeftBeamCount = 1 aes'^3 g'^1 ges'^3 f'^2 e'^1 ees'^3 d'^1 des'^3] |  % 7
  \noBreak
  \change Staff = "lower" c'16^2[ b^1 bes^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 aes^3 g^1 ges^3 f^2 e^1 ees^3 d^1 des^3] |  % 8
  }
  \change Staff = "lower" \stemUp \grace { s32 } c2^1 \change Staff = "upper" r4 |  % 9
  \bar "|."
}

chromMinSixthL = {
  \repeat volta 2 {
  \change Staff = "lower" \stemDown e,16_5[ eis,_4 fis,_3 \set stemRightBeamCount = 1 g,_1 \set stemLeftBeamCount = 1 gis,_3 a,_1 bes,_3 b,_2 c_1 cis_3 d_1 dis_3] |  % 1
  \noBreak
  e16_2[ eis_1 fis_3 \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 gis_3 a_1 bes_3 b_2 c'_1 cis'_3 d'_1 dis'_3] |  % 2
  \noBreak
  \change Staff = "upper" e'16_2[ eis'_1 fis'_3 \set stemRightBeamCount = 1 g'_1 \set stemLeftBeamCount = 1 gis'_3 a'_1 bes'_3 b'_2 c''_1 cis''_3 d''_1 dis''_3] |  % 3
  \break \noPageBreak
  e''16_2[ eis''_1 fis''_3 \set stemRightBeamCount = 1 g''_1 \set stemLeftBeamCount = 1 gis''_3 a''_1 bes''_3 b''_2 c'''_1 cis'''_3 d'''_1 dis'''_3] |  % 4
  \noBreak
  e'''16_1[ dis'''_3 d'''_1 \set stemRightBeamCount = 1 cis'''_3 \set stemLeftBeamCount = 1 c'''_1 b''_2 bes''_3 a''_1 gis''_3 g''_1 fis''_3 f''_1] |  % 5
  \noBreak
  e''16_2[ dis''_3 d''_1 \set stemRightBeamCount = 1 cis''_3 \set stemLeftBeamCount = 1 c''_1 b'_2 bes'_3 a'_1 gis'_3 g'_1 fis'_3 f'_1] |  % 6
  \break \noPageBreak
  \change Staff = "lower" e'16^2[ dis'^3 d'^1 \set stemRightBeamCount = 1 cis'^3 \set stemLeftBeamCount = 1 c'^1 b^2 bes^3 a^1 gis^3 g^1 fis^3 f^1] |  % 7
  \noBreak
  e16_2[ dis_3 d_1 \set stemRightBeamCount = 1 cis_3 \set stemLeftBeamCount = 1 c_1 b,_2 bes,_3 a,_1 gis,_3 g,_1 fis,_3 f,_4] |  % 8
  }
  \voiceTwo e,2_5 e,4\rest |  % 9
}

chromMinSixthSpace = {  % silent: it only makes room for the accidentals of both hands
  \repeat volta 2 {
  s16..*4/7 s16 s16 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 |
  s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 |
  s16..*4/7 s16 s16 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 |
  s16..*4/7 s16 s16 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16..*4/7 s16 s16..*4/7 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 |
  s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 |
  }
  s2. |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.5) (minimum-distance . 10.5) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \chromMinSixthR
      }
      \new Voice { \chromMinSixthSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \chromMinSixthL
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak
\pageBreak
chromContraryOneR = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.99) (alignment-distances . (9.16)))
  \euterpes-bars "40.4 75.9 111.3"
  \change Staff = "upper" \stemDown c'''16^5^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.95 . 6.69) \fontsize #-0.35 \line { "In" "contrary" "motion," "beginning" "on" "the" "octave." }[ b''^4 bes''^3 \set stemRightBeamCount = 1 a''^1 \set stemLeftBeamCount = 1 gis''^3 g''^1 fis''^3 f''^2 e''^1 ees''^3 d''^1 des''^3] |  % 1
  \noBreak
  \stemUp c''16^2[ b'^1 bes'^3 \set stemRightBeamCount = 1 a'^1 \set stemLeftBeamCount = 1 gis'^3 g'^1 fis'^3 f'^2 e'^1 ees'^3 d'^1 des'^3] |  % 2
  \noBreak
  c'16^1[ cis'^3 d'^1 \set stemRightBeamCount = 1 dis'^3 \set stemLeftBeamCount = 1 e'^1 f'^2 fis'^3 g'^1 gis'^3 a'^1 bes'^3 b'^1] |  % 3
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.85) (alignment-distances . (10.49)))
  \euterpes-bars "36.7 45.7 80.4 111.3"
  \stemDown c''16^2[ cis''^3 d''^1 \set stemRightBeamCount = 1 dis''^3 \set stemLeftBeamCount = 1 e''^1 f''^2 fis''^3 g''^1 gis''^3 a''^1 bes''^3 b''^4] |  % 4
  \bar ":|."
   c'''2^5 r4 |  % 5
  \bar "|."
  \noBreak
  \set Timing.timeSignatureFraction = #'(3 . 4)  % the sign is printed again
  ees'''16^3^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.50 . 6.82) \fontsize #-0.35 \line { "In" "contrary" "motion," "beginning" "on" "the" "minor" "third." }[ d'''^1 des'''^3 \set stemRightBeamCount = 1 c'''^2 \set stemLeftBeamCount = 1 b''^1 bes''^3 a''^1 aes''^3 g''^1 ges''^3 f''^2 e''!^1] |  % 1
  \noBreak
  ees''16^3[ d''^1 des''^3 \set stemRightBeamCount = 1 c''^2 \set stemLeftBeamCount = 1 b'^1 bes'^3 a'^1 aes'^3 g'^1 ges'^3 f'^2 e'!^1] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.88) (alignment-distances . (10.17)))
  \euterpes-bars "48.5 96.8 111.3"
  \stemUp ees'16^3[ e'^1 f'^2 \set stemRightBeamCount = 1 fis'^3 \set stemLeftBeamCount = 1 g'^1 gis'^3 a'^1 ais'^3 b'^1 c''^2 cis''^3 d''^1] |  % 3
  \noBreak
  \stemDown ees''16^3[ e''^1 f''^2 \set stemRightBeamCount = 1 fis''^3 \set stemLeftBeamCount = 1 g''^1 gis''^3 a''^1 ais''^3 b''^1 c'''^2 cis'''^3 d'''^1] |  % 4
  \bar ":|."
   ees'''2^3 r4 |  % 5
  \bar "|."
}

chromContraryOneL = {
  \change Staff = "lower" \stemUp c,16_4[ cis,_3 d,_1 \set stemRightBeamCount = 1 dis,_3 \set stemLeftBeamCount = 1 e,_2 f,_1 fis,_3 g,_1 gis,_3 a,_1 bes,_3 b,_2] |  % 1
  \noBreak
  \stemDown c16^1[ cis^3 d^1 \set stemRightBeamCount = 1 dis^3 \set stemLeftBeamCount = 1 e^2 f^1 fis^3 g^1 gis^3 a^1 bes^3 b^2] |  % 2
  \noBreak
  c'16^1[ b^2 bes^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 gis^3 g^1 fis^3 f^1 e^2 ees^3 d^1 des^3] |  % 3
  \stemUp c16_1[ b,_2 bes,_3 \set stemRightBeamCount = 1 a,_1 \set stemLeftBeamCount = 1 gis,_3 g,_1 fis,_3 f,_1 e,_2 ees,_3 d,_1 des,_3] |  % 4
   c,2_4 r4 |  % 5
  c,16_4[ cis,_3 d,_1 \set stemRightBeamCount = 1 dis,_3 \set stemLeftBeamCount = 1 e,_2 f,_1 fis,_3 g,_1 gis,_3 a,_1 ais,_3 b,_2] |  % 1
  \noBreak
  \stemDown c16^1[ cis^3 d^1 \set stemRightBeamCount = 1 dis^3 \set stemLeftBeamCount = 1 e^2 f^1 fis^3 g^1 gis^3 a^1 ais^3 b^2] |  % 2
  c'16^1[ b^2 bes^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 aes^3 g^1 ges^3 f^1 e^2 ees^3 d^1 des^3] |  % 3
  \noBreak
  \stemUp c16_1[ b,_2 bes,_3 \set stemRightBeamCount = 1 a,_1 \set stemLeftBeamCount = 1 aes,_3 g,_1 ges,_3 f,_1 e,_2 ees,_3 d,_1 des,_3] |  % 4
   c,2_4 r4 |  % 5
}
\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.5) (minimum-distance . 10.5) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \chromContraryOneR
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \chromContraryOneL
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak
chromContraryTwoR = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.35) (alignment-distances . (9.87)))
  \euterpes-bars "41.5 78.3 111.3"
  \change Staff = "upper" \stemDown e'''16^4^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.60 . 6.99) \fontsize #-0.35 \line { "In" "contrary" "motion," "beginning" "on" "the" "major" "third." }[ ees'''^3 d'''^1 \set stemRightBeamCount = 1 des'''^3 \set stemLeftBeamCount = 1 c'''^2 b''^1 bes''^3 a''^1 aes''^3 g''^1 ges''^3 f''^2] |  % 1
  \noBreak
  e''16^1[ ees''^3 d''^1 \set stemRightBeamCount = 1 des''^3 \set stemLeftBeamCount = 1 c''^2 b'^1 bes'^3 a'^1 aes'^3 g'^1 ges'^3 f'^2] |  % 2
  \noBreak
  \stemUp e'16^1[ f'^2 fis'^3 \set stemRightBeamCount = 1 g'^1 \set stemLeftBeamCount = 1 gis'^3 a'^1 ais'^3 b'^1 c''^2 cis''^3 d''^1 dis''^3] |  % 3
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.07) (alignment-distances . (8.99)))
  \euterpes-bars "36.1 45.0 80.0 111.3"
  \stemDown e''16^1[ f''^2 fis''^3 \set stemRightBeamCount = 1 g''^1 \set stemLeftBeamCount = 1 gis''^3 a''^1 ais''^3 b''^1 c'''^2 cis'''^3 d'''^1 dis'''^3] |  % 4
  \bar ":|."
   e'''2^4 r4 |  % 5
  \bar "|."
  \noBreak
  \set Timing.timeSignatureFraction = #'(3 . 4)  % the sign is printed again
  \stemUp c'16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.60 . 8.00) \fontsize #-0.35 \column { \line { "Another" "fingering," "which" "we" "particu-" } \line { "larly" "recommend" "for" "legato" "passages." } }[ cis'^2 d'^3 \set stemRightBeamCount = 1 dis'^4 \set stemLeftBeamCount = 1 e'^1 f'^2 fis'^3 g'^1 gis'^2 a'^3 ais'^4 b'^1] |  % 1
  \noBreak
  c''16^2[ cis''^3 d''^1 \set stemRightBeamCount = 1 dis''^2 \set stemLeftBeamCount = 1 e''^1 f''^2 fis''^3 g''^1 gis''^2 a''^3 ais''^4 b''^1] |  % 2
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.06) (alignment-distances . (8.97)))
  \euterpes-bars "50.6 98.4 111.3"
  c'''16^3[ b''^1 bes''^4 \set stemRightBeamCount = 1 a''^3 \set stemLeftBeamCount = 1 aes''^2 g''^1 ges''^3 f''^2 e''^1 ees''^2 d''^1 des''^3] |  % 3
  \noBreak
  c''16^2[ b'^1 bes'^4 \set stemRightBeamCount = 1 a'^3 \set stemLeftBeamCount = 1 aes'^2 g'^1 ges'^3 f'^2 e'^1 ees'^4 d'^3 des'^2] |  % 4
  \bar ":|."
   c'2^1 r4 |  % 5
  \bar "|."
}

chromContraryTwoL = {
  \change Staff = "lower" \stemUp c,16_4[ cis,_3 d,_1 \set stemRightBeamCount = 1 ees,_3 \set stemLeftBeamCount = 1 e,_2 f,_1 fis,_3 g,_1 aes,_3 a,_1 bes,_3 b,_2] |  % 1
  \noBreak
  \stemDown c16^1[ cis^3 d^1 \set stemRightBeamCount = 1 ees^3 \set stemLeftBeamCount = 1 e^2 f^1 fis^3 g^1 aes^3 a^1 bes^3 b^2] |  % 2
  \noBreak
  c'16^1[ b^2 bes^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 gis^3 g^1 fis^3 f^1 e^2 ees^3 d^1 des^3] |  % 3
  \stemUp c16_1[ b,_2 bes,_3 \set stemRightBeamCount = 1 a,_1 \set stemLeftBeamCount = 1 gis,_3 g,_1 fis,_3 f,_1 e,_2 ees,_3 d,_1 des,_3] |  % 4
   c,2_4 r4 |  % 5
  \stemDown c16^3[ cis^2 d^1 \set stemRightBeamCount = 1 dis^3 \set stemLeftBeamCount = 1 e^2 f^1 fis^4 g^3 gis^2 a^1 ais^3 b^2] |  % 1
  \noBreak
  \change Staff = "upper" c'16_1[ cis'_2 d'_1 \set stemRightBeamCount = 1 dis'_3 \set stemLeftBeamCount = 1 e'_2 f'_1 fis'_4 g'_3 gis'_2 a'_1 ais'_3 b'_2] |  % 2
  c''16_1[ b'_2 bes'_3 \set stemRightBeamCount = 1 a'_1 \set stemLeftBeamCount = 1 aes'_2 g'_3 ges'_4 f'_1 e'_2 ees'_3 d'_1 des'_2] |  % 3
  \noBreak
  \change Staff = "lower" c'16^1[ b^2 bes^3 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 aes^2 g^3 ges^4 f^1 e^2 ees^3 d^1 des^2] |  % 4
   \stemUp c2_3 r4 |  % 5
}
chromContraryTwoSpace = {  % silent: it only makes room for the accidentals of both hands
  s2.*6 |
  s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16 |
  s16 s16..*4/7 s16 s16..*4/7 s16 s16..*4/7 s16 s16 s16..*4/7 s16 s16..*4/7 s16 |
  s2.*2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.5) (minimum-distance . 10.5) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \chromContraryTwoR
      }
      \new Voice { \chromContraryTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \chromContraryTwoL
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

\pageBreak


\euterpes-space "2.0"
\markup \fill-line { \line { "Arpeggios" "on" "the" "Triads," "in" "the" "24" "Keys." } }
\noPageBreak

% ----- Ex. 41: C major -----
arpCmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.35) (alignment-distances . (8.39)))
  \euterpes-bars "49.4 93.6 105.3"
  \stemUp \change Staff = "lower" c16^1[ e^2 g^3 c'^1] \change Staff = "upper" e'[ g' c''^1 e''] g''[ c'''^1 e''' g'''] | 
     c''''^5[ g'''^3 e'''^2 c'''^1] g''^3[ e'' c'' g'^3] e'[ c' \change Staff = "lower" g^3 e] | 
    \bar ":|."
    c2^1 \change Staff = "upper" r4 \bar "||"
}

arpCmajLeft = {
  \stemDown c,16_5[ e,_4 g,_2 c_1] e_4[ g c' \change Staff = "upper" e'_4] g'[ c'' e''_4 g''] | 
     c'''[ g''_2 e''_4 c''_1] g'[ e' c'_1 \change Staff = "lower" g] e[ c_1 g, e,] | 
    \bar ":|."
    \voiceTwo c,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpCmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.50 . 5.70) \fontsize #0.0 "C major."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 3.00) \fontsize #-2.0 \concat { "M.M. " \note-by-number #2 #0 #1 " = 60 to 108." } s16*10 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*8 s2. }

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "41."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.39) (minimum-distance . 8.39) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 3/4
        \arpCmajRight
      }
      \new Voice { \arpCmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 3/4
      \arpCmajLeft
    }
  >>
  \layout {
    indent = 5.84\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: A minor -----
arpAminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.89) (alignment-distances . (8.43)))
  \euterpes-bars "51.0 99.7 111.3"
  \stemUp \change Staff = "lower" a,16^1[ c^2 e^3 a^1] \change Staff = "upper" c'[ e' a'^1 c''] e''[ a''^1 c''' e'''] | 
     a'''^5[ e'''^3 c'''^2 a''^1] e''^3[ c'' a' e'^3] \change Staff = "lower" c'[ a e^3 c] | 
    \bar ":|."
    a,2^1 \change Staff = "upper" r4 \bar "||"
}

arpAminLeft = {
  \stemDown a,,16_5[ c,_4 e,_2 a,_1] c_4[ e a c'_4] \change Staff = "upper" e'[ a' c''_4 e''] | 
     a''_1[ e''_2 c''_4 a'_1] e'[ c' \change Staff = "lower" a_1 e] c[ a,_1 e, c,] | 
    \bar ":|."
    \voiceTwo a,,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpAminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 4.70) \fontsize #0.0 "A minor,"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 2.70) \fontsize #0.0 "relative to C major." s16*23 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.43) (minimum-distance . 8.43) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key a \minor \time 3/4
        \arpAminRight
      }
      \new Voice { \arpAminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key a \minor \time 3/4
      \arpAminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: F major -----
arpFmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 56.56) (alignment-distances . (8.28)))
  \euterpes-bars "53.25 99.9 111.3"
  \stemUp \change Staff = "lower" f16^1[ a^2 c'^3 \change Staff = "upper" f'^1] a'[ c'' f''^1 a''] c'''[ f'''^1 a''' c''''] | 
     f''''^5[ c''''^3 a'''^2 f'''^1] c'''^3[ a'' f'' c''^3] a'[ f' c'^3 \change Staff = "lower" a] | 
    \bar ":|."
    f2^1 \change Staff = "upper" r4 \bar "||"
}

arpFmajLeft = {
  \stemDown f,16_5[ a,_4 c_2 f_1] a_4[ c' \change Staff = "upper" f' a'_4] c''[ f'' a''_4 c'''] | 
     f'''_1[ c'''_2 a''_4 f''_1] c''[ a' f'_1 c'] \change Staff = "lower" a[ f_1 c a,] | 
    \bar ":|."
    \voiceTwo f,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpFmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.50 . 3.50) \fontsize #0.0 "F major." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.28) (minimum-distance . 8.28) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key f \major \time 3/4
        \arpFmajRight
      }
      \new Voice { \arpFmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key f \major \time 3/4
      \arpFmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: D minor -----
arpDminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.21) (alignment-distances . (7.78)))
  \euterpes-bars "53.5 100 111.3"
  \stemUp \change Staff = "lower" d16^1[ f^2 a^3 \change Staff = "upper" d'^1] f'[ a' d''^1 f''] a''[ d'''^1 f''' a'''] | 
     d''''[ a''' f''' d'''] a''^3[ f'' d'' a'^3] f'[ d' \change Staff = "lower" a^3 f] | 
    \bar ":|."
    d2^1 \change Staff = "upper" r4 \bar "||"
}

arpDminLeft = {
  \stemDown d,16_5[ f,_4 a,_2 d_1] f_4[ a \change Staff = "upper" d' f'_4] a'[ d'' f''_4 a''] | 
     d'''_1[ a''_2 f''_4 d''_1] a'[ f' d'_1 \change Staff = "lower" a] f[ d_1 a, f,] | 
    \bar ":|."
    \voiceTwo d,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpDminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.40 . 3.50) \fontsize #0.0 "D minor." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 7.78) (minimum-distance . 7.78) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key d \minor \time 3/4
        \arpDminRight
      }
      \new Voice { \arpDminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key d \minor \time 3/4
      \arpDminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: Bb major -----
arpBbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.11) (alignment-distances . (7.45)))
  \euterpes-bars "53.7 100.1 111.3"
  \stemUp \change Staff = "lower" bes,16^2[ d^1 f^2 bes^4] \change Staff = "upper" d'^1[ f' bes' d''^1] f''[ bes'' d'''^1 f'''] | 
     bes'''^4[ f'''^2 d'''^1 bes''^4] f''[ d'' bes'^4 f'] d'[ \change Staff = "lower" bes^4 f d] | 
    \bar ":|."
    bes,2^2 \change Staff = "upper" r4 \bar "||"
}

arpBbmajLeft = {
  \stemDown bes,,16_3[ d,_2 f,_1 bes,_3] d[ f bes_3 d'] \change Staff = "upper" f'[ bes'_3 d'' f''] | 
     bes''_2[ f''_1 d''_2 bes'_3] f'_1[ d' \change Staff = "lower" bes f_1] d[ bes, f,_1 d,] | 
    \bar ":|."
    \voiceTwo bes,,2-\tweak extra-offset #'(0.3 . 0) _3 e,4\rest \bar "||"
}

arpBbmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.40 . 3.50) \fontsize #0.0 "B♭ major." s16*10 \ottava #1 \set Staff.ottavation = "8" s16*3 \ottava #0 s16*10 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 7.45) (minimum-distance . 7.45) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key bes \major \time 3/4
        \arpBbmajRight
      }
      \new Voice { \arpBbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key bes \major \time 3/4
      \arpBbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: G minor -----
arpGminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.54) (alignment-distances . (7.85)))
  \euterpes-bars "54.0 100.4 111.3"
  \stemUp \change Staff = "lower" g,16^1[ bes,^2 d^3 g^1] bes[ \change Staff = "upper" d' g'^1 bes'] d''[ g''^1 bes'' d'''] | 
     g'''^5[ d'''^3 bes''^2 g''^1] d''^3[ bes' g' d'^3] \change Staff = "lower" bes[ g d^3 bes,] | 
    \bar ":|."
    g,2^1 \change Staff = "upper" r4 \bar "||"
}

arpGminLeft = {
  \stemDown g,,16_5[ bes,,_4 d,_2 g,_1] bes,_4[ d g bes_4] \change Staff = "upper" d'[ g' bes'_4 d''] | 
     g''_1[ d'' bes' g'_1] d'[ \change Staff = "lower" bes g_1 d] bes,[ g,_1 d, bes,,] | 
    \bar ":|."
    \voiceTwo g,,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpGminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.00 . 3.50) \fontsize #0.0 "G minor." s16*23 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 7.85) (minimum-distance . 7.85) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key g \minor \time 3/4
        \arpGminRight
      }
      \new Voice { \arpGminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key g \minor \time 3/4
      \arpGminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 41: Eb major -----
arpEbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 3.69) (alignment-distances . (8.03)))
  \euterpes-bars "54.4 100.8 111.3"
  \stemUp \change Staff = "lower" ees16^2[ g^1 bes^2 \change Staff = "upper" ees'^4] g'^1[ bes' ees'' g''^1] bes''[ ees''' g'''^1 bes'''^2] | 
     ees''''^4[ bes'''^2 g'''^1 ees'''^4] bes''[ g'' ees''^4 bes'] g'[ ees'^4 \change Staff = "lower" bes g] | 
    \bar ":|."
    ees2^2 \change Staff = "upper" r4 \bar "||"
}

arpEbmajLeft = {
  \stemDown ees,16_3[ g,_1 bes,_4 ees_2] g[ bes_4 \change Staff = "upper" ees' g'] bes'_4[ ees'' g'' bes''_4] | 
     ees'''_2[ bes''_4 g''_1 ees''] bes'[ g'_1 ees' \change Staff = "lower" bes] g_1[ ees bes, g,_1] | 
    \bar ":|."
    \voiceTwo ees,2-\tweak extra-offset #'(0.3 . 0) _3 e,4\rest \bar "||"
}

arpEbmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.19 . 4.79) \fontsize #0.0 "E♭ major." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.03) (minimum-distance . 8.03) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key ees \major \time 3/4
        \arpEbmajRight
      }
      \new Voice { \arpEbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key ees \major \time 3/4
      \arpEbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: C minor -----
arpCminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.68) (alignment-distances . (8.22)))
  \euterpes-bars "54.4 100.8 111.3"
  \stemUp \change Staff = "lower" c16^1[ ees^2 g^3 c'^1] \change Staff = "upper" ees'[ g' c''^1 ees''] g''[ c'''^1 ees''' g'''] | 
     c''''^5[ g'''^3 ees'''^2 c'''^1] g''^3[ ees'' c'' g'^3] ees'[ c' \change Staff = "lower" g^3 ees] | 
    \bar ":|."
    c2^1 \change Staff = "upper" r4 \bar "||"
}

arpCminLeft = {
  \stemDown c,16_5[ ees,_4 g,_2 c_1] ees_4[ g c' \change Staff = "upper" ees'_4] g'[ c'' ees''_4 g''] | 
     c'''_1[ g''_2 ees''_4 c''_1] g'[ ees' c'_1 \change Staff = "lower" g] ees[ c_1 g, ees,] | 
    \bar ":|."
    \voiceTwo c,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpCminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.90 . 3.62) \fontsize #0.0 "C minor." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.22) (minimum-distance . 8.22) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \minor \time 3/4
        \arpCminRight
      }
      \new Voice { \arpCminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \minor \time 3/4
      \arpCminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: Ab major -----
arpAbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.10) (alignment-distances . (8.24)))
  \euterpes-bars "55.4 100.8 111.3"
  \stemUp \change Staff = "lower" aes,16^2[ c^1 ees^2 aes^4] \change Staff = "upper" c'^1[ ees' aes' c''^1] ees''[ aes'' c'''^1 ees'''^2] | 
     aes'''^4[ ees'''^2 c'''^1 aes''^4] ees''[ c'' aes'^4 ees'] \change Staff = "lower" c'[ aes^4 ees c] | 
    \bar ":|."
    aes,2^2 \change Staff = "upper" r4 \bar "||"
}

arpAbmajLeft = {
  \stemDown aes,,16_3[ c,_1 ees,_4 aes,_2] c_1[ ees_4 aes c'] \change Staff = "upper" ees'_4[ aes' c'' ees''_4] | 
     aes''_2[ ees''_4 c''_1 aes'] ees'[ c'_1 \change Staff = "lower" aes ees] c_1[ aes, ees, c,_1] | 
    \bar ":|."
    \voiceTwo aes,,2-\tweak extra-offset #'(0.3 . 0) _3 e,4\rest \bar "||"
}

arpAbmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.90 . 3.66) \fontsize #0.0 "A♭ major." s16*23 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.24) (minimum-distance . 8.24) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key aes \major \time 3/4
        \arpAbmajRight
      }
      \new Voice { \arpAbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key aes \major \time 3/4
      \arpAbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: F minor -----
arpFminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.31) (alignment-distances . (8.16)))
  \euterpes-bars "55.2 100.8 111.3"
  \stemUp \change Staff = "lower" f16^1[ aes^2 c'^3 \change Staff = "upper" f'^1] aes'[ c'' f''^1 aes''] c'''[ f'''^1 aes''' c''''] | 
     f''''^5[ c''''^3 aes'''^2 f'''^1] c'''^3[ aes'' f'' c''^3] aes'[ f' c'^3 \change Staff = "lower" aes] | 
    \bar ":|."
    f2^1 \change Staff = "upper" r4 \bar "||"
}

arpFminLeft = {
  \stemDown f,16_5[ aes,_4 c_2 f_1] aes_4[ c' \change Staff = "upper" f' aes'_4] c''[ f'' aes''_4 c'''] | 
     f'''_1[ c'''_2 aes''_4 f''_1] c''[ aes' f'_1 c'] \change Staff = "lower" aes[ f_1 c aes,] | 
    \bar ":|."
    \voiceTwo f,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpFminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.56 . 3.33) \fontsize #0.0 "F minor." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.16) (minimum-distance . 8.16) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key f \minor \time 3/4
        \arpFminRight
      }
      \new Voice { \arpFminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key f \minor \time 3/4
      \arpFminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: Db major -----
arpDbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.02) (alignment-distances . (8.26)))
  \euterpes-bars "55.5 100.8 111.3"
  \stemUp \change Staff = "lower" des16^2[ f^1 aes^2 des'^4] \change Staff = "upper" f'^1[ aes' des'' f''^1] aes''[ des''' f'''^1 aes'''] | 
     des''''^4[ aes'''^2 f'''^1 des'''^4] aes''[ f'' des''^4 aes'] f'[ des'^4 \change Staff = "lower" aes f] | 
    \bar ":|."
    des2^2 \change Staff = "upper" r4 \bar "||"
}

arpDbmajLeft = {
  \stemDown des,16_2[ f,_1 aes,_4 des_2] f_1[ aes_4 des' \change Staff = "upper" f'] aes'_4[ des'' f'' aes''_4] | 
     des'''_2[ aes''_4 f''_1 des''] aes'[ f'_1 des' \change Staff = "lower" aes] f_1[ des aes, f,_1] | 
    \bar ":|."
    \voiceTwo des,2-\tweak extra-offset #'(0.3 . 0) _2 e,4\rest \bar "||"
}

arpDbmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.94 . 3.74) \fontsize #0.0 "D♭ major." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.26) (minimum-distance . 8.26) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key des \major \time 3/4
        \arpDbmajRight
      }
      \new Voice { \arpDbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key des \major \time 3/4
      \arpDbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: Bb minor -----
arpBbminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.62) (alignment-distances . (9.18)))
  \euterpes-bars "55.5 100.8 111.3"
  \stemUp \change Staff = "lower" bes,16^2[ des^3 f^1 bes^2] \change Staff = "upper" des'^3[ f'^1 bes' des''] f''^1[ bes'' des''' f'''^1] | 
     bes'''^3[ f'''^1 des'''^3 bes''^2] f''^1[ des''^3 bes' f'] des'^3[ \change Staff = "lower" bes f des^3] | 
    \bar ":|."
    bes,2^2 \change Staff = "upper" r4 \bar "||"
}

arpBbminLeft = {
  \stemDown bes,,16_3[ des,_2 f,_1 bes,_3] des[ f bes_3 \change Staff = "upper" des'] f'[ bes'_3 des'' f''] | 
     bes''_2[ f''_1 des''_2 bes'_3] f'_1[ des' \change Staff = "lower" bes f_1] des[ bes, f,_1 des,] | 
    \bar ":|."
    \voiceTwo bes,,2-\tweak extra-offset #'(0.3 . 0) _3 e,4\rest \bar "||"
}

arpBbminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.73 . 3.95) \fontsize #0.0 "B♭ minor." s16*10 \ottava #1 \set Staff.ottavation = "8" s16*3 \ottava #0 s16*10 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.18) (minimum-distance . 9.18) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key bes \minor \time 3/4
        \arpBbminRight
      }
      \new Voice { \arpBbminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key bes \minor \time 3/4
      \arpBbminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 41: Gb major -----
arpGbmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.13) (alignment-distances . (8.33)))
  \euterpes-bars "55.7 99.5 111.3"
  \stemUp \change Staff = "lower" ges,16^1[ bes,^2 des^3 ges^1] bes[ \change Staff = "upper" des' ges'^1 bes'] des''[ ges''^1 bes'' des'''] | 
     ges'''^5[ des''' bes'' ges''^1] des''^3[ bes' ges' des'^3] \change Staff = "lower" bes[ ges des^3 bes,] | 
    \bar ":|."
    ges,2 \change Staff = "upper" r4 \bar "||"
}

arpGbmajLeft = {
  \stemDown ges,,16_5[ bes,,_3 des,_2 ges,_1] bes,_3[ des ges bes_3] \change Staff = "upper" des'[ ges' bes'_3 des''] | 
     ges''_1[ des'' bes' ges'_1] des'[ \change Staff = "lower" bes ges_1 des] bes,[ ges,_1 des, bes,,] | 
    \bar ":|."
    \voiceTwo ges,,2 e,4\rest \bar "||"
}

arpGbmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.18 . 4.54) \fontsize #0.0 "G♭ major." s16*23 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.33) (minimum-distance . 8.33) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key ges \major \time 3/4
        \arpGbmajRight
      }
      \new Voice { \arpGbmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key ges \major \time 3/4
      \arpGbmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: Eb minor -----
arpEbminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.78) (alignment-distances . (8.08)))
  \euterpes-bars "55.7 99.5 111.3"
  \stemUp \change Staff = "lower" ees16^1[ ges^2 bes^3 \change Staff = "upper" ees'^1] ges'[ bes' ees''^1 ges''] bes''[ ees'''^1 ges''' bes'''] | 
     ees''''^5[ bes'''^3 ges'''^2 ees'''^1] bes''^3[ ges'' ees'' bes'^3] ges'[ ees' \change Staff = "lower" bes^3 ges] | 
    \bar ":|."
    ees2^1 \change Staff = "upper" r4 \bar "||"
}

arpEbminLeft = {
  \stemDown ees,16_5[ ges,_4 bes,_2 ees_1] ges_4[ bes \change Staff = "upper" ees' ges'_4] bes'[ ees'' ges''_4 bes''] | 
     ees'''_1[ bes''_2 ges''_4 ees''_1] bes'[ ges' ees'_1 \change Staff = "lower" bes] ges[ ees_1 bes, ges,] | 
    \bar ":|."
    \voiceTwo ees,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpEbminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.38 . 3.92) \fontsize #0.0 "E♭ minor." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.08) (minimum-distance . 8.08) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key ees \minor \time 3/4
        \arpEbminRight
      }
      \new Voice { \arpEbminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key ees \minor \time 3/4
      \arpEbminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: B major -----
arpBmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.24) (alignment-distances . (8.22)))
  \euterpes-bars "55.3 99.5 111.3"
  \stemUp \change Staff = "lower" b,16^1[ dis^2 fis^3 b^1] \change Staff = "upper" dis'[ fis' b'^1 dis''] fis''[ b''^1 dis''' fis'''] | 
     b'''^5[ fis''' dis''' b''^1] fis''^3[ dis'' b' fis'^3] dis'[ \change Staff = "lower" b fis^3 dis] | 
    \bar ":|."
    b,2 \change Staff = "upper" r4 \bar "||"
}

arpBmajLeft = {
  \stemDown b,,16_5[ dis,_3 fis,_2 b,_1] dis_3[ fis b dis'_3] \change Staff = "upper" fis'[ b' dis''_3 fis''] | 
     b''_1[ fis'' dis'' b'_1] fis'[ dis' \change Staff = "lower" b_1 fis] dis[ b,_1 fis, dis,] | 
    \bar ":|."
    \voiceTwo b,,2 e,4\rest \bar "||"
}

arpBmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.14 . 3.87) \fontsize #0.0 "B  major." s16*10 \ottava #1 \set Staff.ottavation = "8" s16*3 \ottava #0 s16*10 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.22) (minimum-distance . 8.22) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key b \major \time 3/4
        \arpBmajRight
      }
      \new Voice { \arpBmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key b \major \time 3/4
      \arpBmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: G# minor -----
arpGsminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.85) (alignment-distances . (8.33)))
  \euterpes-bars "55.3 99.5 111.3"
  \stemUp \change Staff = "lower" gis,16^2[ b,^1 dis^2 gis^4] b^1[ \change Staff = "upper" dis' gis' b'^1] dis''[ gis'' b''^1 dis'''] | 
     gis'''^4[ dis'''^2 b''^1 gis''^4] dis''[ b' gis'^4 dis'] \change Staff = "lower" b[ gis^4 dis b,] | 
    \bar ":|."
    gis,2^2 \change Staff = "upper" r4 \bar "||"
}

arpGsminLeft = {
  \stemDown gis,,16_3[ b,,_1 dis,_4 gis,_2] b,_1[ dis_4 gis b] \change Staff = "upper" dis'_4[ gis' b' dis''_4] | 
     gis''_2[ dis''_4 b'_1 gis'] dis'[ \change Staff = "lower" b_1 gis dis] b,_1[ gis, dis, b,,_1] | 
    \bar ":|."
    \voiceTwo gis,,2-\tweak extra-offset #'(0.3 . 0) _3 e,4\rest \bar "||"
}

arpGsminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.17 . 3.66) \fontsize #0.0 "G♯ minor." s16*23 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.33) (minimum-distance . 8.33) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key gis \minor \time 3/4
        \arpGsminRight
      }
      \new Voice { \arpGsminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key gis \minor \time 3/4
      \arpGsminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: E major -----
arpEmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.56) (alignment-distances . (8.05)))
  \euterpes-bars "54.9 99.9 111.3"
  \stemUp \change Staff = "lower" e16^1[ gis^2 b^3 \change Staff = "upper" e'^1] gis'[ b' e''^1 gis''] b''[ e'''^1 gis''' b'''] | 
     e''''^5[ b''' gis''' e'''^1] b''^3[ gis'' e'' b'^3] gis'[ e' \change Staff = "lower" b^3 gis] | 
    \bar ":|."
    e2 \change Staff = "upper" r4 \bar "||"
}

arpEmajLeft = {
  \stemDown e,16_5[ gis,_3 b,_2 e_1] gis_3[ b \change Staff = "upper" e' gis'_3] b'[ e'' gis''_3 b''] | 
     e'''_1[ b'' gis'' e''_1] b'[ gis' e'_1 b] \change Staff = "lower" gis[ e_1 b, gis,] | 
    \bar ":|."
    \voiceTwo e,2 e,4\rest \bar "||"
}

arpEmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.33 . 3.91) \fontsize #0.0 "E major." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.05) (minimum-distance . 8.05) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key e \major \time 3/4
        \arpEmajRight
      }
      \new Voice { \arpEmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key e \major \time 3/4
      \arpEmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: C# minor -----
arpCsminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.87) (alignment-distances . (8.37)))
  \euterpes-bars "54.9 99.9 111.3"
  \stemUp \change Staff = "lower" cis16^2[ e^1 gis^2 cis'^4] \change Staff = "upper" e'^1[ gis' cis'' e''^1] gis''[ cis''' e'''^1 gis'''] | 
     cis''''^4[ gis'''^2 e'''^1 cis'''^4] gis''[ e'' cis''^4 gis'] e'[ cis'^4 \change Staff = "lower" gis e] | 
    \bar ":|."
    cis2^2 \change Staff = "upper" r4 \bar "||"
}

arpCsminLeft = {
  \stemDown cis,16_3[ e,_1 gis,_4 cis_2] e_1[ gis_4 cis' \change Staff = "upper" e'] gis'_4[ cis'' e'' gis''_4] | 
     cis'''_2[ gis''_4 e''_1 cis''] gis'[ e'_1 cis' \change Staff = "lower" gis] e_1[ cis gis, e,_1] | 
    \bar ":|."
    \voiceTwo cis,2-\tweak extra-offset #'(0.3 . 0) _3 e,4\rest \bar "||"
}

arpCsminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.33 . 3.49) \fontsize #0.0 "C♯ minor." s16*10 \ottava #1 \set Staff.ottavation = "8" s16*3 \ottava #0 s16*10 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.37) (minimum-distance . 8.37) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key cis \minor \time 3/4
        \arpCsminRight
      }
      \new Voice { \arpCsminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key cis \minor \time 3/4
      \arpCsminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- Ex. 41: A major -----
arpAmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.62) (alignment-distances . (8.49)))
  \euterpes-bars "54.3 99.8 111.3"
  \stemUp \change Staff = "lower" a,16^1[ cis^2 e^3 a^1] \change Staff = "upper" cis'[ e' a'^1 cis''] e''[ a''^1 cis''' e'''] | 
     a'''[ e''' cis''' a''] e''^3[ cis'' a' e'^3] \change Staff = "lower" cis'[ a e^3 cis] | 
    \bar ":|."
    a,2 \change Staff = "upper" r4 \bar "||"
}

arpAmajLeft = {
  \stemDown a,,16_5[ cis,_3 e,_2 a,_1] cis_3[ e a cis'_3] \change Staff = "upper" e'[ a' cis''_3 e''] | 
     a''_1[ e'' cis'' a'_1] e'[ cis' \change Staff = "lower" a_1 e] cis[ a,_1 e, cis,] | 
    \bar ":|."
    \voiceTwo a,,2 e,4\rest \bar "||"
}

arpAmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.64 . 4.04) \fontsize #0.0 "A major." s16*10 \ottava #1 \set Staff.ottavation = "8" s16*3 \ottava #0 s16*10 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.49) (minimum-distance . 8.49) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key a \major \time 3/4
        \arpAmajRight
      }
      \new Voice { \arpAmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key a \major \time 3/4
      \arpAmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: F# minor -----
arpFsminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.54) (alignment-distances . (8.16)))
  \euterpes-bars "54.3 99.8 111.3"
  \stemUp \change Staff = "lower" fis,16^2[ a,^1 cis^2 fis^4] a^1[ \change Staff = "upper" cis' fis' a'^1] cis''[ fis'' a''^1 cis'''] | 
     fis'''^4[ cis'''^2 a''^1 fis''^4] cis''[ a' fis'^4 cis'] \change Staff = "lower" a[ fis^4 cis a,] | 
    \bar ":|."
    fis,2^2 \change Staff = "upper" r4 \bar "||"
}

arpFsminLeft = {
  \stemDown fis,,16_3[ a,,_1 cis,_4 fis,_2] a,_1[ cis_4 fis a] \change Staff = "upper" cis'_4[ fis' a' cis''_4] | 
     fis''_2[ cis''_4 a'_1 fis'] \change Staff = "lower" cis'[ a_1 fis cis] a,_1[ fis, cis, a,,_1] | 
    \bar ":|."
    \voiceTwo fis,,2-\tweak extra-offset #'(0.3 . 0) _3 e,4\rest \bar "||"
}

arpFsminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.77 . 3.45) \fontsize #0.0 "F♯ minor." s16*23 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.16) (minimum-distance . 8.16) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key fis \minor \time 3/4
        \arpFsminRight
      }
      \new Voice { \arpFsminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key fis \minor \time 3/4
      \arpFsminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: D major -----
arpDmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.53) (alignment-distances . (8.22)))
  \euterpes-bars "53.7 100.1 111.3"
  \stemUp \change Staff = "lower" d16^1[ fis^2 a^3 d'^1] \change Staff = "upper" fis'[ a' d''^1 fis''] a''[ d'''^1 fis''' a'''] | 
     d''''^5[ a''' fis''' d'''] a''^3[ fis'' d'' a'^3] fis'[ d' \change Staff = "lower" a^3 fis] | 
    \bar ":|."
    d2 \change Staff = "upper" r4 \bar "||"
}

arpDmajLeft = {
  \stemDown d,16_5[ fis,_3 a,_2 d_1] fis_3[ a d' \change Staff = "upper" fis'_3] a'[ d'' fis''_3 a''] | 
     d'''_1[ a'' fis'' d''_1] a'[ fis' d'_1 \change Staff = "lower" a] fis[ d_1 a, fis,] | 
    \bar ":|."
    \voiceTwo d,2 e,4\rest \bar "||"
}

arpDmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.85 . 3.62) \fontsize #0.0 "D major." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.22) (minimum-distance . 8.22) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key d \major \time 3/4
        \arpDmajRight
      }
      \new Voice { \arpDmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key d \major \time 3/4
      \arpDmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: B minor -----
arpBminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.60) (alignment-distances . (8.37)))
  \euterpes-bars "53.7 100 111.3"
  \stemUp \change Staff = "lower" b,16^1[ d^2 fis^3 b^1] \change Staff = "upper" d'[ fis' b'^1 d''] fis''[ b''^1 d''' fis'''] | 
     b'''^5[ fis'''^3 d'''^2 b''^1] fis''^3[ d'' b' fis'^3] d'[ \change Staff = "lower" b fis^3 d] | 
    \bar ":|."
    b,2^1 \change Staff = "upper" r4 \bar "||"
}

arpBminLeft = {
  \stemDown b,,16_5[ d,_4 fis,_2 b,_1] d_4[ fis b \change Staff = "upper" d'_4] fis'[ b' d''_4 fis''] | 
     b''_1[ fis''_2 d''_4 b'_1] fis'[ d' \change Staff = "lower" b_1 fis] d[ b,_1 fis, d,] | 
    \bar ":|."
    \voiceTwo b,,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpBminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.89 . 3.45) \fontsize #0.0 "B minor." s16*10 \ottava #1 \set Staff.ottavation = "8" s16*3 \ottava #0 s16*10 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.37) (minimum-distance . 8.37) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key b \minor \time 3/4
        \arpBminRight
      }
      \new Voice { \arpBminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key b \minor \time 3/4
      \arpBminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: G major -----
arpGmajRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.36) (alignment-distances . (8.43)))
  \euterpes-bars "53.9 100.3 111.3"
  \stemUp \change Staff = "lower" g,16^1[ b,^2 d^3 g^1] b[ \change Staff = "upper" d' g'^1 b'] d''[ g''^1 b'' d'''] | 
     g'''^5[ d'''^3 b''^2 g''^1] d''^3[ b' g' d'^3] \change Staff = "lower" b[ g d^3 b,] | 
    \bar ":|."
    g,2 \change Staff = "upper" r4 \bar "||"
}

arpGmajLeft = {
  \stemDown g,,16_5[ b,,_4 d,_2 g,_1] b,_4[ d g b_4] \change Staff = "upper" d'[ g' b'_4 d''] | 
     g''_1[ d''_2 b'_4 g'_1] d'[ \change Staff = "lower" b g_1 d] b,[ g,_1 d, b,,] | 
    \bar ":|."
    \voiceTwo g,,2 e,4\rest \bar "||"
}

arpGmajSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.18 . 3.87) \fontsize #0.0 "G major." s16*23 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.43) (minimum-distance . 8.43) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key g \major \time 3/4
        \arpGmajRight
      }
      \new Voice { \arpGmajSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key g \major \time 3/4
      \arpGmajLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- Ex. 41: E minor -----
arpEminRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.45) (alignment-distances . (8.28)))
  \euterpes-bars "53.8 100.3 111.3"
  \stemUp \change Staff = "lower" e16^1[ g^2 b^3 \change Staff = "upper" e'^1] g'[ b' e''^1 g''] b''[ e'''^1 g''' b'''] | 
     e''''^5[ b'''^3 g'''^2 e'''^1] b''^3[ g'' e'' b'^3] g'[ e' \change Staff = "lower" b^3 g] | 
    \bar ":|."
    e2^1 \change Staff = "upper" r4 \bar "||"
}

arpEminLeft = {
  \stemDown e,16_5[ g,_4 b,_2 e_1] g_4[ b \change Staff = "upper" e' g'_4] b'[ e'' g''_4 b''] | 
     e'''_1[ b''_2 g''_4 e''_1] b'[ g' e'_1 \change Staff = "lower" b] g[ e_1 b, g,] | 
    \bar ":|."
    \voiceTwo e,2-\tweak extra-offset #'(0.3 . 0) _5 e,4\rest \bar "||"
}

arpEminSpace = { s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.18 . 3.87) \fontsize #0.0 "E minor." s16*9 \ottava #1 \set Staff.ottavation = "8" s16*5 \ottava #0 s16*9 s2. }

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.28) (minimum-distance . 8.28) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key e \minor \time 3/4
        \arpEminRight
      }
      \new Voice { \arpEminSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key e \minor \time 3/4
      \arpEminLeft
    }
  >>
  \layout {
    indent = 0\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

\pageBreak


% ----- printed p.69: DimOne -----

sevDimOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.23) (alignment-distances . (9.71)))
  \euterpes-bars "29.29 56.96 79.83 103.66"
  \stemUp
    \change Staff = "lower" c16^1[ ees16^2 fis16^3 \set stemRightBeamCount = 1 a16^4 \set stemLeftBeamCount = 1 c'16^5 a16^4 fis16^3 ees16^2] \bar ":|.|:"
    c16^1[ ees16^2 fis16^3 \set stemRightBeamCount = 1 a16^4 \set stemLeftBeamCount = 1 c'16 \change Staff = "upper" ees'16 fis'16 a'16] |
    c''16^1[ ees''16 fis''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 c'''16^5 a''16 fis''16 ees''16] |
    c''16[ a'16^4 fis'16 \set stemRightBeamCount = 1 ees'16 \set stemLeftBeamCount = 1 c'16 \change Staff = "lower" a16^4 fis16 ees16] \bar ":|."
}

sevDimOneLeft = {
  \stemDown
    c,16_5[ ees,16_4 fis,16_3 \set stemRightBeamCount = 1 a,16_2 \set stemLeftBeamCount = 1 c16_1 a,16 fis,16 ees,16] |
    c,16_5[ ees,16_4 fis,16_3 \set stemRightBeamCount = 1 a,16_2 \set stemLeftBeamCount = 1 c16_1 ees16_4 fis16 a16] |
    \change Staff = "upper" c'16[ ees'16_4 fis'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 c''16 a'16 fis'16 ees'16] |
    c'16_1[ \change Staff = "lower" a16 fis16 \set stemRightBeamCount = 1 ees16 \set stemLeftBeamCount = 1 c16_1 a,16 fis,16 ees,16] |
}

sevDimOneSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(19.87 . 15.25) \fontsize #2.05 "Extension (stretching) of the fingers"^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(13.12 . 11.59) \fontsize #1.85 "in chords of the diminished seventh, in arpeggios."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.71 . 5.37) \fontsize #-1.1 \concat { "M.M. " \note-by-number #2 #0 #1 " = 60 to 120." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.77 . 2.92) \fontsize #-0.1 "Repeat this measure 4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "42."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.71) (minimum-distance . 9.71) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDimOneRight
      }
      \new Voice { \sevDimOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDimOneLeft
    }
  >>
  \layout {
    indent = 12.50\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- printed p.69: DimTwo -----

sevDimTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.89) (alignment-distances . (9.96)))
  \euterpes-bars "31.17 60.87 85.75 111.16"
  \stemUp \bar ".|:"
    \change Staff = "lower" d16^1[ f16^2 aes16^3 \set stemRightBeamCount = 1 b16^4 \set stemLeftBeamCount = 1 d'16^5 b16 aes16 f16] \bar ":|.|:"
    d16^1[ f16 aes16 \set stemRightBeamCount = 1 b16 \change Staff = "upper" \set stemLeftBeamCount = 1 d'16^1 f'16 aes'16 b'16] |
    d''16^1[ f''16 aes''16 \set stemRightBeamCount = 1 b''16 \set stemLeftBeamCount = 1 d'''16^5 b''16 aes''16 f''16] |
    d''16[ b'16^4 aes'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 d'16 \change Staff = "lower" b16^4 aes16 f16] \bar ":|."
}

sevDimTwoLeft = {
  \stemDown
    d,16_5[ f,16_4 aes,16_3 \set stemRightBeamCount = 1 b,16_2 \set stemLeftBeamCount = 1 d16_1 b,16 aes,16 f,16] |
    d,16_5[ f,16 aes,16 \set stemRightBeamCount = 1 b,16 \set stemLeftBeamCount = 1 d16 f16_4 aes16 b16] |
    \change Staff = "upper" d'16[ f'16_4 aes'16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 d''16_1 b'16 aes'16 f'16] |
    d'16_1[ \change Staff = "lower" b16 aes16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 d16_1 b,16 aes,16 f,16] |
}

sevDimTwoSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(7.15 . 3.27) \fontsize #-0.4 "4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.96) (minimum-distance . 9.96) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDimTwoRight
      }
      \new Voice { \sevDimTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDimTwoLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.69: DimThree -----

sevDimThreeRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.80) (alignment-distances . (9.21)))
  \euterpes-bars "31.98 61.29 85.48 111.42"
  \stemUp \bar ".|:"
    \change Staff = "lower" e16^1[ g16^2 bes16^3 \set stemRightBeamCount = 1 cis'16^4 \set stemLeftBeamCount = 1 e'16^5 cis'16 bes16 g16] \bar ":|.|:"
    e16^1[ g16 bes16 \set stemRightBeamCount = 1 cis'16 \change Staff = "upper" \set stemLeftBeamCount = 1 e'16^1 g'16 bes'16 cis''16] |
    e''16^1[ g''16 bes''16 \set stemRightBeamCount = 1 cis'''16 \set stemLeftBeamCount = 1 e'''16^5 cis'''16 bes''16 g''16] |
    e''16[ cis''16^4 bes'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 e'16 cis'16^4 \change Staff = "lower" bes16 g16] \bar ":|."
}

sevDimThreeLeft = {
  \stemDown
    e,16_5[ g,16_4 bes,16_3 \set stemRightBeamCount = 1 cis16_2 \set stemLeftBeamCount = 1 e16_1 cis16 bes,16 g,16] |
    e,16_5[ g,16 bes,16 \set stemRightBeamCount = 1 cis16 \set stemLeftBeamCount = 1 e16 g16_4 bes16 cis'16] |
    \change Staff = "upper" e'16[ g'16_4 bes'16 \set stemRightBeamCount = 1 cis''16 \set stemLeftBeamCount = 1 e''16 cis''16 bes'16 g'16] |
    e'16_1[ cis'16 \change Staff = "lower" bes16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 e16_1 cis16 bes,16 g,16] |
}

sevDimThreeSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(7.61 . 3.35) \fontsize #-0.4 "4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.21) (minimum-distance . 9.21) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDimThreeRight
      }
      \new Voice { \sevDimThreeSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDimThreeLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.69: DimFour -----

sevDimFourRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.87) (alignment-distances . (9.54)))
  \euterpes-bars "32.18 61.63 86.75 112.16"
  \stemUp \bar ".|:"
    \change Staff = "lower" f16^1[ aes16^2 b16^3 \set stemRightBeamCount = 1 d'16^4 \set stemLeftBeamCount = 1 f'16^5 d'16 b16 aes16] \bar ":|.|:"
    f16^1[ aes16 b16 \change Staff = "upper" \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 f'16^1 aes'16 b'16 d''16] |
    f''16^1[ aes''16 b''16 \set stemRightBeamCount = 1 d'''16 \set stemLeftBeamCount = 1 f'''16^5 d'''16 b''16 aes''16] |
    f''16[ d''16^4 b'16 \set stemRightBeamCount = 1 aes'16 \set stemLeftBeamCount = 1 f'16 d'16^4 \change Staff = "lower" b16 aes16] \bar ":|."
}

sevDimFourLeft = {
  \stemDown
    f,16_5[ aes,16_4 b,16_3 \set stemRightBeamCount = 1 d16_2 \set stemLeftBeamCount = 1 f16_1 d16 b,16 aes,16] |
    f,16_5[ aes,16 b,16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 f16 aes16_4 b16 \change Staff = "upper" d'16] |
    f'16[ aes'16_4 b'16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 f''16_1 d''16 b'16 aes'16] |
    f'16_1[ d'16 \change Staff = "lower" b16 \set stemRightBeamCount = 1 aes16 \set stemLeftBeamCount = 1 f16_1 d16 b,16 aes,16] |
}

sevDimFourSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(7.19 . 3.10) \fontsize #-0.4 "4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.54) (minimum-distance . 9.54) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDimFourRight
      }
      \new Voice { \sevDimFourSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDimFourLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.69: DimFive -----

sevDimFiveRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.24) (alignment-distances . (7.83)))
  \euterpes-bars "32.95 63.09 87.35 112.70"
  \stemUp \bar ".|:"
    \change Staff = "lower" g16^1[ bes16^2 cis'16^3 \change Staff = "upper" \set stemRightBeamCount = 1 e'16^4 \set stemLeftBeamCount = 1 g'16^5 e'16 \change Staff = "lower" cis'16 bes16] \bar ":|.|:"
    g16^1[ bes16 cis'16 \change Staff = "upper" \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 g'16^1 bes'16 cis''16 e''16] |
    g''16^1[ bes''16 cis'''16 \set stemRightBeamCount = 1 e'''16 \set stemLeftBeamCount = 1 g'''16^5 e'''16 cis'''16 bes''16] |
    g''16[ e''16^4 cis''16 \set stemRightBeamCount = 1 bes'16 \set stemLeftBeamCount = 1 g'16 e'16^4 cis'16 \change Staff = "lower" bes16] \bar ":|."
}

sevDimFiveLeft = {
  \stemDown
    g,16_5[ bes,16_4 cis16_3 \set stemRightBeamCount = 1 e16_2 \set stemLeftBeamCount = 1 g16_1 e16 cis16 bes,16] |
    g,16_5[ bes,16 cis16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 g16 bes16_4 cis'16 \change Staff = "upper" e'16] |
    g'16[ bes'16_4 cis''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 g''16_1 e''16 cis''16 bes'16] |
    g'16_1[ e'16 cis'16 \change Staff = "lower" \set stemRightBeamCount = 1 bes16 \set stemLeftBeamCount = 1 g16_1 e16 cis16 bes,16] |
}

sevDimFiveSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(7.44 . 4.72) \fontsize #-0.4 "4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 7.83) (minimum-distance . 7.83) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDimFiveRight
      }
      \new Voice { \sevDimFiveSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDimFiveLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.69: DimSix -----

sevDimSixRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.60) (alignment-distances . (8.12)))
  \euterpes-bars "31.58 62.27 85.71 111.87"
  \stemUp \bar ".|:"
    \change Staff = "lower" a16^1[ c'16^2 \change Staff = "upper" ees'16^3 \set stemRightBeamCount = 1 fis'16^4 \set stemLeftBeamCount = 1 a'16^5 fis'16 ees'16 c'16] \bar ":|.|:"
    \change Staff = "lower" a16^1[ c'16 \change Staff = "upper" ees'16 \set stemRightBeamCount = 1 fis'16 \set stemLeftBeamCount = 1 a'16^1 c''16 ees''16 fis''16] |
    a''16^1[ c'''16 ees'''16 \set stemRightBeamCount = 1 fis'''16 \set stemLeftBeamCount = 1 a'''16^5 fis'''16 ees'''16 c'''16] |
    a''16[ fis''16^4 ees''16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 a'16 fis'16^4 ees'16 c'16] \bar ":|."
}

sevDimSixLeft = {
  \stemDown
    a,16_5[ c16_4 ees16_3 \set stemRightBeamCount = 1 fis16_2 \set stemLeftBeamCount = 1 a16_1 fis16 ees16 c16] |
    a,16_5[ c16 ees16 \set stemRightBeamCount = 1 fis16 \set stemLeftBeamCount = 1 a16 c'16_4 \change Staff = "upper" ees'16 fis'16] |
    \change Staff = "lower" a'16[ c''16_4 ees''16 \set stemRightBeamCount = 1 fis''16 \set stemLeftBeamCount = 1 a''16 fis''16 ees''16 c''16] |
    a'16_1[ fis'16 ees'16 \set stemRightBeamCount = 1 c'16 \set stemLeftBeamCount = 1 a16_1 fis16 ees16 c16] |
}

sevDimSixClefs = {  % silent: the clef changes of the lower staff
  s2 |
  s16*7 s32 \clef treble s32 |
  s2 |
  s4 \clef bass s4 |
}

sevDimSixSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(7.44 . 4.39) \fontsize #-0.4 "4 times." s16*7 |
  s2 |
  \ottava #1 \set Staff.ottavation = "8" s2 \ottava #0 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 8.12) (minimum-distance . 8.12) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDimSixRight
      }
      \new Voice { \sevDimSixSpace }
    >>
    \new Staff = "lower" <<
      \new Voice {
        \clef bass \key c \major \time 2/4
        \sevDimSixLeft
      }
      \new Voice { \sevDimSixClefs }
    >>
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\pageBreak

% ----- printed p.70: DimSeven -----

sevDimSevenRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.80) (alignment-distances . (9.50)))
  \euterpes-bars "38.52 76.56 110.71"
  \stemUp \bar ".|:"
    b16^1[ d'16^2 f'16^3 \set stemRightBeamCount = 1 aes'16^4 \set stemLeftBeamCount = 1 b'16^5 aes'16 f'16 d'16] \bar ":|.|:"
    b16^1[ d'16 f'16 \set stemRightBeamCount = 1 aes'16 \set stemLeftBeamCount = 1 b'16^1 d''16 f''16 aes''16] |
    b''16^1[ d'''16 f'''16 \set stemRightBeamCount = 1 aes'''16 \set stemLeftBeamCount = 1 b'''16^5 aes'''16 f'''16 d'''16] |
}

sevDimSevenLeft = {
  \stemDown
    b,16_5[ d16_4 f16_3 \set stemRightBeamCount = 1 aes16_2 \set stemLeftBeamCount = 1 b16_1 aes16 f16 d16] |
    b,16_5[ d16 f16 \set stemRightBeamCount = 1 aes16 \set stemLeftBeamCount = 1 b16 \change Staff = "upper" d'16_4 f'16 aes'16] |
    \change Staff = "lower" b'16[ d''16_4 f''16 \set stemRightBeamCount = 1 aes''16 \set stemLeftBeamCount = 1 b''16_1 aes''16 f''16 d''16] |
}

sevDimSevenClefs = {  % silent: the clef changes of the lower staff
  s2 |
  s16*7 s32 \clef treble s32 |
  s2 |
}

sevDimSevenSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(10.06 . 6.71) \fontsize #0.5 "4 times." s16*7 |
  s2 |
  \ottava #1 \set Staff.ottavation = "8" s2 \ottava #0 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.50) (minimum-distance . 9.50) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDimSevenRight
      }
      \new Voice { \sevDimSevenSpace }
    >>
    \new Staff = "lower" <<
      \new Voice {
        \clef bass \key c \major \time 2/4
        \sevDimSevenLeft
      }
      \new Voice { \sevDimSevenClefs }
    >>
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.70: DimSevenB -----

sevDimSevenBRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.76) (alignment-distances . (9.46)))
  \euterpes-bars "49.13 95.34 109.54"
  \stemUp
    b''16[ aes''16^4 f''16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 b'16 aes'16^4 f'16 d'16] \bar ":|."
    b'16[ aes'16^4 f'16 \set stemRightBeamCount = 1 d'16 \change Staff = "lower" \set stemLeftBeamCount = 1 b16 aes16^4 f16 d16] \bar "||"
    c2 \bar "|."
}

sevDimSevenBLeft = {
  \stemDown
    b'16_1[ aes'16 f'16 \set stemRightBeamCount = 1 d'16 \clef bass \set stemLeftBeamCount = 1 b16_1 aes16 f16 d16] |
    b16_1[ aes16 f16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 b,16_1 aes,16 f,16 d,16] |
    c,2 |
}

sevDimSevenBSpace = {
  s16 s16*7 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.46) (minimum-distance . 9.46) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDimSevenBRight
      }
      \new Voice { \sevDimSevenBSpace }
    >>
    \new Staff = "lower" {
      \clef treble \key c \major \time 2/4
      \sevDimSevenBLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.70: DomOne -----

sevDomOneRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.22) (alignment-distances . (9.08)))
  \euterpes-bars "29.73 56.66 79.73 103.84"
  \stemUp
    \change Staff = "lower" c16^1[ e16^2 g16^3 \set stemRightBeamCount = 1 bes16^4 \set stemLeftBeamCount = 1 c'16^5 bes16 g16 e16] \bar ":|.|:"
    c16^1[ e16 g16 \set stemRightBeamCount = 1 bes16 \set stemLeftBeamCount = 1 c'16^1 \change Staff = "upper" e'16 g'16 bes'16] |
    c''16^1[ e''16 g''16 \set stemRightBeamCount = 1 bes''16 \set stemLeftBeamCount = 1 c'''16^5 bes''16 g''16 e''16] |
    c''16[ bes'16^4 g'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 c'16 \change Staff = "lower" bes16^4 g16 e16] \bar ":|."
}

sevDomOneLeft = {
  \stemDown
    c,16_5[ e,16_4 g,16_3 \set stemRightBeamCount = 1 bes,16_2 \set stemLeftBeamCount = 1 c16_1 bes,16 g,16 e,16] |
    c,16_5[ e,16 g,16 \set stemRightBeamCount = 1 bes,16 \set stemLeftBeamCount = 1 c16 e16_4 g16 bes16] |
    \change Staff = "upper" c'16[ e'16_4 g'16 \set stemRightBeamCount = 1 bes'16 \set stemLeftBeamCount = 1 c''16_1 bes'16 g'16 e'16] |
    \change Staff = "lower" c'16_1[ bes16 g16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 c16_1 bes,16 g,16 e,16] |
}

sevDomOneSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-0.79 . 10.92) \fontsize #2.1 "Extension of the fingers in chords of the dominant seventh, in arpeggios."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.96 . 5.29) \fontsize #-1.4 \concat { "M.M. " \note-by-number #2 #0 #1 " = 60 to 120." }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-4.40 . 2.71) \fontsize #-0.1 "Repeat this measure 4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "43."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.08) (minimum-distance . 9.08) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDomOneRight
      }
      \new Voice { \sevDomOneSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDomOneLeft
    }
  >>
  \layout {
    indent = 10.58\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- printed p.70: DomTwo -----

sevDomTwoRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.47) (alignment-distances . (10.38)))
  \euterpes-bars "29.31 57.71 83.01 109.38"
  \stemUp \bar ".|:"
    \change Staff = "lower" d16^1[ fis16^2 a16^3 \set stemRightBeamCount = 1 c'16^4 \set stemLeftBeamCount = 1 d'16^5 c'16 a16 fis16] \bar ":|.|:"
    d16^1[ fis16 a16 \set stemRightBeamCount = 1 c'16 \change Staff = "upper" \set stemLeftBeamCount = 1 d'16^1 fis'16 a'16 c''16] |
    d''16^1[ fis''16 a''16 \set stemRightBeamCount = 1 c'''16 \set stemLeftBeamCount = 1 d'''16^5 c'''16 a''16 fis''16] |
    d''16[ c''16^4 a'16 \set stemRightBeamCount = 1 fis'16 \set stemLeftBeamCount = 1 d'16 \change Staff = "lower" c'16^4 a16 fis16] \bar ":|."
}

sevDomTwoLeft = {
  \stemDown
    d,16_5[ fis,16_4 a,16_3 \set stemRightBeamCount = 1 c16_2 \set stemLeftBeamCount = 1 d16_1 c16 a,16 fis,16] |
    d,16_5[ fis,16 a,16 \set stemRightBeamCount = 1 c16 \set stemLeftBeamCount = 1 d16 fis16_4 a16 c'16] |
    \change Staff = "upper" d'16[ fis'16_4 a'16 \set stemRightBeamCount = 1 c''16 \set stemLeftBeamCount = 1 d''16_1 c''16 a'16 fis'16] |
    d'16_1[ \change Staff = "lower" c'16 a16 \set stemRightBeamCount = 1 fis16 \set stemLeftBeamCount = 1 d16_1 c16 a,16 fis,16] |
}

sevDomTwoSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(4.73 . 3.43) \fontsize #0.5 "4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.38) (minimum-distance . 10.38) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDomTwoRight
      }
      \new Voice { \sevDomTwoSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDomTwoLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.70: DomThree -----

sevDomThreeRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.41) (alignment-distances . (10.54)))
  \euterpes-bars "29.63 57.96 83.72 109.30"
  \stemUp \bar ".|:"
    \change Staff = "lower" e16^1[ gis16^2 b16^3 \set stemRightBeamCount = 1 d'16^4 \set stemLeftBeamCount = 1 e'16^5 d'16 b16 gis16] \bar ":|.|:"
    e16^1[ gis16 b16 \change Staff = "upper" \set stemRightBeamCount = 1 d'16 \set stemLeftBeamCount = 1 e'16^1 gis'16 b'16 d''16] |
    e''16^1[ gis''16 b''16 \set stemRightBeamCount = 1 d'''16 \set stemLeftBeamCount = 1 e'''16^5 d'''16 b''16 gis''16] |
    e''16[ d''16^4 b'16 \set stemRightBeamCount = 1 gis'16 \set stemLeftBeamCount = 1 e'16 d'16^4 \change Staff = "lower" b16 gis16] \bar ":|."
}

sevDomThreeLeft = {
  \stemDown
    e,16_5[ gis,16_4 b,16_3 \set stemRightBeamCount = 1 d16_2 \set stemLeftBeamCount = 1 e16_1 d16 b,16 gis,16] |
    e,16_5[ gis,16 b,16 \set stemRightBeamCount = 1 d16 \set stemLeftBeamCount = 1 e16 gis16_4 b16 d'16] |
    \change Staff = "upper" e'16[ gis'16_4 b'16 \set stemRightBeamCount = 1 d''16 \set stemLeftBeamCount = 1 e''16_1 d''16 b'16 gis'16] |
    e'16_1[ d'16 \change Staff = "lower" b16 \set stemRightBeamCount = 1 gis16 \set stemLeftBeamCount = 1 e16_1 d16 b,16 gis,16] |
}

sevDomThreeSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(4.90 . 3.43) \fontsize #0.5 "4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.54) (minimum-distance . 10.54) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDomThreeRight
      }
      \new Voice { \sevDomThreeSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDomThreeLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\pageBreak

% ----- printed p.71: DomFour -----

sevDomFourRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.39) (alignment-distances . (10.71)))
  \euterpes-bars "29.93 58.96 84.66 109.17"
  \stemUp \bar ".|:"
    \change Staff = "lower" f16^1[ a16^2 c'16^3 \set stemRightBeamCount = 1 ees'16^4 \set stemLeftBeamCount = 1 f'16^5 ees'16 c'16 a16] \bar ":|.|:"
    f16^1[ a16 c'16 \change Staff = "upper" \set stemRightBeamCount = 1 ees'16 \set stemLeftBeamCount = 1 f'16^1 a'16 c''16 ees''16] |
    f''16^1[ a''16 c'''16 \set stemRightBeamCount = 1 ees'''16 \set stemLeftBeamCount = 1 f'''16^5 ees'''16 c'''16 a''16] |
    f''16[ ees''16^4 c''16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 f'16 ees'16^4 c'16 \change Staff = "lower" a16] \bar ":|."
}

sevDomFourLeft = {
  \stemDown
    f,16_5[ a,16_4 c16_3 \set stemRightBeamCount = 1 ees16_2 \set stemLeftBeamCount = 1 f16_1 ees16 c16 a,16] |
    f,16_5[ a,16 c16 \set stemRightBeamCount = 1 ees16 \set stemLeftBeamCount = 1 f16 a16_4 c'16 \change Staff = "upper" ees'16] |
    f'16[ a'16_4 c''16 \set stemRightBeamCount = 1 ees''16 \set stemLeftBeamCount = 1 f''16_1 ees''16 c''16 a'16] |
    f'16_1[ ees'16 c'16 \change Staff = "lower" \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 f16_1 ees16 c16 a,16] |
}

sevDomFourSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(5.23 . 3.72) \fontsize #0.5 "4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 10.71) (minimum-distance . 10.71) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDomFourRight
      }
      \new Voice { \sevDomFourSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDomFourLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.71: DomFive -----

sevDomFiveRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.10) (alignment-distances . (11.00)))
  \euterpes-bars "30.66 58.15 84.02 109.08"
  \stemUp \bar ".|:"
    \change Staff = "lower" g16^1[ b16^2 \change Staff = "upper" d'16^3 \set stemRightBeamCount = 1 f'16^4 \set stemLeftBeamCount = 1 g'16^5 f'16 d'16 \change Staff = "lower" b16] \bar ":|.|:"
    g16^1[ b16 \change Staff = "upper" d'16 \set stemRightBeamCount = 1 f'16 \set stemLeftBeamCount = 1 g'16^1 b'16 d''16 f''16] |
    g''16^1[ b''16 d'''16 \set stemRightBeamCount = 1 f'''16 \set stemLeftBeamCount = 1 g'''16^5 f'''16 d'''16 b''16] |
    g''16^1[ f''16^4 d''16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 g'16 f'16^4 d'16 b16] \bar ":|."
}

sevDomFiveLeft = {
  \stemDown
    g,16_5[ b,16_4 d16_3 \set stemRightBeamCount = 1 f16_2 \set stemLeftBeamCount = 1 g16_1 f16 d16 b,16] |
    g,16_5[ b,16 d16 \set stemRightBeamCount = 1 f16 \set stemLeftBeamCount = 1 g16 b16^4 \change Staff = "upper" d'16 f'16] |
    g'16[ b'16_4 d''16 \set stemRightBeamCount = 1 f''16 \set stemLeftBeamCount = 1 g''16 f''16 d''16 b'16] |
    g'16_1[ f'16 d'16 \change Staff = "lower" \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 g16_1 f16 d16 b,16] |
}

sevDomFiveSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(6.15 . 5.27) \fontsize #0.5 "4 times." s16*7 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.00) (minimum-distance . 11.00) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDomFiveRight
      }
      \new Voice { \sevDomFiveSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDomFiveLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.71: DomSix -----

sevDomSixRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.91) (alignment-distances . (9.67)))
  \euterpes-bars "30.60 59.79 83.33 109.08"
  \stemUp \bar ".|:"
    a16^1[ cis'16^2 e'16^3 \set stemRightBeamCount = 1 g'16^4 \set stemLeftBeamCount = 1 a'16^5 g'16 e'16 cis'16] \bar ":|.|:"
    a16^1[ cis'16 e'16 \set stemRightBeamCount = 1 g'16 \set stemLeftBeamCount = 1 a'16^1 cis''16 e''16 g''16] |
    a''16^1[ cis'''16 e'''16 \set stemRightBeamCount = 1 g'''16 \set stemLeftBeamCount = 1 a'''16^5 g'''16 e'''16 cis'''16] |
    a''16[ g''16^4 e''16 \set stemRightBeamCount = 1 cis''16 \set stemLeftBeamCount = 1 a'16 g'16^4 e'16 cis'16] \bar ":|."
}

sevDomSixLeft = {
  \stemDown
    a,16_5[ cis16_4 e16_3 \set stemRightBeamCount = 1 g16_2 \set stemLeftBeamCount = 1 a16_1 g16 e16 cis16] |
    a,16_5[ cis16 e16 \set stemRightBeamCount = 1 g16 \set stemLeftBeamCount = 1 a16 cis'16_4 \clef treble e'16 g'16] |
    a'16[ cis''16_4 e''16 \set stemRightBeamCount = 1 g''16 \set stemLeftBeamCount = 1 a''16 g''16 e''16 cis''16] |
    a'16_1[ g'16 e'16 \set stemRightBeamCount = 1 cis'16 \clef bass \set stemLeftBeamCount = 1 a16^1 g16 e16 cis16] |
}

sevDomSixSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(6.69 . 5.35) \fontsize #0.5 "4 times." s16*7 |
  s2 |
  \ottava #1 \set Staff.ottavation = "8" s2 \ottava #0 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.67) (minimum-distance . 9.67) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDomSixRight
      }
      \new Voice { \sevDomSixSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDomSixLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.71: DomSeven -----

sevDomSevenRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.97) (alignment-distances . (9.92)))
  \euterpes-bars "31.21 60.50 83.64 109.00"
  \stemUp \bar ".|:"
    b16^1[ dis'16^2 fis'16^3 \set stemRightBeamCount = 1 a'16^4 \set stemLeftBeamCount = 1 b'16^5 a'16 fis'16 dis'16] \bar ":|.|:"
    b16^1[ dis'16 fis'16 \set stemRightBeamCount = 1 a'16 \set stemLeftBeamCount = 1 b'16^1 dis''16 fis''16 a''16] |
    b''16^1[ dis'''16 fis'''16 \set stemRightBeamCount = 1 a'''16 \set stemLeftBeamCount = 1 b'''16^5 a'''16 fis'''16 dis'''16] |
    b''16[ a''16^4 fis''16 \set stemRightBeamCount = 1 dis''16 \set stemLeftBeamCount = 1 b'16 a'16^4 fis'16 dis'16] \bar ":|."
}

sevDomSevenLeft = {
  \stemDown
    b,16_5[ dis16_4 fis16_3 \set stemRightBeamCount = 1 a16_2 \set stemLeftBeamCount = 1 b16_1 a16 fis16 dis16] |
    b,16_5[ dis16 fis16 \set stemRightBeamCount = 1 a16 \set stemLeftBeamCount = 1 b16 dis'16_4 \clef treble fis'16 a'16] |
    b'16[ dis''16_4 fis''16 \set stemRightBeamCount = 1 a''16 \set stemLeftBeamCount = 1 b''16 a''16 fis''16 dis''16] |
    b'16_1[ a'16 fis'16 \set stemRightBeamCount = 1 dis'16 \clef bass \set stemLeftBeamCount = 1 b16_1 a16 fis16 dis16] |
}

sevDomSevenSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(6.36 . 5.26) \fontsize #0.5 "4 times." s16*7 |
  s2 |
  \ottava #1 \set Staff.ottavation = "8" s2 \ottava #0 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.92) (minimum-distance . 9.92) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDomSevenRight
      }
      \new Voice { \sevDomSevenSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDomSevenLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}

\noPageBreak

% ----- printed p.71: DomEight -----

sevDomEightRight = {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.47) (alignment-distances . (9.38)))
  \euterpes-bars "30.17 54.89 78.50 101.96 109.79"
  \stemUp
    \stemUp
    c'16^1[ e'16^2 g'16^3 \set stemRightBeamCount = 1 b'16^4 \set stemLeftBeamCount = 1 c''16^1 e''16 g''16 b''16] |
    c'''16^5[ b''16 g''16 \set stemRightBeamCount = 1 e''16 \set stemLeftBeamCount = 1 c''16 b'16^4 g'16 e'16] |
    c'16^1[ e'16 g'16 \set stemRightBeamCount = 1 b'16 \set stemLeftBeamCount = 1 c''16^5 b'16 g'16 e'16] |
    \change Staff = "lower" c'16[ b16^4 g16 \set stemRightBeamCount = 1 e16 \set stemLeftBeamCount = 1 c16 e16 g16 b16] |
    \grace { s32 } \once \set fingeringOrientations = #'(left) <e-1 g-2 c'-5>2 \bar "|."
}

sevDomEightLeft = {
  \stemDown
    \stemDown
    c16_5[ e16_4 g16_3 \set stemRightBeamCount = 1 b16_2 \set stemLeftBeamCount = 1 \change Staff = "upper" c'16_1 e'16_4 g'16 b'16] |
    c''16[ b'16 g'16 \set stemRightBeamCount = 1 e'16 \set stemLeftBeamCount = 1 \change Staff = "lower" c'16^1 b16 g16 e16] |
    c16_5[ e16 g16 \set stemRightBeamCount = 1 b16 \set stemLeftBeamCount = 1 c'16 b16 g16 e16] |
    c16_1[ b,16 g,16 \set stemRightBeamCount = 1 e,16 \set stemLeftBeamCount = 1 c,16 e,16 g,16 b,16] |
    <c, e, g, c>2 |
}

sevDomEightSpace = {
  s16^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(42.29 . -18.50) \fontsize #0.6 \bold "End of Part II."^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.95 . -21.58) \fontsize #0.85 \line { "Parts" "I" "and" "II" "of" "this" "work" "being" "the" "key" "to" "the" "difficulties" "in" "Part" "III," "it" "is" "evidently" "very" "important" "that" }^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-5.15 . -24.45) \fontsize #0.85 "they should be thoroughly mastered before commencing the virtuoso studies contained in Part III." s16*7 |
  s2 |
  s2 |
  s2 |
  s2 |
}

\score {
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 9.38) (minimum-distance . 9.38) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \sevDomEightRight
      }
      \new Voice { \sevDomEightSpace }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \sevDomEightLeft
    }
  >>
  \layout {
    indent = 0.00\mm
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
    \context { \Staff \omit TimeSignature }
  }
}
