Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DE0606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 03:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwzC4zCB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzsd4wG8z3cJr;
	Wed, 16 Dec 2026 14:28:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1036"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797391733;
	cv=none; b=UPT1aQAgp23gPgldIvtWXraGMt0JVZl2U/iVXiLzBlr41+BbesiTJ2ZXZiq6qLTjJNlbaoGo9suh6GnogqKeHmJdNCV9YEa7m0pjRZTNN/Q0l5lN95dMOYgU1Elx1hgFYlUB6xjyCYAnYMLEs4B011I/reHiZnvp5dXkxpYYyz1VIFVzTK0vatdSQv4d1lwlmiiFbg++fyumO3EWcXeTInu2VXE3y3db319quhekqyqEpetDA1BWsSUls/nNeWpoRi4TKaI3/n6qhiS03rU5hfKoWUEDzGpGWsZiG6yRtxZOd35ncHiY03SflGTmAB+Haz0s2RQuFJcfW6Y/HW37zg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797391733; c=relaxed/relaxed;
	bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NxhFZDU0/9dBRC2FNGZ8c5h+Q5wuIJBM0QMCVuo3GFEX95ScZWauV1NTjrqwsOcrHfaibIJ86t7C+h9HMbyWb0CXYhJc9eurdVXb7/sIDJ+YsqaY16qQd63iPDpqXOFDwDuQtzc1CVyrZBaB72kjBM9w4toR3uIZxGc7kyJyojngXXMYxMcez9ArKhoHOWZKusN3YmwErdzwNUAagqJKoE7USBEoDwsyhj21149cmcYEAwpFvm7M10FBMIxcEZOYJwt050/UJwxt25JAe2pwD5Fz6AAjNocyBX9xR9lH10q6FHNqiyBu6D8EuiD1t4wb54DxBchpw9ibzaY2BT2Ctw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwzC4zCB; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwzC4zCB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com [IPv6:2607:f8b0:4864:20::1036])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzsc6H9mz3cJD
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 14:28:52 +1100 (AEDT)
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so638128a91.0
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 19:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391731; x=1797996531; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
        b=xwzC4zCBiIo6k4qzSasQpRUpOSa0+nwrGReu+7tMHJ4AyI3KeAFgXL0oNliBQ6UUAt
         reChBKZrpH0ksxs3LxUqWp6Asmfk2LJxeNNU2lfHTkspjJ4dBPgy0O8ck096XHYsUmEz
         EllIMm7Sagk8g7FHdFLW7rf/ivUHm5rAiWDuiInuGWxDMdFyMmVZmdnWBti8RkW478Uh
         cndIXxcyzqP+lH+WMQb32xagBL5qSidCTGgEDFxn5PnGkHnG6cL0uEtYCL8Gw7wHc7nh
         eh/7D88/Xh8FEDxq6YqSYaG3ZO0ZurDBdubPN/YQoVXkToRgZ3hHHIWTIHSlfYAuGMwo
         s95Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391731; x=1797996531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
        b=vNQRKpHNw3ENlqXvoh/3OD7ZwFsAQPYLZP5aRmtV4nAIO730Uz2T/Uv+LbHBkAJlhW
         znYNIJtOFigY3COS4FIP97LCqhI+mPDADTKMq+eG4NhKhOmd38LmPEbbTcLtMYleqItE
         c/cOBoab/LfHVWj02BY0bWBkpyLNmaZmm0mDcEA5fDrHujaUHPdYWukcUTYSkmEjDnuk
         yzNEQL+JDFNceWlyCOIzWDegi+NsYBfE9StwQBibIFojhc6YcM779cLSVivJMG/jJKx+
         A5klVExwxJ0++yrX5nb1mMbIa83QgT2Ygg7rWISIOE5N8TfbRXL4kQobMVeW7uxecb4K
         jJ/g==
X-Forwarded-Encrypted: i=1; AL+hErGJPF/WNV8u9rJxbv2BBvsNEWAXO+ehZK1SxSE4vOBiJ8tiPz559UmxlUWmITMoTHtvOvjLgxra+rBzk/E=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGnmunVlgxIP/wUVOtKJ+vMMmXFbIPg/LY+oxhoSFLPYE3oAIDr
	jnPrscEi1UNX+T5IBMKpTnbJTfGa2izEuT43Be3njIF+HlRDodQkWEYn
X-Gm-Gg: AZFdTZczzfQty2Vc4qHVgOJPW8JjJG9HyrdzMQQTchR01oueH+BEn49XQdAR/3WxRHG
	j1Xoki34uoKZ1MyhGuAFPVCFC5JNnb5bdNGmW+my41hz42Ihmby0CHHuHkTZ4m5SMKLeH5leibt
	g/sPJyzJs0TqQVRVuApmQk8lPeBZAHIn8bfGF43ZdTuDCorNDqQDCapu6/l1jUZeCLHOkEoF9YH
	wOWw9HFeWh2TZ0h05IYrwtjrZWzeeSvtNM8HXtBFA7TuR3JbpQyK0v31LeStW4465Cj9lsppPeU
	I+3pkiwgSKKeNHZx00lQm4dn/2dA0j8FChzlGA7PTFDBuVad13Ul90rysI85akysvtTBXAk/+bb
	KXhl4FOao5eCZvNQPM2eUwVBZiMIedl7vc8LBWezH1ZNXssg9jWr5eLJiHE17OrXPy0fsS4V1iA
	m/fLcyF88uQydg0L1MqTNcaNuMFkdHaVyWglMRMPaQA3zLbMz2RvI3ZfMJUhc3ZgpT2Hrx9eqMX
	ecxVwX8BoUPwWmU1HtyAkNGAcgoH5q64a9IAhrrXTLAwGgFJXYyb+NNqv9dL9wigKy32OCSGeot
	xkDp4utD5P8CmwNw2A2BDcRF2wzPaSl9OlM6ZFMPbU8DLz37wDyVFV8WMzZzoj0/BSCk
X-Received: by 2002:a17:90b:268c:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b94c9eaa8dmr551501a91.61.1797391730376;
        Tue, 15 Dec 2026 19:28:50 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:50 -0800 (PST)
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
Subject: [PATCH v1 1/2] dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
Date: Wed, 16 Dec 2026 08:58:17 +0530
Message-ID: <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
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

AST2600 provides fifteen bidirectional software interrupts between its
Cortex-A7 and Cortex-M3. The A7 receives each channel on a separate
interrupt. Use a channel index to describe both directions of a doorbell
to the mailbox framework.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../mailbox/aspeed,ast2600-swvic.yaml         | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml b/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
new file mode 100644
index 000000000000..db815696c0d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/aspeed,ast2600-swvic.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 software interrupt mailbox
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The software interrupt controller provides 15 bidirectional doorbells
+  between the Cortex-A7 and Cortex-M3. Each Cortex-A7 receive channel has
+  its own interrupt, listed in channel order from 0 to 14.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-swvic
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 15
+    maxItems: 15
+
+  "#mbox-cells":
+    const: 1
+    description: Zero-based bidirectional channel number, from 0 to 14.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - "#mbox-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mailbox@1e6c0000 {
+        compatible = "aspeed,ast2600-swvic";
+        reg = <0x1e6c0000 0x80>;
+        interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <1>;
+    };

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3


