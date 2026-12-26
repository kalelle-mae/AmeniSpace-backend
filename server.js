const express = require('express');
const app = express();
const PORT = 3000;

app.get('/', (req, res) => {
    req.send('Hello World!');
});

app.listen(PORT, () => {
    console.log(`Server is running on https://localhost:$(PORT)`);
});