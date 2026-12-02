from litellm.integrations.custom_logger import CustomLogger


class ForceMaxTokens(CustomLogger):
    async def async_pre_call_hook(
        self, user_api_key_dict, cache, data, call_type
    ):
        if (
            data.get("model") == "myfavoriteLLM"
            and call_type in {"completion", "text_completion"}
        ):
            data["max_tokens"] = 8192
        return data


force_max_tokens = ForceMaxTokens()
