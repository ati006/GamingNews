workspace "GamingNews" "C4 Context Diagram" {

    model {
        publisher = person "Publisher" "Writes and publishes gaming articles"
        reader = person "Reader" "Reads articles, comments, and subscribes"

        emailSystem = softwareSystem "Email System" "Sends newsletters to subscribers" "External"

        gamingNews = softwareSystem "GamingNews" "Gaming news platform" {
        }

        publisher -> gamingNews "Writes and publishes articles"
        reader -> gamingNews "Reads articles, comments, subscribes"
        gamingNews -> emailSystem "Sends newsletters via"
    }

    views {
        systemContext gamingNews "Context" {
            include *
            autoLayout
        }

        styles {
            element "Person" {
                shape Person
                background #1D9E75
                color #ffffff
            }
            element "Software System" {
                background #534AB7
                color #ffffff
            }
            element "External" {
                background #888780
                color #ffffff
            }
        }
    }
}