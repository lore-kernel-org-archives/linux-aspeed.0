Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7792606A33E
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 17:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5kgzbcw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmGDz58Srz2yVF;
	Sat, 12 Dec 2026 04:06:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797008771;
	cv=none; b=Whg+tMR17hWQXVeM/q4OGgLhTbDmhUEnBlrODkZxdmVUlFTgzPKY3Z1qw0FLHDaOqW47yS80IDgxWnIbenLdUYMTHxX7VW0IFNYDjyHKE6TqvvnGRRVBhKH5e5Fv7HZz9scqEp+Cv1i/wEuvWGWfi8oj9uwMMSm72hqKlp+UaRu0ptiybrWjy3vIGw8txCpR0hg6PSUtqkxde4tqibUSPO88fUHrwxZIYpGDnqasA6o1tjBAbwS+kedQcEF4JUSzJ2nWtynJLCkOG3tskp+jKp3vikhEPfpkUl+Ghb0noSwF8xwAjkrB5OvZVpYouCAaaOXumxwnAh/n+38uzecGBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797008771; c=relaxed/relaxed;
	bh=UdHcEWhM7z8oZ5SNJiLuxHqTV/Za+f1yPLqzHc4b83k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=D3aWuAQXfFccYcxVoCJCW7eWZIHHTpabeDqj4QqVe3vXQXohwm/3QqT9cHe1qv/9gqAUyxvkwhSztCTqwpvqTZQanrvIFrU4P7eZWsRAv0FPkBxbs2d6N+DOy33OAgTcftmsonEJF1CqDUCQ8qFaYEHhIQS9uQdHzEMdGHJUTar1wHk4LhDXaPu++LSaP8tqYkWhl5LniwZH9aVhLsKG5MoZVWRjSFxtg4NkqgUVL9aPUi+m4mto7eNZbDcPonn7YukehHJgVIZ0oHSOHiOPOlaaSnOTLEkmIwZnsrKMKUJ9iiXIEfm1rfPuqytHnHncHNI2LkwwJLV4IUz6oXi2eQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5kgzbcw; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=masneyb@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5kgzbcw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=masneyb@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmGDz077kz2xjv
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 04:06:10 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55EE641FE4;
	Fri, 11 Dec 2026 17:06:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214261F01563;
	Fri, 11 Dec 2026 17:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008769;
	bh=UdHcEWhM7z8oZ5SNJiLuxHqTV/Za+f1yPLqzHc4b83k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b5kgzbcw5dcrZjRiPUv/S69BdJCIYpHklIWwAzNHwTNv9zcXzpmAMPtC7zytEaNaq
	 11y4bTCiYNHB89I2mezlEkF+VqIA7TzkiPsZEZqrTY41LkhVIl6gWrBqVyhV6odHje
	 FtkzprznlId0Oy/eEnbg49VxhMp7N0v4K+B1cno1hRNmybsQQp9UpNkSD7b9KR3IiV
	 ivcWLkGs/JiaG7lki4K2XPRBHoAKBgyvsPDPdbwEVWxdYZchhbg5mOfoGI7Jo6oxS9
	 QCgQ0TSyzsiFiLMdwOBQb7LDZSPHvXv8J6FvxJL4rvG/THanN76/3UUBfTEWGPVZWP
	 3WX6BXBhhMXEw==
From: Brian Masney <masneyb@kernel.org>
To: ryan_chen@aspeedtech.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, joel@jms.id.au, andrew@codeconstruct.com.au, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: billy_tsai@aspeedtech.com, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 masneyb@kernel.org
In-Reply-To: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH v2 0/2] clk: aspeed: Manage AST2700 gate and divider
 clocks
Message-Id: <179700875965.65042.14222443851235471593.b4-ty@b4>
Date: Fri, 11 Dec 2026 12:05:59 -0500
X-Mailing-List: linux-aspeed@lists.ozlabs.org
List-Id: <linux-aspeed.lists.ozlabs.org>
List-Help: <mailto:linux-aspeed+help@lists.ozlabs.org>
List-Owner: <mailto:linux-aspeed+owner@lists.ozlabs.org>
List-Post: <mailto:linux-aspeed@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linux-aspeed/>,
  <https://lists.ozlabs.org/pipermail/linux-aspeed/>
List-Subscribe: <mailto:linux-aspeed+subscribe@lists.ozlabs.org>,
  <mailto:linux-aspeed+subscribe-digest@lists.ozlabs.org>,
  <mailto:linux-aspeed+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=822; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=ONVHHxWm0KPCuQhWW3TdT9kWTddZRZffTnJIcPSF8go=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJldKv4eZyT4n+WvPByPhWUpLLo6B0zlx3Rz03P/E/+X
 8C13NG5o5SFQYyLQVZMkWVJrlFBROoq23t3NFlg5rAygQxh4OIUgIl8UmRkeOaasDQ6yU7beZpX
 mfUz9omu8ksL+D6W7Fji9miBr+6bfob/IWcnrrSYdO3Mg9s5zy5svhol7D3r2s4ncpXvshqWye7
 4zQUA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 21:08:18 +0800, Guangshuo Li wrote:
> clk: aspeed: Manage AST2700 gate and divider clocks
> 
> Add a managed table divider helper that accepts a parent clk_hw, then
> use it alongside managed gate registration in the AST2700 driver.
> 
> Changes in v2:
>   - Split the new helper out of the driver patch (Brian Masney).
>   - Align the macro arguments and continuation backslashes.
>   - Link to v1: https://lore.kernel.org/r/20261130-7242f82796-u04-0@mail.sdu.edu.cn
> 
> [...]

Applied, thanks!

[1/2] clk: Add devm_clk_hw_register_divider_table_parent_hw()
      https://git.kernel.org/clk/linux/c/15928d56d8b6
[2/2] clk: aspeed: Manage AST2700 gate and divider clocks
      https://git.kernel.org/clk/linux/c/b94df43f0455

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


