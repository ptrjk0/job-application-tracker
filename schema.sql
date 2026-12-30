CREATE TABLE jobs (
    id INTEGER PRIMARY KEY, -- primary key 
    name TEXT NOT NULL,
    employer TEXT NOT NULL,
    location TEXT NOT NULL CHECK (location IS NOT ''),
    link TEXT UNIQUE CHECK (link LIKE 'https%'),
    email TEXT CHECK (email LIKE '%@%'),
    job_type TEXT CHECK (job_type IN ('remote', 'hybrid', 'in-person')), 
    posting_date VARCHAR(10) CHECK (posting_date LIKE '____-__-__'),
    posting_deadline VARCHAR(10) CHECK (posting_deadline LIKE '____-__-__'),
    status TEXT CHECK (status IN ('saved', 'applied', 'missed', 'interview', 'offer', 'accepted', 'rejected')) DEFAULT 'saved',
    last_changed VARCHAR(10) CHECK (last_changed LIKE '____-__-__'),
    posting_summary TEXT,
    offer_deadline VARCHAR(10) CHECK (offer_deadline LIKE '____-__-__'),
    applied_date VARCHAR(10) CHECK (applied_date LIKE '____-__-__'),
    interview_date VARCHAR(10) CHECK (interview_date LIKE '____-__-__'),
    offer_date VARCHAR(10) CHECK (offer_date LIKE '____-__-__'),
    reject_date VARCHAR(10) CHECK (reject_date LIKE '____-__-__'),
    job_description TEXT
)