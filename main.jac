walker generate_company_post {
    has company_info;
    has post;

    can init {
        # Step 1: Ask user for company info
        company_info = input("Please describe your company in 3–5 sentences:\n");

        # Step 2: Call the LLM (MTLLM)
        post = llm_call("""
        You are a marketing copywriter. Based on the following company description:
        {company_info}

        Write a professional LinkedIn post that introduces the company 
        to potential customers. Keep it under 150 words and use a friendly tone.
        """);

        # Step 3: Output the generated post
        std.out("\nHere’s your LinkedIn post:\n");
        std.out(post);
    }
}
