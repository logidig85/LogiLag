import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["output"]
  static values = { text: String, speed: { type: Number, default: 60 } }

  connect() {
    this.index = 0
    this.type()
  }

  type() {
    if (this.index < this.textValue.length) {
      this.outputTarget.textContent = this.textValue.substring(0, this.index + 1)
      this.index++
      this.timeout = setTimeout(() => this.type(), this.speedValue)
    } else {
      setTimeout(() => {
        this.outputTarget.classList.remove("typewriter-cursor")
      }, 1500)
    }
  }

  disconnect() {
    if (this.timeout) {
      clearTimeout(this.timeout)
    }
  }
}
