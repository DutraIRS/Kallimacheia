\version "2.24.0"

% euterpes-commands: begin
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Carl Czerny, 30 Études de mécanisme, Op. 849: the front pages. The studies are in the folders 01 to 30;
% site/books.py puts them together. Every line of words of the title page stands where the scan has it.
#(set-global-staff-size 20)

\paper {
  paper-width = 225.2\mm
  paper-height = 301.1\mm
  left-margin = 10\mm
  right-margin = 10\mm
  top-margin = 5\mm
  bottom-margin = 5\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  print-page-number = ##f
}

\header {
  tagline = ##f
}

% facsimile only: begin
% the title page
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "51.02"
\markup \line { \hspace #57.43 \fontsize #8.47 "30" \raise #0 "" }
\noPageBreak
\euterpes-space "4.47"
\markup \line { \hspace #38.84 \fontsize #4.51 "ETUDES DE MÉCANISME" \raise #0 "" }
\noPageBreak
\euterpes-space "0.67"
\markup \line { \hspace #59.22 \fontsize #-0.97 "PAR" \raise #0 "" }
\noPageBreak
\euterpes-space "6.82"
\markup \line { \hspace #40.19 \bold \fontsize #5.71 "CHARLES CZERNY." \raise #0 "" }
\noPageBreak
\euterpes-space "0.53"
\markup \line { \hspace #55.63 \fontsize #2.65 "OP. 849." \raise #0 "" }
\noPageBreak
\euterpes-space "0.37"
\markup \line { \hspace #50.07 \fontsize #-3.87 "POUR SERVIR D’INTRODUCTION" \raise #0 "" }
\noPageBreak
\euterpes-space "-0.40"
\markup \line { \hspace #47.66 \fontsize #-0.42 "À L’ÉCOLE DE LA VÉLOCITÉ" \raise #0 "" }
\noPageBreak
\euterpes-space "-0.24"
\markup \line { \hspace #57.42 \fontsize #0.38 "OP. 229." \raise #0 "" }
\noPageBreak
\euterpes-space "6.64"
\markup \line { \hspace #54.62 \fontsize #-4.34 "NOUVELLE EDITION" \raise #0 "" }
\noPageBreak
\euterpes-space "-0.72"
\markup \line { \hspace #49.44 \fontsize #-4.9 "REVUE ET SOIGNEUSEMENT DOIGTÉE" \raise #0 "" }
\noPageBreak
\euterpes-space "19.35"
\markup \line { \hspace #48.95 \bold \fontsize #-1.59 "„UNIVERSAL-EDITION“" \raise #0 "" }
\noPageBreak
\euterpes-space "-0.08"
\markup \line { \hspace #49.93 \bold \fontsize #-2.64 "AKTIENGESELLSCHAFT" \raise #0 "" }
\noPageBreak
\euterpes-space "-1.21"
\markup \line { \hspace #52.40 \fontsize #-1.54 "WIEN — LEIPZIG." \raise #0 "" }
}
% facsimile only: end
%{ optimized only:
% ===== page I =====
\bookpart {
\markup \vspace #1
\noPageBreak
\euterpes-space "42.02"
\markup \line { \hspace #33.43 \fontsize #10.17 "CARL CZERNY" \raise #0 "" }
\noPageBreak
\euterpes-space "15.23"
\markup \line { \hspace #38.28 \fontsize #10.29 "30 ÉTUDES" \raise #0 "" }
\noPageBreak
\euterpes-space "5.57"
\markup \line { \hspace #31.78 \fontsize #9.56 "DE MÉCANISME" \raise #0 "" }
\noPageBreak
\euterpes-space "6.52"
\markup \line { \hspace #50.96 \fontsize #4.83 "Op. 849" \raise #0 "" }
\noPageBreak
\euterpes-space "10.43"
\markup \line { \hspace #39.08 \italic \fontsize #3.25 "pour servir d’introduction" \raise #0 "" }
\noPageBreak
\euterpes-space "1.75"
\markup \line { \hspace #41.13 \italic \fontsize #3.83 "à l’École de la vélocité" \raise #0 "" }
}

% ===== page II (contents) =====
\bookpart {
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(48.81 . -11.02) \fontsize #7 "Contents"
  \translate #'(12.86 . -18.42) \fontsize #1.4 "No. 1"
  \translate #'(22.76 . -18.42) \fontsize #1.4 "Allegro"
  \translate #'(49.51 . -18.42) \fontsize #1.4 "C major"
  \translate #'(61.34 . -18.42) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(102.82 . -18.42) \fontsize #1.4 "1"
  \translate #'(12.86 . -22.57) \fontsize #1.4 "No. 2"
  \translate #'(22.76 . -22.57) \fontsize #1.4 "Molto allegro"
  \translate #'(49.51 . -22.57) \fontsize #1.4 "C major"
  \translate #'(61.34 . -22.57) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(102.51 . -22.57) \fontsize #1.4 "3"
  \translate #'(12.86 . -26.73) \fontsize #1.4 "No. 3"
  \translate #'(22.76 . -26.73) \fontsize #1.4 "Allegro non troppo"
  \translate #'(49.51 . -26.73) \fontsize #1.4 "C major"
  \translate #'(61.34 . -26.73) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(102.58 . -26.73) \fontsize #1.4 "5"
  \translate #'(12.86 . -30.88) \fontsize #1.4 "No. 4"
  \translate #'(22.76 . -30.88) \fontsize #1.4 "Allegro"
  \translate #'(49.51 . -30.88) \fontsize #1.4 "C major"
  \translate #'(61.34 . -30.88) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(102.64 . -30.88) \fontsize #1.4 "7"
  \translate #'(12.86 . -35.03) \fontsize #1.4 "No. 5"
  \translate #'(22.76 . -35.03) \fontsize #1.4 "Vivace giocoso"
  \translate #'(49.51 . -35.03) \fontsize #1.4 "C major"
  \translate #'(61.34 . -35.03) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(102.48 . -35.03) \fontsize #1.4 "9"
  \translate #'(12.86 . -39.19) \fontsize #1.4 "No. 6"
  \translate #'(22.76 . -39.19) \fontsize #1.4 "Allegro leggiero"
  \translate #'(49.51 . -39.19) \fontsize #1.4 "C major"
  \translate #'(61.34 . -39.19) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.27 . -39.19) \fontsize #1.4 "10"
  \translate #'(12.86 . -43.34) \fontsize #1.4 "No. 7"
  \translate #'(22.76 . -43.34) \fontsize #1.4 "Vivace"
  \translate #'(49.51 . -43.34) \fontsize #1.4 "C major"
  \translate #'(61.34 . -43.34) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.41 . -43.34) \fontsize #1.4 "12"
  \translate #'(12.86 . -47.50) \fontsize #1.4 "No. 8"
  \translate #'(22.76 . -47.50) \fontsize #1.4 "Vivace"
  \translate #'(49.51 . -47.50) \fontsize #1.4 "C major"
  \translate #'(61.34 . -47.50) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.40 . -47.50) \fontsize #1.4 "14"
  \translate #'(12.86 . -51.65) \fontsize #1.4 "No. 9"
  \translate #'(22.76 . -51.65) \fontsize #1.4 "Allegretto vivace"
  \translate #'(49.51 . -51.65) \fontsize #1.4 "F major"
  \translate #'(60.05 . -51.65) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.39 . -51.65) \fontsize #1.4 "16"
  \translate #'(12.86 . -55.80) \fontsize #1.4 "No. 10"
  \translate #'(22.76 . -55.80) \fontsize #1.4 "Allegro moderato"
  \translate #'(49.51 . -55.80) \fontsize #1.4 "F major"
  \translate #'(60.05 . -55.80) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.32 . -55.80) \fontsize #1.4 "18"
  \translate #'(12.86 . -59.96) \fontsize #1.4 "No. 11"
  \translate #'(22.76 . -59.96) \fontsize #1.4 "Molto vivace"
  \translate #'(49.51 . -59.96) \fontsize #1.4 "G major"
  \translate #'(61.34 . -59.96) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.95 . -59.96) \fontsize #1.4 "20"
  \translate #'(12.86 . -64.11) \fontsize #1.4 "No. 12"
  \translate #'(22.76 . -64.11) \fontsize #1.4 "Allegretto animato"
  \translate #'(49.51 . -64.11) \fontsize #1.4 "G major"
  \translate #'(61.34 . -64.11) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.08 . -64.11) \fontsize #1.4 "22"
  \translate #'(12.86 . -68.27) \fontsize #1.4 "No. 13"
  \translate #'(22.76 . -68.27) \fontsize #1.4 "Molto vivace e leggiero"
  \translate #'(49.51 . -68.27) \fontsize #1.4 "B-flat major"
  \translate #'(65.22 . -68.27) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.07 . -68.27) \fontsize #1.4 "24"
  \translate #'(12.86 . -72.42) \fontsize #1.4 "No. 14"
  \translate #'(22.76 . -72.42) \fontsize #1.4 "Molto vivace"
  \translate #'(49.51 . -72.42) \fontsize #1.4 "A major"
  \translate #'(61.34 . -72.42) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.07 . -72.42) \fontsize #1.4 "26"
  \translate #'(12.86 . -76.57) \fontsize #1.4 "No. 15"
  \translate #'(22.76 . -76.57) \fontsize #1.4 "Allegretto vivace"
  \translate #'(49.51 . -76.57) \fontsize #1.4 "E major"
  \translate #'(61.34 . -76.57) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.99 . -76.57) \fontsize #1.4 "28"
  \translate #'(12.86 . -80.73) \fontsize #1.4 "No. 16"
  \translate #'(22.76 . -80.73) \fontsize #1.4 "Molto vivace energico"
  \translate #'(49.51 . -80.73) \fontsize #1.4 "C major"
  \translate #'(61.34 . -80.73) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.96 . -80.73) \fontsize #1.4 "30"
  \translate #'(12.86 . -84.88) \fontsize #1.4 "No. 17"
  \translate #'(22.76 . -84.88) \fontsize #1.4 "Vivace giocoso"
  \translate #'(49.51 . -84.88) \fontsize #1.4 "G major"
  \translate #'(61.34 . -84.88) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.10 . -84.88) \fontsize #1.4 "32"
  \translate #'(12.86 . -89.04) \fontsize #1.4 "No. 18"
  \translate #'(22.76 . -89.04) \fontsize #1.4 "Allegro risoluto"
  \translate #'(49.51 . -89.04) \fontsize #1.4 "E-flat major"
  \translate #'(65.22 . -89.04) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.09 . -89.04) \fontsize #1.4 "34"
  \translate #'(12.86 . -93.19) \fontsize #1.4 "No. 19"
  \translate #'(22.76 . -93.19) \fontsize #1.4 "Allegro scherzando"
  \translate #'(49.51 . -93.19) \fontsize #1.4 "B-flat major"
  \translate #'(65.22 . -93.19) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.08 . -93.19) \fontsize #1.4 "36"
  \translate #'(12.86 . -97.34) \fontsize #1.4 "No. 20"
  \translate #'(22.76 . -97.34) \fontsize #1.4 "Allegro piacevole"
  \translate #'(49.51 . -97.34) \fontsize #1.4 "F major"
  \translate #'(60.05 . -97.34) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.01 . -97.34) \fontsize #1.4 "38"
  \translate #'(12.86 . -101.50) \fontsize #1.4 "No. 21"
  \translate #'(22.76 . -101.50) \fontsize #1.4 "Allegro vivace"
  \translate #'(49.51 . -101.50) \fontsize #1.4 "B-flat major"
  \translate #'(65.22 . -101.50) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.93 . -101.50) \fontsize #1.4 "40"
  \translate #'(12.86 . -105.65) \fontsize #1.4 "No. 22"
  \translate #'(22.76 . -105.65) \fontsize #1.4 "Allegro"
  \translate #'(49.51 . -105.65) \fontsize #1.4 "E major"
  \translate #'(61.34 . -105.65) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.07 . -105.65) \fontsize #1.4 "42"
  \translate #'(12.86 . -109.81) \fontsize #1.4 "No. 23"
  \translate #'(22.76 . -109.81) \fontsize #1.4 "Allegro comodo"
  \translate #'(49.51 . -109.81) \fontsize #1.4 "A major"
  \translate #'(61.34 . -109.81) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.05 . -109.81) \fontsize #1.4 "44"
  \translate #'(12.86 . -113.96) \fontsize #1.4 "No. 24"
  \translate #'(22.76 . -113.96) \fontsize #1.4 "Allegro moderato"
  \translate #'(49.51 . -113.96) \fontsize #1.4 "D major"
  \translate #'(61.34 . -113.96) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.05 . -113.96) \fontsize #1.4 "46"
  \translate #'(12.86 . -118.12) \fontsize #1.4 "No. 25"
  \translate #'(22.76 . -118.12) \fontsize #1.4 "Allegro en galop"
  \translate #'(49.51 . -118.12) \fontsize #1.4 "D major"
  \translate #'(61.34 . -118.12) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(100.98 . -118.12) \fontsize #1.4 "48"
  \translate #'(12.86 . -122.27) \fontsize #1.4 "No. 26"
  \translate #'(22.76 . -122.27) \fontsize #1.4 "Allegretto vivace"
  \translate #'(49.51 . -122.27) \fontsize #1.4 "G minor"
  \translate #'(61.34 . -122.27) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.02 . -122.27) \fontsize #1.4 "50"
  \translate #'(12.86 . -126.42) \fontsize #1.4 "No. 27"
  \translate #'(22.76 . -126.42) \fontsize #1.4 "Allegro comodo"
  \translate #'(49.51 . -126.42) \fontsize #1.4 "A-flat major"
  \translate #'(65.22 . -126.42) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.16 . -126.42) \fontsize #1.4 "52"
  \translate #'(12.86 . -130.58) \fontsize #1.4 "No. 28"
  \translate #'(22.76 . -130.58) \fontsize #1.4 "Allegro"
  \translate #'(49.51 . -130.58) \fontsize #1.4 "F major"
  \translate #'(60.05 . -130.58) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.15 . -130.58) \fontsize #1.4 "54"
  \translate #'(12.86 . -134.73) \fontsize #1.4 "No. 29"
  \translate #'(22.76 . -134.73) \fontsize #1.4 "Molto allegro"
  \translate #'(49.51 . -134.73) \fontsize #1.4 "C major"
  \translate #'(61.34 . -134.73) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.15 . -134.73) \fontsize #1.4 "56"
  \translate #'(12.86 . -138.89) \fontsize #1.4 "No. 30"
  \translate #'(22.76 . -138.89) \fontsize #1.4 "Molto vivace"
  \translate #'(49.51 . -138.89) \fontsize #1.4 "C major"
  \translate #'(61.34 . -138.89) \fontsize #1.4 ". . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
  \translate #'(101.31 . -138.89) \fontsize #1.4 "57"
}
}
%}
