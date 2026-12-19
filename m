Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA777606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=X8P6qLKE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMl324Nnz30hq;
	Sun, 20 Dec 2026 11:31:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663713;
	cv=none; b=UFo6g2bBsFY8nqE7jh3QH7A3NH0tbpa2RPSxtdD6PsiWgHedwUVblK/fYQrTRyzQmsZ+UpcpB7rKxUG/KBvCoFDarJ2gajBe1RudEkUAR28EhPmFP2tdlz2nV8gS51sLNHe8OAlsWzcGhDx6bqwFpbTdZk3N1YfSNkl0RGM8QPMdbTpbrHn0S24pd8MeCbO4HKmNqe7TLMkjFyqg7LgSMGYhLM+PCD+HRl2Sv4HGXsB7Hp8GDwrYOPWSNh5SDz7sD2HwEY+9b6D2mcYn0e34ZAAat9Anr+Q789kMn+dUrdEP51HoGFngNiBZhnk+qvUu+7RLAjQqb2TsFOy5QaLo7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663713; c=relaxed/relaxed;
	bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VQQuLDhpWC5LcniDeA8RcPqKqXHHNoBKuPGXORTnu6ULIdg7De1QnbERAdPoNrNsKKhlW30q18dKIlNF5Iyi7VcqwjEufts09K1LDZKhD/IHNuWBp/lqiyFIuV3FM/HivlBTDd0U1SqZ/b9+ffm2AGS1p+/ou8tqw/mIzNsEcyEoeZkMsYoZDqyGhr5xy5GUqE+J1YwCVibHrobc4cGqxMnRWTJ56yM1kIsbsszf1QOy2PjYFEKdHwISK9r8TK2DD1/+fkBOBmprchffsfdn1EcP0+8KJDDHmuy0UyKsXUV4EdnyAVYif0Em6U84vRac6CRGpqTwFRJiafRDyXBrwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=X8P6qLKE; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=X8P6qLKE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com [IPv6:2607:f8b0:4864:20::634])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwS06Lfxz3bqZ
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:52 +1100 (AEDT)
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f53ee71e36so16235085ad.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663711; x=1798268511; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=X8P6qLKEG1mIhWdRa0b8eM8o26zK+/sSwe8JlU/r6jdr9uZkHkjylvWWlLmMDQPi8d
         aVyl+dbyeY0VkEfuynG0g4HxCgZ3KAD58lfASOU2tQo6h1WuQNZlc+NtneAC5BMjctDH
         CwCaM9/7nd8HEYdaGfxN5BlcCL/GWTNdYcijAeTrByzK5Sf8m/yPL5wwg7dsWqSFqbA+
         2QylXqKvG/nHWnZolbM+95VrjGrpjqENXdZ7S9Oegt07kRogNsRFVOsqsJg65R/PHz3z
         f5uzS12RdE9qMhnGwnQ9BtZRggAIawJJDmKlYBWdiYwL9Dhs+YdYQd4/05p17zTvPX4W
         GEow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663711; x=1798268511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=P9w6f4zUI4PUJwgDrlF8mAmTQOvb+ZaLO00pjZ0tWovjxA7IC95ooivU+Cpvp/BdvT
         OaoCHhAkUoQ+h7eiFGIkYjFn6Z/HCU2LDi1GxYwrq+bqVrdcQ5O5rC6kWazs3dvh6qnD
         ozmNdtiQPtkBFS/f8+NRg8gYTLgJPpGrCBHxncvGG43qNXTK8sOjAvIRx3wZPe1VwhYF
         sNPs45ERSNySOWQknL/39Ap3LHxMAXhwTavwfe3k/NSzDXXL8UHzCdla3EPFXL212qwP
         x22hFKTQMbmLijY7qA09T9XMCMAcF5B77l26RFS5pGWBKLCLI7E049UMvRfu244b092I
         6VdQ==
X-Forwarded-Encrypted: i=1; AL+hErHd+rnfIks9zPsLdJ3/jo4vRk2gN8HsqDhmyp9grwKLuNQb3XDbOPHP1t6EiKDl7NYMnK9isX2kVhtRbpo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHfOunMiLQPX7bX6a3ZVhn0vupRWAVMeXGQhrRwQop4VdqfmLPR
	R94uiZj87mraS6yN8h1gi19JFdgzcKsGq2QIeMN2t0xP+TlwnQkBznSuKTcrtG46q0w=
X-Gm-Gg: AZFdTZfXb8KwjOGUZw91ksT/uijL6bhN3JbZPqbphndElf602V9+p6jI2l4ug2MI5uA
	VxA2VZQJm/ATND/4Ym71SBNwPVtoebWGpnp+kHllgPLHgKGtLHz94zEwRdATULjZUJyamiDASWr
	I+gzhM3P/ObApkLROXsM1kdj2viT5d/9wS3JmpeClS3TvCc6qOR4z/yOAIJmHWFoAny9jGxxauB
	aXP+f7fm5PEo3mjqXqGOFVJbbSTdXyNWBa8C0X/uXYW2bs5eVn1GhRp01D/bM+OjfN/w96Yh42S
	kGDRgUlbFyo3EbiRp4dhAbejFVodUW9OFxwkeujk6M4m5eibiSdNl3NDFfUG8ABTbk/sXQAUeWo
	UOtkmYa/fT47WlC+Asb6WMBBJbzgRgvjFdL9+/9FSymwLfWYoAEShOUul4iZIyh3m5c5aY54hAN
	tGx+6EO6ZYphE9H3j+6YsurTgatp4QqtYSqzjk3VWdiL2pghZGUA68OgDBJHdS3lYUV7z25zxKG
	+Te59q20fhdEHaWF+r2NDhAFAxDDTnxp6S5Dk3Zy17eH5PwnZZv5RUpsW8B/aGYOHlll7YP4Tc4
	zT/mzb1DA5oTKCzcD4bDru8JrjgH0R7xCc3urj3YfFCPQh4OYySINYr+tlrVdQ1nbnAsGhItiuH
	TW3nM8GRb7oPZ1vBrMDLSspwm6luw83sMvFI=
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr7348405ad.59.1797663710570;
        Fri, 18 Dec 2026 23:01:50 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:49 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 02/13] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Sat, 19 Dec 2026 07:01:36 +0000
Message-ID: <20261219070147.2228631-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ftgmac100_alloc_rx_buf() takes a gfp_t parameter so callers in process
context (ftgmac100_alloc_rx_buffers() during open and reset) can pass
GFP_KERNEL while NAPI RX replenishment passes GFP_ATOMIC. However, it
calls netdev_alloc_skb_ip_align(), which hardcodes GFP_ATOMIC and
ignores gfp.

Use __netdev_alloc_skb_ip_align() so process-context callers can
reclaim memory instead of failing under memory pressure.

Fixes: 7b49cd1c9eca ("ftgmac100: Directly receive into sk_buffs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 3bda9eac81530..b1e850abab660 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -440,7 +440,7 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 	dma_addr_t map;
 	int err = 0;
 
-	skb = netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE);
+	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
 	if (unlikely(!skb)) {
 		if (net_ratelimit())
 			netdev_warn(netdev, "failed to allocate rx skb\n");
-- 
2.98.0.rc2.307.g244b56dba8-goog


