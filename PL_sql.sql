ASSIGNMENT 1
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

DECLARE 
    p NUMBER(10):=5;
    r number(10):=10;
    t NUMBER(10):=7;
    si number(10);
    
BEGIN
    si:=(p*r*t)/100;
    DBMS_OUTPUT.PUT_LINE('SImple Intrest is:'||si);
END;

ASSIGNMENT 2
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
DECLARE
    e_name VARCHAR2(10):='adeeb';
    salary NUMBER(10):=60000;
    bonus NUMBER(10);
    
BEGIN
    IF salary>50000 THEN
        bonus:=0.10*salary;
        DBMS_OUTPUT.PUT_LINE('emp details are:'||' '||e_name||' '||salary||' '||bonus);
    ELSE 
        bonus:=0.15*salary;
        DBMS_OUTPUT.PUT_LINE('emp details are:'||' '||e_name||' '||salary||' '||bonus);
    END IF;
END;

ASSIGNMENT 3
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    
DECLARE 
    V_DEPT DEPARTMENTS%ROWTYPE;
BEGIN
    SELECT * INTO V_DEPT FROM DEPARTMENTS WHERE DEPT_NO=101;
    DBMS_OUTPUT.PUT_LINE('DEPARTMENT NAME: '||V_DEPT.DNAME||'LOCATION : '||V_DEPT.LOC);
END;


ASSIGNMENT 4
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

DECLARE
    TYPE MARKS_TABLE IS TABLE OF NUMBER INDEX BY VARCHAR2(30);
    STUDENT_MARKS MARKS_TABLE;
    
    TOTAL_MARKS NUMBER:=0;
    AVG_MARKS NUMBER :=0;
    STUDENT_NAME VARCHAR(20);
    COUNTER NUMBER:=0;
BEGIN
    STUDENT_MARKS('KRISHI'):=95;
    STUDENT_MARKS('RAVI'):=85;
    STUDENT_MARKS('VINISHA'):=75;
    STUDENT_MARKS('ANUSHKA'):=80;
    STUDENT_MARKS('ROSHAN'):=65;
    
    DBMS_OUTPUT.PUT_LINE('STUDENT MARKS LIST:');
    STUDENT_NAME :=STUDENT_MARKS.FIRST;
    WHILE STUDENT_NAME IS NOT NULL LOOP
        DBMS_OUTPUT.PUT_LINE(STUDENT_NAME||':'||STUDENT_MARKS(STUDENT_NAME));
        TOTAL_MARKS:=TOTAL_MARKS+STUDENT_MARKS(STUDENT_NAME);
        COUNTER:=COUNTER+1;
        STUDENT_NAME:=STUDENT_MARKS.NEXT(STUDENT_NAME);
    END LOOP;
    AVG_MARKS:=TOTAL_MARKS/COUNTER;
    DBMS_OUTPUT.PUT_LINE('TOTAL MARKS: '||TOTAL_MARKS);
    DBMS_OUTPUT.PUT_LINE('AVG MARKS : '||ROUND(AVG_MARKS,2));
END;


ASSIGNMENT 5
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
DECLARE
    TYPE country_capital_table IS TABLE OF VARCHAR2(50) INDEX BY VARCHAR2(50);
    country_capital country_capital_table;
    v_country VARCHAR2(50);
BEGIN
    country_capital('INDIA'):='NEW DELHI';
    country_capital('USA'):='WASHINGTON';
    country_capital('FRANCE'):='PARIS';
    country_capital('AUSTRALIA'):='CANBERRA';
    country_capital('GERMANY'):='BERLIN';
    
    v_country:='&enter_country_name';
    IF country_capital.EXISTS(v_country) THEN
        DBMS_OUTPUT.PUT_LINE('THE CAPITAL OF'||v_country||' is '||country_capital(v_country));
    ELSE
        DBMS_OUTPUT.PUT_LINE('COUNTRY NOT IN LIST');
    END IF;
END;



