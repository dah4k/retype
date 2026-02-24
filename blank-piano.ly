\version "2.24"
%% Copyright 2026 dah4k
%% SPDX-License-Identifier: EPL-2.0

%% Modified from https://wiki.lilypond.community/wiki/Creating_music_sheet_with_blank_piano_staves

\score {

    \new PianoStaff <<
        \new Staff { \repeat unfold 6 { s1 \break } }
        \new Staff { \clef bass \repeat unfold 6 { s1 \break } }
    >>

    \layout {
        indent = 0
        \context {
            \Staff
            \remove "Time_signature_engraver"
            % \remove "Clef_engraver"
            \remove "Bar_engraver"
        }
        \context {
            \Score
            \remove "Bar_number_engraver"
        }
    }
}

\paper {
    #(set-paper-size "letter")
    ragged-last-bottom = ##f
    line-width = 7.5\in
    left-margin = 0.5\in
    bottom-margin = 0.5\in
    top-margin = 0.75\in
    tagline = ##f
}
