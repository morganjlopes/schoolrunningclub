// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

document.addEventListener('DOMContentLoaded', function() {
  flatpickr('.datetime_picker', {
    enableTime: true,
    dateFormat: "Y-m-d H:i",
  });
})
