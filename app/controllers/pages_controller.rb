# frozen_string_literal: true

class PagesController < ApplicationController
  def home
    set_meta_tags(
      title: "LogiLag | Logistik, SAP & KI-Automatisierung",
      description: "LogiLag verbindet Logistik, Lagerlogistik, Materialwirtschaft und SAP mit KI-gestützter Prozessoptimierung. Messbare Ergebnisse für den Mittelstand.",
      og: { title: "LogiLag — Logistik trifft KI", description: "Intelligente Prozessautomatisierung für Logistik, Lager und SAP.", type: "website", locale: "de_DE" }
    )
  end

  def about
    set_meta_tags(
      title: "Über uns | LogiLag",
      description: "Erfahren Sie mehr über LogiLag — fachliches Prozessverständnis verbunden mit technologischer Umsetzungskompetenz in Logistik, SAP und KI."
    )
  end

  def services
    set_meta_tags(
      title: "Leistungen | LogiLag",
      description: "Prozessanalyse, SAP-Optimierung, KI-gestützte Bestandsplanung, Automatisierung — unsere Leistungen für effizientere Logistik und Materialwirtschaft."
    )
  end

  def benefits
    set_meta_tags(
      title: "Mehrwert | LogiLag",
      description: "Kosten senken, Bestände optimieren, Fehler reduzieren — der messbare Mehrwert unserer Logistik- und KI-Lösungen."
    )
  end

  def audiences
    set_meta_tags(
      title: "Zielgruppen | LogiLag",
      description: "Mittelstand, Produktion, Großhandel, E-Commerce, Logistikdienstleister — für wen unsere SAP- und KI-Lösungen besonders relevant sind."
    )
  end

  def process_steps
    set_meta_tags(
      title: "Vorgehensweise | LogiLag",
      description: "Von der Prozessanalyse über das Pilotprojekt bis zur skalierbaren Umsetzung — unser bewährter 6-Schritte-Ansatz."
    )
  end

  def why
    set_meta_tags(
      title: "Warum dieser Ansatz | LogiLag",
      description: "Warum die Verbindung von Logistik, SAP und KI heute ein strategischer Wettbewerbsvorteil ist."
    )
  end

  def impressum; end

  def datenschutz; end
end
