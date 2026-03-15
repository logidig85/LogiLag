import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.onScroll = this.scroll.bind(this)
    window.addEventListener("scroll", this.onScroll, { passive: true })
    this.scroll()
  }

  disconnect() {
    window.removeEventListener("scroll", this.onScroll)
  }

  scroll() {
    requestAnimationFrame(() => {
      if (window.scrollY > 80) {
        this.element.classList.add("bg-primary/98", "shadow-lg", "shadow-secondary/5")
        this.element.classList.remove("bg-primary/80")
      } else {
        this.element.classList.remove("bg-primary/98", "shadow-lg", "shadow-secondary/5")
        this.element.classList.add("bg-primary/80")
      }
    })
  }
}
