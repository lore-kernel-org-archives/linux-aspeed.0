Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6283C606A31D
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TO4Mb+qe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlY1J187gz30VT;
	Fri, 11 Dec 2026 00:08:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796908116;
	cv=none; b=HKmCHZPLNbO627pib1nUHm9o8hmhJVoHjEd4E6/VSFoMGAzoYPou2ItKOgy9pnyXKIdR089ZzDNeRNb0w8F2oAgxvIyxFhEuTsF6ymA6rkG7tlLQF4ihSCfob9NVuftvzpH/gkTZ6cV5oONxgNPJoPz9SemZBY/u3Cs40KRfAJRiBD2/zJ39jOA6ejYIcNbMjQrwbXK6C7zVjBsuE8b6Zf85ZqbaltoBd/ZfYVzDka3CV0JzL9BzmYotCvMAo5Y6Q2oiKDFX1vFnn7WmcGyqmOU1uJcNm5nrP2/+G6lQqNZZjki48yrHRnlwSXm3PGuLefSaRiYIPYbjVu0DK3mUnw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796908116; c=relaxed/relaxed;
	bh=tF6ejqCKEbWtfRaLl/+VvVjKT5Old9f8TLY7RoUB7ug=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Q4+pcYcWub2yOV1iWqt5XmV4Z4W3Fk2E9L9JBbqbh+2xrWWFEOCq2E8QJ4m0IJ7A37BB9e47GZ/c1H/S3RvU9/Y0reajyiI/XRBgapHNPGLpzgUjSjhrZGtJEJK08ZIrAwuDKoyoh4+Rdn0tTrwrJjhHB8WMxlT9t2xT1YQAYz3Yb0bSZt2DmkF8/KEzMlz0eqDE8nUSrFI45QRs5Bg+jwgMhuf5X0cL+DXmO37NLluB9w9H6XS21h44wrdSAGQPCbmpU+IpNxeWg6SmHBjrivnljyZ4b1R5SGLEVv2Wq7SALtjYSuul6O1Maafbjy7qciHu8RRzgLJL8GH9aCq84A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TO4Mb+qe; dkim-atps=neutral; spf=pass (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TO4Mb+qe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mail.sdu.edu.cn (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlY1D2xd5z30VL
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 00:08:29 +1100 (AEDT)
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70772220c;
	Thu, 10 Dec 2026 21:08:22 +0800 (GMT+08:00)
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
Subject: [PATCH v2 1/2] clk: Add devm_clk_hw_register_divider_table_parent_hw()
Date: Thu, 10 Dec 2026 21:08:19 +0800
Message-ID: <20261210130820.210112-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26011b3ab03a1kunm81d65da994776
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTksZVh4YSENJSEhKGB8ZQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TO4Mb+qeA+07PcGH1Bd7arjuEQ0MfsEfSDN5+LAYh+ELbyf6wsxLlYPFxwu9OSDOmZH8NQUhVliF8laeM9EtlbhUt3a0TGeb866AOpYqO2Ies+llT014dW3bMTl45rp2w++slnmlIpGEgm+yQfXPZkJBY5+mDuvmNRHfL1k9TTs=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=tF6ejqCKEbWtfRaLl/+VvVjKT5Old9f8TLY7RoUB7ug=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The managed table divider helper takes a parent name. Add a variant
that takes a parent clk_hw so drivers such as the AST2700 clock
driver can use managed registration without looking up a name.

Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 include/linux/clk-provider.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index c2b80cb3ab0b..f2c1456419b9 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -1032,6 +1032,28 @@ struct clk *clk_register_divider_table(struct device *dev, const char *name,
 				       (width), (clk_divider_flags), (table), \
 				       (lock))
 
+/**
+ * devm_clk_hw_register_divider_table_parent_hw - register a managed divider
+ * clock with a divider table and a parent clk_hw
+ * @dev: device registering this clock
+ * @name: name of this clock
+ * @parent_hw: pointer to parent clk
+ * @flags: framework-specific flags
+ * @reg: register address to adjust divider
+ * @shift: number of bits to shift the bitfield
+ * @width: width of the bitfield
+ * @clk_divider_flags: divider-specific flags for this clock
+ * @table: array of divider/value pairs ending with a div set to 0
+ * @lock: shared register lock for this clock
+ */
+#define devm_clk_hw_register_divider_table_parent_hw(dev, name, parent_hw, flags, \
+						     reg, shift, width,		  \
+						     clk_divider_flags, table,	  \
+						     lock)			  \
+	__devm_clk_hw_register_divider((dev), NULL, (name), NULL, (parent_hw),	  \
+				       NULL, (flags), (reg), (shift), (width),	  \
+				       (clk_divider_flags), (table), (lock))
+
 void clk_unregister_divider(struct clk *clk);
 void clk_hw_unregister_divider(struct clk_hw *hw);
 

