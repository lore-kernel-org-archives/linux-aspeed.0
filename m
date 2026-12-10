Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCAE606A31A
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=G7RVYIaj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlY1J0y1sz30VM;
	Fri, 11 Dec 2026 00:08:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796908116;
	cv=none; b=ODzTh7z72TO9uwc42MW5Z6hoNeVqkaiyAKDX9i3LflSGLqi4UodE/rJyDa1L3wXm3VH/9P8utBRzHHD8xa8yaSEHr7SL5ZlCqg5wWoVkBilMq0zVunG+SGz5qTUVY4ZRntDA5oEdYYIb3J5egwFKDsLizKyrHuHS6XgEQngafJaASJ/dkpYIeEd+3b90cPR5yTv3xYMLJqPT9VgYPzOal92viipK83YgYFMZ03VtD0RNih/lLcd/lpSBU0KRbKOYd0/fPBEO864aDgwgLV2hJbCG387K2oScHYZVTKY1Yd6haHiP9oW0bwc47Y9jKX7sqohxcyHr58zokJyA/NWFgA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796908116; c=relaxed/relaxed;
	bh=+tpL1Wdo13nOuX3lvl4sn6gsffxn6a+f/kgKuham5bE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=JLDOo41aN9G0ITPoRLB3ZspEXepZEF2Pwwz7CjEWQtyJBQYJh+kRbc9vzk+AXA3XNBMp5WZF+s0bgYFCZ3qWZApoKgs2dDYmc9yIjptHBMSdnJVAH/f/Q1f8ZymQklUXptkhou9UP7PMH3MTVdyN86UAqiBrScVzSK9oW8RPWWrkxBGwQzx8t2jDyk21h7EEqgVW2gr6BO7aXV+LBJUBda42CZxBtdVCftmlN8kyNYR81GEXJpfpmhh56wXwyHeY8RZ117ZM17q29m6agj0Hcw/ToxjZup2BjyA0M5hrdEuqhfZAcY7QCOEbht+eRLZSjaeCO2H+ZhPxV4wEzYAgaQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=G7RVYIaj; dkim-atps=neutral; spf=pass (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=G7RVYIaj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mail.sdu.edu.cn (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlY1D2q55z2yXj
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 00:08:29 +1100 (AEDT)
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7077226a0;
	Thu, 10 Dec 2026 21:08:21 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ryan_chen@aspeedtech.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: billy_tsai@aspeedtech.com,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 0/2] clk: aspeed: Manage AST2700 gate and divider clocks
Date: Thu, 10 Dec 2026 21:08:18 +0800
Message-ID: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26011ade103a1kunm81d65da99476e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTR1IVk1CHk9CH0NLTE5IQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=G7RVYIaj9hm8pjuiNxLhKCdHS0509MDS5/xCBy9068KRteFqRI4YZmJhDse18ow9l0kLcABW24pckRjUi/YGwHC6iDS2yMYud3WrepVmJdSNBxncseF09k4J2aaTiUYZTJJwLyQn/JWVU+IGn1lD0PfoVwjoU0S+AGHR3Ju2F9o=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=+tpL1Wdo13nOuX3lvl4sn6gsffxn6a+f/kgKuham5bE=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a managed table divider helper that accepts a parent clk_hw, then
use it alongside managed gate registration in the AST2700 driver.

Changes in v2:
  - Split the new helper out of the driver patch (Brian Masney).
  - Align the macro arguments and continuation backslashes.
  - Link to v1: https://lore.kernel.org/r/20261130-7242f82796-u04-0@mail.sdu.edu.cn

Guangshuo Li (2):
  clk: Add devm_clk_hw_register_divider_table_parent_hw()
  clk: aspeed: Manage AST2700 gate and divider clocks

 drivers/clk/aspeed/clk-ast2700.c | 30 +++++++++++++-----------------
 include/linux/clk-provider.h     | 22 ++++++++++++++++++++++
 2 files changed, 35 insertions(+), 17 deletions(-)


base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c

