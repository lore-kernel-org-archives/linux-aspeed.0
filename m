Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB991606A321
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 21:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U6uD5SFj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpr3F5Q0Cz30C9;
	Wed, 16 Dec 2026 08:36:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::248"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797370004;
	cv=none; b=aCQEfys3d7nZTRfOUVysQuGRQJac3U61RrbloaiPcKbq5nksyQcpFJMmvW6q+YWEXnjjJv778sRLqEa3zIUDGyJQVGbKsmniKc4msl612DT5VWD55ezhsUha094Sk30s0uA1yS5DAo8/3jo9g/Ehb+zWP2LIDqzw24wM/7umsAvo1Vl7GNC+or2EYYlF0NY4IqWHmORyeLv5AnwnCAbP0BJ3mzJl5evg5lOKl8OtGY1Xqv7RQndnNIEffMixGvpIN2orfWhgGshs+1N67yY0JTHt1DI+M0OTI3elb00Z7YDp0/Ir2UxT4h6K+4o0Bd6RzchKDPrti0yGz4uiarWGzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797370004; c=relaxed/relaxed;
	bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=Ya1tJuboMNM1KKrCH1LhTySDyObdutN54QiYEsDW03xYrDmVXhSOEwNuR5VtsOHthbXIJjy4DEjEWdXGDnBIIWaGGqijsyKj070KfiUo/6Nj/4hBNEXBn2usdH6O1S2RYdGBBNl78dpffRW0vPZJ2Qxw3LrfWSI2EyIRJFrG6/3xq9E+gAbVQuPyafdHRMmRjZr7ZSKIEnnKiSMSGEpWQydauFbmlWa/gQhO3BBPqJ6H+kIcPJng7cZfkHBmTAJFpMbQIyOYcl03fnWgdCSPqt1W0hb4U85sbgsLkOgohDpJH58Cdr+kp5r2b8vjrdMjw1Oq9PAwrc8FTjEOpQH58A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U6uD5SFj; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::248; helo=mail-oi1-x248.google.com; envelope-from=3klahawgkdnc7e436krf9hh9e7.5hfebgnq-3li776eblml.hse34l.hk9@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U6uD5SFj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::248; helo=mail-oi1-x248.google.com; envelope-from=3klahawgkdnc7e436krf9hh9e7.5hfebgnq-3li776eblml.hse34l.hk9@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oi1-x248.google.com (mail-oi1-x248.google.com [IPv6:2607:f8b0:4864:20::248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpqql231bz2yf5
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 08:26:43 +1100 (AEDT)
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-57f046962e9so763669b6e.1
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 13:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370001; x=1797974801; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=;
        b=U6uD5SFjBS7ayH6yf3hoqwY+yplDK8d6P7c7olLKvt9pfx6lWrktnM/n3dYInMgSS4
         fE568Lan8M+SDWgYBHO8zu34Elz6l2kJsgCrvFEBmEfumImbXszd3M1YLoux0sPU3HUT
         993GsbB1BtJ7NaWSMFQYMr8j70zO+KjTHQ2LhIN/pksEME1lcuOaMdUQgf88MnAIp03+
         3FXfEsmQMvM7dfhnlEPqG4PvNJTHRuIeXma2DdvlrVFCG1Sg9t0QmjIYzz8OKacBeQZx
         lFVPMM8J6jBGvC6JujHQ5RYfHC7UpLSaThqSBFqg5YY9FPhz9X0RkfbXzSpRFtOrmK8B
         5ZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370001; x=1797974801;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cod/AdKhOa5QZ3EHbZ3g6zjHZlAM8ocpcO3GoWQ3oaI=;
        b=gAVEXJkTGi8gKdeY0hQ/IeCSKFUshgdT2M07mu+ddnKIcGTTxSHfP7cwzwukDyiptL
         Mrhi3sTAIBLh4YYL7tnd7PbkjiI+I9dgnN7u34USlhPjtC2y7zy/P0zg8wZPYF2o2Rte
         8+OwPDIaCocIuJsVUYISduOSr4MTdKb60Uy/DxTwIhf7BNbUvtnVyIFFP8CzDhv4C4Nu
         180Cr6acbO3Dm5P/8iRs8oWth12LSE7v1uBmLoLwZKN4KA53N0KvIzb0aqCqaBHYRjnO
         fEXKA7gpZcnF3mC9SV5OaSUnGJKJR0EkDehX7H1iiKFmj/I6t8gN3agYeqi4wlh+XR3S
         bZ9g==
X-Forwarded-Encrypted: i=1; AL+hErHrd3NoT3uKaDdzl2keRr41rltW2gMPVEJf6wtrNolsZK+YLOstcx6o8xWQFjGXv33hHkXJPN9fjlIyFKk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF4iXxLPdwKwrVfl6vYZZHSmsmkBIjprVdqsHI4R+ANWLJ2Qnzj
	dNpt3IRWJ4RMjxkK7NGA0xsXGcgZGxXbm8+T9PryAr8Pv5DkCS/zUXARIt4oyoG1IuiPzr3g2pe
	KRWqUtq6C75nB1Q==
X-Received: from oigq23-n2.prod.google.com ([2002:a05:6808:8917:20b0:56d:f9ec:4f2a])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:244d:b0:552:2c0b:905f with SMTP id 5614622812f47-581e55fcb67mr934391b6e.10.1797370000507;
 Tue, 15 Dec 2026 13:26:40 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:37 +0000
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
Mime-Version: 1.0
Message-ID: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
Subject: [PATCH] PCI: aspeed: Use fsleep() instead of mdelay() in aspeed_host_reset()
From: Mo Elbadry <elbadrym@google.com>
To: Jacky Chou <jacky_chou@aspeedtech.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	=?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-pci@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_host_reset() is called exclusively from sleepable platform setup
paths (aspeed_ast2600_setup() and aspeed_ast2700_setup()) during
asynchronous driver probe, alongside msleep(PCIE_RESET_CONFIG_WAIT_MS).

Holding a CPU in a 10 ms busy-wait loop via mdelay(ASPEED_RESET_RC_WAIT_MS)
wastes boot CPU cycles that could run concurrent asynchronous probes on
2-4 core Aspeed BMCs. Replace mdelay() with fsleep() so the thread yields
cleanly during the reset assertion window.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Base commit: 9e74372f2d5d (torvalds/linux post-v7.4-rc7).
- Cross-compiled cleanly (W=1 KCFLAGS="-Werror") for both ARM64 and
  ARM32 (GCC 13.2.0) under both CONFIG_PM=y and CONFIG_PM=n;
  scripts/checkpatch.pl --strict reports 0 errors, 0 warnings, and
  0 checks.
- Audited all callers of aspeed_host_reset() (aspeed_ast2600_setup()
  and aspeed_ast2700_setup()): both execute strictly in sleepable
  aspeed_pcie_probe() context with no spinlocks or atomic sections held,
  alongside msleep(PCIE_RESET_CONFIG_WAIT_MS). Verified fsleep(10000)
  dispatches to usleep_range(10000, 12500) (25% max slack) or msleep(10)
  depending on HZ.
- Not tested on physical AST2600/AST2700 PCIe root-complex hardware
  (compile-tested and statically audited only; no physical PCIe RC
  hardware or PCIe RC QEMU model is attached to the build host).
- Disclosure (per Documentation/process/generated-content.rst):
  Analysis, initial patch drafting, and changelog drafting were assisted
  by an AI coding tool; all code, caller audits, build checks, and
  commit text were reviewed and verified by the submitter.

 drivers/pci/controller/pcie-aspeed.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-aspeed.c b/drivers/pci/controller/pcie-aspeed.c
index b7027e2d44..971f11a4e2 100644
--- a/drivers/pci/controller/pcie-aspeed.c
+++ b/drivers/pci/controller/pcie-aspeed.c
@@ -4,6 +4,7 @@
  */
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
@@ -786,7 +787,7 @@ static int aspeed_pcie_port_init(struct aspeed_pcie_port *port)
 static void aspeed_host_reset(struct aspeed_pcie *pcie)
 {
 	reset_control_assert(pcie->h2xrst);
-	mdelay(ASPEED_RESET_RC_WAIT_MS);
+	fsleep(ASPEED_RESET_RC_WAIT_MS * USEC_PER_MSEC);
 	reset_control_deassert(pcie->h2xrst);
 }
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1.987.g2ec0ab4260-goog


