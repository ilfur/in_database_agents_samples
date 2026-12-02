-- dont forget to create the OLLAMA_GEMMA4_PROFILE first
-- and perhaps some credentials too, used in the profile.
-- AND allow access to the litellm provider through a database ACL

BEGIN
      DBMS_NETWORK_ACL_ADMIN.APPEND_HOST_ACE(
        host => 'litellm.xxx.yyy.zzz',
        ace  => xs$ace_type(privilege_list => xs$name_list('http'),
                    principal_name => 'CHANGEME',
                    principal_type => xs_acl.ptype_db)
       );
END;
/
 
 BEGIN
  DBMS_CLOUD.CREATE_CREDENTIAL(
    credential_name => 'LITELLM_CRED',
    username => 'Bearer',
    password => 'THESECRETKEY' );
 END;
/
  
BEGIN
  DBMS_CLOUD_AI.CREATE_PROFILE(
    profile_name => 'OLLAMA_GEMMA4_PROFILE',
    attributes   => '{
      "provider": "openai",
      "model": "myfavoriteLLM",
      "provider_endpoint": "https://litellm.xxx.yyy.zzz"
      "credential_name": "LITELLM_CRED",
      "temperature": "0.1",
      "max_tokens": "16384",
      "conversation": "true",
      "object_list": [{"owner": "SALES", "name": "ORDERS"}]
    }'
  );
END;
/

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

