Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6601F606A333
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=t9jSbBkm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrM3R3ZFWz3bZs;
	Fri, 18 Dec 2026 19:57:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::533"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797584227;
	cv=none; b=gjJzmTTiFqHuY7T6M/SHJGv/PXdQSfk4u1r62cugadb9w8fnVEVs+2+8PSABGuIz1wuKGKZHWE8yR8YaBCpzCyf2/FOJvtXLaJhfCJeCJmhHmhQk7QKFm0rB4WB2O1FGkZZ4+kqgfAotGiw10DAtgYHplRoL6+dBVzgf67mWroZ0PqpGm4Av7ltCQLklMu3Adm2eVakDzA9FnQ8M81S2EnsiWiiYsIoX/Dzn0E3VOnmSnVN/dhz/UptqFvFwelnTEZlpVzQotAWwsA+QCddp2v8jsvKa25GTQpO2ouYyy5T2y+uU2WdpPIVMQ2J8OcrYuBTqLVxzZya5X8VTRvBBGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797584227; c=relaxed/relaxed;
	bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=B/1zjFIMa5uppvk2mEtEho+npAqqqUEV4yvo2gVOK+vfuIjSzSS2zNWQ8SU/uyJ7Tm6FCo1oW711OjkQ8nW2yFQij+ldaSLnDAhDa9xOz0k023XZg91M8eFHk4bJUTjyAjoXXC79bOTPcgFl8QuDq9ptj+kHpDWnOtKuYT6eNFZ2oiJXWMZN3Pybow4CiX7Z55Ep52bytFZBZ7c8JFA2mwuXy+/OoJYpIls1BDqNc9UElChRuh2dLqYRb6n7DPnp5VdI3g+xXh4e4haR9kJFAj/P9OfwE5NNDj9legjocK9OGxKCcSV05L1BDHUxCohWsDCyx0+TInoLdBJqbDYKlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=t9jSbBkm; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=t9jSbBkm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x533.google.com (mail-pg1-x533.google.com [IPv6:2607:f8b0:4864:20::533])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrM3P5H37z3bcf
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:57:05 +1100 (AEDT)
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so792626a12.3
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584223; x=1798189023; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
        b=t9jSbBkmc/NZ3X5oXsxS++CtQuqqPPrrMLwNii1acPeuYqy+yCZZv7Z9b+Nd4B37jl
         X317CG72uHqdjS54nR28fulg8iCk0uuo5VZ8/JDb1IztV4+TWPAVIr3l8gyRxPawTy3a
         cAPZWwVAxi/mKzktqQ/UAuy6CBvS+VaMUwG2OTVGsUpAR532WeksIC95l+F9TMfk6/o/
         lJYGaQzwiXmD4YnqENc0oPE4+Pr2dKFy95DiOFCNVNoldUQAUtS+lyJUwbdMK07hbFyT
         uHYT0PZ6vtGM1r+bFZPdWqwYjb6N/gJaJCQ0qaR+muM7eWmP2BreCYBN2N9cCURyXGUG
         xlLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584223; x=1798189023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
        b=W0VsouMK+sUrtz1NFq8QVV+QFjam5n6ETTtlzlLpuSTHtBMi+S9Vp8KwNGyIiYO2tE
         SrVD2gxdg5rwONVHNZoY8Y2kbphWGVXRTqTa/jiz2VHeqtYETlNMCMDD3HZCvcN9rCN5
         1Fi46FJ6RzmrCEAL9CsqcAff/BuBC+Kq9fSMclpHHXl0R1OZZq/3VwfsHANn+8WHNDLT
         eagHaVfCZ7+jWk4Rm97HcA14xMPLMMEAmxIQDgJqfe9uz+ZKJpwhYrjtmpojVW4OhOhm
         4ihFXVNcTpj1ChT6Xlup7PNpyyBg7s6DxCP1zV4ykebWDGWdoLiCZH9EKwPG82SDGR89
         oMhQ==
X-Forwarded-Encrypted: i=1; AL+hErFTZdtRVCf9LWCSfur7Q9+RlwC2Dk/AgZDBa9i7K9J6i+mjuE0HLybxdoFzaAGI+cEOj9u/KJ5kVdB7qJg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEA7QAar7xMWyQcWk3YVQfdPfZlfQMywVVf0PW0jtdpVYAqQlXB
	4DJS5iN1coCAMNUfToloiWsqIttuTLRZt7haGky1umAxoXb3tCiscdHohgfxKLT/1Rc=
X-Gm-Gg: AZFdTZd6RJ/A/oQYWrsg0mpuSY7db6Xmn4seDqPso5QLvUf8YVNPoHTWgKteUlFqguE
	yzvZsEelFlESLZiMv7N1XawbI4wYZgesoSrMi6cyZ+aJV/52ZDa3bDQ+puslGiu9BG7ybdc1tO8
	0amvKV2baDGF+PDkL9JOKroRfeLTA50TN5w/4XqbssrQbx7pw8/e7pOvYFh0VBPcC4puntzuC7M
	L5zHScIu0Km9BFHrI4meTcwhL8P9f91WPsxE493jZCDjYnvGhX0fUCtayT9Q9fcRMVJls5ONQm/
	pngI9iiUYPFqsbjUBMSbdzJkXu+75zG/E3YTGuIq/x5MYDDwyM33tCoEgNcfwTLm1uctthtukNB
	44Qz/Sk7yDmxXLpIIiNtsUwFKbyzBIoklHJLg2UC4zHFjxx/2WN16QkaelX+oBJFSHtuQ/KzQQa
	DdpeyUPMbjUR3wrqsh+ySNPzDmNHaREJWvdMq0CUFyD3e1W0276E2OwDZLESDcL/8EODHDO+rBl
	5lihTiS6ylxVUr7e3bmCBO8jK+XdYtX0JbAnYv7uWSW9s6MdIEIMi6PR4pvrrzkSYJyJiveoixt
	lY4ShcFmBjLIk2+l1GXYG9u+C7pIEK5ktZo8crkSKeJ+PewNEvyP23YHmPaz0SgXu27g8bjtMw0
	Aa0IaD4zzIyBQGJuM5AaKEzCCyrMTP6XKbORaGuVVu9QcaBy54VbSmYV6
X-Received: by 2002:a05:6a20:4305:b0:424:d3d7:11cc with SMTP id adf61e73a8af0-42b441eb1f9mr1331956637.20.1797584223493;
        Fri, 18 Dec 2026 00:57:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:03 -0800 (PST)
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
Subject: [PATCH net 08/13] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Fri, 18 Dec 2026 08:56:51 +0000
Message-ID: <20261218085656.3904602-9-william@wkennington.com>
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

netpoll_poll_dev() already drives all registered NAPI instances via
poll_napi() (which serializes against napi_disable() through
NAPI_STATE_NPSVC). Implementing .ndo_poll_controller by calling
ftgmac100_interrupt() directly is obsolete for NAPI drivers and can
invoke the interrupt handler outside normal IRQ serialization while
also ignoring budget == 0 semantics.

Remove ftgmac100_poll_controller() and .ndo_poll_controller, convert
the RX loop in ftgmac100_poll() from do-while to while, and guard
need_mac_restart on budget > 0 so netpoll's budget == 0 calls only
clean TX completions without polling RX or restarting the MAC.

Fixes: 030d9828703e ("ftgmac100: Add netpoll support")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 0801fade5ec29..41b6a5e5e4dc6 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1320,15 +1320,17 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 		ftgmac100_tx_complete(priv);
 
 	/* Handle RX packets */
-	do {
+	while (work_done < budget) {
 		more = ftgmac100_rx_packet(priv, &work_done);
-	} while (more && work_done < budget);
+		if (!more)
+			break;
+	}
 
 
 	/* The interrupt is telling us to kick the MAC back to life
 	 * after an RX overflow
 	 */
-	if (unlikely(priv->need_mac_restart)) {
+	if (budget && unlikely(priv->need_mac_restart)) {
 		ftgmac100_start_hw(priv);
 		priv->need_mac_restart = false;
 
@@ -1725,17 +1727,6 @@ static int ftgmac100_set_features(struct net_device *netdev,
 	return 0;
 }
 
-#ifdef CONFIG_NET_POLL_CONTROLLER
-static void ftgmac100_poll_controller(struct net_device *netdev)
-{
-	unsigned long flags;
-
-	local_irq_save(flags);
-	ftgmac100_interrupt(netdev->irq, netdev);
-	local_irq_restore(flags);
-}
-#endif
-
 static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_open		= ftgmac100_open,
 	.ndo_stop		= ftgmac100_stop,
@@ -1746,9 +1737,6 @@ static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_tx_timeout		= ftgmac100_tx_timeout,
 	.ndo_set_rx_mode	= ftgmac100_set_rx_mode,
 	.ndo_set_features	= ftgmac100_set_features,
-#ifdef CONFIG_NET_POLL_CONTROLLER
-	.ndo_poll_controller	= ftgmac100_poll_controller,
-#endif
 	.ndo_vlan_rx_add_vid	= ncsi_vlan_rx_add_vid,
 	.ndo_vlan_rx_kill_vid	= ncsi_vlan_rx_kill_vid,
 };
-- 
2.98.0.rc1.299.g237ac43ce3-goog


