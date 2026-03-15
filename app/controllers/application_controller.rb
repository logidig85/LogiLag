# frozen_string_literal: true

class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  before_action :set_default_meta_tags

  private

  def set_default_meta_tags
    set_meta_tags(
      site: "LogiLag",
      separator: "|",
      description: "LogiLag verbindet Logistik, Lagerlogistik, Materialwirtschaft und SAP mit KI-gestützter Prozessoptimierung und intelligenter Automatisierung.",
      keywords: "Logistik, Lagerlogistik, Materialwirtschaft, SAP, KI, Prozessoptimierung, Automatisierung, Bestandsoptimierung, Disposition",
      og: {
        site_name: "LogiLag",
        type: "website",
        locale: "de_DE"
      }
    )
  end
end
