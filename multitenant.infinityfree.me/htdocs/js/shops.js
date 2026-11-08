document.addEventListener('DOMContentLoaded', () => {
    const shopsList = document.getElementById('shopsList');

    // This would eventually be a fetch() call to PHP
    const shops = [
        { name: "Speedy Repairs", owner: "John Doe", status: "Active", plan: "Pro", joined: "2024-01-15" },
        { name: "Fix-It Garage", owner: "Jane Smith", status: "Pending", plan: "Starter", joined: "2024-03-02" },
        { name: "Elite Autos", owner: "Mike Ross", status: "Active", plan: "Enterprise", joined: "2023-11-20" }
    ];

    function renderShops() {
        if (!shopsList) return;
        
        shopsList.innerHTML = '';
        shops.forEach(shop => {
            const tr = document.createElement('tr');
            tr.innerHTML = `
                <td style="font-weight: 600;">${shop.name}</td>
                <td>${shop.owner}</td>
                <td><span style="background: ${shop.status === 'Active' ? '#10b98122' : '#f59e0b22'}; color: ${shop.status === 'Active' ? '#10b981' : '#f59e0b'}; padding: 4px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 600;">${shop.status}</span></td>
                <td>${shop.plan}</td>
                <td>${shop.joined}</td>
            `;
            shopsList.appendChild(tr);
        });
    }

    renderShops();
});
