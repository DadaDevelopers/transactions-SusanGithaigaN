[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/rDdYqyM0)
# assignment-3

### transaction hex:
"0200000000010131811cd355c357e0e01437d9bcf690df824e9ff785012b6115dfae3d8e8b36c10100000000fdffffff0220a107000000000016001485d78eb795bd9c8a21afefc8b6fdaedf718368094c08100000000000160014840ab165c9c2555d4a31b9208ad806f89d2535e20247304402207bce86d430b58bb6b79e8c1bbecdf67a530eff3bc61581a1399e0b28a741c0ee0220303d5ce926c60bf15577f2e407f28a2ef8fe8453abd4048b716e97dbb1e3a85c01210260828bc77486a55e3bc6032ccbeda915d9494eda17b4a54dbe3b24506d40e4ff43030e00"

#### Using the above transaction hex
### 1) manually decode the transaction

---

### 1️⃣ Version  
The first four bytes of a Bitcoin transaction are its version, which allow you to enable new transaction features.  
In this case, this is `02000000`.

---

### 2️⃣ Marker  
The marker signals to modern programs that extended serialization is being used.  
The marker is: `00`.

---

### 3️⃣ Flag  
The flag field simplifies the process of updating the serialization format in the future.  
The flag is: `01`.

---

### 4️⃣ Inputs  
This field indicates the upcoming number of inputs in the transaction.  
The inputs have the following fields:

## Inputs

| **Field** | **Description** | **Value** |
|------------|-----------------|-----------|
| **Previous output TXID** | The ID of the transaction whose output you want to spend. | `31811cd355c357e0e01437d9bcf690df824e9ff785012b6115dfae3d8e8b36c1` |
| **Index number** | The index number of the output you want to spend. | `01000000` |
| **Length of Transaction Input List** | The size in bytes of the upcoming ScriptSig. | `6b` |
| **Sequence** | Made up of the last four bytes of an input. It was originally intended to allow for creation of multiple versions of the same transaction, with later versions replacing earlier versions as candidates for confirmation. The sequence number tracked the version of the transaction.| `fdffffff` |

---


### 5️⃣ Outputs  
Outputs have their own inner structure which consists of the following fields:  


| **Field** | **Description** | **Value** |
|------------|-----------------|-----------|
| **Amount** | This is an 8-byte signed integer that indicates the amount of satoshis to transfer. | `20a1070000000000` |
| **Output script** | This script contains conditions that will need to be fulfilled in order to spend the bitcoins. | `16001485d78eb795bd9c8a21afefc8b6fdaedf7183680` |
---

### 6️⃣ Witnesses  
These are the values used to solve the math problems that protect bitcoins. They are:

| **Field** | **Description** | **Value** |
|------------|-----------------|-----------|
| **Stack Items** | This is the number of items to be pushed on to the stack as part of the unlocking code. | `02` |
| **Size** | The size of the upcoming stack item. | `47` |
---


### 2) Using any programming language of your choice, write a function or functions that will decode any given transaction hex. Use the above hex to test the function and share the output.
[See decode.rb](decode.rb)

Here is the link to the transaction detail on mempool.space
https://mempool.space/tx/04f487fe9754a925c2e96492afeab47e7c839d0582eef80b3ecc9ca3afa05842*
