# Command-line demo for ARA 4148 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4148"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4148.summary(lang)
puts Ara4148.privacy_note(lang)
puts
puts "== Ideas =="
Ara4148::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4148.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4148.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4148.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4148::Task.new("venue", true), Ara4148::Task.new("cake")]
guests = [Ara4148::Guest.new("Ana", 1, true), Ara4148::Guest.new("Bob", 1)]
moments = [Ara4148::Moment.new("19:00", "arrival"), Ara4148::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4148.tasks_done(tasks)}/#{tasks.size} (#{Ara4148.progress(Ara4148.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4148.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4148.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4148.budget_share(195.5, guests.size)}"
puts Ara4148.retrospective(moments, lang)
puts Ara4148.welcome("Allyson", lang)
