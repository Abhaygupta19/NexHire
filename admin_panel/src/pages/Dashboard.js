import React, { useState, useEffect } from 'react';
import { Grid, Card, Typography, Container } from '@mui/material';
import StatCard from '../components/StatCard';

const Dashboard = () => {
  const [stats, setStats] = useState({
    totalUsers: 0,
    activeJobs: 0,
    totalApplications: 0,
    revenue: 0
  });

  useEffect(() => {
    // Fetch stats from API
  }, []);

  return (
    <Container maxWidth="lg" sx={{ mt: 4, mb: 4 }}>
      <Typography variant="h4" gutterBottom>NexHire Admin Dashboard</Typography>
      <Grid container spacing={3}>
        <Grid item xs={12} sm={6} md={3}>
          <StatCard title="Total Users" value={stats.totalUsers} icon="users" />
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <StatCard title="Active Jobs" value={stats.activeJobs} icon="briefcase" />
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <StatCard title="Applications" value={stats.totalApplications} icon="file-text" />
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <StatCard title="Revenue" value={`$${stats.revenue}`} icon="dollar-sign" />
        </Grid>
      </Grid>
    </Container>
  );
};

export default Dashboard;
