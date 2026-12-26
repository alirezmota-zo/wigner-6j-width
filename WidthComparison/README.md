# Local checks

The separate WidthComparison folder contains five additional Lean 4.34.1 checks for the attribution discussion. Starting from degree-one equations on four terminals, they verify equality of opposite capacities, the cut inequalities, the half-tour decomposition and its cost identity. A fifth checks the exchangeable weight after the binomial identity. All five compiled with warnings as errors and passed native and fresh kernel replay. The external parsimonious property, the quantum conversion step, exchangeability and integration, and the Farey asymptotics remain outside those checks.

Run sh replay.sh with the Lean 4.34.1 bin directory on PATH.
