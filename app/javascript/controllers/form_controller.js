import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="form"
export default class extends Controller {
  connect() {
    console.log("Form Stimulus Controller Connected");
  }
  submit() {
    this.element.requestSubmit(); // Submits the form
  }
}
