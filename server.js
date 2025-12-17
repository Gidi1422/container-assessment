const express = require('express');
const mongoose = require('mongoose');
const bodyParser = require('body-parser');

// Load environment variables from .env file
require('dotenv').config(); 

const app = express();

// Middleware
app.use(bodyParser.json());

// Get the MongoDB connection string from the environment (.env file)
const mongoURI = process.env.MONGO_URI || 'mongodb://mongodb:27017/muchtodo-db';
const port = process.env.PORT || 8080;

// --- Database Connection ---
mongoose.connect(mongoURI)
    .then(() => {
        console.log('MongoDB successfully connected!');
    })
    .catch(err => {
        console.error('MongoDB connection error:', err.message);
    });


// --- Mongoose Schema and Model ---
const TodoSchema = new mongoose.Schema({
    text: {
        type: String,
        required: true,
    },
    completed: {
        type: Boolean,
        default: false,
    },
    createdAt: {
        type: Date,
        default: Date.now,
    }
});

const Todo = mongoose.model('Todo', TodoSchema);

// --- Application Routes ---

// Default route
app.get('/', (req, res) => {
    res.status(200).send('MuchTodo Backend API is running and connected to MongoDB.');
});

// GET all todos
app.get('/todos', async (req, res) => {
    try {
        const todos = await Todo.find();
        res.json(todos);
    } catch (err) {
        res.status(500).send(err.message);
    }
});

// POST a new todo
app.post('/todos', async (req, res) => {
    try {
        const newTodo = new Todo({
            text: req.body.text,
        });
        const savedTodo = await newTodo.save();
        res.status(201).json(savedTodo);
    } catch (err) {
        res.status(400).send(err.message);
    }
});

// Start the server
app.listen(port, () => {
    console.log(`Server is running on port ${port}`);
});