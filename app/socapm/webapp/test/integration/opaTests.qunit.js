sap.ui.require(
    [
        'sap/fe/test/JourneyRunner',
        'sotest/socapm/test/integration/FirstJourney',
		'sotest/socapm/test/integration/pages/SalesorderList',
		'sotest/socapm/test/integration/pages/SalesorderObjectPage'
    ],
    function(JourneyRunner, opaJourney, SalesorderList, SalesorderObjectPage) {
        'use strict';
        var JourneyRunner = new JourneyRunner({
            // start index.html in web folder
            launchUrl: sap.ui.require.toUrl('sotest/socapm') + '/index.html'
        });

       
        JourneyRunner.run(
            {
                pages: { 
					onTheSalesorderList: SalesorderList,
					onTheSalesorderObjectPage: SalesorderObjectPage
                }
            },
            opaJourney.run
        );
    }
);