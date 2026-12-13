
        (number | (string & Not<"hello"> & Not<"world">)) & Not<string>
    