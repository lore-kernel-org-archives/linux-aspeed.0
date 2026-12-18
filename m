Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBAA606C314
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=23A76unM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3P0hqxz3bjb;
	Fri, 18 Dec 2026 19:57:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::530"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584225;
	cv=none; b=IrrLUT45juV4bNBVDN6EmNtGr7S02IRuI9mpj+IfzbhBAe2ghV6KlDLQWkkOdtuhrHxiGUZrKs1v9i/gmU3nPO3B1BYLN8R1syMCBJe015EuecbLHPOlnkqRagpV67ZMpX/vqFahGOtRI52paZLsiYlMrrfjZU8WVPz4gV8Pi99+E1RuVRhHwjfHOfAm8+AJKe7WD4faNVdY+2dYkrSs6q9oow+JUImWXF/JBNce3JrW+Az0wBnrlUNRkxRhmmojEJtfcTKAaQyvoWv5j8TuSXJ2e5i1lCN+SyTdd25uonPykN8va/nZNvkR9zcUmqopPJgESF8xZOw4IE0rP6NHPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584225; c=relaxed/relaxed;
	bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PedhjFX34YV7uUGMXcmpjnMo/FhsJ5xbyUWaEBmt5CcdybVVzoxXqcaCRnqNLMowVVnScUqtwC39Kk43vj46iLZ+JafVabbXpvpyKALl/8Q9bLqqWgfINyg+6vNG70is1XKOpv22DismPB470fmibfR31u9Uk/L15TX/zy6svbgMSscwVVH7tNsosHic/youFxuylCWmsXDb0kZkGT0gnnd0TSbg0Lbb5rUB10iQ7b2IgDC1DqC3puH1+hhUmEI7NlRR0MzMbtvmON4eZHxPpdDMe/uNU2RLZ4tfy1TVj4neXeoAOhWF0mP+imbXc2Q8sziY4fKiwbf4b4ehJKF4wQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=23A76unM; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=23A76unM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com [IPv6:2607:f8b0:4864:20::530])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3M4zdlz3bcf
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:03 +1100 (AEDT)
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso256444a12.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584221; x=1798189021; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
        b=23A76unM+ejj0Nd3z2a7wcUb2bbfELIvmxCKXtvFlhKG7xLf4tZxUy5l1iq+4TCUPh
         dP6LaWnMn6p3OhU2+O2CcxSCjygvRH0N5K3ighoktXiKAAwwufWovGzxlwUi9uu0e5o/
         uyVyPK1cHx2zaQjCoA1BCNi8eRDMUvgMBYWpk8NSlGZ7Y3cGASG/Llvz9rejp6D0fhs+
         CFoJGNP/7jlKfOrn8FrNwJ/gZ84Bo8qmXY4jkgWtDwKC/lBxFaN4G21zTDkqtHMeN9fW
         ZCVJq+ji1RsXJ9lgn3wRjyENwGFzkukMBnd+u8BtCIckHZTRDH3Lmc8KZCExcoCXRDa4
         4uOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584221; x=1798189021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
        b=h9jX/ukYXZ4Qs0znF88LaEOAXnsgAR2DjiS7Zz8wOBrSXR/Tuj69FHy16DNAcz9vdN
         wu+PGHeNDUS2+pmc5YTgdJmM6fmijdpkv0QnNVqh2f3QtRxZbWvj2XuIw+S678iDdts5
         A4zFrBJ0B6lJV2MKKxqaPXtTtpkhLE14+Svttd7GkZX4fYcs8qPG2uWofFMNrcSpRoYU
         TxozqWutfYoPC8Gi9WmZGcAluYiMilzJp84RefdATKTgASUbSfD8ewiS5oEfTE2XH9L4
         srq4Kvd512y8FWIpJWwxAlYGM4MSoTW4hPi9cAgnjyt9MyNdX4+hZ1IUd1a7i5GVW3fU
         kIaw==
X-Forwarded-Encrypted: i=1; AL+hErHpVh2G8JC9mD0JSvOvukxS2yJZBD8PZhw2aeAVlXnPMadxmpFklLJTQYqZ/2XVHg/A4iYRcU+GkpuhqWQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGRIh6fbeuGOWTm88uogh8qZrEzGomKiIFzLLg/MBdF2TfU65ms
	mn973mi9VqQoRiiPf4Gs6H/T/zqApvspU8UYQSQznI6uRGYLsjqkY1HJlQXgQqMk1ok=
X-Gm-Gg: AZFdTZfvMUqfT4HLC8TKiuiEj70b0flU003uD747RN+BUIGWR2uKohxB9rbN8x4mQzC
	qnjAkVujfksg2GW4cBVQpZ9Qa8LaxdHQ0/wSqWYsVdsz4pWYfgYiiMeMfO3hFvIyekjiG2w8LX3
	r035gCEQpAXRWPpYnTtlVhO9Avjq6RFJ/1beAl0laex1qj0fZvnClGLfy+EStnHNGSk5tB/sBSo
	KyfCR/VouTeS4234QWI97b5zpEPiQdwnRYvNL3hCdxIfM0sWUR40oSTc0ByjpY7MGYnaOsxzVck
	thTd5glE4Rbt9DXfV1TLz8hKIjeIdurjl/EMEj1uPD4PsjCr5EBJ0ywsSP8ecNFZOntzjTX/npA
	k9qKL639DuzZwhKfTS2BOhsxjrQaYzTLJ3PHomwdskVpOeFCX6tOQuNXcQvoK/GMeLDxb6w69Kt
	FnlrrZFPcJg16XpvFL56nwmjjBzs69fKQli8FQyc27bXq0uSAyPKz2PZm4TUwezIu+Md3uyuz4o
	4dBSXBxFyJMRb0gZJolO1+JsYLf8i2JESgITmM25F7tqQRePKbPjJe8QgdRWFQqbcCdRkUz2mVr
	xzOi6IoGnE+4VIbPyNnyAAAawx4y53hsxEgbB/M9JPuI0Zyhy6aSRKDX2/VKthUARC5hh9LcRrM
	hB0B746i5rcKvoxpfgD23EjzJaADpb69+Scs=
X-Received: by 2002:a05:6a21:4cc2:b0:425:61af:1d1f with SMTP id adf61e73a8af0-4295f55a830mr4727973637.25.1797584221143;
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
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
Subject: [PATCH net 04/13] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Fri, 18 Dec 2026 08:56:47 +0000
Message-ID: <20261218085656.3904602-5-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_hard_start_xmit() cached skb_shinfo(skb)->nr_frags before
calling ftgmac100_prep_tx_csum(). When TX checksum preparation falls
back to skb_checksum_help() (which linearizes the skb, for example on
IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
shrinks or becomes 0.

Using the stale nfrags count then iterates past the valid entries in
skb_shinfo(skb)->frags[], mapping garbage or freed pages and corrupting
TX descriptors or hanging TX DMA.

Read skb_shinfo(skb)->nr_frags after ftgmac100_prep_tx_csum().

Fixes: 05690d633f30 ("ftgmac100: Upgrade to NETIF_F_HW_CSUM")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 8994c06cd8d2e..86aaeb0b46a1e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -775,17 +775,17 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		goto drop;
 	}
 
-	/* Do we have a limit on #fragments ? I yet have to get a reply
-	 * from Aspeed. If there's one I haven't hit it.
-	 */
-	nfrags = skb_shinfo(skb)->nr_frags;
-
 	/* Setup HW checksumming */
 	csum_vlan = 0;
 	if (skb->ip_summed == CHECKSUM_PARTIAL &&
 	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
 		goto drop;
 
+	/* Read fragment count after csum prep, which may linearize
+	 * or pull fragments from the skb.
+	 */
+	nfrags = skb_shinfo(skb)->nr_frags;
+
 	/* Add VLAN tag */
 	if (skb_vlan_tag_present(skb)) {
 		csum_vlan |= FTGMAC100_TXDES1_INS_VLANTAG;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


