Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9EA606A335
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=2gKfBGhG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2H0Z3Vz303B;
	Mon, 21 Dec 2026 11:01:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755887;
	cv=none; b=iZ8vnSpOGWTWCKmB+/E2qdLoxc0LbvjMZgQomujDrNrJJkryffNgRL25jIqxlKjMPPmmNjtDcAjVXLrkjrcsFfmei+1Gjdig9/ySluKdYCSmtivaP0ij9QSimISO+gMvbCIP/HBuah4oG/ZTLp8vhV/4dmJmsyhDAnvy0GIPIbge9Go+KoGs1MGFeUrc4/NReCfg1evD3tkXlToAHJ+f8ik9Uits+ntMCoNz6IbOMLZ1ud+n26OWLugVRRO2cr19xqVSwtqIuU3X/TvusdcsH5tqJF+jzQTrTiGEWzs73HAUaWF9HgkNxgjHiLIQbHbqnr+n9zpDJPTPbfiQxYIzsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755887; c=relaxed/relaxed;
	bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=jIVKfCyP6hwsb8Nka1FC6vzVv4UWcw1GeqaRy45dHJRW1NsaPwnlW5hgr9Br11/QkwgMPati5TfwcDDbtEYypOpntC7nzCnh6Gz1ChhFKjNg7YhqbQVmoPQq2FT+DYM752bSaoMJWX248kbLoJyxkYCYsd+ZjhvDRDYfKfCH5P32aw8E0hQIawJ2j3xU3bHTyq560wTbXGijKLCDeamgAMzQevQCdrObcFatPjj0WTXgpqnPfEqa5bIyF2eHlyDN+3ig5np+vubjUXyzBPZn+WwrzXRTmOK7auk/4QjthJA9aOd5wSrcj9E3USJUBOVPPSvhgDD/Ln5ieArCbRGwlg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=2gKfBGhG; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=2gKfBGhG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com [IPv6:2607:f8b0:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXZ6WXdz30WF
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:06 +1100 (AEDT)
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f71330bc20so3637915ad.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=2gKfBGhGI6r3RXIcnDd3gVTpqxV7GLvHqcRdDxi08iiwWQ5ztCGT7Os573ygc1U4dc
         HYqseD5h7WtFCa8fZqT15aJas2nLbRSRr3fbrAPJzneaWofPJZGxIj6uJ7mvFy5QUurf
         EQZk9naRDnv4Z0m1vLZM34N1b55pztJYuCkqP04EqXH36bdT9fHSmdCT1kBxfxvAzccZ
         1Zg8EGutJ0pj8Q8Hl/2Y9MLWYhL9uDdICbe5t6VEmSTZy79dTZ4ASzWTPtRnd+UlNdX+
         2jqCFEYvWGBWEVZ7zv3MuVUyeJLrRE7nScEHBGuAigDiwP7DH6flw6scKVCxyMio4r25
         ppGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=et6kuYQBbbYsjyJRSWEMtRLAZ0+q/lMMKO26fcHp8VB0m6L6ACi+CIZ1uZmx1t97x8
         t9pujUM83EuEjoTjXmxKEhlRDf5sZbUhVLOEaNJZCJ3bfOS+ds7C/c/fg19qgEa9Tlch
         qLmnbEUSmvLxPD3omQTIwLHFp5Pp+SfETy9y2AZNi/0xfmjSEFy4FliZoSoiadAAs0Bq
         h3IexpGdlhr4kIcoUDaFCegn4CEvrZ/Ybe5unJJ+yGThYx0arUwRMUyhw35MNW1eB8sJ
         Q/ei/UiQLcFlhAi6ybfFYUH9Q+wEiQ+m/IwJJRdJRG/SXnAKfPdXFpwkRAehVz2g0Ik8
         3tcQ==
X-Forwarded-Encrypted: i=1; AL+hErGDyi1TSbsL8Cp/urYfIc7OqlDvhcn8xd8Qy74SRpnqGa5QIXR0f3UkzTs6m4HHga2jmQqvqSKP8KxtJU4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHwRHnlrXQsYpz0LmV0CEDNnWPlijiZz2eyFy0lNX5yL/64sQ9A
	o+JmBgeg+HaZKO2EZ/V3KpdOgvE+OZj6YZtfLMoWYjbsNWBNANNBs+5Ib+/h4ChuVEtzcQd3ZQx
	Uuaopdr4=
X-Gm-Gg: AZFdTZcYzM4XBGR2mboQZr/Ub/UP+iwyqKPz0sCO0G4BqHCgIGaqKZEj2plu3BPlLSZ
	Ijrjv5vDamrdbFsCBylQi7ix5Fm3EYO8l5ALZIFv4L9kpvNHxGIZaflJ0pQ3j9VB9cm1owx/yfD
	kFSA82l0MUyBdcZLdK+5qQBxu17C44hJ4wuTGttqYtXxv77sSIYz/cFNP/JJ/IzyzbXCPl33yiC
	WtieCi6Fi0I9gbDVKu2Bgf/FGGkC71YlVEZlQFMygFDhmHcRanT3oVxBcuOb3TVu2GEgvDNQq4i
	uBkdlh9GyRf99Idjy7ZrdjdqLz8IYINcFuQqMGh8hiHAPn9SkfeOp7Is5Y3iQyrBWqpqMHOk6f4
	6UF31g37EwFem7YnQ+higJeeKaZgbIiS3bCXrvVnGjJYvYf5CJxZOZPo+fJ5m651Xm/P/S/ZXuH
	QXDnrTeFw7d9QTXdpKucm9fltbtNmGPo2oDeLeZKtS4u26ZkV5fBq76aljhjxTaKqzz6xNlIH2r
	WjUarlzA5bb/vuBmgGrok2FUTprelbSo5Tgl/gsarS8QvDF8BdjRtMGyIlGYMrerFD3QasSqMfL
	KkEp2sQHFlOfa1r8hS/bnsS2gMKKfE0XLRzmvaEtHBYY5WckDxRbl7zopEhB6ZL9t8m796q3yBR
	BdDT/ROLE7ReCAtXPRct+NuucYgvPncNBjsg=
X-Received: by 2002:a17:903:13cf:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f58cff8a3dmr31212585ad.36.1797755884601;
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 02/11] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Sun, 20 Dec 2026 08:37:53 +0000
Message-ID: <20261220083800.1-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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
Content-Type: text/plain; charset=UTF-8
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


