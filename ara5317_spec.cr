require "spec"
require "../src/ara5317"

describe Ara5317 do
  it "identifies itself in three languages" do
    Ara5317.summary("en").should contain("ARA 5317")
    Ara5317.summary("pt").should contain("ARA 5317")
    Ara5317.summary("es").should contain("ARA 5317")
  end

  it "has ideas in EN, PT and ES" do
    Ara5317::IDEAS.size.should eq(4)
    Ara5317::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5317.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5317::Task.new("a", true), Ara5317::Task.new("b")]
    Ara5317.tasks_done(tasks).should eq(1)
    guests = [Ara5317::Guest.new("Ana", 1, true), Ara5317::Guest.new("Bob", 2)]
    Ara5317.confirmed_count(guests).should eq(1)
    Ara5317.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5317.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5317::Moment.new("20:00", "toast"), Ara5317::Moment.new("19:00", "arrival")]
    Ara5317.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5317.search_ideas("", "en").size.should eq(4)
    Ara5317.privacy_note("en").should contain("device")
    Ara5317.privacy_note("pt").should contain("aparelho")
    Ara5317.privacy_note("es").should contain("dispositivo")
  end
end
