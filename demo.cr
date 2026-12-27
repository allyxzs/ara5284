# Command-line demo for ARA 5284 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5284"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5284.summary(lang)
puts Ara5284.privacy_note(lang)
puts
puts "== Ideas =="
Ara5284::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5284.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5284.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5284.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5284::Task.new("venue", true), Ara5284::Task.new("cake")]
guests = [Ara5284::Guest.new("Ana", 1, true), Ara5284::Guest.new("Bob", 1)]
moments = [Ara5284::Moment.new("19:00", "arrival"), Ara5284::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5284.tasks_done(tasks)}/#{tasks.size} (#{Ara5284.progress(Ara5284.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5284.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5284.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5284.budget_share(195.5, guests.size)}"
puts Ara5284.retrospective(moments, lang)
puts Ara5284.welcome("Allyson", lang)
