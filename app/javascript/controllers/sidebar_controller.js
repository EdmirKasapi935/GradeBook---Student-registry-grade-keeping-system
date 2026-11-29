import { Controller } from "@hotwired/stimulus"

// Opens/closes the AdminLTE sidebar. Written as a Stimulus controller so it
// keeps working after Turbo swaps pages (AdminLTE's own JS doesn't).
export default class extends Controller {
  toggle(event) {
    event.preventDefault()
    const body = document.body
    const isHidden =
      body.classList.contains("sidebar-collapse") ||
      (window.innerWidth < 992 && !body.classList.contains("sidebar-open"))

    body.classList.toggle("sidebar-open", isHidden)
    body.classList.toggle("sidebar-collapse", !isHidden)
  }
}
