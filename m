Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0856D606A680
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 09:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjYX3DXH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm3ZY1TqFz30T9;
	Fri, 11 Dec 2026 20:05:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796973086;
	cv=none; b=H+0P7+gzUeYrkeWtvJFDyp/NPRTdyFPQPITtRveyTN8Ag6KWQLekhoXlrlJH4Ew774EFtPwj8k7EcZ17RYBp28z7/872mRh0+DCyOU6PZ3o3bmvCQMD/x/YD914w45Rx8BUPxPhfk54T3ib5nD9WEYMn2tTHWg4Ps2sOs/dY46r1YP1NUNP+u2KjWsDtAbCq+Es8LAYBKFFP25dlnj+EFqjOe5q3b2lDXIst0Z5/Smr40U7w8UgiWbOSQZVASjuu4rxbZLs0A2Ae+l8N/T3XpImPTxBLbEWgtplBFYMbfkpkPvtpcvqmsSBFjKvEG50KKUXZjh7ZLqWfc2LSZrWX3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796973086; c=relaxed/relaxed;
	bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc; b=Gl8X8Lt05/iTVpZ8CBIsr+EnLC4k3hhjVObyWHzkCBI7y9wUI+ZnKzHXlv5QZyEzL8ZOieACXzDRL4ZDnh/dd/et4oDp8yXCTAikMuf375midqW0Pj5Vpmk/Gczy5VZMPDpM8lpagUTlPdFiHRrUHaBGB+g7w/2Dc4XcAvlllCjG0wCdwsQ91QylU0e7TanL9olWMkN8K3TaWjxsZsEdX5isyuovqnm5G1RRcdmzoZK9YfS1UUcxsYG4zkE7yNn1s73YfX/HpSFkPt8u91WKyqi6ZFZjKeIgRyQfEhXlq2gceyNe1p32/SaWi6uNF792FCHwxV8VJk1UJEEEE07itA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjYX3DXH; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=mike.quanta.115@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjYX3DXH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=mike.quanta.115@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm12h5F0Pz2xfX
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 18:11:24 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f11330e550so3269765ad.0
        for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 23:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973081; x=1797577881; darn=lists.ozlabs.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=;
        b=pjYX3DXHGYHhmexWVcGvrj4maIDY2h8zastnPMaQeFpPQ7jNCQoIn/ALvz75K/y2FM
         VXSohh3I3fnQJck3gJsFQBTlpGSPJmVChcaokLJN96bFUPG9fCuDXeFWU64oOnt4kwzZ
         Qar8efjx83aLhVVxBvIsBRLyV+bVRw9KC1cPLknZNhW2HVNk5B27PD0AbsVmMIHzAL1z
         SSUG9stS9mVP/XWetkgJFkFzBlKJqp7mgaShTVGK4e5mKMZUb7EL1GYRyyukmGmWRUCh
         uCaYwdip/iOnQrrIxyV6QLesqz9srVu7YaZowmOI9cSEPjkaFOpIw68Zvw4P+vFM2ZDK
         KdxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973081; x=1797577881;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AHxu9FxnZ2KdY1WrFQLeEBJkLKsHGjfV4wAgkBunnSE=;
        b=Z8t/KjLap6l1AHazu9O4vtl0loDseLjWIuWpq441kM6qkG6GdBHR934EHl8+1IWvM1
         7y8KYprPlNaW5Fw6oW7U518bQNIKUgB832wLK88K2WJCXYP8WKMf6ThhlNmEy+s1fxTX
         3Gqw4K31czFRQmlmyFunqmubhmwHURvbm8WvXs8xSSWiBol2SlZ6ikBggtgN+TX4BBe1
         rzuev86UHZPWA4Ek4uskFB7HA7ODMXMFgZNWH5BJJC4y/CJD0hYlxb0qo7PCt4492fGS
         u2rzuorsA2amB6jx+bie6y+EXOp9ViPcffNxrEwbFcNqhTx27cwpWLNh0N+YAfEGns6X
         q4BA==
X-Forwarded-Encrypted: i=1; AL+hErEY/3QJz9iIPA5o+eEEvlZnj/LFh5TEMMb0TRH9/IinkY8m9hrAYsVfCT6THl4VoiftVAUfS5u+9cVHyLM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGLEipaGJkCmlcVQhJLJr+OKIamlhK+DP1aZKMW9eEVZvyPehQ7
	mgBRAAtSND0YNq7xLFEshurZV6FYGVC7nyoA6AMTbxs2VpFdBwc5TAwt
X-Gm-Gg: AZFdTZfz633GXvqGKQ+QlePbicKTRF06b4+3VaCK1v9tm+RrAB/FpWU4iwQI8neNanm
	iulsI2ELj4ycJxfyl4hYQvbWIP/Rwhj1XWyW3DkCwJSfFfh8mQPRhiCKK80Gfuoni7X8rjj8OPC
	+IXsYtg2uLcYKybk7AS4jy3ByKfHVcvydmxNInZnOJkIyt1aKtx2jvY2kCZgaLhwk4A1TTSu5UI
	nKsza4qEXowxYf8pw6cTZy9vCjtIwGQ4Cive+gEpnuf8kYnzUBQL99/KygVCRvk4fmBUYs4L8/u
	i/CMjupSuqylgzt2K17rlV2CG+kEq9THe2f3iDQiigCi62Jfn7I9iEBhrJapEoYPrnRK7SFvSkS
	JcYCPTyfAFG4qKmGl8XtGQLMPp8ztBzQBfrS4jEx/4wMQrzzPaIc1FC9E1xoLTjtABUEVyQWy8y
	4YPJT9qUyD5Nidy+jy7JTL++q3sB4//Wrf4hWkZVFraUGuXkb7CaBmIW+nmdLSfIrJxbPWCFYnR
	ij8DmY8jZHudWKG9LSzQ/JBlyyN5PHm5ufjRpgIYKTgYmIMi81QNCDnDQo2l2Ggjw6IYyILDUYA
	Mux1xF5f1Wj6x6RnPeDgwSHFVzjTFVMCGpYnPqpKXVFnLciqK896U5abUrIQ8prly1aokQ==
X-Received: by 2002:a17:902:cf0a:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f47bc637c2mr17625415ad.35.1796973081330;
        Thu, 10 Dec 2026 23:11:21 -0800 (PST)
Received: from [127.0.1.1] (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f5dsm9959485ad.36.2026.12.10.23.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:11:21 -0800 (PST)
From: Mike Hsieh <mike.quanta.115@gmail.com>
X-Google-Original-From: Mike Hsieh <mike_hsieh@quantatw.com>
Date: Fri, 11 Dec 2026 15:12:39 +0800
Subject: [PATCH v2] ARM: dts: aspeed: clemente: Remove nct3018y rtc node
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-clemente-remove-rtc-v2-1-9c344714582b@quantatw.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23MQQ7CIBCF4as0s3YMUKHoynsYF3ScWhIBpVhNm
 t5d4sKVq5dv8f4FJs6eJzg0C2Se/eRTrFCbBmh08croL9WghDJSSYl048CxMGYOaa5TCLXujBD
 U7skQ1Oc98+Df3+rpXD3kFLCMmd2vJWz7vzVLlGh3A+nOds70/fHxdLG48tpSCrCuH9OULASzA
 AAA
X-Change-ID: 20261211-clemente-remove-rtc-557600c39c6c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, Cosmo Chou <cosmo.chou@quantatw.com>, 
 Potin Lai <potin.lai@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>, 
 Mike Hsieh <mike.quanta.115@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796973163; l=1303;
 i=mike_hsieh@quantatw.com; s=20260522; h=from:subject:message-id;
 bh=gji1JtQGfzrDyk+1mVGBcoWAqlkuoZQMZPG3Bmhe958=;
 b=qTe5nNHDywOkdbLfN4JGazhoDfLkJ9SF/bNUKrbl+x93Yk+5vtVG1xkMSg6NCXfOxOAkvrrk3
 jxpidL9voN4B2rcVneIcyRKOqPlQBLftj8Qa1ZyZkf0mq9ESb8LS+gG
X-Developer-Key: i=mike_hsieh@quantatw.com; a=ed25519;
 pk=DRIErV0xX0KMBlR/irAsbuN4L3egitHbC8FHruUH4HE=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Hsieh <mike.quanta.115@gmail.com>

The Clemente platform has a second source RTC chip (PCF85053A) that
shares the same I2C address (0x6f) with the existing NCT3018Y.

Remove the statically defined nct3018y RTC node from the device tree.
The correct RTC driver will be dynamically detected and instantiated
from userspace/early-init script at runtime.

Signed-off-by: Mike Hsieh <mike.quanta.115@gmail.com>
---
Changes in v2:
- Fix Signed-off-by to match the sender address
- Link to v1: https://lore.kernel.org/r/20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com
---
 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
index 820d39a92974..51e90a4fba0e 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-clemente.dts
@@ -958,11 +958,6 @@ io_expander3: gpio@21 {
 			"",
 			"";
 	};
-
-	rtc@6f {
-		compatible = "nuvoton,nct3018y";
-		reg = <0x6f>;
-	};
 };
 
 &i2c7 {

---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-clemente-remove-rtc-557600c39c6c

Best regards,
-- 
Mike Hsieh <mike_hsieh@quantatw.com>


