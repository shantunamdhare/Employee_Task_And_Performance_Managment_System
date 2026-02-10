// Basic Chart Logic using Chart.js (CDN)
document.addEventListener('DOMContentLoaded', function () {
    // Example: Performance Chart for Admin
    const ctx = document.getElementById('performanceChart');
    if (ctx) {
        new Chart(ctx, {
            type: 'line',
            data: {
                labels: ['Week 1', 'Week 2', 'Week 3', 'Week 4'],
                datasets: [{
                    label: 'Overall Completion %',
                    data: [65, 78, 82, 90],
                    borderColor: '#4e73df',
                    tension: 0.3,
                    fill: true,
                    backgroundColor: 'rgba(78, 115, 223, 0.05)'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false }
                }
            }
        });
    }

    // Example: Task Distribution Pie Chart
    const pieCtx = document.getElementById('taskPieChart');
    if (pieCtx) {
        new Chart(pieCtx, {
            type: 'doughnut',
            data: {
                labels: ['Done', 'Pending', 'In Progress'],
                datasets: [{
                    data: [55, 30, 15],
                    backgroundColor: ['#1cc88a', '#f6c23e', '#36b9cc'],
                    hoverOffset: 4
                }]
            },
            options: {
                cutout: '70%',
                plugins: {
                    legend: { position: 'bottom' }
                }
            }
        });
    }
});
