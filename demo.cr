# Command-line demo for ARA 5552 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5552"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5552.summary(lang)
puts Ara5552.privacy_note(lang)
puts
puts "== Ideas =="
Ara5552::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5552.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5552.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5552.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5552::Task.new("venue", true), Ara5552::Task.new("cake")]
guests = [Ara5552::Guest.new("Ana", 1, true), Ara5552::Guest.new("Bob", 1)]
moments = [Ara5552::Moment.new("19:00", "arrival"), Ara5552::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5552.tasks_done(tasks)}/#{tasks.size} (#{Ara5552.progress(Ara5552.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5552.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5552.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5552.budget_share(195.5, guests.size)}"
puts Ara5552.retrospective(moments, lang)
puts Ara5552.welcome("Allyson", lang)
