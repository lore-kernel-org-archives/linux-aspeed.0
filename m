Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3404E606A31D
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 22:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwFktuLQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndjv4PcCz3bjc;
	Mon, 14 Dec 2026 09:47:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797068006;
	cv=pass; b=OdAIy3h538KFHPBaG56z/XBnwvQA1ilYuxn5F0lBd6ZiGMK3gXnNuoeWeNh6drmUc9YOgCZaWcd2o/uZsTDrADrp0I6xvfGnTZyAedp7/uckR7dHnbun4tguugnZcAtm/grt+yAgeTZCOr2acRMYdTtotDwPxTjs0FD1VnTU8uK3TAZG89odE3Lfzh3pP+3RNScvXff+0rEeS01w0m1JxWlSZd8EahIDvDaz6Qe4LFXWDMqAPSya5/BPI7ffIf+YyOVKn8Rf6Tj4VUdtKyMGrwZnzmejzYK7f7Bniujnm5k49H3A3SCb9H6zzTeYMEG/ZIw7virb9/F2sYKEfZ0RIg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797068006; c=relaxed/relaxed;
	bh=QFbJX4P4iD+Dk+YMgTQd3SlnGZGp1dhbqMANif3srEw=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=VdeLryOEEdvQMKZ9hRhonxYav4jQxcnk8+NCcwQE1ZRULPFVNNBHm879cbwXVwIw1eV6TqHHVH0g7JNWCPll4FULPX4OQi8RxlSnAN+vLTkTCPAaFYWvP6cPt5xprVE+SKeAQ5KF2wtkPKF3OONhxkbTt8mvpA16v3x/1LlWkK8IN78hhaUgpQxMwyGVJwspRFs1YWgwAo8DPo1LsvdhZD56o5/nIvNFGsV+DQGNesG8xKUa1v8L+xhLC4o7iX6yHKoTI6Ykkejc4hJM0GjWNWaA3p+WARVAuu6HFUfvEaeufv19rvCkYNT1QFz3BgToHLla4jt+KcGBn0woNXmc3g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwFktuLQ; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+felixmarti.microsoft.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwFktuLQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+felixmarti.microsoft.com@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmh852LNtz3bfY;
	Sat, 12 Dec 2026 20:33:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A3F2D61E73;
	Sat, 12 Dec 2026 09:33:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797068002;
	b=mNxUcR1c5pjnWEHbx1jb9EiZXTtOBDeiuIpd7CzW5AXzHpD7BEFf5097Pt2VtVby8z3f
	 1jmPNjeA3AqySL3d26MulhLr/bhqgJX83mL4673OQFE/Hjbpo8q283Odv4K+ML1lcZp1z
	 xCE2bXk4VU0PJqGMZwAaFKX7TU2HLqC65FAwChE2dlWna36wxnvSc4QdoyMDEyFpzKrhV
	 dhEGEIc45QxIi/XR+i6g+JiABIY9iDdkA286FDxHRHU6SW1lTtjd6+XA16mib9PSQoxuo
	 3XmcdVx0NCMWCux8Faudi8C8dMY3PekN6bey9uNHB11aOfVgguW3CWWGsZyQL4ZHhsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797068002;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QFbJX4P4iD+Dk+YMgTQd3SlnGZGp1dhbqMANif3srEw=;
	b=MAUDg3uGJxXGeWoEbxF/5r/zeNrx66cZu7ok9hYrDHcYOxK9riLpb5zecESnCGyENB+l
	 P/5zWSqR7BQoVMoNT+yg8GT1x+nnnJybI4Y9slmtcmhVb8cs9Ck3PvpzaH6Z54QreTEq2
	 pjGOveDiV+wzf5sE5JQXaAMj0slPBq9XYr2iJjnaRO2aJ4sQadto+taBZvxEQCtdlivvq
	 wZvHByXnVkvodcuUw9fhwFp+1cl7jl5oNUTtv4DulAIYvborrqIeo5S0a+38NkvVKRU9Y
	 f8j2Vtj2ZA8qga7JHkxCxAIA0PH3diG6SOI2vT67sAOv4ptUlayWhxWtliBq21ENxfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B8E41F0156C;
	Sat, 12 Dec 2026 09:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068002;
	bh=QFbJX4P4iD+Dk+YMgTQd3SlnGZGp1dhbqMANif3srEw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fwFktuLQzIaOg7Pxo3ZegizarDCL7mnyEozrJBZ+LKmqpD5IGlxHQ8rUSafASd0/i
	 h9QaDcDQIpnrWt+lpcp0EyHykWn/b5lxRgI0I9cgfrGuTnqo2ImT+juzT24v7iezDH
	 uq6mvTJd82TqVjZf+u4m/DID+7GiZhZpwFD6Fucg1aPCthRNaihO45kxRjp0CQhRCt
	 KToGEr6GATSrUQr+SBaYYcKWLqM5ipM3rpe72uZ0PbmDkK0luB64+Tqif2yw1CUNeP
	 muHeI2wDchflSC/TNzXVQhiLKFF8IBpEL8ehbaoVKeKfMQiOT1H0/PYS4VFTa3W3tm
	 ED9TrJWvozQSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E854952DB6;
	Sat, 12 Dec 2026 09:33:20 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:33:18 +0100
Subject: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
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
Message-Id: <20261212-i2c-aspeed-v1-1-eb797754ee51@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797068000; l=5516;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=QT+M6yzdZ6Bye4P/e56eY6dKR/NQuL0J46t9bUTqn8M=;
 b=RyBIpSALfcPRrocly6TwjIM5em0vQFgZJB2OgMmBIXRBfMoKwrNjHJMF//wltlArSS69zbaeK
 2FcaoT8XPh9DTFC3dB84fLpd4PVQi/NfDpM+BWVBAd2ybz7NJX80YEs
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

Callers such as i2c_smbus_xfer_emulated() allocate their i2c_msg array
and data buffers on the kernel stack. When wait_for_completion_timeout()
expires in aspeed_i2c_master_xfer(), bus->msgs is left pointing at the
caller's stack frame while bus recovery or controller reset runs
unlocked, and bus->master_state is only cleared when it equals
ASPEED_I2C_MASTER_PENDING. A racing interrupt on another CPU before
recovery/reset masks interrupts can therefore dereference bus->msgs
after aspeed_i2c_master_xfer() returns -ETIMEDOUT. In addition,
aspeed_i2c_recover_bus() issues ASPEED_I2CD_M_STOP_CMD when bus->msgs is
NULL (both at transfer start and after timeout), which previously hit
the !bus->msgs error path in aspeed_i2c_master_irq() instead of
completing bus->cmd_complete.

Acquire bus->lock first on timeout; if an IRQ already completed the
transfer (bus->msgs == NULL), return bus->master_xfer_result directly.
Otherwise clear bus->msgs, bus->msgs_index, bus->msgs_count,
bus->master_state, and bus->cmd_err under bus->lock, mask any armed
master command bits before running bus recovery or controller reset, and
allow ASPEED_I2C_MASTER_STOP to complete bus->cmd_complete when
bus->msgs is NULL.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) during OpenBMC AST2600 I2C timeout
debugging; the cross-CPU timeout-vs-IRQ race window was not triggered
directly, and the patch was compile-tested (W=1) on i2c/i2c-fixes and
regression-tested on 1e78a080.i2c under 2-SMP qemu-system-arm (-M
ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical AST2400/AST2500/AST2600
silicon attached) using a loadable module inducing timeouts via
disable_irq().

Fixes: f327c686d3ba ("i2c: aspeed: added driver for Aspeed I2C")
Fixes: fee465150b45 ("i2c: aspeed: Reset the i2c controller when timeout occurs")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/i2c/busses/i2c-aspeed.c | 59 +++++++++++++++++++++++++++++------------
 1 file changed, 42 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-aspeed.c b/drivers/i2c/busses/i2c-aspeed.c
index 0ff95416fcf1..22732409c658 100644
--- a/drivers/i2c/busses/i2c-aspeed.c
+++ b/drivers/i2c/busses/i2c-aspeed.c
@@ -458,16 +458,14 @@ static u32 aspeed_i2c_master_irq(struct aspeed_i2c_bus *bus, u32 irq_status)
 		goto out_no_complete;
 
 	/* We are in an invalid state; reset bus to a known state. */
-	if (!bus->msgs) {
+	if (!bus->msgs && bus->master_state != ASPEED_I2C_MASTER_STOP) {
 		dev_err(bus->dev, "bus in unknown state. irq_status: 0x%x\n",
 			irq_status);
 		bus->cmd_err = -EIO;
-		if (bus->master_state != ASPEED_I2C_MASTER_STOP &&
-		    bus->master_state != ASPEED_I2C_MASTER_INACTIVE)
-			aspeed_i2c_do_stop(bus);
+		aspeed_i2c_do_stop(bus);
 		goto out_no_complete;
 	}
-	msg = &bus->msgs[bus->msgs_index];
+	msg = bus->msgs ? &bus->msgs[bus->msgs_index] : NULL;
 
 	/*
 	 * START is a special case because we still have to handle a subsequent
@@ -714,27 +712,50 @@ static int aspeed_i2c_master_xfer(struct i2c_adapter *adap,
 						bus->adap.timeout);
 
 	if (time_left == 0) {
+		enum aspeed_i2c_master_state orig_state;
+		bool do_recover;
+		u32 cmd_reg;
+
+		/*
+		 * Clear bus->msgs and reset master_state under bus->lock first
+		 * so a racing IRQ on another CPU cannot dereference the
+		 * caller's stack-allocated msgs[] after we return. If an IRQ
+		 * already completed the transfer in the race window, return
+		 * its result directly.
+		 */
+		spin_lock_irqsave(&bus->lock, flags);
+		if (!bus->msgs) {
+			int res = bus->master_xfer_result;
+
+			spin_unlock_irqrestore(&bus->lock, flags);
+			return res;
+		}
+		orig_state = bus->master_state;
+		bus->msgs = NULL;
+		bus->msgs_index = 0;
+		bus->msgs_count = 0;
+		bus->master_state = ASPEED_I2C_MASTER_INACTIVE;
+		bus->cmd_err = 0;
+		cmd_reg = readl(bus->base + ASPEED_I2C_CMD_REG);
+		if (orig_state != ASPEED_I2C_MASTER_PENDING &&
+		    (cmd_reg & ASPEED_I2CD_MASTER_CMDS_MASK))
+			writel(cmd_reg & ~ASPEED_I2CD_MASTER_CMDS_MASK,
+			       bus->base + ASPEED_I2C_CMD_REG);
+
 		/*
 		 * In a multi-master setup, if a timeout occurs, attempt
 		 * recovery. But if the bus is idle, we still need to reset the
 		 * i2c controller to clear the remaining interrupts.
 		 */
-		if (bus->multi_master &&
-		    (readl(bus->base + ASPEED_I2C_CMD_REG) &
-		     ASPEED_I2CD_BUS_BUSY_STS))
+		do_recover = bus->multi_master &&
+			     (cmd_reg & ASPEED_I2CD_BUS_BUSY_STS);
+		spin_unlock_irqrestore(&bus->lock, flags);
+
+		if (do_recover)
 			aspeed_i2c_recover_bus(bus);
 		else
 			aspeed_i2c_reset(bus);
 
-		/*
-		 * If timed out and the state is still pending, drop the pending
-		 * master command.
-		 */
-		spin_lock_irqsave(&bus->lock, flags);
-		if (bus->master_state == ASPEED_I2C_MASTER_PENDING)
-			bus->master_state = ASPEED_I2C_MASTER_INACTIVE;
-		spin_unlock_irqrestore(&bus->lock, flags);
-
 		return -ETIMEDOUT;
 	}
 
@@ -970,6 +991,10 @@ static int aspeed_i2c_reset(struct aspeed_i2c_bus *bus)
 	/* Disable and ack all interrupts. */
 	writel(0, bus->base + ASPEED_I2C_INTR_CTRL_REG);
 	writel(0xffffffff, bus->base + ASPEED_I2C_INTR_STS_REG);
+	bus->msgs = NULL;
+	bus->msgs_index = 0;
+	bus->msgs_count = 0;
+	bus->master_state = ASPEED_I2C_MASTER_INACTIVE;
 
 	ret = aspeed_i2c_init(bus, pdev);
 

-- 
Git-157)



