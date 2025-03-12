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

  function disable_btn(button) {
    button.addClass('disabled');
    button.addClass('text-secondary btn-light');
    button.removeClass('btn-outline-primary');
    button.attr('disabled', true);
    button.text('Saved!');
    button.html('Saved!');
  }
  
  $('.ajax-button').on('ajax:success', function(event) {
    var button = $(this);
    disable_btn(button);
  });

  $('form').on('ajax:success', function(event) {
    var button = $('.ajax-button', this);
    disable_btn(button);
  });

  $(document).on('click', '.triggerRefresh', function() {
    location.reload();
  });
})

