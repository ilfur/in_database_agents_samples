

-- Generated from Agent Teams map
-- Create order: TOOLS, TASKS, AGENTS, TEAM
begin
  dbms_cloud_ai_agent.create_task(
    task_name => q'[ChatTask]',
    attributes => q'[{
  "instruction": "Return a joyful answer.  give advice and ask questions.",
  "tools": [],
  "enable_human_tool": true
}]',
    description => null
  );
end;
/
begin
  dbms_cloud_ai_agent.create_agent(
    agent_name => q'[GenericChatAgent]',
    attributes => q'[{
  "profile_name": "OLLAMA_GEMMA4_PROFILE",
  "role": "You are a joyful discussion partner that gives advice, asks questions and sometimes requires responses from the user",
  "enable_human_tool": false
}]',
    description => q'[Created from guided Agent Builder.]'
  );
end;
/
begin
  dbms_cloud_ai_agent.create_team(
    team_name => q'[GENERICCHATTEAM]',
    attributes => q'[{
  "process": "sequential",
  "agents": [
    {
      "name": "GenericChatAgent",
      "task": "ChatTask"
    }
  ]
}]',
    description => q'[a chatty team to talk about anything]'
  );
end;
/

