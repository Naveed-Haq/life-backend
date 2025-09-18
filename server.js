require('dotenv').config();
const express = require('express');
const bodyParser = require('body-parser');
const authRoutes = require('./routes/auth');
const donorsRoutes = require('./routes/donors');
const requestsRoutes = require('./routes/requests');
const app = express();
const PORT = process.env.PORT || 4000;

app.use(bodyParser.json());
app.use('/api/auth', authRoutes);
app.use('/api/donors', donorsRoutes);
app.use('/api/requests', requestsRoutes);

app.get('/', (req, res) => res.send({status: 'LifeLine backend running'}));

app.listen(PORT, () => {
  console.log(`Server listening on port ${PORT}`);
});
