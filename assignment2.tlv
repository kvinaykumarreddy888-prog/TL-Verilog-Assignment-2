// Assignment 2 - Student ID: 10421
// Operation: Y = (A + B) * C
// Pipeline depth: 2 stages
// Valid condition: accept input every cycle

|calc
    @1
        // Input operands derived from Student ID 10421
        $a[7:0] = 10;
        $b[7:0] = 4;
        $c[7:0] = 21;

        // Stage 1: add A and B
        $sum[7:0] = $a + $b;

        // A new input is accepted every cycle
        $valid_in = 1'b1;

    @2
        // Stage 2: multiply the registered sum by C
        $sum1[7:0] = >>1$sum;
        $c1[7:0] = >>1$c;

        // Propagate the valid signal through the pipeline
        $valid_out = >>1$valid_in;

        // Final result
        $result[15:0] = $sum1 * $c1;
