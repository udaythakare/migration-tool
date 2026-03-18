# 🚀 Smart Database Migration System (Layman's Guide)

## 🌟 What is this?
Think of this system as a **"Smart Moving Company"** for your data. 

Imagine you are moving from an old house (MySQL Database) to a brand new, modern apartment (PostgreSQL Database). This system doesn't just throw your furniture into a truck; it:
1.  **Measures your furniture** (Analyzes your old data).
2.  **Checks if it fits** in the new rooms (Maps it to the new database).
3.  **Hires an AI Decorator** (Gemini AI) to make sure everything is placed perfectly.
4.  **Fixes broken legs** (Conflict Resolution) so your furniture looks perfect in the new place.

---

## 🏗️ How it Works (The Simple Version)

```mermaid
graph TD
    A[Old Database] --> B(Extract Everything)
    C[New Database] --> D(Check Target Space)
    
    B & D --> E{Smart Mapping}
    
    subgraph "The Magic Part"
    E --> E1[Algorithm: Quick Matches]
    E1 --> E2[AI: Double Checks Every Detail]
    E2 --> E3[AI: Determines Moving Order]
    end
    
    E3 --> F(Data Moving Day)
    
    subgraph "Safe Execution"
    F --> F1[Move Parents First]
    F1 --> F2[Fix Matching IDs]
    F2 --> F3[Handle Collisions Softly]
    end
    
    F3 --> G[Success Report!]
```

---

## 🛠️ The Workers (What each part does)

### 1. The Manager (`server/complete_migration.py`)
This is the **Project Manager**. It tells everyone else what to do and when to do it. It oversees the move from start to finish.

### 2. The Smart Assistant (`server/hybrid_mapper.py`)
This is like a **Smart Scanner**. It looks at your old database and the new one and says, "This table named 'Clients' probably belongs in the new table named 'Users'." It's fast and clever.

### 3. The AI Brain (`server/gemini_schema_mapper.py`)
This is the **Real Intelligence**. When the Smart Assistant is unsure, the AI Brain steps in. It understands human language like "Staff" vs "Employees" and knows they are the same thing. It also decides the best **Moving Order** so we don't try to move a bed before we have a room for it.

### 4. The Mover & Mechanic (`server/data_parser.py` & `server/id_remapper.py`)
These are the **Heavy Lifters**. 
- The **Mover** actually carries the data across.
- The **Mechanic** fixes any ID numbers that don't match up. If two things try to have the same ID, it cleverly renames one and updates all related items so nothing gets lost.

### 5. The Remote Connection (`server/connect_vps.py`)
This is the **Secure Tunnel**. It allows the system to talk directly to your new database server safely and securely, no matter where it is in the world.

---

## 🌐 How to Use the Control Panel (API)

| Part | What it does in simple terms |
| :--- | :--- |
| **Start Move** | Press this to begin the actual migration. |
| **Plan Move** | Ask the AI to show you its "Moving Plan" before anything actually changes. |
| **Check New Home** | See what databases are already set up in your new location. |
| **Save Progress** | Keep a backup of your current mapping so you don't lose your work. |
| **View Mistakes** | If something went wrong (like two pieces of furniture not fitting), check this list. |

---

## 🛡️ "No Stress" Features

- **No Data Loss**: If a piece of data already exists in the new home, we **Merge** it instead of deleting it.
- **Smart Order**: We always move the "Container" (Parent tables) before the "Contents" (Child tables).
- **Auto-Correction**: If the computer thinks a Date looks weird, it automatically fixes the format so the new database accepts it.
- **Large Scales**: Whether you have 10 pieces of data or 10 million, the AI can read and understand the whole thing in seconds.

---

**Version: 3.0** | **Status: Ready to Move Your Data!** 🚀

### Schema Requests
- **`parse_legacy_schema`**: Accepts a `.sql` upload and returns a dictionary of tables for UI visualization.
- **`connect_source_db`**: Real-time extraction of schema from a live MySQL server via API.

---

## 🖥️ Frontend Architecture (Next.js)

The frontend is a reactive dashboard built with **Tailwind CSS** and **Lucide Icons**, focused on high-density information display.

### Core Logic (`app/page.js`)
- **`handleGenerateMapping`**: Triggers the hybrid backend engine.
- **`syncWorkspaceRoute`**: Manages URL state to allow direct navigation to specific tables.
- **`parseSchemaRelationships`**: Builds a local FK tree to visualize dependencies in the UI.

### Components
- **`TableMappingCard.js`**: Summary view of a table mapping with coverage stats and migration triggers.
- **`TableMappingDetail.js`**: Deep-dive editor for column-level mapping, type overrrides, and relationship visualization.
- **`RelationshipDiagram`**: CSS-based visual representation of foreign key dependencies.

---

## 🛡️ Edge Cases Handled
- **Circular Dependencies**: AI breaks cycles by identifying safe starting points or temporary constraint removal.
- **Type Mismatch**: `DataValidator` automatically converts `TINYINT(1)` to `BOOLEAN`, `DATETIME` to `TIMESTAMP`, etc.
- **Large DDLs**: Gemini's 1M token window allows parsing entire schemas in a single pass.
- **Network Flaky VPS**: Paramiko implementation includes retry logic and timeout handling.
- **Duplicate Data**: Smart Merge logic uses `ON CONFLICT` to preserve integrity.

---

**System Version: 3.0** | **Environment: Production Ready** ✅
