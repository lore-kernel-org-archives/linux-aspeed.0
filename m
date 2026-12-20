Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EFA606A32F
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Lor2ggXS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2D6ZFCz2yr0;
	Mon, 21 Dec 2026 11:01:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755887;
	cv=none; b=GKIp2gG5B3fh2E1x3I7DdQ0FKQuIx2+mAhWe5aEdov0/naOFK5q+w1L9jjEZg2TpYRJhlHjq0CZl+M4h4nX9Pl11nO9vyPbXx9IwLALfaEIipzPOlFK7cvrAPox8Per9bfZEl0e9JTM9qsSytXBJIJK3QGLZ7xdldyW9XHi2zYPEabxLtHAP0PRzH68Pyy9+JNf/MkwVD7jDzpS3TQfJffJYtsZWBY3Ho8ZnTGDjLM3btY4eJuLQZCiCjsUnz282Fd8/oIKiINiA1YSx5ZNiOSzSynY0S2uz1FQz5mYurqoyEGuG9Y5HRCTbH1+It5B8IZrJd2dR8Dr3CgVu+gIo2w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755887; c=relaxed/relaxed;
	bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=icpOgqxZ+5Y1Rctmdav4qj+/7n0Nm3zNRxAlHPBPOhkCMVtGFdshWmXgiit3aDqNYsqMnPg2ZVc7pqDhbHaiN/rjxZBTggvPECmdT8tkfCDbWD8ky44QjUGbjqhWBpqXGCTcj5I3teVmg2cViAJAvu5kYeqKgm5gPjxi8EYGuA/ClEFnq8/nK6hjBTXMAVrC3cR3wal2MunGfk5ap9Maom7B0AfCfBZM59jabzOCNGr6UP4FtxJJZflZhRAfcsT50r2xYTyq2XUOuVdExG34d77H44d0TEz7XwGYcxIsJj4mEQlrX36knnqzPFm2MoaqucIJJj8pPad+IpPa/KhnwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Lor2ggXS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Lor2ggXS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com [IPv6:2607:f8b0:4864:20::436])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXZ3XfBz30W9
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:06 +1100 (AEDT)
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1548332b3a.2
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
        b=Lor2ggXSVyRV2piur5YUIet8SHPysMYcNdb3lyoYMv98BAyZfV40vHmzCAMmU55eEJ
         vndncqmb3NsnFhOKr5YRHmsh5TZkyz3cSGRwYg2mna3uJopwXMbTdPN8pRQDeWW7Ak4H
         9zWZ628D6NN90sxCeVLSsnzvanPT02af26uDV9AJbfRhEGU/irnz4ttdMcir7Bzy5CcK
         Gslfl7ntzB4sWmlrJMPar8RytqUB38B2/v0IKsX3cT/S0gfM0mktI/SN1H6X8iGPCIy3
         KxdOeKLylzOlcvtNcINd9jhzhJpm/DCbSqfVrmXkMzJ98SJfAw8rdEKhY10eRBQxduHL
         XDLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
        b=oION8UJb7mRzFQdwfkWOM6qWqskbWiWJeS1iF3/ltpOD02/a8HIKstKqyVEnhN+BL0
         o89LcB8z3d3RjOUgr2RUMF7xNBsphJf3u8m8E3R9bfwpP3sFYnsM7uqB8PDzOC8iif7n
         q1oeWmCC8hU7Iw5phht4dVhblmCm549fxcBR3Y6unZ/ABXZs3srk7v/pLqeC4Jp+fbc8
         aWewVEMooTzMgw47oDaW18YBDasNPhv6K8C+1iTdVZwyfgtMUCgy/D6PjjLY9St9zWCA
         GaT9gmx0t1kxJ3gfacSQ0rSRDJkigbALXFp19nzrv1F/ib9m0SgoOWGe6wp9lQ9cpIgK
         y/9Q==
X-Forwarded-Encrypted: i=1; AL+hErGIVXIoiezxBAC8Oav236LR4E/QwmiSM093G/6AExOz8aUc57yxwNCsXiES4mmzDofPpSZVZDIQF63kkvg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH7OAEd+iL62i3TNuEOT7HAVFVTA6k34aU5vrQiy5kWkyP5s3yp
	NbU99v3C0Vxdfg47IgSUhaj3AGHmgJKFMQILSAK27tUbywYoDvDRlHmFYIBRts9v3gY=
X-Gm-Gg: AZFdTZeBHJReNge3x/5igpl3Xbh7XecPGsTAarSa8LkSj4KYlOurSFyFm6bQ3yGsEqN
	QX9b7yjJaABYmGZoKGe0l8o2rihXfxqN7E3LjMJCTmD4gEImDN1PPsfjw1F0aaARlIVuRyFI/5p
	8XcnUb6UoCdPhtKwqpBg3iCbFvJ3ANz2b2ZUFObHKyTpoCIAEJSMsmxn9bIAV2VFCmBn6vngIVf
	/Yo99NcwMI4I+GNxwwKTbB730C1QCEmS2qr0d1eXc7+Ku0ND4PaxStTWWVoULQcoyKs5F6D1L8r
	I/Aa6ycJ7Iy2OOvEwJ5OiGLXGw/q8VJy64oSfWyUD9xcPlM5wopliR3DnCCysQs8HejVeDEFyz8
	1MYaNGAteEUIXtjRaI602sMG6xorfoKqsoHhJFtHoBUuKGk1y1J2U87+sNgJWzM7Kk/ruEvcM3D
	eoLM1GwoYWR8K9Hso7gh0lu6uMACCXJkZi9zs//E/ZgSsI0r/86SDmMzEbd9CsupbmpUEPvKYHQ
	Rh/7IANENdt3pp4wT9aYwNOmKIgN1Ry6rPsGRSFVrpfQ3YGgRKMP8vn49PsUbtmRlGt0Wj/9zhV
	nmHkzR+grWpFR2JNlyLZNVzGB61LwFbCTwvDME5c8N5pSHHXdjVLU4/3IQFrg/2uH6xf6LaHyEi
	/PNgEurlbYcRw2gIbPR+POHlEq7aFM8Go+L4=
X-Received: by 2002:a17:90b:5887:b0:3b9:b9e2:2c84 with SMTP id 98e67ed59e1d1-3b9b9e22cd9mr2415502a91.18.1797755884113;
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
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
Subject: [PATCH net v3 01/11] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Sun, 20 Dec 2026 08:37:52 +0000
Message-ID: <20261220083800.1-2-william@wkennington.com>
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

ftgmac100_probe() writes FTGMAC100_TM_DEFAULT to FTGMAC100_OFFSET_TM
(MAC58) on AST2600 to configure hardware arbitration per the AST2600
datasheet (recommended value 0x18000000). When
ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
reverts to 0.

Move the FTGMAC100_TM_DEFAULT write from ftgmac100_probe() into
ftgmac100_init_hw() alongside the other MAC configuration registers so
it is programmed once on open and reliably restored after every external or
MAC reset.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f3903..3bda9eac81530 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -349,6 +349,11 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	reg |= (tfifo_sz << 27);
 	reg |= (rfifo_sz << 24);
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
+
+	/* Disable ast2600 problematic HW arbitration */
+	if (priv->mac_id == FTGMAC100_AST2600)
+		iowrite32(FTGMAC100_TM_DEFAULT,
+			  priv->base + FTGMAC100_OFFSET_TM);
 }
 
 static void ftgmac100_start_hw(struct ftgmac100 *priv)
@@ -2052,11 +2057,6 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
-	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
-		iowrite32(FTGMAC100_TM_DEFAULT,
-			  priv->base + FTGMAC100_OFFSET_TM);
-
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
-- 
2.98.0.rc2.307.g244b56dba8-goog


