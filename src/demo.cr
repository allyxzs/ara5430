# Command-line demo for ARA 5430 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5430"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5430.summary(lang)
puts Ara5430.privacy_note(lang)
puts
puts "== Ideas =="
Ara5430::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5430.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5430.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5430.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5430::Task.new("venue", true), Ara5430::Task.new("cake")]
guests = [Ara5430::Guest.new("Ana", 1, true), Ara5430::Guest.new("Bob", 1)]
moments = [Ara5430::Moment.new("19:00", "arrival"), Ara5430::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5430.tasks_done(tasks)}/#{tasks.size} (#{Ara5430.progress(Ara5430.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5430.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5430.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5430.budget_share(195.5, guests.size)}"
puts Ara5430.retrospective(moments, lang)
puts Ara5430.welcome("Allyson", lang)
