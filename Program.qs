namespace quantum {
    open Microsoft.Quantum.Canon;
    open Microsoft.Quantum.Intrinsic;

    @EntryPoint()
    operation QuantumCoinFlip() : Unit {
        using (q = Qubit()) {
            H(q); // superpozycja |0> + |1>
            let result = M(q); // pomiar
            if (result == One) {
                Message("Wynik: Orzeł!");
            } else {
                Message("Wynik: Spierdalaj!");
            }
            Reset(q);
        }
    }
}
