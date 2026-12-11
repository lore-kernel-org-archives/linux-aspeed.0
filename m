Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7C4606A32F
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5yfHO22
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jltg806kFz2y2f;
	Fri, 11 Dec 2026 13:24:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1233"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796955843;
	cv=none; b=esTQfdVIwbxHjiotuc9bl6jerC9eqKFrx60ViQdREDRIPe/sEP9Qy1dLu7VVhqRWjY/O94bdbCG6ztjRpJW8wQApvUmvK7Kt6JtDmutliR4cMhEASQXXyg7aO8Jw3CKLJxxm2qS7S44owNSnEijqxClDJEQMFnzKTpXVgAFdzrJ0BRCbax384a3R3G4yvIbMdZKaZWk+edb+OOapNmhAenAXlKnwHz60huU0EGOre+Xd+dwWwTixDX7uqoKykOKzwLLDds3l+BrhkJ4pInmHiXMTCFOOQDS25ga8tR6a/lql6xBPcs3BC4ZRyfP3edl+ayqeLGjHpuRr+8Q2FeqO1A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796955843; c=relaxed/relaxed;
	bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Rvjv4HNt3eu5i8UTihQopf06nf8ynBWl0ngMR3k+OsICqAVEshFtA3I0Iay7gqv30RNbrOXDxpai3rO+onrKItYzLcydnBIrKwtV1vY8dbNL/ZALA4xFNR+Yc/cucGcLJ66sx3pboDuAnrPcb3BvcshsN+9rroULyPZfbvX6JRa7WSz+UeIcfeuOu/UqG7OSqo41F4p/i74M3sutXofywloaIh/dTqGM9b+scjxjdh3Ksl4tKVVkf4lEqU5QLVKUqDRtBvaPXPHy/5mL0VyUv7DHoj01egVCyViFzPRJPFVSxOEcvEQUcAbPJu747TDQ9e1vn38In1KByaXmeHaYXw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5yfHO22; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5yfHO22;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1233.google.com (mail-dl1-x1233.google.com [IPv6:2607:f8b0:4864:20::1233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jltg72v8dz2xcB
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 13:24:03 +1100 (AEDT)
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1290953c88.1
        for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 18:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955841; x=1797560641; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=x5yfHO22Z9Z3dEJukuPUp1PGPiXj3seU5eYJqhueQVm2L4EpIapO4oGYrbA+mjP7a+
         S2hEVkAW9RYlEt5NCTwyeQ0qLTKCXhsr4uIPXveD3uXlOs7vN/W+tpTr+1VlzGdAKQsa
         s/Ssgoosp1cmRtvhFH/ES5Qf9QzRquCjtvs79QSkYMnP3UiLKdXXXr/GVbn7jNkc8aq+
         1uzaxaL6xbN/TpB7dx+7kh7uT1y3G7SySKtBjTmfVK5yuO/WOTTRlT20BpcuD9USS4Qy
         UlXNasJQhJTty/Hkh+GvnL8XMaDeVxUdJWzAgaz9e/1jTw2XYKCGOV+Wq+wN5p6FIGsB
         DX0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955841; x=1797560641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=qHT46n++BND+sXKwMW24tvFg5rfqJC/t1Z1gRdi6MAqynKe96GCVEfGcej7NRpTvsM
         LcyrYdEy+bbBq29dtg4h/xgB22tQ34rnNP+glj5GPgV3tueJTV50USze1dsWwmhx582j
         uALWZzkoFZ9P4gQGkgmV9qpIVyIRo3BOTUvLXxquMD4mJ0NoxxhVoU7gn+hhKrNkMZzt
         2ibKP4agm/2chwxBZTISBeco0IYDUhkENgIO+Lh+GTUCGZLOXSBpB73EGBxMaHTq2soA
         M9Wn2Ywrc6VBdTR53szOtqDATpvhxptGdaDnN0SpU3nTqNohySS+hj1ej2X/X5GS+byV
         K3Uw==
X-Forwarded-Encrypted: i=1; AL+hErG+zYLAz97wXR0R4M0wUML35A45gdVtuI2ZxN4RCQNBo7Z5G+U8Hex3FT9W6UKUWkWjPw2xdXeZtmm5BtQ=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9oOWpi+9l6aayd4guuywkU2AMBTqCyva6TIM+O3f4WatOo0CMp
	0A3IpVguHCxaphjBKC3Nu2nP/bg/+hxdKMw3qhV83iWx574/sWqRgj/a
X-Gm-Gg: AZFdTZchtCxixTRAfcyIBVrlAl4lnNa/3QaHL61CbipbLdTC0i38rDVcQC4sgpyKkgI
	Plk36OWA6ILjRBNDAytXneagGkokgYfp2PYx85dqqcEm4Qtpbr9HaknA0DFBiQX+T6QZ00y0IbS
	L1KCB1P5qjOWeofblqt8IukVRK2loyX9hNkELM95+PAnvv1g0Ub0yWrNy94b1FHROp4oGkGIwoP
	opHCCsyNjaaRdokgEvIYRvne6yp3AYp4YQWHpJoY7osxZmeKd53108+vIQjG760dAerpVNhOUm+
	/UrD5C6Td+NZct7TBp1dTiDSg7T22eQMmUoXozoy8lg/ge8ajt3n2N0pYaA3IEIdS3rhLWcl/s7
	nADk14WGIWisqcHY3JW8zozWuSCGjiOw6tGWlA6fKZC5soLJfsFcuOilX+uiYMyyYLsUCrxo02+
	N8m4IXlfDHkbcVpxG/lZm31sehdriG9Px+zh+y6ULZHLAKzo16uvA9JN3gXvxRvWiCiyCV1PDh+
	TZXRBMHPUwdLHwYI2g4tnCT/WHF50n79qyo2rilFtZTCgIl+E+DUMMyJXet77jHFu2XNOnW2KDK
	aUN6oRoHsA8h905r99CcsBfYE288ABjnf+hxBLVBynsxDWE=
X-Received: by 2002:a05:701b:4248:20b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b614dae8c8mr1305211c88.24.1796955841399;
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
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
Subject: [PATCH v5 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
Date: Fri, 11 Dec 2026 07:52:26 +0530
Message-ID: <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2600 secure boot controller also provides access to its OTP data
region. Reference the NVMEM provider schema and use unevaluatedProperties
so common NVMEM properties are accepted while unknown properties remain
rejected. Cell offsets address OTP data rather than controller registers.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
Validation: dt-doc-validate and the selected dt_binding_check target passed.
The binding target used dtschema 2026.4 with a local diagnostic lookup fix
for trailing # in schema IDs. No validation rules were disabled. Two
unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
The valid example passed, and an unknown-property negative control failed
as expected.

 .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
index b8c5cac..d8e19c2 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
@@ -13,7 +13,12 @@ maintainers:
 
 description: |
   The ASPEED SoCs have a register bank for interacting with the secure boot
-  controller.
+  controller. The controller also provides access to the OTP data region
+  through NVMEM. NVMEM cell offsets are byte offsets within the OTP data
+  region, not offsets within the controller register bank.
+
+allOf:
+  - $ref: /schemas/nvmem/nvmem.yaml#
 
 properties:
   compatible:
@@ -27,11 +32,12 @@ required:
   - compatible
   - reg
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
     sbc: secure-boot-controller@1e6f2000 {
             compatible = "aspeed,ast2600-sbc";
             reg = <0x1e6f2000 0x1000>;
+            read-only;
     };
-- 
2.47.3


