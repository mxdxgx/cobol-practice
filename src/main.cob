        IDENTIFICATION DIVISION.
        PROGRAM-ID. hello.
        DATA DIVISION.
        WORKING-STORAGE SECTION.
        01 Num1 PIC 9999V99 VALUE 1985.30.
        01 Num2 PIC 9(3) VALUE 15.
        01 TaxRate PIC V99 VALUE .35.
        01 CustomerName PIC X(15) VALUE "Mike".
        PROCEDURE DIVISION.
            DISPLAY "Hello, world!".
            DISPLAY Num1.
            STOP RUN.
        
