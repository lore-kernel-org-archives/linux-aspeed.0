Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DB2606A31F
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 01:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Wck0yaA/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjPF717bsz2xSN;
	Mon, 07 Dec 2026 12:11:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796350852;
	cv=none; b=SQiSj9N4agcY208QGNuEVjVhnp7HmITaFai76iXFoh0z8CVwd9QeKp77WPJD6hYjNAGV2gf9ucd+C5C8CiZtRNmUT2ns8Qkj/tZuTQkGIqPfS0N1EE7Jrkft0exSV9Yn8ENrRufS0CyPx37Om4t/3Ay/WlIljpW+YoMnIe7Py5BbGYSEltM+4SZMaBX42mf9VaoKiK6itGQPOr/6tMFqlRss8JBAauhUtEddwh/4LiI6dzGjuKW/NpdWwQyMhoOgY2RVfLkHeMPfJTvJgO8ZOwSlVUAcHKRjrtTov39gZ2u/1Qub3TvT5ko8IM1A4ollV5WzqGDlFZYBSwPOXpomOw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796350852; c=relaxed/relaxed;
	bh=l3xxJT3227cUJ9vk3u2v6H0gsUKNNcf1I0YXjOYX7Kk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=aRr4+ea4ZnvHQknzcIih+kFSYg4yy+MuJ9mZBYviGQ7WTNmav6f8dKNHp5OfjJYObP6wyMn/blMjgo7F/16HxbA3pVhut/wculXq7wdUE/K/WXyTGCUz/IyJDZmVQ2kN9a7vdny1jPdSt9fM1vY9hbcq7I8iaO+lQL4w7UPj2x+YmspyTqXr9RthdHIpFponAFDpZ/xo4z4MWq+2999u5Um/7JP3cHpmlAF+8kVqBrnUBW/oIdmEA5WkRjf79urOTzI3jJcPDqeBujXI+du4dFUT7z5cDBMceWxOJOV5MhaLwf0WU2TYXF9Cv9lECfMYi4NFnmWrWxJQtJJURSw4yA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Wck0yaA/; dkim-atps=neutral; spf=pass (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Wck0yaA/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 410 seconds by postgrey-1.37 at boromir; Fri, 04 Dec 2026 13:20:50 AEDT
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgZwf26jyz2xmV
	for <linux-aspeed@lists.ozlabs.org>; Fri, 04 Dec 2026 13:20:49 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l3
	xxJT3227cUJ9vk3u2v6H0gsUKNNcf1I0YXjOYX7Kk=; b=Wck0yaA/oLdWuAu1d/
	23LHIKCsAGmbFY+Fe2/oUxqaWSFGs+SvIEE8BIpwo+VKFFKLz0CoBAQzq+TVvb8b
	s+ZKbA685KYFlVM/z0pYnocLO4/RRSBUcDthdox3ddWnNjCr1WT3J/he4pLEie8p
	oB5tB4I55NepqiJql620OqNXg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCnrxOfIRJrHi7rMA--.54130S2;
	Fri, 04 Dec 2026 10:12:48 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Subject: [PATCH] crypto: aspeed - fix debug Kconfig guard in aspeed-hace-crypto.c
Date: Fri,  4 Dec 2026 10:12:45 +0800
Message-ID: <179635036578.74470.16637355587084242712@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wCnrxOfIRJrHi7rMA--.54130S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw1fuw4fGFyrAw4rAF1xGrg_yoW8WryDpa
	yrtFWkJrW5JwsIk34vyFyFgF9Yga9IkFWagFWxJ3WUXFy3Aw4ktr4ak3yjqFyUZF1xZr13
	X397Gr43ury8ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piT7KcUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QDPmGsSIaCnpwAA3C
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Aspeed cipher debug macro tests an option that does not exist. The
driver-wide CRYPTO_DEV_ASPEED_DEBUG option controls the corresponding
diagnostics elsewhere in HACE.

Use that option here too. This changes the diagnostic path, not the
cipher implementation.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built aspeed-hace-crypto.o on x86-64 with GCC 11.4 and W=1
(CONFIG_CRYPTO_DEV_ASPEED=m, CONFIG_CRYPTO_DEV_ASPEED_DEBUG=y,
CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y). No runtime or hardware test was
performed.

 drivers/crypto/aspeed/aspeed-hace-crypto.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace-crypto.c b/drivers/crypto/aspeed/aspeed-hace-crypto.c
index e7d3f611df05cbe3a8ed12f68f4f8e0ce0437b58..f73a46d36a760672ab38cea9dcaad6b3a9e966c3 100644
--- a/drivers/crypto/aspeed/aspeed-hace-crypto.c
+++ b/drivers/crypto/aspeed/aspeed-hace-crypto.c
@@ -16,7 +16,7 @@
 #include <linux/scatterlist.h>
 #include <linux/string.h>
 
-#ifdef CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO_DEBUG
+#ifdef CONFIG_CRYPTO_DEV_ASPEED_DEBUG
 #define CIPHER_DBG(h, fmt, ...)	\
 	dev_info((h)->dev, "%s() " fmt, __func__, ##__VA_ARGS__)
 #else

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


