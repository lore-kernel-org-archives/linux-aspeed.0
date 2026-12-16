Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C6D606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/QV/F9w
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzsl1smgz3cJk;
	Wed, 16 Dec 2026 14:28:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797391739;
	cv=none; b=ggL792LWan3De5CN8MOc0LFLk1ORr0vXMEMmBNi6kqbnLjfcrKgIyt3wjGieEd/M6BY1q9a7OQU2W1S6JenKMbtO22RFYd8gdCevCvWNDs0cr4vzgLeRWe+gDCtgLbWJnRVYOGv6inB1vXR1ypOV77voWcazPAsVXDN15WtmRaRLOJZv8CHy/6dHeiZumcsvHjaicqrcH6jxYGfpUg9UsrWfCBaaAdXMQi3yBTJ/fg/Gvd9s+Dvfc9wsh4vMvj/T3pKebg6NtLYgGpFF+C9LqoJftrQhfswa58vsymmpqYLDH5u93z8pMYmrwSYsmTwdsjLvOipvu9qn9sckQbcTTA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797391739; c=relaxed/relaxed;
	bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=nX1PqFoSx4vNFLUs+nXFIhrJroI9wldujHPrAj6eb5YvQsKhWas7SXxCqWzwPQ86HceoMxWnTV+Be4s6Ya/dW9LygUTXCu4a10La9sGN73QzfGr9JbitQhgybUAPbka1nMJ2NPI1vueWwtUR99/0U/S47RuL+HhjOc1+Rb36h5JTUeUABSqZr3ZexESFjJogRW/9uGGvhfaHD5JJQ8ci2Oy7VR6uGbS234UrJPAwls5He8slY/u27Xstne7kc0+A69f/QFDWtsndBBZgjS5vplJTCCxjobAlYZKneJxiDYaI5hyFa8hX3QF/UUyKmsZGW53n86IbQKiCe346fBsK1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/QV/F9w; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/QV/F9w;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com [IPv6:2607:f8b0:4864:20::42d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzsk2yqlz3cJD
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 14:28:58 +1100 (AEDT)
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so704250b3a.0
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 19:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391736; x=1797996536; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=;
        b=P/QV/F9wJW6nywsHTP4Dv+ULrWEDw+RhJKf6K/IYTzebtG0piA/VUkGBKDzEECF0dr
         EkG8j5g7mAryjiKlyG/oYKTeLX5jPT+nNEC7RJOw58Ac9isv2ONThSozLmKH76P9kIfg
         i/c7UentUwd/S/om5eQNZUm38Gc21jYKnrky2kQbQuvE+gdnvp1yj3hUqPa2m1bl3nFX
         Id2oTOLqPBjjqFzdeg8UsKdY2/6s96Osm2j7kBW371CgM1aQnDLPZ3BBWeGfXUwo9F7r
         erfHDRfOYQrPAYoiIsxNfoqR9LeOIqqINYqcFP9xYm7KzkShpXj/UWEuGJhtj4FSWPlC
         d4GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391736; x=1797996536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=;
        b=cWwhINUhysr2hxkG3CK2Ku5e9QH1zA+1ZVjm+T0+gCSbfiAlQQJEJvtz/ZtgIKgbFN
         QY/kmJvC+rqKE6W6Cew8GLiA4NgZcd273hrK7Ho0FTa7neU5IyfA/caXX3pPm2MRUFs9
         ZY4rImt0+gM2S78Js3o2+vpel8Ej0uq0Uipsoz5M7PH4YQse++M3yGfiMKBKw7x77kaQ
         yx9abPUtuEmmSoTFI96gp/rC6cXIxbVr6dji74+kh/u/A9yEF0l22sy9Z8UNVVkUbPsf
         Dh38tjjewn7N9OjEsHHPEo3MYXc0VgDOOTlp2cViyZDQNWap/y7KcMsohghzvj8lHQk+
         1XgA==
X-Forwarded-Encrypted: i=1; AL+hErGP9cFFR/VW0YgzRqh2d2XgZF9rbBofc1Bf/J4qvRwezymENlHuKoLfLUvE6XLQ7T1PLk+Dqd7CLarrzTE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEjK3BNoFuN4zm+vdP4nCFkOj1LWoeL3ajyYC/Ypj/Q7lgDCsuU
	CighRpU1+HSxH1Ai7twZpIVVLekfVPfdynltOza89/7paV3t9AB2gD4j
X-Gm-Gg: AZFdTZeAThOQCxCWXTPQGAy2FeLZ9nkJbQdh9nDS59OYd+grukQWQ0M+yM5LJnoWd9y
	D3pDAqr3xmLPKlJ7FqxzCkvD2k/A4JV4fCkiRWrH0npJ/T4D9iNPE3i0ysvvH62L/MMCjHk+W2e
	HK9W3KdRgQOSuuRIvTQ9xrSnYVVtHz6wFRWIxI1NbpviavZLMklTAib5xOHa4LEWz4/HJOkCpMr
	d4EBwE4AEz8+0taizGtErcY4NV/KwN9LSZ+s9sHVoIm+5KEKgL7g55a/ojAddGEvBbMRcVBMTW8
	Hfph9YiW8j9A7phMM4n/dO+ZFnEO8FsyjJnpHmqVTF1UbeOXmysGxXBHrDglvse3zYqOjzi9TA7
	GafYvM4I+S+PHS3iDXyWDps2KKnFMejSY5ceMyZ3rSnU1itymxdKf6V7PfrWfYdOgMkVquunD/A
	1H4Lq7sW53fkTzrFBUJkALRKH2bbS/xJCtStkQyAbKZAWiB8prhIrGvJGqdZpUKH9A23YFeQ4P+
	h02eEUgUTxkh5GkI8ELZV17BTuEpttQ4LJIjUjBdiEKCQQNgssT6GSak/Ic5UD/IXH7VAApwx/V
	/DlbJAlXZnxTwt1zTXxuAMVKW68GVLiZKZV1spn0Sj91cfbdBhT1Zg2S6OSDKEaVeL9w
X-Received: by 2002:a05:6a00:92a9:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8f0a313aef0mr763615b3a.46.1797391735998;
        Tue, 15 Dec 2026 19:28:55 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:55 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 2/2] mailbox: Add ASPEED AST2600 SWVIC driver
Date: Wed, 16 Dec 2026 08:58:18 +0530
Message-ID: <20261216032818.40643-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2600 software interrupt controller latches doorbells sent between
the Cortex-A7 and Cortex-M3. The receiving processor clears the latched
bit. Use the latch as the transmit completion indication because the
controller has no separate transmit-complete interrupt.

Keep channel ownership in the mailbox controller so clients need only a
channel reference and can share the same controller without sharing
interrupt handlers or touching each other's pending bits.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/mailbox/Kconfig        |  12 +++
 drivers/mailbox/Makefile       |   1 +
 drivers/mailbox/aspeed-swvic.c | 168 +++++++++++++++++++++++++++++++++
 3 files changed, 181 insertions(+)
 create mode 100644 drivers/mailbox/aspeed-swvic.c

diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index ab869769e278..3fcf364df849 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -36,6 +36,18 @@ config ARM_MHU_V3
 	  that provides different means of transports: supported extensions
 	  will be discovered and possibly managed at probe-time.
 
+config ASPEED_SWVIC_MBOX
+	tristate "ASPEED AST2600 software interrupt mailbox"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on OF && HAS_IOMEM
+	help
+	  Enable software interrupts between the AST2600 Cortex-A7 and
+	  Cortex-M3 processors through the mailbox framework.
+
+	  This driver can also be built as a module, called aspeed-swvic.
+
+	  If unsure, say N.
+
 config AST2700_MBOX
 	tristate "ASPEED AST2700 IPC driver"
 	depends on ARCH_ASPEED || COMPILE_TEST
diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
index 45dc59bb3e7f..20e9c4e6e060 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -11,6 +11,7 @@ obj-$(CONFIG_ARM_MHU_V2)	+= arm_mhuv2.o
 
 obj-$(CONFIG_ARM_MHU_V3)	+= arm_mhuv3.o
 
+obj-$(CONFIG_ASPEED_SWVIC_MBOX)	+= aspeed-swvic.o
 obj-$(CONFIG_AST2700_MBOX)	+= ast2700-mailbox.o
 
 obj-$(CONFIG_CV1800_MBOX)	+= cv1800-mailbox.o
diff --git a/drivers/mailbox/aspeed-swvic.c b/drivers/mailbox/aspeed-swvic.c
new file mode 100644
index 000000000000..376e3eb3839a
--- /dev/null
+++ b/drivers/mailbox/aspeed-swvic.c
@@ -0,0 +1,168 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/mailbox_controller.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+/* AST2600 A3 SWVIC software interrupt registers. */
+#define SWVIC_CA7_PENDING	0x18
+#define SWVIC_CA7_CLEAR		0x1c
+#define SWVIC_CM3_PENDING	0x28
+#define SWVIC_CM3_CLEAR		0x2c
+#define SWVIC_NUM_CHANNELS	15
+
+struct aspeed_swvic_chan {
+	void __iomem *base;
+	u32 mask;
+	int irq;
+};
+
+struct aspeed_swvic {
+	struct mbox_controller controller;
+	struct mbox_chan chans[SWVIC_NUM_CHANNELS];
+	struct aspeed_swvic_chan lines[SWVIC_NUM_CHANNELS];
+};
+
+static void aspeed_swvic_clear(struct aspeed_swvic_chan *line)
+{
+	writel(line->mask, line->base + SWVIC_CA7_CLEAR);
+	writel(line->mask, line->base + SWVIC_CM3_CLEAR);
+	/* Complete the clears before changing channel ownership. */
+	readl(line->base + SWVIC_CA7_PENDING);
+}
+
+static irqreturn_t aspeed_swvic_rx(int irq, void *data)
+{
+	struct mbox_chan *chan = data;
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	if (!(readl(line->base + SWVIC_CA7_PENDING) & line->mask))
+		return IRQ_NONE;
+
+	/* Clear first so a new doorbell during the callback can retrigger. */
+	writel(line->mask, line->base + SWVIC_CA7_CLEAR);
+	readl(line->base + SWVIC_CA7_PENDING);
+	dev_dbg(chan->mbox->dev, "CA7 doorbell mask=%#x received on IRQ %d\n",
+		line->mask, irq);
+	mbox_chan_received_data(chan, NULL);
+
+	return IRQ_HANDLED;
+}
+
+static int aspeed_swvic_startup(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+	struct device *dev = chan->mbox->dev;
+	int ret;
+
+	aspeed_swvic_clear(line);
+	ret = request_irq(line->irq, aspeed_swvic_rx, 0, dev_name(dev), chan);
+	if (ret) {
+		if (ret != -ENOMEM)
+			dev_err(dev, "could not request SWVIC IRQ %d for mask %#x: %pe\n",
+				line->irq, line->mask, ERR_PTR(ret));
+		return ret;
+	}
+
+	return 0;
+}
+
+static void aspeed_swvic_shutdown(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	free_irq(line->irq, chan);
+	aspeed_swvic_clear(line);
+}
+
+static int aspeed_swvic_send_data(struct mbox_chan *chan, void *data)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	writel(line->mask, line->base + SWVIC_CM3_PENDING);
+
+	return 0;
+}
+
+static bool aspeed_swvic_last_tx_done(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	/* The receiver acknowledges the doorbell by clearing its bit. */
+	return !(readl(line->base + SWVIC_CM3_PENDING) & line->mask);
+}
+
+static const struct mbox_chan_ops aspeed_swvic_ops = {
+	.startup = aspeed_swvic_startup,
+	.shutdown = aspeed_swvic_shutdown,
+	.send_data = aspeed_swvic_send_data,
+	.last_tx_done = aspeed_swvic_last_tx_done,
+};
+
+static int aspeed_swvic_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct aspeed_swvic *swvic;
+	void __iomem *base;
+	unsigned int i;
+	int irq, ret;
+
+	swvic = devm_kzalloc(dev, sizeof(*swvic), GFP_KERNEL);
+	if (!swvic)
+		return -ENOMEM;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	for (i = 0; i < ARRAY_SIZE(swvic->chans); i++) {
+		struct aspeed_swvic_chan *line = &swvic->lines[i];
+
+		irq = platform_get_irq(pdev, i);
+		if (irq < 0)
+			return irq;
+
+		line->base = base;
+		line->mask = BIT(i);
+		line->irq = irq;
+		swvic->chans[i].con_priv = line;
+	}
+
+	swvic->controller.dev = dev;
+	swvic->controller.ops = &aspeed_swvic_ops;
+	swvic->controller.chans = swvic->chans;
+	swvic->controller.num_chans = ARRAY_SIZE(swvic->chans);
+	swvic->controller.txdone_poll = true;
+	swvic->controller.txpoll_period = 1;
+
+	ret = devm_mbox_controller_register(dev, &swvic->controller);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not register SWVIC mailbox controller\n");
+
+	return 0;
+}
+
+static const struct of_device_id aspeed_swvic_of_match[] = {
+	{ .compatible = "aspeed,ast2600-swvic" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, aspeed_swvic_of_match);
+
+static struct platform_driver aspeed_swvic_driver = {
+	.probe = aspeed_swvic_probe,
+	.driver = {
+		.name = "aspeed-swvic",
+		.of_match_table = aspeed_swvic_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+module_platform_driver(aspeed_swvic_driver);
+
+MODULE_AUTHOR("Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>");
+MODULE_DESCRIPTION("ASPEED AST2600 software interrupt mailbox");
+MODULE_LICENSE("GPL");
-- 
2.47.3


