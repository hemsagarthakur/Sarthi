function getHealth(_request, response) {
  response.status(200).json({
    success: true,
    message: 'Sarthi API is running',
    status: 'healthy',
  });
}

module.exports = { getHealth };
