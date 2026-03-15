import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["bg"]

  connect() {
    this.onScroll = this.scroll.bind(this)
    window.addEventListener("scroll", this.onScroll, { passive: true })
  }

  disconnect() {
    window.removeEventListener("scroll", this.onScroll)
  }

  scroll() {
    if (!this.hasBgTarget) return

    requestAnimationFrame(() => {
      const rate = window.scrollY * 0.3
      this.bgTarget.style.transform = `translateY(${rate}px)`
    })
  }
}
