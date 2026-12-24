Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9F1606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7M4OaPN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8K64jv9z30Vm;
	Sat, 26 Dec 2026 15:10:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798112493;
	cv=none; b=Ma9T4PiCCfGgLUnQes7U3mbBroQSXIQZBXClkOoNMqibsZr4x+mYY15AbYDT7jfRsrWyqEQsUxOEJbaaPRSXE419stV6+YlxCuCD+6z/tcddQq27KN6dWORdCRaKLOuSVS/pu13AZ3ZJRFEN3Ep+ZwPOE3H8eVZXN/1uJWp5CtAgjdyNSDUUcqXsJExdP5b6snH9aq/hqmBShpRTGjzEShd3VdjMYb1FnHD9VkfSALJUN0SRMZmOp5mfsqg5g0XIIOnTB31OZT0ROwi6x2wUX0MVompRqSEyXSh1UqhysEn0io9L2M64Th+aSFkHZkdmB0vEhBH0aKP2Jo/BIfmu/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798112493; c=relaxed/relaxed;
	bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
	h=Subject:From:To:Cc:Date:Message-ID; b=XIZoqb+pu3J/YDiSTBS3Y0SPNmXlimaVv96fniBnnEK1Cq7PRCIaC0blsAcRo3xOKI4s7t9pH/PtfKoKXikAIfTuD0dozdaoIGEpLCNvkHJP/NSO3vnEUJ6c/0cqLJCSL/8+YLeuZaQq2ozKcsdjK3dYFxPk8qTtiaN0MQm5wxPtu6oLh8tNBSH3HcuHuX0an1dK0onvRHQOAllWYudda4OxHS1i9gavFYVI+OLCqE6Zxp6itR+877z9qXqYL7q9A9EcrqHpvTTFOWXMiKdQsPeaawQLH4uHORqf5ZVYzh5ObBaVLdzAUlS8XoDmfestnXmEr/v80Yay7M+Y+Npk1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7M4OaPN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=alexguo1023@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7M4OaPN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=alexguo1023@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com [IPv6:2607:f8b0:4864:20::1029])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw6QP22LFz2yhY
	for <linux-aspeed@lists.ozlabs.org>; Thu, 24 Dec 2026 22:41:32 +1100 (AEDT)
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1338079a91.0
        for <linux-aspeed@lists.ozlabs.org>; Thu, 24 Dec 2026 03:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112490; x=1798717290; darn=lists.ozlabs.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=w7M4OaPNoUSHkFirYfmXKevGYAERqTd/KtUBmiQB7dOIPTZ3vFJSD4OP/ghOsax9y6
         a1MXLUQ3dHJYxE9iH32GMXAtg0KpcQ+3HSvgBJwHHORn7OQGtK8alPTAulLAr9LwOuzJ
         lYOjXtzVk8iNBUhgEkil2gma2OSDEntg51iWsJIjzwUEfWFb63YogmKOlDFIi67baNOr
         lrYjJW9nBq1tldjvwxEeqUn785b/chU5JV39HSAazGmC5xG1EyOwHrCqySuW3WGAuKM+
         n6FdIuOI6VJFr+xbhLml4O6yOy/vzoxteWTtIrR+T1ID4twgHYgfVpBhnSvW78pdOXxA
         P1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112490; x=1798717290;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=NyRd+twBCgplElqZbTVGT/gUmi6liAr746vVsIFQQtb4T7yavfVTVJQ9OK9+OMduRp
         V02FbSODvdS7ZY9uD6r3u2ToEKgqDtB9bE3aE6BByAzCgqaXBHOTFSSdbQ4dxgihAf+M
         n4kzFk/mfroh500MPRFfgAZki0WcNwEoDRRx4k06uUjO/zL3ZwiBQu5IucOqNkcXMKnH
         ZqChH/dVi8A6G/sDEfZBlMIoLzVM+d4K7SWS0KY2uubjbByn6sUBicUUPJnUj+41al2q
         n96axMdcKJSA741qSestlAGKxAXQcHqjtx58Dmtp/A68+AO0HOw2TdYYYemAmEEt/hom
         mSqA==
X-Gm-Message-State: AB4q+uFwcITzNxKBK6ZYRBPvOnE2VsxLyRdYNralGz6dANkyF5EYxtBK
	0yrnyboFvw7WqXh5w/rdjgDS1N2Nc5Pv1B6FCHe4PtZEcGYYryW2xCrR
X-Gm-Gg: AZFdTZfvjneCHP4PoxzLdW871IXGFSZKNEmeHRrxgUc4Z/pKTC/K+Dxvx/DDz4Uho4t
	cZTGe8LSZefVd0iiAHdRTuyQU6mcb9+XoaYZzM865LnRKjPkd5L+A+GfoC/A3frYE3EfkDVc5ja
	kTMsSQed3ROYKkL1bM4xU6hEBwqs1yNR1s6uywil6AdlDEkk8w5TTRig/7CmsM6OyWNA4ZxJkUC
	GvjcHkl0yYLek/0pdb/PF8JJ5yo+J0xavJAcKulF5uaKYF4oCd5Nz/Kg8nv5aZ7Ku1ilsuWRuwF
	Xvf3N2iSXG/kgAd3MX5Wg58xhHj3ihFTofloQCQhxZBZ8vFSGq2enHEI+S1kewFqchdYsgj5SRi
	xdFKoiJ5Nz5nYvqoclES1Fi5bYV08rObhXQFSIfnxjoam0vww3Qbdc7n/2X5iIuZC4+DCWE9jei
	1OT7WIVNiilAGjr3zPvUgKIUc9LOLjwSm1KpUNysz++K+BUpx60jkYV+iLyuDUJvBi2N1HRK7zR
	TXEXsqY0t7F/lFnbEfPks6PFaLhH6pk5+dSTL1RxqgaLjUH0Jt3ritD9a8+7jVbu/cLTNHhh4aA
	qdzcjK/fQdh/wIkr2nCst8iEIh+wxTgU6tdFTIBXqAel/NltQFrrteRlgs01Iw==
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id 98e67ed59e1d1-3bbbb48d10fmr7318212a91.27.1798112489946;
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm10151791a91.2.2026.12.24.03.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Subject: [PATCH] pinctrl: aspeed: g5: Fix device node leak in
 aspeed_g5_acquire_regmap()
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Linus Walleij <linusw@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-aspeed@lists.ozlabs.org, openbmc@lists.ozlabs.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:41:24 +0000
Message-ID: <179811248406.3895808.14618665885184965502@gmail.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

In the ASPEED_IP_LPC branch of aspeed_g5_acquire_regmap(), np is obtained
with of_parse_phandle(), which takes a reference on the node. When the
parent of np is not compatible with "aspeed,ast2500-lpc-v2", the function
returns -ENODEV without dropping that reference. The of_node_put() further
down is only reached when the check passes.

This happens when the device tree places the LPC host controller node
under a parent that is not an AST2500 LPC v2 node, for example an old or
wrong device tree. Every attempt to acquire the LPC regmap then leaks one
node reference.

Drop the reference before returning on the mismatch, as the GFX branch of
the same function already does for its node.

Fixes: eaffd32bea0c ("pinctrl: aspeed-g5: Adapt to new LPC device tree layout")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
      353353309b0f pinctrl: single: fix refcount leak in pcs_add_gpio_func()  (of_node_put() added on an early-return path after of_parse_phandle())
      e825c79ef914 pinctrl: renesas: rzt2h: Fix device node leak in rzt2h_gpio_register()  (same missing of_node_put() after a phandle lookup)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
index b0cba0f3e17e..9fe328c2e121 100644
--- a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
+++ b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
@@ -2652,8 +2652,10 @@ static struct regmap *aspeed_g5_acquire_regmap(struct aspeed_pinmux_data *ctx,
 		np = of_parse_phandle(ctx->dev->of_node,
 					"aspeed,external-nodes", 1);
 		if (np) {
-			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2"))
+			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2")) {
+				of_node_put(np);
 				return ERR_PTR(-ENODEV);
+			}
 
 			map = syscon_node_to_regmap(np->parent);
 			of_node_put(np);
-- 
2.43.0


