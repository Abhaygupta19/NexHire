import React, { useState } from 'react';
import { Container, TextField, Button, Typography, Paper, Box } from '@mui/material';

const BrandingManager = () => {
  const [branding, setBranding] = useState({
    appName: 'NexHire',
    primaryColor: '#2196F3',
    logoUrl: ''
  });

  const handleSave = () => {
    // API call to update branding
    console.log('Saving branding:', branding);
    alert('Branding updated successfully!');
  };

  return (
    <Container maxWidth="md">
      <Paper sx={{ p: 4, mt: 4 }}>
        <Typography variant="h5" gutterBottom>App Branding Manager</Typography>
        <Box component="form" sx={{ display: 'flex', flexDirection: 'column', gap: 3, mt: 2 }}>
          <TextField
            label="App Name"
            value={branding.appName}
            onChange={(e) => setBranding({...branding, appName: e.target.value})}
          />
          <TextField
            label="Primary Color (Hex)"
            value={branding.primaryColor}
            onChange={(e) => setBranding({...branding, primaryColor: e.target.value})}
          />
          <TextField
            label="Logo URL"
            value={branding.logoUrl}
            onChange={(e) => setBranding({...branding, logoUrl: e.target.value})}
          />
          <Button variant="contained" color="primary" size="large" onClick={handleSave}>
            Apply Changes to Live App
          </Button>
        </Box>
      </Paper>
    </Container>
  );
};

export default BrandingManager;
