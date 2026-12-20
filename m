Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2EE606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nKAgz07+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsz2J5k8Jz30VQ;
	Mon, 21 Dec 2026 11:01:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755917;
	cv=none; b=UxNER9lmLg0WI2BslM8hEVGxmocxbKAWuLDUCPY9jDtTrAvnE6DWjVOB5DfeCj35zTX4atnpeTaoWXYa25i0vullLPZT4smfwv9vzZgTdpAIv/mJnai6nmyfX24wJ6W59yIRgkE3nfGPkW2g0LTznBjjK0kNX0NKnG3LDP5d9FKr9niKiYF9l1AwU2WFTbLU4lSr0iqCGV0KycUvwyRZPHaTz+3yH8z+d/js2/KlVyZVf8na7ECjCWuK8lJOV1pjf3hCVq1jEDk9B08n9RAFve+0K/grqHCyFiLwgRO3z9oAvC9RHSHcxtDGD9oWXhw7G13jP7y5iF/eJmZwPmDCVw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755917; c=relaxed/relaxed;
	bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Gh/eNm9xR12uGX8QYwvOWXgjMANwXUv11GrGR3d07+mVbrjwEz2n5n2odzwTFpcjBzVH4Dh+1nmcwi42TP+kj4ykw/KqXVqnAPsESg58zoX+ORjZYW6BVo8BnjjbF+KIY4gbN6Z1SsQ8ax+Y6TzAKpC5m7hGyWTGxkrJIwIDXuTp0FEttm1obYknjUCB5o128S2Ydvr+7+Lrlpw5oAvOob0xQZ0bWU6pjlBIRW7KYwkE9BxwU1d4CXXDO0c1XEoU95o31qhJeNVMCAH9Z/DsysrtnDUGLH/OKfEpem/bmlPL3cpux+9pylPrjzQG1gvayKFVtWex1VF2qY/eTG8ITg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nKAgz07+; dkim-atps=neutral; spf=pass (client-ip=209.85.214.174; helo=mail-pl1-f174.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nKAgz07+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.214.174; helo=mail-pl1-f174.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZY86ND7z3bVh
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:36 +1100 (AEDT)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5298ef30cso29614865ad.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755914; x=1798360714; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
        b=nKAgz07+OtY4/nQEuKdnEBmX1sCGQfs9BRoJVY+cLaBuvX7CvgQfHFJ8e3GRvZfRvR
         Z6igucXudFAUpctRkO4bOl83lKuJYLXWfMTzx08vn9YXu3Lk4r2fB++Gh48FuOIQQQ0p
         7xVzDJUvHFlaiPE3doNQxf4qlPeKZ/mq9eEN3wpuunztomjGugr4LEfE0NaAgDC81iJ6
         v9e1Yr6yaChALgIfUNEuKy22b9rRZg+sX61dZwN+xQUliyZDPiD6TflJqxPrMs92Zsi3
         i1TU1TMk2JWRXrv+dxq/rzxzBWxMORffyEZsWP5qHgzdTs0q+xuY30/NW0SfWelX/Owl
         hXWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755914; x=1798360714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
        b=iT0TUhLzu9dhn1WBL4BohjCnzsw2nLkrb9CggUBXwkqPJptcGrgJ0ay1X2tvjYjWjv
         ZelmBEkDd9jbgLQnLd+aHcHGTMHviacno+/BtZ8KQ8oAMTMSv+XxaqBYgKzlxaL02DJa
         7INWiHEFhGMHi/TJ2ggrcV0ITNhXI/jHDPoIBVgrJHDkf/agz88Glrev2zSjuTEtvc3b
         uiMHCcR0LtYiuX0FpoOgRi8xqb7hotQTF94SwcGuAkDzRa7f0mgJEQMMGDAyispxTnXR
         +QpfwWb+J6fUF2/RA/eQDqeyOacht2IqAbtKGAcLInhzV1RC57cTo1TL+MNplcClzscy
         LpEg==
X-Forwarded-Encrypted: i=1; AL+hErG7UzaTR/LOhTI/WDzNAyo3EJgvwrlUzpqsUcScdZpLUhkPRj6YRdg44kRVq/zjSazatEDq7nUF/Axhss0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGiw7uLXhz29ZA06GbPfqE31a5/FPBrgNOtZNs1rm1YAmrQoVYH
	8QsfxR0tyRLC64Pi4TqiI9jrmU+KCSQmLtP71wOo12Zxk7e4oln91w5yrkVnJkicGFM=
X-Gm-Gg: AZFdTZe3xwm+hM8rbZgFCljJMG9xzKp5tthVY4akdiacJ9fRJrmnQyDOMpd12K+pCsP
	dR3Uz7Ypw/PwLGfRnyogmJJdnYi9XZW4j+Ce2WUksGyAUYwVVIs9xP/Y8Z189fr3eDz+NS80oer
	wA7S9FCFe9CgoLC6g99Vj5u+IBq0S7XDDlEsmhJjwOqyG8Kfc89ChVIXeWXjmdKz4xVQsiRU16w
	SPdD4jbV1yyMAUrC1xITMSi6OSJ+z9vOsOPYt9KC3xz4Pulqlws3q957x4oTdtxWIn7TPsT/Ko7
	2ylkDTwvJ2faw0eL0MXP7Ggv1LER9a8KGlubhqHpQG6RjbxlGtFMoDS4I21bjv5LrZd7K4A10yF
	i8ZaB96f8yyjtsfJmKeFDd5L6qQSdjbb/2m1bSQVdKDBs4a3FCxj2bb2fNa0C7NV4M1aofUi/+k
	w/fQx1nQ7RVrQiaZYo7LJ6XThF5mjSMEwT2XtIh2Hj05RQbmDCByWXh5yluvMfJlnzrYoq4gXjF
	2Rnga093MEn6QcwnXrAT9DPFh5cm/nJMFrb9IBJvgwlt8+JEJSLFghB51G3vcJRxI8n750SAVrT
	xoEF/R5t0OsM4cJvcahqH53S1mt+XO6H7nEICqLxowi9apJxEiGyjnqzEqA+X4fnrhPtYnknnc+
	ldyBsstrQPMeHAE47ch5oqt9BFWmsJVtBlJ4=
X-Received: by 2002:a17:902:c94b:b0:2f5:3a4b:e03e with SMTP id d9443c01a7336-2f58d119995mr34550455ad.51.1797755914254;
        Sun, 20 Dec 2026 00:38:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:34 -0800 (PST)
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
Subject: [RFC PATCH net-next 2/7] net: ftgmac100: Close netdev before unregistering NC-SI device on remove
Date: Sun, 20 Dec 2026 08:38:27 +0000
Message-ID: <20261220083900.1-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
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

ftgmac100_remove() calls ncsi_unregister_dev(priv->ndev) before
unregister_netdev(netdev) so ndp->ptype is removed from
netdev->ptype_specific before netdev_run_todo() runs. However, when
unbinding a driver whose NC-SI interface is still UP,
unregister_netdev() invokes ftgmac100_stop(), which calls
ncsi_stop_dev(priv->ndev) on the already-freed NC-SI device and triggers
a use-after-free crash.

Close the netdev and detach priv->ndev under rtnl_lock() first (and
reject concurrent ftgmac100_open() once priv->ndev is cleared), then
release rtnl_lock() before calling ncsi_unregister_dev() so
disable_work_sync(&ndp->work) cannot deadlock with ncsi_dev_work()
taking rtnl_lock() while netdev is still registered, and finally call
unregister_netdev() with netdev->ptype_specific empty. Also clear
carrier on the err_ncsi unwind path in ftgmac100_open().

Fixes: 3d5179458d22 ("net: ftgmac100: Fix crash when removing driver")

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 570f746e98c3c..8a7b6b2ea631f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -22,6 +22,7 @@
 #include <linux/phy.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/rtnetlink.h>
 #include <linux/crc32.h>
 #include <linux/if_vlan.h>
 #include <linux/of_net.h>
@@ -1599,6 +1600,9 @@ static int ftgmac100_open(struct net_device *netdev)
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	int err;
 
+	if (priv->use_ncsi && !priv->ndev)
+		return -ENODEV;
+
 	/* Allocate ring buffers  */
 	err = ftgmac100_alloc_rings(priv);
 	if (err) {
@@ -1660,6 +1664,7 @@ static int ftgmac100_open(struct net_device *netdev)
 
 err_ncsi:
 	phy_stop(netdev->phydev);
+	netif_carrier_off(netdev);
 	napi_disable(&priv->napi);
 	netif_stop_queue(netdev);
 err_alloc:
@@ -1693,7 +1698,7 @@ static int ftgmac100_stop(struct net_device *netdev)
 	netif_napi_del(&priv->napi);
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
-	if (priv->use_ncsi)
+	if (priv->ndev)
 		ncsi_stop_dev(priv->ndev);
 
 	ftgmac100_stop_hw(priv);
@@ -2124,8 +2129,19 @@ static void ftgmac100_remove(struct platform_device *pdev)
 	netdev = platform_get_drvdata(pdev);
 	priv = netdev_priv(netdev);
 
-	if (priv->ndev)
-		ncsi_unregister_dev(priv->ndev);
+	if (priv->use_ncsi) {
+		struct ncsi_dev *ndev;
+
+		rtnl_lock();
+		if (netif_running(netdev))
+			dev_close(netdev);
+		ndev = priv->ndev;
+		priv->ndev = NULL;
+		rtnl_unlock();
+
+		if (ndev)
+			ncsi_unregister_dev(ndev);
+	}
 	unregister_netdev(netdev);
 
 	/* There's a small chance the reset task will have been re-queued,
-- 
2.98.0.rc2.307.g244b56dba8-goog


