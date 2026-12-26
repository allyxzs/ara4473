# Command-line demo for ARA 4473 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4473"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4473.summary(lang)
puts Ara4473.privacy_note(lang)
puts
puts "== Ideas =="
Ara4473::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4473.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4473.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4473.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4473::Task.new("venue", true), Ara4473::Task.new("cake")]
guests = [Ara4473::Guest.new("Ana", 1, true), Ara4473::Guest.new("Bob", 1)]
moments = [Ara4473::Moment.new("19:00", "arrival"), Ara4473::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4473.tasks_done(tasks)}/#{tasks.size} (#{Ara4473.progress(Ara4473.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4473.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4473.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4473.budget_share(195.5, guests.size)}"
puts Ara4473.retrospective(moments, lang)
puts Ara4473.welcome("Allyson", lang)
