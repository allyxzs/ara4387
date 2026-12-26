# Command-line demo for ARA 4387 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4387"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4387.summary(lang)
puts Ara4387.privacy_note(lang)
puts
puts "== Ideas =="
Ara4387::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4387.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4387.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4387.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4387::Task.new("venue", true), Ara4387::Task.new("cake")]
guests = [Ara4387::Guest.new("Ana", 1, true), Ara4387::Guest.new("Bob", 1)]
moments = [Ara4387::Moment.new("19:00", "arrival"), Ara4387::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4387.tasks_done(tasks)}/#{tasks.size} (#{Ara4387.progress(Ara4387.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4387.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4387.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4387.budget_share(195.5, guests.size)}"
puts Ara4387.retrospective(moments, lang)
puts Ara4387.welcome("Allyson", lang)
