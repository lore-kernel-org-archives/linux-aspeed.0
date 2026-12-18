Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C97860A3815
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=HzDBRviB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3L6pylz3bbY;
	Fri, 18 Dec 2026 19:57:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584222;
	cv=none; b=nZxwmnAqV1XXCcYLesSUMjca4PT6q2AdR48ARiLcDFVSkkUsHuOfhVEsgAjF4pMRfR1fNpSKRy5kLo01dM2Z9sh/wQRPxlgt7BfXKFQcka3mdzkjuYF60TZClU1KwIN2AmD4sbfjYrLiT7H9VlM7a/NJBRqUJq6J2DEYpPLUCLzujw/rJAJ9ezRCw4rT4nlQZYC0PhyOwwhOMIeDt8J7k6p37o6nFW4hRb0jwIBcS7IfHrwbVcD4oYHxOc5BIVVjIkM128RF+Sf9BQv8IHDE7RF92W9zCjhCZdq90+CLXs+ObT0p02ztEce2vHtDp/FPVwZFPSEkStMki2ECwWf5VA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584222; c=relaxed/relaxed;
	bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kY7H6xTtyUq4Ayy8oni1qQQ/y71e588F5qf8uYYYlK5o9O7eGRuBuUy7gqf8sDwytgWKX1dtskg32ebRRyk7cDZZCE99TW2YDz2yj3jp5teFw4WPDRYUKw977uYiaQelSRB2mdGyV5oNg2lWpiQp9/rdTw/i3aycrYQJotlzad1ZcZTnmb/AJ+8A9O/2tgzYUoh0E7IAfutFEifoaoUM++KGOZjG2TsvbsbRINNamPX9b3LLs00MuofbZ/TezRCwGEG72xq/LnjE7k7/WBLaGcXjgTo+xD5YQxzx/afRMyVCn/0lzhd0Vh/1NmGdMkzeNAwCyHFYrJPXdk39POfijQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=HzDBRviB; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=HzDBRviB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52d.google.com (mail-pg1-x52d.google.com [IPv6:2607:f8b0:4864:20::52d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3K5Gkcz3bZf
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:01 +1100 (AEDT)
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso896605a12.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584219; x=1798189019; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
        b=HzDBRviBpXZYC3Y/8XqPlRpBi8mpCxfXnxpTbbMgEsVoz81lF80J6rZrzPv/oHvu6V
         nT4ZoaCRfTyzf4cPZaXwL0RXDsYT46Vu4EviOiA9PlmCYT73b0QDAf3QqPyDP68iV8xK
         qxxnyflEIgn0zulTrQn9lgzfJ4q/h4InNh65BZu4llV3FaSturVtSR8Y2BsEZgKQuT2x
         qM3zsIMKQaYVErU0xVVnCZljLW0tfX1u/Vpx9xNi/U3DGEsxbBCUH3zsL1Nc9HE/NkBv
         rHKjlhb0VE/v9+BdyKyXAy9yfJ4duzBtkVWQyUFPQHrXX1udMruWIqx7Uxaq+OJfKFi9
         KGuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584219; x=1798189019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCL7wj/WFDQz/UJUnyIVh2AYhh6ETnVP5oOmoPOsrxI=;
        b=O+mr6plrMyOTkpMEDqLO+Z5Xt61BZGG3Uon3CG1IVpvuALvAEHlqfK6i64+PN3mIAr
         o/GZJoiv+oVLAe+KYnXi46G5MNKNCCMYFZrQx0aS31miC48bbo6LF7wk2dsiL+xKobOz
         Vdldhb240Xq0vieJuwkbMD35bXlnWeN9cMD6aDJ/wfHgCdmuI8/2GzdliSYB/ekkdpiY
         hvrETVtXKmtdnOufheB4F94LraeMBi3LAluoNbwn+7YlbIFG1VfSlgdhAKjytA8EvoAh
         XvQJswcfxvttZxYk1/OpkMM0MG2FLoseANMfdRmKqKZFzg4MvveaWMtYUh4DpZ+hijJ4
         7SCA==
X-Forwarded-Encrypted: i=1; AL+hErFBPe4JwajtNqR4sj6XMR5UDSMEKwBEpHxmMHCQxupsvge2+3q1trC3BwrYk/V4DmpOX0cwllLa3JR1LxY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFgsw8C1Ze3eh039CZZOpSvqCueLL5gik4YseeIBCikNJE6J6q2
	joAYQcoVAXIoUuK3G7BFVXNptORUldNPkxs2OymfttGJUSSXRrjLuwF7JbvgoFx7sjw=
X-Gm-Gg: AZFdTZcwWqHAHmDJDKEEL6gqwWMXipqhWuKj4aAMwCWHA7QaitRxVlvkKy2TIZFD7ez
	I50OfnZoUzyewXrW8Bj2aefaNiTQP4qdw5Kk3hZhCvJF4PKtpPoeSaTXU7uP9meP13LezOwmvEP
	iVwXxVRXVmVGv0j3L0BnoNsaNugENlWZ6bI9aQZE/AnHbAbgObCFhBkHKdyNJ/AnFxu4px1ksV9
	ji5dgwNH2vLx2D6o5e0hppbiRuhXyR3Vw+HAIWvWVIrRG7dqvTspG1NFfAi7dVQEILny6gByMwp
	1AiQb2z2dCnbDTVaqmtjAUlAsDHh4pHeurs/8XKilh1EeKNasnwrUTVaFaKt1fvgCOl7O28dhUl
	jPpxeyP3Port0pc/Sb6waTLovJv5hTqo7CkW7P/cZNVj8NngE39F7a9kAtcV0vVMROV6oWxk8cr
	2o0iQ5qDQEfU7JaFDZu4hyFXQ6hDLl15xo/ylRUmDa4xmBSEtsTR+TpJUzZ3CcP0aXs4DnX1PHH
	vFBOpxLumSXZE8R5r+ExVkyYs2PvjlmD5WShoNdMMm7egkVKalw9XIvXHXnXIWWX4a35uDQLeV6
	kv+K0Sb855azBI7YDzUj20jzgtGn7JrCa8y6wIyaaVhXGRPR1Mos8kxEXEUoFJxJJBnNkPffM3c
	7A7TUEt+Q1syOQsjPIiH3I8CY/hdipJiW3wkKFXnBysbhLgGU0duJqeDh
X-Received: by 2002:a05:6a20:430e:b0:428:72fd:63e4 with SMTP id adf61e73a8af0-429e58fa86emr4910278637.12.1797584219262;
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:58 -0800 (PST)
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
Subject: [PATCH net 01/13] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Fri, 18 Dec 2026 08:56:44 +0000
Message-ID: <20261218085656.3904602-2-william@wkennington.com>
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

ftgmac100_probe() writes FTGMAC100_TM_DEFAULT to FTGMAC100_OFFSET_TM
(MAC58) on AST2600 to configure hardware arbitration per the AST2600
datasheet (recommended value 0x18000000). When
ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
reverts to 0.

Move the FTGMAC100_TM_DEFAULT write from ftgmac100_probe() into
ftgmac100_init_hw() alongside the other MAC configuration registers so
it is programmed once on open and reliably restored after every SCU or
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
2.98.0.rc1.299.g237ac43ce3-goog


