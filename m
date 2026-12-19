Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0A1606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=0Jjw5+AL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWb237zz30hr;
	Sun, 20 Dec 2026 11:21:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663725;
	cv=none; b=PGiwfInOshLsPGfhcUVX4dUt36wDYE7zkDQJWpVQxLZTQE/MoMAJ4LNU3B9tdzU47evoYaaS4dqFotPRlyUXx2u9uwpWPGzjV7Z3KRAPCtDvnrl4A8v55d32PctkYZwCNQEtpxg6z86x6KbXhJ/sMQ55dW2+aEpSdEMBodnsolcR69ZlkR1ORt8Kd15UCFf5VHk/KNoBZDgk4svkEj5CPTWfQWCskYZ4cq9FDt/9dERqmszbsVSz3ZmGtoB8DmzdysIhmDMzVF8h/rl0e71+nk4Sqne1hTooAGnsM9gBkTZ+FASupfcL2K2+ZbBSZV6LBtUXS1Kl/hu/8QnTZIDhqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663725; c=relaxed/relaxed;
	bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=anEbFrWEu9k7L9d0aGGwA2OARMGshUhzW/QK8nnO/SIfdwI+SQ8np9fxwFUe8gthmaRzY3CiFOlrdIIcfCNqAm4EfBYqOsy5D6gx/7Qzm1+VVGOv96CRn6fPo/tZdoVDsuz6vDipWxG90CBmu1Vb/vqO9C2XNfKW05upYYqfrvZG95BxJwXDu8plwI+9iylUfhK94houOLI1fejLDn0oLipuhBhyBxbkcsD1kteoWgz43onm7ii6N9IYWC1MRGTTDlJuhqb3vKqiBPliZq78v/LSMdJlVspK19Xe8hlQ14STY+mJ4ZCAUhdrka6klDjjwm6WACdyLhx/aRhiQpJRdw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=0Jjw5+AL; dkim-atps=neutral; spf=pass (client-ip=209.85.214.174; helo=mail-pl1-f174.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=0Jjw5+AL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.174; helo=mail-pl1-f174.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwSD6yJLz2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:02:04 +1100 (AEDT)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f59c999af7so171705ad.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663722; x=1798268522; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
        b=0Jjw5+ALafqq/6PI3gxfV8Z71SQ7enP3OGUE/bPyThyPLvOppY9VTw/bc+zTdCAM0/
         BsXjNRlWne6yvR9qdNNBZlXF86uNE3c1mZwhTFPZqQ7rj+FDtpypM4miYka1DE4Ww3m7
         6wjjp1S58H+Qw3a9oJcCqnuoDF8T7tS7IuR6ljKcRBo27IHTxPMPanoetu2VemD3+xMy
         PmL4tcP+i064UJrp45tdgDfPBPjPL44HtQuCoDVGWIj5f0ExHgjiB/b4sYQIXccDgo92
         1ADwmqI76GXSUzs4+1FfymFHlZAuIETxuueHKwDF5VZMC35w2WK8eb4+15UeQyhG0GV6
         TCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663722; x=1798268522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4GPCRtGDhIKSScmCTFXqew+Sv/gtHhXX2nMAWm1LSFM=;
        b=ewWnLBpO0eVzwvyLX5+ft5K54wB2eSLk2/2I5hS5gKVLxtiGzMWVtiYsrdFHd8qKlH
         wKomWTfiGJaYCEOh8Z5eRWMWfXID43E1QoJgBxxhjNU1OfVlTBsW0Wer/bPuBk2156Vg
         QiZjdGC4HrgCqFev9tUevzBFvoky0Yy5vtiHfPNWxQCM77ks+5sHbYThMZn8j4JqFDdW
         OJ4KL933qel0xjjYg+bWoMS7hiwHi5E/xVTCY0/xX4aGJFC33xMvBJmYlm4vg9i4KixY
         fLuzqboeGqmcxYEG1HBXIS+VH57AMtyJm7fuwEdvOv6OIzK6Gc4g2H6dnV/Jpb813p+K
         3uxA==
X-Forwarded-Encrypted: i=1; AL+hErFBd3dBxFaUaoaig7wax29NhIZXsXmt5AxQnXEZk0CTZxWAk9/OjHlmu64TvXj0aeZhRmCBBsg5eVcoZhQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEtvUqbjD4nTdFp7zH4lmZMVA5a+DWACqoZAtCiEZi/jBH324WF
	2XSpEbCxynBY1hfqGXor6b4dXH+HutsNm4fHn/KfVkqC1pgFMDRQgAGaBlIBXJ/FJ7w=
X-Gm-Gg: AZFdTZfKf0FBOVBudbimG+2a9zbiI4/Ehu9q6D8CN3nVER1iFiM3ryxcDVWLesehp3a
	mrUPrNJHB6Cp5jUz0MO+Vd/+v6m22ZJfOxutUazpSFLYZaeYXwEWdpIQA5s9hQV0YdWvdO4mOFp
	0jMMKoTZgHV4AOZ9cxiZR9mX86Vvn5L0lMVQdgriVUTSUFidNRoZ6dUg+tl9NayvzlcJMiAvjKK
	iiAacuPnNoSP3hBej9q4y8JTKYW+cSM6Jg//CIPIowYKDknWDJwIfVBHQ6nUN9Gry7vvSa/pd+9
	M4sz575YtW6xUYIEu+mL31K6cJWR55pr+bsOlnGxg6sE2UOH3Kr8D3bK1j8ebZ2ZPcMw2bAl3Bg
	xcHtqjk+6+UDvL3b/ilFUfE9TLx2HZkN0rY0N0HwFJZTXtBHKpr/+vpyqPHfIbT3Rez8x6ewoZp
	h2UtZV9AY/FKGL2pF6cspFXnWIJbkyZGAl9NByJnCLO6MpW31nhE3+ew8DodrVBe/PzE6y+KPl2
	mjkLU4xR8Uk2Rds9k2+8YJGWt6LX6vmS6UeSKEwYvMy+NKYzZwY8hKmnpjhZG4L999R2eUVb5FA
	3+o6v0Hs7hKJs1LheSj0lJZUFFR988ujHLfy9tPa8R9LQhP6MWO1KPBZ+SBxtdr1be2PPc9w8pv
	I/p6K7g6B04zig+Gu1c0zxPf805o+HppzkLQ=
X-Received: by 2002:a17:903:3bcf:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f58cca1b65mr6779575ad.21.1797663722471;
        Fri, 18 Dec 2026 23:02:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:01 -0800 (PST)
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
Subject: [PATCH net v2 13/13] net: ftgmac100: Restore MAC address after probe clock enable
Date: Sat, 19 Dec 2026 07:01:47 +0000
Message-ID: <20261219070147.2228631-14-william@wkennington.com>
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

ftgmac100_initial_mac() reads the bootloader-programmed MAC address
from MAC_MADR/MAC_LADR before ftgmac100_setup_clk() enables the Aspeed
MAC clock gate. On Aspeed SoCs, enabling a gated MAC clock releases a
coupled SCU reset that zeroes MAC_MADR/MAC_LADR, so a subsequent kexec
or driver unbind/rebind before ndo_open() reads zeros and falls back to
a random MAC address.

Write priv->netdev->dev_addr back to MAC_MADR/MAC_LADR immediately
after enabling MACCLK in ftgmac100_setup_clk() whenever
addr_assign_type is not NET_ADDR_RANDOM.

Fixes: 4b70c62b9eaf ("net: ftgmac100: Request clock and set speed")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index eea399d79048b..2fbe909ab2e1e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -2002,6 +2002,10 @@ static int ftgmac100_setup_clk(struct ftgmac100 *priv)
 		return PTR_ERR(clk);
 	priv->clk = clk;
 
+	/* Restore non-random MAC address cleared by clock-coupled SCU reset */
+	if (priv->netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, priv->netdev->dev_addr);
+
 	/* Aspeed specifies a 100MHz clock is required for up to
 	 * 1000Mbit link speeds. As NCSI is limited to 100Mbit, 25MHz
 	 * is sufficient
-- 
2.98.0.rc2.307.g244b56dba8-goog


