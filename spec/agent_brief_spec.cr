require "spec"
require "../src/agent_brief"

describe AgentBrief::Brief do
  it "flags an empty brief" do
    AgentBrief::Brief.new.check.empty?.should be_false
  end
end
