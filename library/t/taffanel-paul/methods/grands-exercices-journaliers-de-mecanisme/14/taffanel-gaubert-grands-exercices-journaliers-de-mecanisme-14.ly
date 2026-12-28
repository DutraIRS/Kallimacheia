\version "2.26.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
% euterpes-commands: end

% P. Taffanel and Ph. Gaubert, Methode complete de flute, Quatrieme partie: 17 grands exercices journaliers de mecanisme (Leduc, 1923).
% Exercise 14: printed pages 130 to 131. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 8.47\mm
  line-width = 300.53\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 130
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #6.2 \lower #5.9 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #10.15 \with-dimensions #'(0 . 0) #'(-10.15 . 0) \fill-line { \line { \hspace #64.83 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #0.2 \bold \fromproperty #'page:page-number-string \hspace #0.0 } } % printed page number
  oddFooterMarkup = \markup \raise #4.84 \with-dimensions #'(0 . 0) #'(-4.84 . 0) \fill-line { \line { \hspace #62.80 \bold \fontsize #-2.5 "A. L. 16588" } "" }
}

\header {
  tagline = ##f
}

\layout {
  \context {
    \Score
    \omit BarNumber
  }
}

\defineBarLine "||-start" #'("||" "||" "")
barsFirst = \override BreakAlignment.break-align-orders = #(make-vector 3 '(left-edge clef staff-bar key-signature time-signature))
innerEnd = \set stemRightBeamCount = #1
innerStart = \set stemLeftBeamCount = #1
% facsimile only: begin
% a sign the print leaves out though its note needs it
noSign = \once \omit Staff.Accidental
% facsimile only: end
%{ optimized only:
noSign = {}
%}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(12.97 . -6.92) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "14" }
  \translate #'(11.25 . -11.69) \fontsize #0.4 \override #'(line-width . 74.44) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(9.37 . -41.21) \sans \bold "A"
  \translate #'(9.53 . -69.49) \sans \bold "B"
  \translate #'(9.84 . -97.61) \sans \bold "C"
  \translate #'(10.00 . -125.73) \sans \bold "D"
  \translate #'(9.37 . -153.69) \sans \bold "E"
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.84))
    \euterpes-bars "86.26 130.23 173.97"
    \euterpes-places "4.21 7.50 10.83 13.97 17.76 21.10 24.25 27.58 31.38 34.71 37.87 41.14 44.94 48.33 51.47 54.82 58.38 61.73 65.07 68.25 71.95 75.33 78.48 81.87 | 88.90 91.99 95.35 98.69 102.47 105.81 108.97 112.49 116.09 119.49 122.97 126.06 | 133.31 136.66 140.08 143.49 146.87 150.22 153.57 156.92 160.48 163.82 167.17 170.47"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 12/8 \set Timing.measureLength = #3/4 e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e \innerEnd e \innerStart e e e \innerEnd e \innerStart e e e e]) e[( e e \innerEnd e \innerStart e e e \innerEnd e \innerStart e e e e]) \bar "||" \noBreak
    \set Timing.measureLength = #3/8 e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e \innerEnd e) \innerStart e( e e \innerEnd e) \innerStart e( e e e]) \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e( e \innerEnd e) \innerStart e-. e( e \innerEnd e) \innerStart e-. e( e e]) \bar "||"
  }
  \layout { indent = 17.28\mm short-indent = 17.28\mm line-width = 296.15\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.31))
    \euterpes-bars "35.04 69.86 104.78 139.60 174.64"
    \euterpes-places "3.09 5.51 8.18 10.84 13.41 15.99 18.66 21.32 23.80 26.27 28.93 31.66 | 37.79 40.32 42.78 45.65 48.13 50.65 53.05 55.99 58.61 61.08 63.94 66.36 | 72.83 75.37 78.04 80.80 83.28 85.52 88.23 91.22 93.77 96.45 98.91 101.73 | 107.43 110.04 112.53 115.20 117.86 120.35 122.79 125.67 127.94 130.61 133.48 136.10 | 143.02 145.56 148.21 150.69 153.52 156.12 158.50 161.19 163.88 166.31 169.22 171.81"
    \once \omit Staff.TimeSignature \set Timing.measureLength = #3/8 e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e e) \innerEnd e-. \innerStart e( e e) \innerEnd e-. \innerStart e( e e) e]-. \bar "||" \noBreak
    e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e) e-. \innerEnd e-. \innerStart e( e) e-. \innerEnd e-. \innerStart e( e) e-. e]-. \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e-. e( \innerEnd e) \innerStart e-. e-. e( \innerEnd e) \innerStart e-. e-. e( e]) \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e( e) \innerEnd e-. \innerStart e-. e( e) \innerEnd e-. \innerStart e-. e( e) e]-. \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e( e) \innerEnd e( \innerStart e) e( e) \innerEnd e( \innerStart e) e( e) e]\laissezVibrer \bar "||"
  }
  \layout { indent = 16.58\mm short-indent = 16.58\mm line-width = 296.51\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.85))
    \euterpes-bars "115.76"
    \euterpes-places "8.51 10.62 12.89 15.86 18.20 20.31 22.57 25.39 27.73 29.92 31.95 35.07 37.57 39.84 42.02 44.29 46.63 48.66 50.85 52.88 55.15 57.10 59.37 61.40 63.90 66.01 68.27 70.30 72.57 74.75 76.94 79.13 81.24 83.27 85.46 87.49 90.22 92.17 94.36 96.47 98.81 100.92 102.95 105.22 107.33 109.51 111.47 113.65"
    c32[ e g \innerEnd bes \innerStart c' e' g' \innerEnd bes' \innerStart c'' e'' g'' bes''] bes''[ g'' e'' \innerEnd c'' \innerStart bes' g' e' \innerEnd c' \innerStart bes g e c] c[ e g \innerEnd bes \innerStart e g bes \innerEnd c' \innerStart g bes c' e'] bes[ c' e' \innerEnd g' \innerStart c' e' g' \innerEnd bes' \innerStart e' g' bes' c''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.66))
    \euterpes-bars "121.66"
    \euterpes-places "6.56 8.90 11.09 13.59 16.17 18.59 21.01 23.36 25.70 28.12 30.31 32.96 35.46 37.65 40.23 42.57 44.91 47.34 49.91 52.41 54.68 57.10 59.60 62.02 64.36 66.79 69.29 71.63 73.97 76.63 78.89 81.24 83.74 86.16 88.58 91.00 93.42 95.53 98.03 100.45 102.95 105.37 107.72 110.06 112.56 114.90 117.25 119.59"
    g'32[ bes' c'' \innerEnd e'' \innerStart bes' c'' e'' \innerEnd g'' \innerStart c'' e'' g'' bes''] bes''[ g'' e'' \innerEnd c'' \innerStart g'' e'' c'' \innerEnd bes' \innerStart e'' c'' bes' g'] c''[ bes' g' \innerEnd e' \innerStart bes' g' e' \innerEnd c' \innerStart g' e' c' \noSign bes] e'[ c' bes \innerEnd g \innerStart c' bes g \innerEnd e \innerStart bes g e c] \bar "||"
  }
  \layout { indent = 32.10\mm short-indent = 17.28\mm line-width = 294.00\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.72))
    \euterpes-bars "115.61"
    \euterpes-places "8.51 11.64 13.67 15.86 18.04 21.01 23.12 25.23 27.26 30.46 32.57 34.92 37.57 39.76 42.10 44.21 46.56 48.59 50.85 52.88 55.07 57.10 59.37 61.40 63.74 65.61 68.04 70.15 72.33 74.29 76.55 78.66 80.77 82.96 85.14 87.33 90.06 92.17 94.28 96.47 98.66 100.69 102.95 105.30 107.48 109.75 111.78 113.97"
    c32[ es f \innerEnd a \innerStart c' es' f' \innerEnd a' \innerStart c'' es'' f'' a''] a''[ f'' es'' \innerEnd c'' \innerStart a' f' es' \innerEnd c' \innerStart a f es c] c[ es f \innerEnd a \innerStart es f a \innerEnd c' \innerStart f a c' es'] a[ c' es' \innerEnd f' \innerStart c' es' f' \innerEnd a' \innerStart es' f' a' c''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.50))
    \euterpes-bars "121.89"
    \euterpes-places "6.87 8.98 11.33 13.98 16.33 18.90 21.17 23.59 26.17 28.43 30.85 33.04 35.46 37.96 40.54 42.88 45.38 47.73 50.23 52.57 54.91 57.26 59.99 62.26 64.68 66.86 69.52 71.79 74.21 76.78 79.13 81.39 84.05 86.31 88.66 90.85 93.58 95.77 98.11 100.45 103.19 105.37 107.80 110.22 112.56 114.83 117.33 119.67"
    f'32[ a' c'' \innerEnd es'' \innerStart a' c'' es'' \innerEnd f'' \innerStart c'' es'' f'' a''] a''[ f'' es'' \innerEnd c'' \innerStart f'' es'' c'' \innerEnd a' \innerStart es'' c'' a' f'] c''[ a' f' \innerEnd \noSign es' \innerStart a' f' es' \innerEnd c' \innerStart f' es' c' a] es'[ c' a \innerEnd f \innerStart c' a f \innerEnd \noSign es \innerStart a f es c] \bar "||"
  }
  \layout { indent = 32.63\mm short-indent = 17.46\mm line-width = 294.71\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.06))
    \euterpes-bars "115.69"
    \euterpes-places "8.75 10.78 14.14 17.11 19.14 21.17 24.21 27.18 29.14 31.25 34.37 37.34 39.76 41.87 44.21 45.93 48.20 50.54 52.57 54.44 56.48 58.66 60.77 62.72 64.99 67.10 69.29 71.47 73.50 75.69 77.80 79.99 82.10 84.05 86.31 88.58 90.69 92.64 94.91 96.94 99.05 101.08 103.19 105.53 107.64 109.51 111.62 113.58"
    d32[ f as \innerEnd bes \innerStart d' f' as' \innerEnd bes' \innerStart d'' f'' as'' bes''] bes''[ as'' f'' \innerEnd d'' \innerStart bes' as' f' \innerEnd d' \innerStart bes as f d] \stemDown d[ f as \innerEnd bes \innerStart f as bes \innerEnd d' \innerStart as bes d' f'] \stemNeutral bes[ d' f' \innerEnd as' \innerStart d' f' as' \innerEnd bes' \innerStart f' as' bes' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.92))
    \euterpes-bars "121.66"
    \euterpes-places "7.03 9.45 11.56 14.22 16.72 18.98 21.40 23.90 26.09 28.59 30.85 33.28 35.70 38.20 40.70 42.81 45.31 47.57 50.07 52.10 54.99 57.57 59.99 62.65 64.99 67.33 69.75 72.25 74.91 77.18 79.60 81.78 84.13 86.78 88.97 91.16 93.74 96.16 98.50 100.92 103.34 105.61 108.19 110.61 113.11 115.29 117.56 119.67"
    as'32[ bes' d'' \innerEnd f'' \innerStart bes' d'' f'' \innerEnd as'' \innerStart d'' f'' as'' bes''] bes''[ as'' f'' \innerEnd d'' \innerStart as'' f'' d'' \innerEnd bes' \innerStart f'' d'' bes' as'] d''[ bes' as' \innerEnd f' \innerStart bes' as' f' \innerEnd d' \innerStart as' f' d' \noSign bes] f'[ d' bes \innerEnd \noSign as \innerStart d' bes as \innerEnd f \innerStart bes as f d] \bar "||"
  }
  \layout { indent = 32.80\mm short-indent = 17.81\mm line-width = 294.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.22))
    \euterpes-bars "115.76"
    \euterpes-places "8.98 11.87 13.90 16.72 19.68 22.50 24.53 27.18 30.23 33.04 35.23 38.51 40.85 43.27 45.46 47.49 49.45 51.63 53.66 55.77 57.80 59.68 61.79 63.90 66.08 68.04 70.15 72.18 74.29 76.39 78.58 80.69 82.72 84.60 86.71 88.89 91.55 93.58 95.84 97.88 99.75 101.70 104.05 106.16 108.03 110.14 112.17 114.36"
    des32[ es g \innerEnd bes \innerStart des' es' g' \innerEnd bes' \innerStart des'' es'' g'' bes''] bes''[ g'' es'' \innerEnd des'' \innerStart bes' g' es' \innerEnd des' \innerStart bes g es des] des[ es g \innerEnd bes \innerStart es g bes \innerEnd des' \innerStart g bes des' es'] bes[ des' es' \innerEnd g' \innerStart des' es' g' \innerEnd bes' \innerStart es' g' bes' des''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.04))
    \euterpes-bars "121.66"
    \euterpes-places "6.95 9.30 11.64 14.29 16.64 18.98 21.40 23.98 26.17 28.51 30.85 33.28 35.85 37.96 40.23 42.73 45.23 47.26 49.91 52.34 54.91 57.49 59.68 62.02 64.52 66.86 69.52 71.79 74.21 76.47 78.97 81.39 83.82 86.00 88.58 90.85 93.42 95.61 98.11 100.38 103.03 105.22 107.72 109.98 112.64 114.83 117.25 119.43"
    g'32[ bes' des'' \innerEnd es'' \innerStart bes' des'' es'' \innerEnd g'' \innerStart des'' es'' g'' bes''] bes''[ g'' es'' \innerEnd des'' \innerStart g'' es'' des'' \innerEnd bes' \innerStart es'' des'' bes' g'] des''[ bes' g' \innerEnd \noSign es' \innerStart bes' g' es' \innerEnd \noSign des' \innerStart g' es' des' \noSign bes] es'[ des' bes \innerEnd g \innerStart des' bes g \innerEnd \noSign es \innerStart bes g es \noSign des] \bar "||"
  }
  \layout { indent = 32.98\mm short-indent = 18.17\mm line-width = 294.88\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.81))
    \euterpes-bars "115.53"
    \euterpes-places "8.83 11.48 14.53 17.50 19.53 22.42 25.15 28.28 30.15 32.73 34.84 37.57 39.99 42.10 44.21 46.24 48.35 50.62 52.73 54.68 56.94 58.82 60.77 62.88 64.99 67.02 69.13 71.16 73.35 75.38 77.64 79.68 81.78 83.82 86.00 88.03 90.92 92.95 95.22 97.25 99.36 101.39 103.58 105.76 107.72 109.75 111.86 113.73"
    c32[ es ges \innerEnd as \innerStart c' es' ges' \innerEnd as' \innerStart c'' es'' ges'' as''] as''[ ges'' es'' \innerEnd c'' \innerStart as' ges' es' \innerEnd c' \innerStart as ges es c] c[ es ges \innerEnd as \innerStart es ges as \innerEnd c' \innerStart ges as c' es'] as[ c' es' \innerEnd ges' \innerStart c' es' ges' \innerEnd as' \innerStart es' ges' as' c''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.52))
    \euterpes-bars "121.58"
    \euterpes-places "7.26 9.61 11.80 14.53 17.03 19.22 21.48 24.06 26.17 28.59 31.09 33.51 35.78 38.12 40.77 42.96 45.46 47.81 50.30 52.49 54.99 57.49 60.07 62.57 64.76 67.02 69.68 71.94 74.36 76.94 79.28 81.55 84.21 86.39 88.89 91.24 93.66 96.00 98.27 100.77 103.34 105.61 108.11 110.37 112.95 115.22 117.56 119.83"
    ges'32[ as' c'' \innerEnd es'' \innerStart as' c'' es'' \innerEnd ges'' \innerStart c'' es'' ges'' as''] as''[ ges'' es'' \innerEnd c'' \innerStart ges'' es'' c'' \innerEnd as' \innerStart es'' c'' as' ges'] c''[ as' ges' \innerEnd \noSign es' \innerStart as' ges' es' \innerEnd c' \innerStart ges' es' c' \noSign as] es'[ c' as \innerEnd \noSign ges \innerStart c' as ges \innerEnd \noSign es \innerStart as ges es c] \bar "||"
  }
  \layout { indent = 33.86\mm short-indent = 18.69\mm line-width = 295.24\mm }
}
\pageBreak
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(2.50 . -8.56) \sans \bold "F"
  \translate #'(2.50 . -34.18) \sans \bold "G"
  \translate #'(2.66 . -59.80) \sans \bold "H"
  \translate #'(3.12 . -84.49) \sans \bold "I"
  \translate #'(2.81 . -109.95) \sans \bold "J"
  \translate #'(2.66 . -135.57) \sans \bold "K"
  \translate #'(2.97 . -160.18) \sans \bold "L"
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 2.07))
    \euterpes-bars "125.06"
    \euterpes-places "9.22 11.95 15.39 17.58 21.01 24.14 27.26 29.37 32.65 35.31 38.51 40.77 43.43 45.70 48.12 50.30 52.80 55.07 57.26 59.44 61.71 63.90 66.01 67.88 70.69 72.96 75.30 77.33 79.75 81.94 84.36 86.55 88.89 91.00 93.42 95.69 98.50 100.77 103.27 105.61 107.80 109.98 112.33 114.44 116.78 119.04 121.23 123.11"
    cis32[ eis gis \innerEnd b \innerStart cis' eis' gis' \innerEnd b' \innerStart cis'' eis'' gis'' b''] b''[ gis'' eis'' \innerEnd cis'' \innerStart b' gis' eis' \innerEnd cis' \innerStart b gis eis cis] cis[ eis gis \innerEnd b \innerStart eis gis b \innerEnd cis' \innerStart gis b cis' eis'] b[ cis' eis' \innerEnd gis' \innerStart cis' eis' gis' \innerEnd b' \innerStart eis' gis' b' cis''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.86))
    \euterpes-bars "131.58"
    \euterpes-places "6.72 9.06 11.80 14.53 17.03 19.53 22.03 24.92 27.65 30.15 32.49 34.76 37.49 40.31 43.27 45.70 48.51 50.93 53.74 56.16 58.90 61.08 63.90 66.47 69.29 72.10 74.60 76.94 79.91 82.57 85.22 87.64 90.69 93.03 95.53 97.88 100.77 103.11 105.92 108.50 111.31 113.73 116.31 118.81 121.62 124.04 126.78 129.12"
    gis'32[ b' cis'' \innerEnd eis'' \innerStart b' cis'' eis'' \innerEnd gis'' \innerStart cis'' eis'' gis'' b''] b''[ gis'' eis'' \innerEnd cis'' \innerStart gis'' eis'' cis'' \innerEnd b' \innerStart eis'' cis'' b' gis'] cis''[ b' gis' \innerEnd \noSign eis' \innerStart b' gis' eis' \innerEnd \noSign cis' \innerStart gis' eis' cis' b] eis'[ cis' b \innerEnd \noSign gis \innerStart cis' b gis \innerEnd \noSign eis \innerStart b gis eis \noSign cis] \bar "||"
  }
  \layout { indent = 17.64\mm short-indent = 1.41\mm line-width = 300.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.84))
    \euterpes-bars "124.82"
    \euterpes-places "9.14 11.87 15.15 18.20 21.56 23.67 26.87 29.84 32.96 34.92 38.12 41.48 44.06 46.16 48.74 50.77 53.04 55.30 57.65 59.76 62.02 63.97 66.24 68.27 70.93 73.04 75.30 77.49 79.75 81.86 84.05 86.24 88.50 90.77 93.34 95.53 98.50 100.69 103.11 105.30 107.41 109.59 111.94 114.28 116.47 118.65 120.84 122.95"
    cis32[ e! fis \innerEnd ais \innerStart cis' e' fis' \innerEnd ais' \innerStart cis'' e'' fis'' ais''] ais''[ fis'' e'' \innerEnd cis'' \innerStart ais' fis' e' \innerEnd cis' \innerStart ais fis e cis] cis[ e fis \innerEnd ais \innerStart e fis ais \innerEnd cis' \innerStart fis ais cis' e'] ais[ cis' e' \innerEnd fis' \innerStart cis' e' fis' \innerEnd ais' \innerStart e' fis' ais' cis''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.98))
    \euterpes-bars "131.58"
    \euterpes-places "6.72 9.37 12.03 14.84 17.18 19.84 22.34 25.39 27.73 30.00 32.49 35.07 37.73 40.38 43.35 45.77 48.59 51.09 53.59 56.16 58.90 61.55 64.21 66.71 69.29 71.86 74.91 77.33 79.91 82.57 85.22 87.72 90.69 93.19 95.77 98.27 101.00 103.34 106.00 108.34 111.23 113.58 116.15 118.73 121.62 123.97 126.70 129.12"
    fis'32[ ais' cis'' \innerEnd e'' \innerStart ais' cis'' e'' \innerEnd fis'' \innerStart cis'' e'' fis'' ais''] ais''[ fis'' e'' \innerEnd cis'' \innerStart fis'' e'' cis'' \innerEnd ais' \innerStart e'' cis'' ais' fis'] cis''[ ais' fis' \innerEnd e' \innerStart ais' fis' e' \innerEnd \noSign cis' \innerStart fis' e' cis' \noSign ais] e'[ cis' ais \innerEnd \noSign fis \innerStart cis' ais fis \innerEnd e \innerStart ais fis e \noSign cis] \bar "||"
  }
  \layout { indent = 18.17\mm short-indent = 1.41\mm line-width = 300.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.41))
    \euterpes-bars "125.06"
    \euterpes-places "9.22 12.42 14.84 17.03 20.15 23.51 25.86 27.96 31.01 34.37 36.63 39.06 41.71 44.21 46.56 48.82 51.40 53.66 56.01 58.27 60.54 62.80 65.15 67.18 69.83 72.18 74.52 76.71 79.05 81.24 83.66 85.85 88.11 90.45 92.80 94.99 98.27 100.45 102.87 104.91 107.64 109.83 112.17 114.44 116.70 118.89 121.31 123.18"
    dis32[ fis a \innerEnd b \innerStart dis' fis' a' \innerEnd b' \innerStart dis'' fis'' a'' b''] b''[ a'' fis'' \innerEnd dis'' \innerStart b' a' fis' \innerEnd dis' \innerStart b a fis dis] dis[ fis a \innerEnd b \innerStart fis a b \innerEnd dis' \innerStart a b dis' fis'] b[ dis' fis' \innerEnd a' \innerStart dis' fis' a' \innerEnd b' \innerStart fis' a' b' dis''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.50))
    \euterpes-bars "131.58"
    \euterpes-places "6.56 9.14 11.72 14.45 17.11 19.68 22.18 24.92 27.34 30.15 32.81 35.15 38.12 40.85 43.27 45.70 48.59 51.16 53.90 56.24 58.90 61.40 64.21 66.79 69.52 71.86 74.91 77.41 80.14 82.49 85.46 87.72 90.45 93.11 95.84 98.42 101.08 103.50 106.16 108.42 111.39 113.73 116.54 118.89 121.78 124.20 126.93 129.20"
    a'32[ b' dis'' \innerEnd fis'' \innerStart b' dis'' fis'' \innerEnd a'' \innerStart dis'' fis'' a'' b''] b''[ a'' fis'' \innerEnd dis'' \innerStart a'' fis'' dis'' \innerEnd b' \innerStart fis'' dis'' b' a'] dis''[ b' a' \innerEnd \noSign fis' \innerStart b' a' fis' \innerEnd \noSign dis' \innerStart a' fis' dis' b] fis'[ dis' b \innerEnd a \innerStart dis' b a \innerEnd \noSign fis \innerStart b a fis \noSign dis] \bar "||"
  }
  \layout { indent = 17.64\mm short-indent = 1.41\mm line-width = 300.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.77))
    \euterpes-bars "124.82"
    \euterpes-places "9.14 11.48 14.76 16.95 19.29 21.56 24.84 27.18 29.29 31.48 34.76 37.26 40.07 42.57 45.07 47.34 49.76 52.10 54.52 56.71 59.05 61.16 63.51 65.61 68.19 70.46 72.96 75.22 77.41 79.75 82.25 84.52 86.78 88.97 91.55 93.97 97.17 99.36 101.94 104.05 106.31 108.73 111.00 113.50 115.69 117.72 120.14 122.56"
    d!32[ e gis \innerEnd b \innerStart d' e' gis' \innerEnd b' \innerStart d'' e'' gis'' b''] b''[ gis'' e'' \innerEnd d'' \innerStart b' gis' e' \innerEnd d' \innerStart b gis e d] d[ e gis \innerEnd b \innerStart e gis b \innerEnd d' \innerStart gis b d' e'] b[ d' e' \innerEnd gis' \innerStart d' e' gis' \innerEnd b' \innerStart e' gis' b' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 91.93))
    \euterpes-bars "131.58"
    \euterpes-places "6.80 9.37 12.03 14.76 17.18 19.76 22.34 25.23 27.57 30.15 32.65 35.31 38.12 40.31 43.12 45.62 48.59 50.93 53.74 56.24 59.05 61.55 64.29 67.02 69.68 72.10 74.75 77.33 80.14 82.72 85.30 87.96 90.77 93.27 96.00 98.34 101.16 103.58 106.23 108.50 111.47 113.73 116.54 118.97 121.93 124.51 127.01 129.43"
    gis'32[ b' d'' \innerEnd e'' \innerStart b' d'' e'' \innerEnd gis'' \innerStart d'' e'' gis'' b''] b''[ gis'' e'' \innerEnd d'' \innerStart gis'' e'' d'' \innerEnd b' \innerStart e'' d'' b' gis'] d''[ b' gis' \innerEnd e' \innerStart b' gis' e' \innerEnd d' \innerStart gis' e' d' b] e'[ d' b \innerEnd \noSign gis \innerStart d' b gis \innerEnd e \innerStart b gis e d] \bar "||"
  }
  \layout { indent = 18.17\mm short-indent = 1.41\mm line-width = 300.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.52))
    \euterpes-bars "124.82"
    \euterpes-places "9.22 11.33 14.69 16.87 20.47 22.81 25.15 27.50 30.70 32.89 35.07 37.57 40.15 42.42 45.07 47.26 49.76 52.10 54.37 56.63 58.90 61.01 63.43 65.69 68.35 70.30 72.96 75.14 77.49 79.68 82.10 84.36 86.63 88.89 91.24 93.81 97.25 99.59 101.94 104.20 106.31 108.65 111.15 113.73 115.84 118.11 119.98 122.64"
    cis32[ e g! \innerEnd a \innerStart cis' e' g' \innerEnd a' \innerStart cis'' e'' g'' a''] a''[ g'' e'' \innerEnd cis'' \innerStart a' g' e' \innerEnd cis' \innerStart a g e cis] cis[ e g \innerEnd a \innerStart e g a \innerEnd cis' \innerStart g a cis' e'] a[ cis' e' \innerEnd g' \innerStart cis' e' g' \innerEnd a' \innerStart e' g' a' cis''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.58))
    \euterpes-bars "131.58"
    \euterpes-places "6.80 9.22 12.03 14.69 17.11 19.68 22.34 25.07 27.50 30.15 32.65 35.23 37.96 40.46 43.27 45.70 48.43 51.09 53.74 56.09 58.90 61.32 64.13 66.55 69.60 71.94 74.83 77.18 79.75 82.41 85.14 87.64 90.30 92.88 95.61 98.11 100.84 103.19 105.92 108.42 111.31 113.65 116.31 118.81 121.62 124.12 126.62 128.96"
    g'32[ a' cis'' \innerEnd e'' \innerStart a' cis'' e'' \innerEnd g'' \innerStart cis'' e'' g'' a''] a''[ g'' e'' \innerEnd cis'' \innerStart g'' e'' cis'' \innerEnd a' \innerStart e'' cis'' a' g'] cis''[ a' g' \innerEnd e' \innerStart a' g' e' \innerEnd \noSign cis' \innerStart g' e' cis' a] e'[ cis' a \innerEnd g \innerStart cis' a g \innerEnd e \innerStart a g e \noSign cis] \bar "||"
  }
  \layout { indent = 18.17\mm short-indent = 1.41\mm line-width = 300.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.94))
    \euterpes-bars "125.14"
    \euterpes-places "9.69 11.87 15.23 17.58 19.68 22.11 25.46 27.57 30.07 32.26 35.78 38.04 40.77 42.81 45.46 47.57 49.60 52.02 54.44 56.87 59.13 61.24 63.51 65.85 68.50 70.77 73.04 75.30 77.49 79.91 82.41 84.75 86.94 89.28 91.63 93.89 97.48 99.75 102.25 104.67 106.78 109.05 111.55 113.89 115.92 118.18 120.61 122.79"
    c!32[ d fis \innerEnd a \innerStart c' d' fis' \innerEnd a' \innerStart c'' d'' fis'' a''] a''[ fis'' d'' \innerEnd c'' \innerStart a' fis' d' \innerEnd c' \innerStart a fis d c] c[ d fis \innerEnd a \innerStart d fis a \innerEnd c' \innerStart fis a c' d'] a[ c' d' \innerEnd fis' \innerStart c' d' fis' \innerEnd a' \innerStart d' fis' a' c''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.06))
    \euterpes-bars "131.58"
    \euterpes-places "6.95 9.45 11.72 14.76 17.18 20.00 22.57 25.54 27.65 30.15 32.81 35.70 38.12 40.70 43.04 45.77 48.43 51.01 53.59 56.09 58.90 61.08 64.29 66.94 69.68 71.79 74.83 77.18 79.75 82.49 85.14 87.64 90.45 93.03 95.53 97.80 100.92 103.42 106.00 108.42 111.15 113.58 116.23 118.65 121.54 123.97 126.54 129.20"
    fis'32[ a' c'' \innerEnd d'' \innerStart a' c'' d'' \innerEnd fis'' \innerStart c'' d'' fis'' a''] a''[ fis'' d'' \innerEnd c'' \innerStart fis'' d'' c'' \innerEnd a' \innerStart d'' c'' a' fis'] c''[ a' fis' \innerEnd d' \innerStart a' fis' d' \innerEnd c' \innerStart fis' d' c' a] d'[ c' a \innerEnd \noSign fis \innerStart c' a fis \innerEnd d \innerStart a fis d c] \bar "||"
  }
  \layout { indent = 17.46\mm short-indent = 1.41\mm line-width = 300.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.63))
    \euterpes-bars "124.51"
    \euterpes-places "8.90 12.26 14.61 17.18 19.68 21.95 24.29 26.64 28.82 31.25 33.51 35.70 38.20 40.23 42.88 45.07 47.57 49.91 52.49 54.76 57.18 59.44 61.94 64.13 66.79 69.13 71.32 73.66 76.16 78.58 81.00 83.19 85.61 87.80 90.38 93.03 96.31 98.42 101.00 103.50 105.92 108.19 110.61 112.87 115.14 117.56 119.83 122.40"
    d32[ f! g \innerEnd b \innerStart d' f' g' \innerEnd b' \innerStart d'' f'' g'' b''] b''[ g'' f'' \innerEnd d'' \innerStart b' g' f' \innerEnd d' \innerStart b g f d] d[ f g \innerEnd b \innerStart f g b \innerEnd d' \innerStart g b d' f'] b[ d' f' \innerEnd g' \innerStart d' f' g' \innerEnd b' \innerStart f' g' b' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 167.71))
    \euterpes-bars "119.98 131.28"
    \euterpes-places "6.87 9.30 11.72 14.37 16.79 18.90 21.25 23.59 26.09 28.28 30.39 33.04 35.46 37.49 40.15 42.34 44.99 47.41 49.76 52.02 54.52 56.71 59.21 61.40 63.74 66.08 68.74 71.08 73.50 75.85 78.11 80.53 83.11 85.46 87.72 89.99 92.49 94.59 96.94 99.20 101.62 103.81 106.23 108.73 111.00 113.03 115.53 117.56 | 124.28"
    g'32[ b' d'' \innerEnd f'' \innerStart b' d'' f'' \innerEnd g'' \innerStart d'' f'' g'' b''] b''[ g'' f'' \innerEnd d'' \innerStart g'' f'' d'' \innerEnd b' \innerStart f'' d'' b' g'] d''[ b' g' \innerEnd f' \innerStart b' g' f' \innerEnd d' \innerStart g' f' d' b] f'[ d' b \innerEnd g \innerStart d' b g \innerEnd f \innerStart b g f d] |
    c1 \bar "|."
  }
  \layout { indent = 18.87\mm short-indent = 1.41\mm line-width = 300.53\mm }
}
