const cds = require('@sap/cds');

module.exports = cds.service.impl(async function() {
    const bupa = await cds.connect.to('API_BUSINESS_PARTNER');

    this.on('READ', 'BusinessPartners', async req => {
        console.log("\n=== SENIOR DEV DEBUG INFO ===");
        console.log("1. Base URL Configured:", bupa.options.credentials.url);
        console.log("2. Target Entity:", req.target.name);
        
        // Strip count and empty records
        delete req.query.SELECT.count;
        req.query.where("LastName <> '' and FirstName <> ''");

        try {
            return await bupa.run(req.query);
        } catch (error) {
            console.error("=== REMOTE REQUEST FAILED ===");
            console.error("Error Message:", error.message);
            // This will print the actual Axios request URL that threw the 404
            if (error.request && error.request.path) {
                console.error("Exact Path Requested:", error.request.path);
            }
            throw error;
        }
    });
});