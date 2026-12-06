Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8D9606A324
	for <linux-aspeed@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbVWCX98
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDCp18zXz2xKQ;
	Mon, 07 Dec 2026 05:24:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796581478;
	cv=none; b=DcDIZWp+9dI8Lgxl8/xKCkRD/dwIgd1ZsdReGU1mqGqjImyfhyBBcakljhFSm0BSoMABPmgM3ABwM4Dx2a1Aj6Yy/7fI+JhO8NNEqGdZDDiaClwb2rRNBxeiBB0fhvLXxQZXNHcsrmnPo4XVMkiN8UlZMyE2ssk78Bc8R5rbbOhoZl9iJ/Kz5p+PFekhEi9fTemeKPNSYW8quGvPD8RwOO69OUNTULt33kEOYt0q+Pl5xQ5EtmPfJzk8FebP/TgQq96x1tNhiz1aexRCOl0mLeSHBXexpd+Qoreb5w/SyfAAS5mxv+40w5eD1WjAq/6vkuq+PQaZN94T9q6LvCV3Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796581478; c=relaxed/relaxed;
	bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=W9TC7FEY8Xrmf2VtPMSZyMpqtPICZkU0wChHN78WBa5NrMX4kWbRI7nGUHucFE3LekXTC003Oj9tOzBGfv9SKWJM3/KBpAPsJ7X5D8YWwq8AF9OtNB4h6TA47VcF/l5UU1IhOyZUGY0a3GGQXvszjdRq1CoTm3uwJtop8Q01UGRzsY2DXNnWfAZUuqP1uf4tZ4p0EYWIyrvA4WqsWD1axrEeJd+4Tg7lba9/G9cUjHmMBr6IrFi2vctR8NHtwKKD2uMHmD7/iwFmBw40BC3l/FNjSNPJOVhehbEm5S7j/ymohPnxvh2zf01ZZiWGydk6IfrqtPKdjeIAK+5elyXGDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbVWCX98; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbVWCX98;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com [IPv6:2607:f8b0:4864:20::132f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDCm5428z2xDD
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 05:24:36 +1100 (AEDT)
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-33fb4680717so2055288eec.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 06 Dec 2026 10:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581475; x=1797186275; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=fbVWCX98iL3efJK36bw51PUkMZPv0GK/y6l1AamAeZ2Ffq5mKj1wmpcc5NMSF3GXaK
         mud7MuT1YSzd/AHKo+tXcOOdwqy5HUfOToaDQZRs165uyM/kSKELe3sTkZmNtNlZxX7w
         D9POwqPDZi0nIzzje1XjvLa+2JbX/FUSZPuZZ3AH+NzBPcBWI7joJ/v6DujDZmBmw2mv
         TJzQIqKwtpgjnUIkhVUZgVPD8Hm2G1CLCFP5zYUhC8RTcTLkrLSgMsmKZoOr/s+3px38
         bboQ5onm4u3V1yA2P9+TzVZq0JadSVTTPVCkA0QJqrOc9J/Kt3B48INdjYl1l7K5h/BW
         FOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581475; x=1797186275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=tVg01Ft16fA86NZmLnYMjPWQD5Tr55i+SvLBSWD5L0ftOp0+lSsqtEkvNskh+xjJia
         yazWP8TDY8aIRC9gBQ3VaCW/q7iiYG13yht7UBcHzAeKC20V9FhJuxjIdYea9sKZRrOG
         b5O6F99nT1CKSgnfHTOrtFG3/MVQm7xRlvZhFWqpO95PEQdgJG0vH74vzdTwBzE0wYdZ
         4rUVlH/rVyIJeoXJg/5JAfIRihRDSv7GHZK900cWv22P06jiV+Vf0JJkF+GWdWv4yZ6t
         laxqv11XGDeTfxw/Mve8VMMsJcTQEijVeNI1i+T5WEeZkwUACNsstwkX+B+qP1/YNXlv
         RPRA==
X-Forwarded-Encrypted: i=1; AL+hErFVriDMqDaMph1B2Mc1AJu2K8hZmxxajW+laS7n8Koam28QKRw8S4ayt3I3ev3hYpzrM/hWhWUWAU3FzTI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGBnPgKha4+s/qSDdMq7F6EcqeSDgLKqYKx5hNYEonN+tnbfIPv
	jQ279INg72nwEBR6WBEdwUWTB5uSpZjcrggdooVXeex+GlAvDvyNhDgz
X-Gm-Gg: AZFdTZc0X1FepRSQCUI8LRJeFVvM+kKVqCqham6wjwOw/iJIE44enCD5dNL/sDYisJw
	uPJPvGC0fWCtVovdHeqZWWCihhtbQVI2SoREtDzfert7KjwiN7Ig4mO1/52GcoxdkMX3texln6e
	4cm6rmf29/SFZ3P4KMswtd+PpSj4QKZ0AbQxilIQ5wAbFsidCFCBMX3aRtHT6ON9zVstgQ068r0
	u9voulJETeFT+CTVtZmgRC82klZ7ECbPIe+q7UUI2aWkmKGT0fPp5/07GlppMhxS19dau++dAC7
	ISAbsI75oj1YUDy+ocB2UhayLXAEGi9ViLRxGGiJuMpkqUtF7SC7mNTnRsSi3yufxmGm+KAtq+L
	z1XFXmA90NGtZOv0ObIU0EV6sVrAdfRykn6Q6+6O33rURcADMKqrePXFAqxkerakH3MdGZrxAIr
	fJ7aoFxRI6/onjNvjaIZsnUu8fOSAYid8n0f0nqlQI1aDX8DY3Xab+jkeazMJH25LJrJ7v7CzlV
	OIKsZytfHY4LYjy20Tdp/Onh8FtJ95cJnpGEonPvSv+0Py0WhmpL8bRkunxJ/zPf/xASDZZlqGS
	ydI9ASkv94ahkbPUxqO/XaGCTUPYGuVAzrFlzUnR4AochEU=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr11233378eec.23.1796581474617;
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Sun,  6 Dec 2026 23:53:01 +0530
Message-ID: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Describe the SCU and reserved DDR resources required by the AST2600
Secondary Service Processor. Keep the lab firmware layout and window
size policy out of the binding.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..abc9496f022e
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,35 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
+  system control unit controls the core and configures its DDR window.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. The DDR
+      base must be aligned to 1 MiB.
+
+required:
+  - compatible
+  - aspeed,scu
+  - memory-region
+
+additionalProperties: false
-- 
2.47.3


