import Anthropic from "@anthropic-ai/sdk";
import {setGlobalOptions} from "firebase-functions";
import {onRequest} from "firebase-functions/https";

setGlobalOptions({maxInstances: 10});

const anthropic = new Anthropic({
  apiKey: process.env.CLAUDE_API_KEY,
});

export const claudeComplete = onRequest(
  {cors: true},
  async (req, res) => {
    if (req.method !== "POST") {
      res.status(405).json({error: "Method not allowed"});
      return;
    }

    const {systemPrompt, userPrompt} = req.body as {
      systemPrompt: string;
      userPrompt: string;
    };

    if (!systemPrompt || !userPrompt) {
      res.status(400).json({error: "systemPrompt and userPrompt are required"});
      return;
    }

    const message = await anthropic.messages.create({
      model: "claude-sonnet-4-6",
      max_tokens: 4096,
      system: systemPrompt,
      messages: [{role: "user", content: userPrompt}],
    });

    const content = message.content[0];
    if (content.type !== "text") {
      res.status(500).json({error: "Unexpected response type"});
      return;
    }

    res.json({content: content.text});
  }
);
