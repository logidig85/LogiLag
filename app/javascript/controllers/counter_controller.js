import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["number", "suffix"]
  static values = { target: Number, suffix: { type: String, default: "" }, duration: { type: Number, default: 2000 } }

  connect() {
    this.hasAnimated = false

    this.observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting && !this.hasAnimated) {
            this.hasAnimated = true
            this.animate()
            this.observer.unobserve(entry.target)
          }
        })
      },
      { threshold: 0.3 }
    )

    this.observer.observe(this.element)
  }

  disconnect() {
    if (this.observer) {
      this.observer.disconnect()
    }
  }

  animate() {
    const target = this.targetValue
    const duration = this.durationValue
    const start = performance.now()

    const step = (timestamp) => {
      const progress = Math.min((timestamp - start) / duration, 1)
      const eased = 1 - Math.pow(1 - progress, 3)
      const current = Math.floor(eased * target)

      this.numberTarget.textContent = current
      if (this.hasSuffixTarget) {
        this.suffixTarget.textContent = progress > 0.1 ? this.suffixValue : ""
      }

      if (progress < 1) {
        requestAnimationFrame(step)
      } else {
        this.numberTarget.textContent = target
        if (this.hasSuffixTarget) {
          this.suffixTarget.textContent = this.suffixValue
        }
      }
    }

    requestAnimationFrame(step)
  }
}
