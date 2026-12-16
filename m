Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C670606A331
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyN3V/vH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq03f1vyYz3cJk;
	Wed, 16 Dec 2026 14:37:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::432"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797392254;
	cv=none; b=azN62/kkSshN3YDKaAyW7sLhqD1X+0EwX0U0eWDLDh17Fk4jgjwy6o81JJiAv3pdpG6WmSY8OdDlULNh5IC9TY92Pndkz3IzpyBCpVDL3x2kgMaCQYbpViXd4yb3n3r8unI+JPI7xons4jghfvG9+1qUmy+8M/TdF1/yMlh2wzM0EW8nUkCstfKSxWZt8B9VoaENW/Ou3rcM6d1xStqe/EL4XBVmrq1HefFS8L5i0fek/i4/w2QNlu3vn1yLb55c0wDMDqUyBrsWEnYA2SlTQcc+kZgMXzXNTYYkMr/i6ZF9aSNymCBiU0PuQFSTBQZkNDKOXoE/6CAJbkfxOWitWA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797392254; c=relaxed/relaxed;
	bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DLlSYWl44M3MH+rcmKobnF8E0ut5H6/Hb6Wurrbg3dWK/6oWDtUcuDOKJjbsZkWtBzkCba1HenBD2UcWHzGDUpGSKA+AXFofF6dyszVa8muu4MZVQLuAGP5EZfqQOcXVoYZ6LnKNUov670MPotB1GU/39NI/UFVrbL3Hobw2Hy8E8cOvN/Vse5CdkJJHvu7mcSezApfbF/XWz304IoRnJJyCJ+QGE+VADH5SocGfzfEYb67NyyENjz9Pv1UQNsL7ngK/5rKLlIlo3c/eKl7Sz18srIgudSs09sCyeQQT/YJ2CbjZcwEuu5ZZ9TCRs0JJt+LBiMIDyCegdPd+vlnogA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyN3V/vH; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyN3V/vH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com [IPv6:2607:f8b0:4864:20::432])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq03d4LDPz3cJD
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 14:37:33 +1100 (AEDT)
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso699410b3a.3
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 19:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392251; x=1797997051; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
        b=DyN3V/vH1F7mU93n7He+5LTcjXorCxWF38Hts8zaQIjiPvFGQJqjVhTkPOwMpnFAzp
         uGY0SIHcog96FyOeL1xcrWIq4vGlmIQ14DEcEn8H3VTuNZfcYiNs1C9XV0rWmH26JXpl
         zxOdFNKWuXY9uR6T4lzYPhiZiIZwWDDz75UJGUwxMRlVsuh7Wd99a/7FykG6CvAJGzId
         4BVCpKDvghemtNGYowcJ896JHKBrboE14uXGWHD9D1vV8iPjpNcdssRePqWJPYGlbfpz
         lq0wc8NG1W4G4OlyG4wvrz2jvZE+yX1ilqSXGfA943pzQ3DvSKTuHcx8hczAOcMWsLOw
         L8ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392251; x=1797997051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
        b=NVIhQH0GnkGtaJaviSs0BhilDgmqnsNiaFUk2mYvkf83ydX1rlDu3IBhBe1HBwDp3X
         v1rnyZQF9XmLaIa0bQDmkzy6OVnNuE0s1yuolbadwfP4e4WAvS25VpioxlTA/l9qbMjk
         6C1kJC1vszQxWtx5so0oMvhlsZlOLvqhsBkwbOpQrcJKrPBNKvznxL8iegq0c86gzkYf
         R/4+7jcwOLJq/uwrLr4rfcF/Jm8zBskW8LxbuKj+oBwBZ4n5D0ZWrui7RSgb0HvDo25w
         bSl6ovA869sq6vsdYkdwt1tNNKlBBA9xfu/0VM0UOZpQwvKz3S3HlR43u6dgsXYGvvgX
         p+Iw==
X-Forwarded-Encrypted: i=1; AL+hErH12HhUt0br21daSHOPq2E3N4wHiC8Q7MiDkqeleyiZMbkrLPMlMXKweivJqL6xKGdzJFJaO46Mw2U4xac=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHehhBe2W3skiLiyMtf8dHA/iF5VbumCDuZqB8Mbz26BRiI+2Qk
	C0jik3o+B37yPI00tynGiRJaoOSGgcm/QaJ71UNgmfO/xmT7dOekja+q
X-Gm-Gg: AZFdTZdNi1bKp68JATOwZQVqzaDazw5PeB4EyFa6VlRvBzBlCItZbgNubLPuzZw2tGO
	1QxXlDUDb8oBoSW0MnK6fsm9dlZp/IxkKwHiSLGqDLnadGb4tiPti0Ddyp/hCfs8JCphZIubIp1
	RXT017KsUNKe3/fAtxIxhZMt+gRfS/dje4CK+oPbwNFkmuvhn8frFQoJLfivRxXOTvv01ectVCF
	MVMcHH+ycaaJkSDT02pg3W8ws6OuC1Y7M15gAljuQcqc3eHngZqKY/UgUmP8j9M2Bt4yyfNr3Kr
	ClPxY9ir2J30B45dNWFJT/rNFp6qMuZY6FALLuuW1ZvtFRCctnV9n6AQnmuus6j8FDSgramcruj
	brmHx2XFEZ4ZkT6F2fOkSP3KbNzqAt/pg76PiRhc2XYMoX49skxawO+yK+4lIDRROY7nP7olGuI
	G8Kh5zvh03sR/9r5l8mLxrZeVVqlqykBXnMB4r/n2DDkHmyfNPdtEnrZfFLy8rPsG9Toi6XKsI5
	oGzLd5LUc29d2ZSfDS+wzai15DR72HND4vY6IhukuzTQWJMhjniQjidZCsh+SKuWelH/+1ofBwt
	aGOSU8N4veJGZlcEnVzOC8iQRo8qL4lL6i7vZcjPb8pIGW24F4OWo3ayhmhSkuwLrSnk
X-Received: by 2002:a05:6a00:1390:b0:8e2:80ca:532f with SMTP id d2e1a72fcca58-8f08c54769amr984408b3a.32.1797392251380;
        Tue, 15 Dec 2026 19:37:31 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:31 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 2/3] remoteproc: Add ASPEED AST2600 SSP driver
Date: Wed, 16 Dec 2026 09:06:58 +0530
Message-ID: <20261216033659.46486-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The AST2600 SSP shares DDR with the application processor. Its firmware
window maps device address zero to a base selected by the SCU, which
also owns the CM3 enable and reset controls. An existing configuration
may belong to an earlier boot stage, so Linux must establish ownership
before replacing firmware.

An asserted reset does not establish from the available specification
that previously issued DDR transactions have drained. Register the
processor for bring-up, with firmware writes and start gated until
that prerequisite can be established.

Link: https://github.com/AspeedTech-BMC/linux/commit/e2eb082ff25be4e8f0728ff06f9c7fe78953a7c9
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/remoteproc/Kconfig              |  14 +++
 drivers/remoteproc/Makefile             |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c | 146 ++++++++++++++++++++++++
 3 files changed, 161 insertions(+)
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c

diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
index 70dec8c3fe4e..d739094da58b 100644
--- a/drivers/remoteproc/Kconfig
+++ b/drivers/remoteproc/Kconfig
@@ -32,6 +32,20 @@ config AMD_MBV_BRAM_REMOTEPROC
 
 	  If unsure, say N.
 
+config ASPEED_AST2600_SSP_REMOTEPROC
+	tristate "ASPEED AST2600 SSP remoteproc support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on OF && HAS_IOMEM && !CPU_BIG_ENDIAN
+	select MFD_SYSCON
+	help
+	  Expose the AST2600 Cortex-M3 Secondary Service Processor through
+	  remoteproc. Starting the processor is gated until its DDR stop
+	  and reset requirements are established.
+
+	  This driver can also be built as a module, called aspeed_ast2600_ssp.
+
+	  If unsure, say N.
+
 config IMX_REMOTEPROC
 	tristate "i.MX remoteproc support"
 	depends on ARCH_MXC
diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
index 689686de0d41..019e3d068fc1 100644
--- a/drivers/remoteproc/Makefile
+++ b/drivers/remoteproc/Makefile
@@ -12,6 +12,7 @@ remoteproc-y				+= remoteproc_virtio.o
 remoteproc-y				+= remoteproc_elf_loader.o
 obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
 obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
+obj-$(CONFIG_ASPEED_AST2600_SSP_REMOTEPROC) += aspeed_ast2600_ssp.o
 obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
 obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
 obj-$(CONFIG_INGENIC_VPU_RPROC)		+= ingenic_rproc.o
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp.c b/drivers/remoteproc/aspeed_ast2600_ssp.c
new file mode 100644
index 000000000000..ba879b0ead97
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp.c
@@ -0,0 +1,146 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/align.h>
+#include <linux/bits.h>
+#include <linux/err.h>
+#include <linux/ioport.h>
+#include <linux/limits.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/remoteproc.h>
+#include <linux/sizes.h>
+
+#include "remoteproc_internal.h"
+
+#define SSP_CTRL_REG		0xa00
+#define  SSP_CTRL_EN		BIT(0)
+#define SSP_MEM_BASE_REG	0xa04
+
+struct ast2600_ssp {
+	struct regmap *scu;
+};
+
+static int ast2600_ssp_prepare(struct rproc *rproc)
+{
+	struct ast2600_ssp *ssp = rproc->priv;
+	unsigned int ctrl, base;
+	int ret;
+
+	ret = regmap_read(ssp->scu, SSP_CTRL_REG, &ctrl);
+	if (ret) {
+		dev_err(&rproc->dev, "could not read SSP control: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	ret = regmap_read(ssp->scu, SSP_MEM_BASE_REG, &base);
+	if (ret) {
+		dev_err(&rproc->dev, "could not read SSP DDR base: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	if ((ctrl & SSP_CTRL_EN) || base)
+		return -EBUSY;
+
+	/*
+	 * The SCU reset state does not establish completion or cancellation
+	 * of outstanding DDR transactions. Refuse to overwrite the window
+	 * while that condition remains unknown.
+	 */
+	dev_err(&rproc->dev, "SSP DDR quiescence is unverified\n");
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_load(struct rproc *rproc, const struct firmware *fw)
+{
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_start(struct rproc *rproc)
+{
+	return -EOPNOTSUPP;
+}
+
+static const struct rproc_ops ast2600_ssp_ops = {
+	.prepare = ast2600_ssp_prepare,
+	.sanity_check = rproc_elf_sanity_check,
+	.get_boot_addr = rproc_elf_get_boot_addr,
+	.load = ast2600_ssp_load,
+	.start = ast2600_ssp_start,
+};
+
+static int ast2600_ssp_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	const char *firmware = "aspeed-ast2600-ssp.elf";
+	struct ast2600_ssp *ssp;
+	struct resource memory;
+	struct rproc *rproc;
+	int ret;
+	struct device_node *scu __free(device_node) =
+		of_parse_phandle(dev->of_node, "aspeed,scu", 0);
+	struct device_node *region __free(device_node) =
+		of_parse_phandle(dev->of_node, "memory-region", 0);
+
+	if (!scu || !of_device_is_available(scu) ||
+	    !of_device_is_compatible(scu, "aspeed,ast2600-scu"))
+		return dev_err_probe(dev, -EINVAL, "expected an AST2600 SCU phandle\n");
+
+	if (!region || !of_property_read_bool(region, "no-map") ||
+	    of_property_read_bool(region, "reusable"))
+		return dev_err_probe(dev, -EINVAL, "expected a dedicated no-map memory region\n");
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &memory);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not resolve SSP memory region\n");
+
+	/* The exclusive DDR limit must fit in a 32-bit SCU register. */
+	if (memory.end < memory.start || memory.end >= U32_MAX ||
+	    !IS_ALIGNED(memory.start, SZ_1M) || !IS_ALIGNED(memory.end + 1, SZ_1M) ||
+	    resource_size(&memory) > SZ_512M)
+		return dev_err_probe(dev, -EINVAL, "invalid SSP DDR window %pR\n", &memory);
+
+	if (of_property_present(dev->of_node, "firmware-name")) {
+		ret = rproc_of_parse_firmware(dev, 0, &firmware);
+		if (ret)
+			return dev_err_probe(dev, ret, "invalid firmware-name\n");
+	}
+
+	rproc = devm_rproc_alloc(dev, dev_name(dev), &ast2600_ssp_ops,
+				 firmware, sizeof(*ssp));
+	if (!rproc)
+		return -ENOMEM;
+
+	ssp = rproc->priv;
+	ssp->scu = syscon_regmap_lookup_by_phandle(dev->of_node, "aspeed,scu");
+	if (IS_ERR(ssp->scu))
+		return dev_err_probe(dev, PTR_ERR(ssp->scu), "could not resolve SSP SCU\n");
+
+	rproc->auto_boot = false;
+	rproc->recovery_disabled = true;
+	ret = devm_rproc_add(dev, rproc);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not register SSP remoteproc\n");
+
+	return 0;
+}
+
+static const struct of_device_id ast2600_ssp_of_match[] = {
+	{ .compatible = "aspeed,ast2600-ssp" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, ast2600_ssp_of_match);
+
+static struct platform_driver ast2600_ssp_driver = {
+	.probe = ast2600_ssp_probe,
+	.driver = {
+		.name = "aspeed-ast2600-ssp",
+		.of_match_table = ast2600_ssp_of_match,
+	},
+};
+module_platform_driver(ast2600_ssp_driver);
+
+MODULE_DESCRIPTION("ASPEED AST2600 SSP remoteproc driver");
+MODULE_LICENSE("GPL");
-- 
2.47.3


