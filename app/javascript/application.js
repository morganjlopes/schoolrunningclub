// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import 'jquery'
import 'jquery_ujs'

$(document).on('turbo:load', function() {
  flatpickr('.datetime_picker', {
    enableTime: true,
    dateFormat: "Y-m-d H:i",
  });
})
