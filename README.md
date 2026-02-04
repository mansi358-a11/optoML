# Single-Stage Pipeline Register (Valid/Ready)

This module implements a single entry pipeline register using a standard
valid/ready handshake. It supports backpressure, guarantees no data loss
or duplication, and resets to an empty state.

Features
- Fully synthesizable SystemVerilog
- Proper backpressure handling
- One-cycle latency
- Clean reset behavior

