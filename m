Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD55606A338
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiJWdcmW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jltgP13JHz2xf8;
	Fri, 11 Dec 2026 13:24:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1229"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796955857;
	cv=none; b=DxEVCf9H6Ool1o8prG/iRZXJ3DCVV0W7uqCCh498qt70QmUafmHvU0U/iaqizRn46T24bKdZWDhbnR35soDmG/9e0V0tKjVfzkfCkVqifUvENMJh2vRpAREiPESRyxisl/6f35oPaeKPAejqkFazGZVWhwqh2B+NqFdgu61sXryiGt8nf/qT+i5gAB/uROeR8rbidATyrs4D0A7+Addnbr8k6DygbfgW0zDZ9N5AOGFLtLNeXa+HyM8e0DW9Hgyx5sOVxtIjv8YMNFdhxVC7Kj3NklIS68N5cwoi/gM7KPmYPllvnepLakefm6eRb72guAbEPTzKk5McKGYdat3jmg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796955857; c=relaxed/relaxed;
	bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=c4kXC235q3x5mVOOyWGMkrM7dxSsvsKdcH8S+A8GRm5zCxZKLaZBNDJmXC5eIMNKYp15l5cYMRjxm0yJaBVFzvEsZW1XJCI476CDzVl0s94rLN5mZtMKGFzEYjlqN9vt6r4Vv8RK/rAs0OBeYD+AyRTnvFAWN0Ta90aNKMVffFXqMUu7+V/U80idW6QP/vGNyyrt0rtjeQ9TsyifNQTFaYlpDY7jMZAZE18Ykt+zwlasGZiq9b+PqQjICkfOiClx7xyfESU49D9EnJRVXU/JWcH6iqbd7F/DSSmaw6OiYz2hR4ce4keqRORAyGyNAuQoc21H+07r9VgzJRa1+tduwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiJWdcmW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiJWdcmW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1229.google.com (mail-dl1-x1229.google.com [IPv6:2607:f8b0:4864:20::1229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jltgN0zVgz2xcB
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 13:24:16 +1100 (AEDT)
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1059759c88.1
        for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 18:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955854; x=1797560654; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=;
        b=TiJWdcmWVjxhmy/42tCmEn0g66mq2waFtJ8fZp1rSeco1btNa8u87DioPF9zzy1OSh
         PfNA2b5hZqmbryqaWr1Z6afJGhPbvJ/fJ6Kq5gXkigRW5GIqDPWCcFpAIh00g0gwy49x
         Q7B8hY2YzIgjr0IHKhWUGPupeCqKh8uHpMTqCkAorrzRRPdxyTxSQ8cP516SCsYlYyHA
         oK3vkcVV/xbxOYWwqDZ6A59lpvzwPZDolh5qHGbcih2bd2wO5+xRxY6U4ChcNw83aHWN
         J5Tc0Xka/UsnPcKYkG+2BU+0alt8iA279XWFQBw86RO7H9e5RufSKJHI06eqaLdwzSpn
         0Bvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955854; x=1797560654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALfu+9nsM/PJIadcSu6OrNl4CytNU/ZEUqDOvjCjGzc=;
        b=HSYAueUIdael5JplQ1Gt1rRguGWtws4mXXyGFF+kIhS9bnxjwLUUQQFVFu3gq0vLeu
         BzpXwjAOume/7bSUKTL2bzthQr+HlFLjKDECrqIhNXeQzlnRvJ8w6/t1ahmcG5kzOFJz
         LnqJ6hgzU0cRUpuB8DMuVXvmEhipE6Wl5mOqqSkouvdmgMBC0wXV8vg53qy8G/H6CuYT
         688pfWbC+EcMksZWN95YaIhKwZY0L9rZv2OThiHPuPfmLK6cmejHX8QZ1slZV0dyRO9v
         NFYnytR0g7d2ASFOTA8Z55bhbdcPx8jqjJVow00p9xrC+B72LvnsYBuAI///7I52sO8t
         ldKg==
X-Forwarded-Encrypted: i=1; AL+hErE0jgoDXQbAnDFRfXeSSJDJ8BtnTiiIK6pRIP1UE8BxZheu45wcirRJdxpyq+KvRouSe4j9ClpHoAo7rgs=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/vW3O5LPO/cUsdidng0BQSnv7032sPhncNmWrEZkaEm8isJHCP
	LeQ4YIHM4Mj6rr+xszEf0GOVBl7lley0D0feJFm2Ex/Y5YtYO3IXotBf
X-Gm-Gg: AZFdTZdGCMs9OPniLZjKU5D5hA7gbe7SH9m29o+ixxBuEUbO3L05T159Jx6ns8s0fXY
	R4TNMv/0HUvVT/evWr/V4bOprZbuXzfJJZGlCoTYYbisO00hCfJjZL0Afc7u5i+z6A4iEg5kU88
	4FQw0NkadKq18ry3v1trucx3xxq2KpRSpOJ66oUGLPKehPS9EbPUK2jY6Xte4qT7xVDQNuvN/ar
	B+ehy3/g5tvmpJbycwF1+JqNUzWNvMjD/O03SZM/z4VxgfGPT/2KWY6lln17H514c9YCXLPVmUR
	052wxDc1eAyd+JtvWuGpPgTpUD4JvBmVABe0oLBYncod5VVN44l4V8NyTeDf79weATR1odX54yN
	TyqObtBpSzEt9cEOVcF4u1vFTzVeWvUVf0NpsC9mSyPtat3qfOSGb3HRQQBunLNXnze5Lomuju1
	Tnx3uRBMTOfioALXAR/LNZ948Wm88mKvcitEBB3GHM+P0xPCbeglSn4CVC2ILRVFSwcA0S3aYlr
	KRoozLcaWRRkk6hp69TajahdnDrP9TBNsoCcwvvo4INjEOP1AKsVKh6cynS0wVwNqqh2Mx+qn33
	3p3kAapZ2GQujtmpfP/s0c52BerPNJ4ivfO6pBgLkX43fGg=
X-Received: by 2002:a05:701b:418a:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1b614dc9af9mr1196735c88.20.1796955853976;
        Thu, 10 Dec 2026 18:24:13 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:24:13 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 2/2] nvmem: aspeed: Add read-only AST2600 OTP support
Date: Fri, 11 Dec 2026 07:52:27 +0530
Message-ID: <20261211022228.124778-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AST2600's secure boot controller provides an 8-KiB OTP data region through
paired-word commands rather than memory-mapped storage. Expose permitted
words through NVMEM for privileged userspace bring-up diagnostics, which
compare raw OTP offsets with reference reads; no named cells are required
by this consumer.

Earlier firmware may leave the OTP macro in programming mode, so Linux
must establish read mode before using it. Programming protection does not
prevent reads, but the configured secure prefix and SEC54 restrict the
readable region. Snapshot the larger of the CONF0 and SEC54 prefixes at
probe and register it as a zero-filled NVMEM keepout. This includes read
restrictions already established by firmware without checking SEC54 on
every read. The driver never changes SEC54 and assumes its value remains
unchanged while the provider is registered.

SEC00 relocking does not cancel a running command. Since there is no
documented safe retry after a timeout, stop issuing commands rather than
risk overlapping an outstanding operation. Normal reads take less than
1 us; the 100-ms bound is deliberately generous, not a specified maximum.

The read sequence is adapted from ASPEED's downstream driver.

Link: https://github.com/AspeedTech-BMC/linux/blob/769f62b7baa84d6998723b0ea60280e380183553/drivers/soc/aspeed/ast2600-otp.c
Link: https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/

Co-developed-by: Neal Liu <neal_liu@aspeedtech.com>
Signed-off-by: Neal Liu <neal_liu@aspeedtech.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
Changes since v4:
- Use readl_poll_timeout(), delaying the first sample only after commands.
- Reject odd hardware pair addresses and validate spans in read_data().
- Serialize initialization with the mutex, release it before registration,
  annotate the helper locking contracts and enable context analysis.
- Inline the initialization helper and guard against latched failures.
- Use devm_kzalloc_obj() and remove the runtime SEC00 relock readback.
- Snapshot max(CONF0, SEC54) at probe for the NVMEM keepout, replacing
  the per-read SEC54 check. External changes after probe are not tracked.

Host tests execute the driver helpers and the NVMEM keepout splitter with
simulated MMIO: 8192 probe-range cases, filler and boundary splitting,
permitted reads, invalid spans, and timeout latching/cleanup passed under
UBSan. These do not establish the hardware response to protected reads.
The v5 ARM W=1 zImage build and FIT packaging completed. On B650D4U,
the submitter reported exit status 0 for repeated reads, cross-pair and
final-pair comparisons, 40 concurrent reads and a saved vendor-reference
fingerprint comparison of bytes 8172..8183. The running kernel suffix was
-otp-v5-a30f2ecf4825, matching the driver source hash.
Nonzero SEC54 and protected-read hardware cases, induced stalls and
Clang context analysis remain untested.

diff --git a/drivers/nvmem/Kconfig b/drivers/nvmem/Kconfig
index d2f5bb2..65f6a88 100644
--- a/drivers/nvmem/Kconfig
+++ b/drivers/nvmem/Kconfig
@@ -164,6 +164,19 @@ config NVMEM_APPLE_SPMI
 	  This driver can also be built as a module. If so, the module
 	  will be called apple-nvmem-spmi.
 
+config NVMEM_ASPEED_OTP
+	tristate "ASPEED OTP support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on HAS_IOMEM
+	help
+	  Say Y here to enable read-only access to the OTP data region
+	  on ASPEED AST2600 BMCs through the NVMEM interface.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called nvmem-aspeed-otp.
+
+	  If unsure, say N.
+
 config NVMEM_BCM_OCOTP
 	tristate "Broadcom On-Chip OTP Controller support"
 	depends on ARCH_BCM_IPROC || COMPILE_TEST
diff --git a/drivers/nvmem/Makefile b/drivers/nvmem/Makefile
index 5e70bad..ca62940 100644
--- a/drivers/nvmem/Makefile
+++ b/drivers/nvmem/Makefile
@@ -23,6 +23,8 @@ obj-$(CONFIG_NVMEM_APPLE_EFUSES)	+= nvmem-apple-efuses.o
 nvmem-apple-efuses-y 			:= apple-efuses.o
 obj-$(CONFIG_NVMEM_APPLE_SPMI)		+= apple_nvmem_spmi.o
 apple_nvmem_spmi-y			:= apple-spmi-nvmem.o
+obj-$(CONFIG_NVMEM_ASPEED_OTP)	+= nvmem-aspeed-otp.o
+CONTEXT_ANALYSIS_nvmem-aspeed-otp.o := y
 obj-$(CONFIG_NVMEM_BCM_OCOTP)		+= nvmem-bcm-ocotp.o
 nvmem-bcm-ocotp-y			:= bcm-ocotp.o
 obj-$(CONFIG_NVMEM_BRCM_NVRAM)		+= nvmem_brcm_nvram.o
diff --git a/drivers/nvmem/nvmem-aspeed-otp.c b/drivers/nvmem/nvmem-aspeed-otp.c
new file mode 100644
index 0000000..64acb8af6fc1
--- /dev/null
+++ b/drivers/nvmem/nvmem-aspeed-otp.c
@@ -0,0 +1,310 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) ASPEED Technology Inc.
+ *
+ * ASPEED AST2600 OTP Controller driver
+ */
+
+#include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/nvmem-provider.h>
+#include <linux/platform_device.h>
+#include <linux/unaligned.h>
+
+#define AST2600_OTP_PROTECT_KEY		0x00
+#define  AST2600_OTP_UNLOCK_KEY		0x349fe38a
+#define AST2600_OTP_CMD			0x04
+#define  AST2600_OTP_CMD_READ		0x23b1e361
+#define  AST2600_OTP_CMD_WRITE_MODE	0x23b1e362
+#define AST2600_OTP_ADDR			0x10
+#define AST2600_OTP_STATUS		0x14
+#define  AST2600_OTP_STATUS_DONE		GENMASK(2, 1)
+#define AST2600_OTP_COMPARE_1		0x20
+#define AST2600_OTP_COMPARE_2		0x24
+#define AST2600_OTP_EXTRA_READ_PROTECT	0x54
+#define  AST2600_OTP_EXTRA_READ_RANGE	GENMASK(5, 0)
+
+/* OTP macro addresses selected through AST2600_OTP_ADDR, not MMIO offsets. */
+#define AST2600_OTP_CONF0_ADDR		0x800
+#define  AST2600_OTP_CONF0_SEC_SIZE	GENMASK(21, 16)
+#define AST2600_OTP_MR			0x1000
+#define AST2600_OTP_MRA			0x3000
+#define AST2600_OTP_MRB			0x5000
+
+/* Normal reads take less than 1 us; allow a generous bounded wait. */
+#define AST2600_OTP_TIMEOUT_US		100000
+#define AST2600_OTP_DATA_WORDS		0x800
+#define AST2600_OTP_SIZE			(AST2600_OTP_DATA_WORDS * sizeof(u32))
+#define AST2600_OTP_SEC_SIZE_UNIT		(32 * sizeof(u32))
+
+struct aspeed_otp {
+	struct device *dev;
+	void __iomem *base;
+	/* Serialize the complete unlock, read and relock sequence. */
+	struct mutex lock;
+	struct nvmem_keepout secure_keepout;
+	bool failed __guarded_by(&lock);
+};
+
+static int aspeed_otp_unlock(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	writel(AST2600_OTP_UNLOCK_KEY, priv->base + AST2600_OTP_PROTECT_KEY);
+	if (readl(priv->base + AST2600_OTP_PROTECT_KEY) != 1)
+		return -EIO;
+
+	return 0;
+}
+
+static void aspeed_otp_lock(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	writel(0, priv->base + AST2600_OTP_PROTECT_KEY);
+}
+
+static int aspeed_otp_wait_complete(struct aspeed_otp *priv,
+				    bool command_issued)
+	__must_hold(&priv->lock)
+{
+	u32 status;
+	int ret;
+
+	/* ASPEED requires at least 1 us after issuing a command. */
+	if (command_issued)
+		udelay(1);
+
+	ret = readl_poll_timeout(priv->base + AST2600_OTP_STATUS, status,
+				 (status & AST2600_OTP_STATUS_DONE) ==
+				 AST2600_OTP_STATUS_DONE,
+				 1, AST2600_OTP_TIMEOUT_US);
+	if (ret) {
+		/* Relocking SEC00 does not abort an outstanding command. */
+		priv->failed = true;
+		dev_err(priv->dev,
+			"OTP completion timed out (status=%#x); further reads blocked\n",
+			status);
+	}
+
+	return ret;
+}
+
+static int aspeed_otp_init_read_mode(struct aspeed_otp *priv)
+	__must_hold(&priv->lock)
+{
+	static const u32 mode_addresses[] = {
+		AST2600_OTP_MRA, AST2600_OTP_MRB, AST2600_OTP_MR,
+	};
+	int i, ret;
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_wait_complete(priv, false);
+	if (ret)
+		return ret;
+
+	/* Earlier firmware may leave the macro in program mode; restore read mode. */
+	for (i = 0; i < ARRAY_SIZE(mode_addresses); i++) {
+		writel(mode_addresses[i], priv->base + AST2600_OTP_ADDR);
+		writel(0, priv->base + AST2600_OTP_COMPARE_1);
+		writel(AST2600_OTP_CMD_WRITE_MODE, priv->base + AST2600_OTP_CMD);
+		ret = aspeed_otp_wait_complete(priv, true);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int aspeed_otp_read_pair(struct aspeed_otp *priv,
+				unsigned int aligned_word, u32 data[2])
+	__must_hold(&priv->lock)
+{
+	int ret;
+
+	/* The hardware reads two words starting at an even word index. */
+	if (aligned_word & 1)
+		return -EINVAL;
+	if (priv->failed)
+		return -EIO;
+
+	writel(aligned_word, priv->base + AST2600_OTP_ADDR);
+	writel(AST2600_OTP_CMD_READ, priv->base + AST2600_OTP_CMD);
+
+	ret = aspeed_otp_wait_complete(priv, true);
+	if (ret)
+		return ret;
+
+	data[0] = readl(priv->base + AST2600_OTP_COMPARE_1);
+	data[1] = readl(priv->base + AST2600_OTP_COMPARE_2);
+
+	return 0;
+}
+
+static int aspeed_otp_init(struct aspeed_otp *priv)
+{
+	u32 secure_units, extra_read;
+	u32 data[2];
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_unlock(priv);
+	if (ret)
+		goto out_lock;
+
+	ret = aspeed_otp_init_read_mode(priv);
+	if (ret)
+		goto out_lock;
+
+	ret = aspeed_otp_read_pair(priv, AST2600_OTP_CONF0_ADDR, data);
+	if (ret)
+		goto out_lock;
+
+	/* Snapshot firmware's read restrictions before registering NVMEM. */
+	extra_read = readl(priv->base + AST2600_OTP_EXTRA_READ_PROTECT);
+	secure_units = max_t(u32, FIELD_GET(AST2600_OTP_CONF0_SEC_SIZE, data[0]),
+			     FIELD_GET(AST2600_OTP_EXTRA_READ_RANGE, extra_read));
+	priv->secure_keepout.end = secure_units * AST2600_OTP_SEC_SIZE_UNIT;
+
+out_lock:
+	aspeed_otp_lock(priv);
+
+	return ret;
+}
+
+static int aspeed_otp_read_data(struct aspeed_otp *priv, unsigned int offset,
+				void *val, size_t bytes)
+	__must_hold(&priv->lock)
+{
+	unsigned int word_index;
+	u8 *buf = val;
+	u32 data[2];
+	int i, ret;
+
+	if (priv->failed)
+		return -EIO;
+
+	if (offset % sizeof(u32) || bytes % sizeof(u32))
+		return -EINVAL;
+
+	if (offset >= AST2600_OTP_SIZE || bytes > AST2600_OTP_SIZE - offset)
+		return -EINVAL;
+
+	word_index = offset / sizeof(u32);
+
+	ret = aspeed_otp_wait_complete(priv, false);
+	if (ret)
+		return ret;
+
+	while (bytes) {
+		ret = aspeed_otp_read_pair(priv, word_index & ~1U, data);
+		if (ret)
+			return ret;
+
+		for (i = word_index & 1; i < ARRAY_SIZE(data) && bytes; i++) {
+			put_unaligned_le32(data[i], buf);
+			buf += sizeof(u32);
+			bytes -= sizeof(u32);
+			word_index++;
+		}
+	}
+
+	return 0;
+}
+
+static int aspeed_otp_read(void *context, unsigned int offset,
+			   void *val, size_t bytes)
+{
+	struct aspeed_otp *priv = context;
+	int ret;
+
+	if (!bytes)
+		return 0;
+
+	guard(mutex)(&priv->lock);
+
+	if (priv->failed)
+		return -EIO;
+
+	ret = aspeed_otp_unlock(priv);
+	if (!ret)
+		ret = aspeed_otp_read_data(priv, offset, val, bytes);
+	aspeed_otp_lock(priv);
+
+	return ret;
+}
+
+static int aspeed_otp_probe(struct platform_device *pdev)
+{
+	struct nvmem_config config = {
+		.name = "aspeed-otp",
+		.id = NVMEM_DEVID_AUTO,
+		.owner = THIS_MODULE,
+		.type = NVMEM_TYPE_OTP,
+		.read_only = true,
+		.root_only = true,
+		.word_size = sizeof(u32),
+		.stride = sizeof(u32),
+		.size = AST2600_OTP_SIZE,
+		.reg_read = aspeed_otp_read,
+	};
+	struct aspeed_otp *priv;
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	priv = devm_kzalloc_obj(dev, *priv);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->dev = dev;
+	priv->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
+	ret = aspeed_otp_init(priv);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to initialize OTP read mode and secure prefix\n");
+
+	config.dev = dev;
+	config.priv = priv;
+	if (priv->secure_keepout.end) {
+		config.keepout = &priv->secure_keepout;
+		config.nkeepout = 1;
+	}
+
+	return PTR_ERR_OR_ZERO(devm_nvmem_register(dev, &config));
+}
+
+static const struct of_device_id aspeed_otp_of_match[] = {
+	{ .compatible = "aspeed,ast2600-sbc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, aspeed_otp_of_match);
+
+static struct platform_driver aspeed_otp_driver = {
+	.probe = aspeed_otp_probe,
+	.driver = {
+		.name = "aspeed-otp",
+		.of_match_table = aspeed_otp_of_match,
+	},
+};
+module_platform_driver(aspeed_otp_driver);
+
+MODULE_AUTHOR("Neal Liu <neal_liu@aspeedtech.com>");
+MODULE_AUTHOR("Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>");
+MODULE_DESCRIPTION("ASPEED AST2600 read-only OTP NVMEM driver");
+MODULE_LICENSE("GPL");
--
2.47.3

