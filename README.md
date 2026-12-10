# MASM Mini-Project Submission

## 1. Project Information

- **Project ID:** MASM-P10
- **Project Title:** Lookup Table Data Reconstruction Engine
- **Team Number:** 36

## 2. Team Members

| Student Name                        | Student ID | Main Contribution                     |
| ----------------------------------- | ---------- | ------------------------------------- |
| عبدالرحمن أحمد السيد القزاز         | 212400559  | Collaborative development and testing |
| علي محمد عبد الحميد مرسي            | 212400618  | Collaborative development and testing |
| مني محمد رافت                       | 212401335  | Collaborative development and testing |
| طارق هاني محمد سعد                  | 212400531  | Collaborative development and testing |
| احمد عبد العزيز علي عبد العزيز سليم | 212400061  | Collaborative development and testing |

**Team Collaboration:**

All five team members worked together in shared development sessions using a single laptop. The implementation was developed collaboratively rather than divided into separate individual tasks. All members participated in the development, review, and testing of the application.

## 3. Application Overview

The Lookup Table Data Reconstruction Engine is a 32-bit x86 Assembly Language application developed using MASM and the Irvine32 library.

The application reconstructs six measurement values from a lookup table containing eight unsigned WORD values. It retrieves the encoded indices, calculates their relative byte offsets, reconstructs the corresponding measurements, and calculates their total.

The results are stored in memory and displayed in the console.

## 4. Implementation Summary

The program defines `lookupTable` as a WORD array containing eight values and `encodedIndices` as a BYTE array containing six indices. The reconstructed values are stored in `decodedValues`, the relative byte offsets are stored in `byteOffsets`, and the accumulated result is stored in the DWORD variable `totalValue`.

The program uses a fixed-count loop to process the six encoded indices. The `MOVZX` instruction performs unsigned data extension. Scaled indexed addressing is used to access the lookup table and store the calculated results.

During the calculation stage, the registers are used as follows:

- **EAX:** Accumulates the decoded values.
- **EBX:** Holds the current encoded index.
- **ECX:** Controls the loop iterations.
- **EDX:** Holds the reconstructed measurement value.
- **ESI:** Tracks the current array position.
- **EDI:** Calculates the relative byte offset.

Each relative byte offset is calculated by doubling the encoded index. The original input arrays remain unchanged. The `COA_PrintArray` macro displays the calculated results. The `evidenceReady` label provides a breakpoint after displaying the results and before program termination.

## 5. Build and Execution Instructions

1. Open the supplied project in Microsoft Visual Studio.
2. Ensure that MASM, the Irvine32 library, and `COAOutput.inc` are configured.
3. Select the 32-bit **x86 / Win32** configuration.
4. Build the solution using **Ctrl + Shift + B**.
5. Run the application using **Ctrl + F5**.
6. For debugging, set a breakpoint at the `nop` instruction under the `evidenceReady` label and press **F5**.
7. Use the Watch, Memory, and Registers windows to verify the input arrays and calculated results.

## 6. Testing Summary

- **Public test cases:** 8
- **Public tests passed:** 8
- **Public tests failed:** 0
- **Public tests not run:** 0
- **Pass rate:** 100%
- **Debugger evidence:** All eight debugger screenshots were reviewed, and the displayed memory contents and calculated results matched the expected values.
- **Known limitations:** The application processes six encoded indices using a lookup table of eight values and assumes that all indices are within the valid range of 0–7.

Detailed test results and execution evidence are provided in the Test Report and Evidence folder.

7. **AI Assistance Declaration**

ChatGPT was used to assist with understanding Assembly Language instructions, reviewing the implementation, explaining register usage, checking test results, and preparing project documentation

## 8. Team Declaration

All team members confirm that they have worked collaboratively, reviewed the submitted implementation, understand its computational logic, and are able to explain and modify the application during the project discussion.


## 8. Team Declaration

All team members confirm that they have worked collaboratively, reviewed the submitted implementation, understand its computational logic, and are able to explain and modify the application during the project discussion.
