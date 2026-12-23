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

% Page 8 of the scan, upper part: the page number, the teacher's note in two languages, and Study No. 10 with its four
% lines. No. 11, which begins lower on the same page, is in its own file.

#(set-default-paper-size "letter")
#(set-global-staff-size 22)

\paper {
  top-margin = 2\mm
  bottom-margin = 0\mm
  left-margin = 11.2\mm
  right-margin = 13.5\mm
  indent = 0
  print-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing = #'((basic-distance . 11.5) (minimum-distance . 8) (padding . 0.5) (stretchability . 0))
  markup-system-spacing.basic-distance = 8
}

\header { tagline = ##f }

study = {
  \key a \major
  \time 2/4
  \omit Score.BarNumber
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.43)) \euterpes-bars "33.3 55.8 78.1 98.6"
  gis16_1( b) d'_0 fis' e'( gis') b' d'' |
  cis''16( e''^0) a'' gis'' fis''( e''^0) d'' cis'' |
  b'16( d'') gis'' fis'' e''^0( d'') cis'' b' |
  a'16^0( cis'') fis'' e''^0 d''( cis'') b' a'^0 |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.23)) \euterpes-bars "30.5 53.1 75.9 98.6"
  gis'16( b) d'_0 fis' e'( gis') b' d'' |
  cis''16( e''^0) a'' gis'' fis''( e''^0) d'' cis'' |
  b'16( d'') gis'' fis'' e''^0( d'') cis'' b' |
  a'16_0( gis') a'_4 e' cis'_3( a) b cis' |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.71)) \euterpes-bars "30.3 53.1 75.9 98.6"
  d'16_0( fis') a'_0 d'' fis''( a'') gis'' fis'' |
  e''16_0( cis'') a'_0 e' cis'( a) b cis' |
  d'16_0( fis') a'_0 d'' fis''( a'') gis'' fis'' |
  e''16_0( cis'') a'_0 e' cis'( a) b a |
  \break
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.11)) \euterpes-bars "31.3 55.1 79.0 98.6"
  gis16_1( b) d'_0 fis' e'( gis') b' d'' |
  cis''16( e''^0) a'' gis'' fis''( e''^0) d'' cis'' |
  b'16( a'_0) gis' fis' e'( d'_0) cis' b |
  a16( a'^4) cis'' e''_0 a''8 r \bar "|."
}

\markup \line {
    \raise #0.6 \bold \fontsize #-0.4 "8" % printed page number
    \hspace #-0.6
    \fontsize #-1.1 \left-column {
      "Genau aufpassen bei Gis auf der D-Saite und bei D auf"
      \raise #0.85 "der A-Saite."
      \raise #1.70 \line { \hspace #0.6 "Aufpassen bei D auf der A-Saite und bei As auf der E-" }
      \raise #2.55 "Saite."
    }
    \hspace #-1.4
    \raise #0.4 \draw-line #'(0 . -6.4)
    \hspace #0.5
    \fontsize #-1.1 \left-column {
      \line { \hspace #1 "Pay attention to G♯ on the D-string and to  D  on the" }
      \raise #0.85 "A-string."
      \raise #1.70 \line { \hspace #1 "Look out for D on the A-string and for A♭ on the E-" }
      \raise #2.55 "string."
    }
}

\euterpes-space "-1.1"
\markup \line { \hspace #8 \with-dimensions #(cons 0 0) #(cons 0 0) \translate #(cons 0 -0.2) \bold \fontsize #0 "Nº 10. Moderato." }

\score {
  \new Staff \study
  \layout { }
}
