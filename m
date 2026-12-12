Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F10606A31D
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 22:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+ohZX3K
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndjr0MRKz3byh;
	Mon, 14 Dec 2026 09:47:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797068006;
	cv=pass; b=la8fH4EdgHDP14j4gI8K53FBOgab07erTKrUqcoPL4Rg5NDdksLKwe/j2xgT/OIeFfmcemlWiQTFD/iQ9bxn3UaQlmuh9Kdhak3N1sug2QtMvsSGKNWoFjjjmFNC3RK7/eYzTUdGoAU0uStsUn1fipS6qJm5s37/yigpDtPBO96vh6PtD9obhqdI6jyuagLpjqzHGwSWGmbUc9qhr/rnbaf2vYa9E/nL12VQ6pdrbiNVL791hkw36vydeX78CWQpn3UQlGf//YwC5ng/GL4JgVklTqHhinmNX5ZU4+zXmrI7Tg1FiphIDib78Y5FOyD33lk/xnjL2TO6EWKqLcll9w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797068006; c=relaxed/relaxed;
	bh=C+jpYYlxfn9NXzgnzg3q1x0kZaqhzYyiwsDjlhKmpFo=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=n7RMIYBXVy8gYm9bmsVcRawv+2x4ACxm5h42y1/f2Nok3bX/TqlqpU2n0lFI4hzOMnUKk1qaWzbmkJnrDDlWTBtru6+vjSsQXU6evU8mjt+G6IOCIJ3jJBpR0k6OmVCVG3JUyMN1mDXnm+jXNQSWs1TLlSGuweEytL5ozVYZScEzy5vTUHsIT2vDez9yb8PuX5m8+S1w35pWpFNfOAbP6kmbo1XV6PSThOCa58EXxiLMzmCGxRRRwtE3w+NVOPeV7D7l+kbu3MLOTekwnORkYzjvlCxkHrVNbHOLCL5C43GepkjL31us7lq6mer2cpKrcz0FjYb5f7kWGnFkEd2fGA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+ohZX3K; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+felixmarti.microsoft.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+ohZX3K;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+felixmarti.microsoft.com@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmh850s2fz30CZ;
	Sat, 12 Dec 2026 20:33:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9DC914147F;
	Sat, 12 Dec 2026 09:33:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797068002;
	b=RfNVbpIbZY3oqGDdL+1pOFVWT1qc0U79qcQ6aBx/slnmVKtBc/Qa26bs75aJrWfEEbRi
	 6wxy9HKak6+HSvN+zeK5wDGFljA2FopuU81QxJshH0Ihs3AAcqjoAVzkgr5/bdeBcQb73
	 yypT3dYehbIuilEU2nocMCycvtC7mFFjepoJ68yycGThGnSjYWFg1obfs4LYW0WoLFJQp
	 H9aj80IyT8zSPOpEHorq9D/+LHZAqUl1JA0rsxpiFzNrB40B0piJKUqadcUr1WNeo59Qn
	 q7H3FRTDiop4z1xH2PmzmF1Js/SSW3gcqNeLfv8fEpMcYICCRlG03z5QoEhXFixNxDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797068002;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C+jpYYlxfn9NXzgnzg3q1x0kZaqhzYyiwsDjlhKmpFo=;
	b=PH7e8HHgTNHkxLNVfwP9SmTITWOJQWISeuB8an7WZYDmogFKEcOrQrONEjsqbN9X4UBb
	 pEusDWsleguPUs76vY4OWX3BWjJJYZZ06SiPMPdxe9dLMeRqWJFQ+dadNZkDpQEjP1zGN
	 LsSpJAV8Kw9ZvtV+jEL8m9c92HrMbZ+plRjnKQ0FKn0OZwL2LdREvBxi+mhvAzxCpy7eM
	 76Efpac5d1disggBeBNKQiZk7ftItmLyhlUgV4GdnjkwgHt+yrLC3IVhMXYmDFSg2w/b5
	 xUwm59o9DUC/funmPadVddWUg69R4Cbj0gacLqq0PLlXigVn/T1fYtTvZPcrRGM8BVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97D5E1F0156E;
	Sat, 12 Dec 2026 09:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068002;
	bh=C+jpYYlxfn9NXzgnzg3q1x0kZaqhzYyiwsDjlhKmpFo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M+ohZX3KQ2gFOU7ovqSVUzifpKA20bNwSdzuQez4o+oKRWSbZAwe2jl50CcWZteGa
	 Yx09cwz9C/jrY8Rr/KFUjf426ySYDYhwb1Zy5VFQF8lLZRizb1bUyI+m7gloIe2gTR
	 okOYsCB0q4fxSqSi16QLYVsQCXLqH1DBGEetzTu2gvPrOTwwP/MHpmVGyV38VphNHr
	 /8WoYo0e2MMBs7HGf/dDrlAHEqwZ0UuXgvXuGf+YYnCXM3JFWg5bToN6bA267AMmWu
	 LBlJ0qUNFSH5SbKsdhK8EGGO96g5Rx56wcOpx+g9jmL/o86NWIRlDLYUiBEAuNNAeu
	 XPKy6Mk/sCGkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22F2C52DB2;
	Sat, 12 Dec 2026 09:33:21 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:33:19 +0100
Subject: [PATCH 2/2] i2c: aspeed: unregister adapter and free IRQ before
 asserting reset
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
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-i2c-aspeed-v1-2-eb797754ee51@microsoft.com>
References: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
In-Reply-To: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, 
 Benjamin Herrenschmidt <benh@kernel.crashing.org>, 
 Joel Stanley <joel@jms.id.au>, Andi Shyti <andi.shyti@kernel.org>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Brendan Higgins <brendan.higgins@linux.dev>, 
 Tommy Huang <tommy_huang@aspeedtech.com>, linux-i2c@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797068000; l=5436;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=ozQvJLKXe4RCoeavNa5s9lbwps1YylOfhiOok3TS7wI=;
 b=2WaWHDpQef40/61u/e6t28gU4+qbq2+TTcwO/vUpKZpKGIIyPQoAKi0/g7P8Jf+7d9nPG3kiy
 VrF3+bv58Q1CwLP6UQm1fGbs7VtojddBtzMB8PzCGVTVNC1AnG2RG7G
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Felix Marti <felixmarti@microsoft.com>

aspeed_i2c_remove_bus() asserts bus->rst before calling
i2c_del_adapter(&bus->adap) and relies on devm_request_irq() teardown
after .remove() returns. Upper-layer client .remove() callbacks invoked
inside i2c_del_adapter() or a late interrupt can therefore access MMIO
registers while the controller is held in reset. In addition, bus->rst
is acquired via devm_reset_control_get_shared(), so probe failure after
aspeed_i2c_init() leaves FUN_CTRL_REG and INTR_CTRL_REG enabled when
sibling buses keep the shared reset deasserted.

Unregister the adapter before disabling the controller, ack any latched
interrupt status, synchronize and free the IRQ via explicit
request_irq()/free_irq() before asserting bus->rst, check
reset_control_deassert() and irq_of_parse_and_map() errors in probe, and
quiesce FUN_CTRL_REG / INTR_CTRL_REG / INTR_STS_REG before asserting
bus->rst on probe failure.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) while auditing Aspeed I2C bus teardown;
the unbind-under-reset race was not triggered directly, and the patch
was compile-tested (W=1) on i2c/i2c-fixes and regression-tested across
repeated sysfs unbind/bind cycles on 1e78a080.i2c under 2-SMP
qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical
AST2400/AST2500/AST2600 silicon attached).

Fixes: f327c686d3ba ("i2c: aspeed: added driver for Aspeed I2C")
Fixes: edd20e95bca4 ("i2c: aspeed: Deassert reset in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/i2c/busses/i2c-aspeed.c | 61 +++++++++++++++++++++++++++++++++--------
 1 file changed, 50 insertions(+), 11 deletions(-)

diff --git a/drivers/i2c/busses/i2c-aspeed.c b/drivers/i2c/busses/i2c-aspeed.c
index 22732409c658..e03b806bc234 100644
--- a/drivers/i2c/busses/i2c-aspeed.c
+++ b/drivers/i2c/busses/i2c-aspeed.c
@@ -142,6 +142,7 @@ struct aspeed_i2c_bus {
 	struct i2c_adapter		adap;
 	struct device			*dev;
 	void __iomem			*base;
+	int				irq;
 	struct reset_control		*rst;
 	/* Synchronizes I/O mem access to base. */
 	spinlock_t			lock;
@@ -1020,11 +1021,20 @@ static const struct of_device_id aspeed_i2c_bus_of_table[] = {
 };
 MODULE_DEVICE_TABLE(of, aspeed_i2c_bus_of_table);
 
+static void aspeed_i2c_quiesce_hw(struct aspeed_i2c_bus *bus)
+{
+	writel(0, bus->base + ASPEED_I2C_FUN_CTRL_REG);
+	writel(0, bus->base + ASPEED_I2C_INTR_CTRL_REG);
+	writel(0xffffffff, bus->base + ASPEED_I2C_INTR_STS_REG);
+	readl(bus->base + ASPEED_I2C_INTR_STS_REG);
+}
+
 static int aspeed_i2c_probe_bus(struct platform_device *pdev)
 {
 	const struct of_device_id *match;
 	struct aspeed_i2c_bus *bus;
 	struct clk *parent_clk;
+	unsigned long flags;
 	int irq, ret;
 
 	bus = devm_kzalloc_obj(&pdev->dev, *bus);
@@ -1048,7 +1058,9 @@ static int aspeed_i2c_probe_bus(struct platform_device *pdev)
 			"missing or invalid reset controller device tree entry\n");
 		return PTR_ERR(bus->rst);
 	}
-	reset_control_deassert(bus->rst);
+	ret = reset_control_deassert(bus->rst);
+	if (ret)
+		return ret;
 
 	ret = of_property_read_u32(pdev->dev.of_node,
 				   "bus-frequency", &bus->bus_frequency);
@@ -1087,17 +1099,23 @@ static int aspeed_i2c_probe_bus(struct platform_device *pdev)
 	 */
 	ret = aspeed_i2c_init(bus, pdev);
 	if (ret < 0)
-		return ret;
+		goto err_assert_reset;
 
 	irq = irq_of_parse_and_map(pdev->dev.of_node, 0);
-	ret = devm_request_irq(&pdev->dev, irq, aspeed_i2c_bus_irq,
-			       0, dev_name(&pdev->dev), bus);
+	if (!irq) {
+		ret = -EINVAL;
+		goto err_quiesce_hw;
+	}
+	bus->irq = irq;
+
+	ret = request_irq(irq, aspeed_i2c_bus_irq, 0, dev_name(&pdev->dev),
+			  bus);
 	if (ret < 0)
-		return ret;
+		goto err_quiesce_hw;
 
 	ret = i2c_add_adapter(&bus->adap);
 	if (ret < 0)
-		return ret;
+		goto err_free_irq;
 
 	platform_set_drvdata(pdev, bus);
 
@@ -1105,6 +1123,19 @@ static int aspeed_i2c_probe_bus(struct platform_device *pdev)
 		 bus->adap.nr, irq);
 
 	return 0;
+
+err_free_irq:
+	spin_lock_irqsave(&bus->lock, flags);
+	aspeed_i2c_quiesce_hw(bus);
+	spin_unlock_irqrestore(&bus->lock, flags);
+	free_irq(bus->irq, bus);
+	goto err_assert_reset;
+
+err_quiesce_hw:
+	aspeed_i2c_quiesce_hw(bus);
+err_assert_reset:
+	reset_control_assert(bus->rst);
+	return ret;
 }
 
 static void aspeed_i2c_remove_bus(struct platform_device *pdev)
@@ -1112,17 +1143,25 @@ static void aspeed_i2c_remove_bus(struct platform_device *pdev)
 	struct aspeed_i2c_bus *bus = platform_get_drvdata(pdev);
 	unsigned long flags;
 
+	i2c_del_adapter(&bus->adap);
+
 	spin_lock_irqsave(&bus->lock, flags);
 
-	/* Disable everything. */
-	writel(0, bus->base + ASPEED_I2C_FUN_CTRL_REG);
-	writel(0, bus->base + ASPEED_I2C_INTR_CTRL_REG);
+	/* Disable everything and clear any latched interrupt status. */
+	aspeed_i2c_quiesce_hw(bus);
+	bus->msgs = NULL;
+	bus->msgs_index = 0;
+	bus->msgs_count = 0;
+	bus->master_state = ASPEED_I2C_MASTER_INACTIVE;
+#if IS_ENABLED(CONFIG_I2C_SLAVE)
+	bus->slave_state = ASPEED_I2C_SLAVE_INACTIVE;
+#endif
 
 	spin_unlock_irqrestore(&bus->lock, flags);
 
-	reset_control_assert(bus->rst);
+	free_irq(bus->irq, bus);
 
-	i2c_del_adapter(&bus->adap);
+	reset_control_assert(bus->rst);
 }
 
 static struct platform_driver aspeed_i2c_bus_driver = {

-- 
Git-157)



