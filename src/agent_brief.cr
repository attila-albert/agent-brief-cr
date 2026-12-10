# Write a six-line project brief before handing a task to an AI coding agent.
# Made by the team behind Ninja Builder: https://ninjabuilder.app
module AgentBrief
  VERSION = "0.1.0"

  struct Brief
    getter audience : String, job : String, done : Array(String),
      out_of_scope : Array(String), stack : String, report : String

    def initialize(@audience = "", @job = "", @done = [] of String,
                   @out_of_scope = [] of String, @stack = "", @report = "")
    end

    # Plain-language problems; empty when the brief is ready.
    def check : Array(String)
      problems = [] of String
      problems << "Say who will use it, in one sentence." if audience.strip.empty?
      problems << "Name the one thing version one must do." if job.strip.empty?
      problems << "The job tries to do several things; keep one." if job.downcase.includes?("and also")
      problems << "Give two to five 'done when' checks you can do yourself." unless (2..5).includes?(done.size)
      problems << "Say how the agent should report what changed." if report.strip.empty?
      problems
    end

    def render : String
      list = ->(items : Array(String)) { items.empty? ? "  - (none)\n" : items.map { |i| "  - #{i}\n" }.join }
      "**For:** #{audience}\n**Job:** #{job}\n**Done when:**\n#{list.call(done)}" \
      "**Out of scope:**\n#{list.call(out_of_scope)}**Stack:** #{stack}\n**Report:** #{report}\n"
    end
  end
end
