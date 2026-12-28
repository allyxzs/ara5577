# Command-line demo for ARA 5577 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5577"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5577.summary(lang)
puts Ara5577.privacy_note(lang)
puts
puts "== Ideas =="
Ara5577::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5577.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5577.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5577.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5577::Task.new("venue", true), Ara5577::Task.new("cake")]
guests = [Ara5577::Guest.new("Ana", 1, true), Ara5577::Guest.new("Bob", 1)]
moments = [Ara5577::Moment.new("19:00", "arrival"), Ara5577::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5577.tasks_done(tasks)}/#{tasks.size} (#{Ara5577.progress(Ara5577.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5577.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5577.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5577.budget_share(195.5, guests.size)}"
puts Ara5577.retrospective(moments, lang)
puts Ara5577.welcome("Allyson", lang)
