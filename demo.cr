# Command-line demo for ARA 4038 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4038"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4038.summary(lang)
puts Ara4038.privacy_note(lang)
puts
puts "== Ideas =="
Ara4038::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4038.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4038.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4038.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4038::Task.new("venue", true), Ara4038::Task.new("cake")]
guests = [Ara4038::Guest.new("Ana", 1, true), Ara4038::Guest.new("Bob", 1)]
moments = [Ara4038::Moment.new("19:00", "arrival"), Ara4038::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4038.tasks_done(tasks)}/#{tasks.size} (#{Ara4038.progress(Ara4038.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4038.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4038.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4038.budget_share(195.5, guests.size)}"
puts Ara4038.retrospective(moments, lang)
puts Ara4038.welcome("Allyson", lang)
