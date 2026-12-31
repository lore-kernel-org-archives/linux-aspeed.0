Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DAD606A686
	for <linux-aspeed@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0QZhgnV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0TVL5Twpz2y32;
	Fri, 01 Jan 2027 01:15:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798726506;
	cv=none; b=iLDXoddFT4C1BqCATrNTn44Vrrtr7jH8f64Kl0kOq7KhOgarRIQ0fcjeeLZoNrLBvhWugXpKicmuriewxLeR1Awv3cd1UUTj7/pm+Rpg7WVQfDDgLy79ipN0QguMvtsUBIEVDmfmT8yO2pHxsgVsGlHSo0anmX0l66q0DRju+yym3+yhS/ZJ03xAZb16KFu8EYI0jNkAEg90c5XqhIVTnzeuU53lk/NWFqCJNVg6vjNiGbTPZ+TVOi6dv/L1UlWRMvO+3/HgXEW696G3XD/edUw90c/ibJlD+U91E9fC2EHvxJxVlEW4/CcARcSMBv+hC1AqjWDVDDm3re4sV84gkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798726506; c=relaxed/relaxed;
	bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NKtvi1OJ7CR5WqSLLrDjd5boUTE0m78sfd4dW3/609UkdLOQuPQPRJIsZfWii2c9SQ7IQfJpMHQws5BESfLF6BT5R2dNZak8Sr56PZ14CfYVq7VDeJCxsauar/QlhQDpsuutXrwhweT6kYTOUg7T1VRSWfLhI5LG1PQc+bQ3dS1tERONVPmVaoOd+++RDxx9wyJerSQFnBk7mp8acVvWDkE5vNW+x4hP+p5yf4LjbYF3Us6dedK10z89L9j2DGRkI/iU1aVyfQjjv1JbnW/HjWWRYLZBM6L917QXvKQfktRCYztq/vBrbt1uO0A65MMpSrn5jcE0oUPR52WhW+B2wQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0QZhgnV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com; envelope-from=peteryin.openbmc@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0QZhgnV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com; envelope-from=peteryin.openbmc@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52c.google.com (mail-pg1-x52c.google.com [IPv6:2607:f8b0:4864:20::52c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0TVL0NQ7z2y2T
	for <linux-aspeed@lists.ozlabs.org>; Fri, 01 Jan 2027 01:15:05 +1100 (AEDT)
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so6246632a12.1
        for <linux-aspeed@lists.ozlabs.org>; Thu, 31 Dec 2026 06:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726503; x=1799331303; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
        b=b0QZhgnV0wiKs8GmPtwzdJDEvY7ZoGPHTL2wjEo1XAkKfMnwHLqUA3QS+93C46x5fF
         k60t5fxoKvbzXvnjbdtEnYdBBPocQd/0BSU1Q28m0Y/yG6mBDb3zlxfvdY+B4FZanc0q
         r+SVDzXXtRcxdR5VoWPmXLTtneAqqWVdY5nPsJl+Z4JdCK3ZyyxNv79w8Uphi2vgEBkZ
         +1s7YUR5io/BgjbkuwcpwzJzAGY+V+RySSq5Yh8BjaZoTj3pdfdxhPv3CikSK6fOcHPh
         O36e7foePmIbYxaWnlOxRSD37Ll57ewCQxQ9v0pwgu+vb7BjEG3sQwpp1uoTyoBPB/i+
         sxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726503; x=1799331303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtMwx2l1qOjCCXMDKkKEgMnuK8SIPANMJj2AuBW596w=;
        b=A+I0c5GkdhuflJtAdGHAucjjuvHVJnU9CSonazLijC+sMwdbcpuOqbVKRd0Dl2I3M+
         caBgsGbs2bxpxVCk5C3kjIXpRpz9fjPH06unQcmUe9M9P94SU/Zy/1GhxHHG7yjtaGl1
         ti38hDtVX5AdqLKBs3Ys/OJwsIc/2lXJHIk99f2VlM4c33X4ITr8c/qQNSbYtmQvpGS8
         v0hO1DSXAOdiRp/x/lc5J+4JXtRE71ioHynXs+13UhWl1aFZXkJoyYyqCPZDkJX6bD0X
         lekuNWEedQFxz8lgZ4xgubWxzbeVX5+zkSDqNXiK7kJrDDeY2PPlEcZ0QdqoPlkisWnz
         4thw==
X-Forwarded-Encrypted: i=1; AL+hErHJJtUK+hF1XPtG4xMlQaPZ2L5LlVoXt8MVe4oeQ6AYkN4mLKMMIOEpmTMXpHiFuPLBak7aqYRf9FI7GAw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEtpFq3RvBPsutXRVBojtOHOA6maPOF8z33PIquPlhPoxNl5grY
	jK45toWxpdNJO4TVCPbaaASUrVjf43GjNyPFFM7WS4NYcCwUGymJIDn4
X-Gm-Gg: AZFdTZexSqj1sxpi7JPTo64IIihNHTfdTf/ubLdzZgGD0H82lYCfT/dQweBHxrAWon0
	0Zt3rQdhpkS28YXT9UCqT7DwmUacGagt9yLjlzETIZG+Wzo4vP7zENoiBl/AAzu4r7QHxljp7Wb
	G5MnmfT+3rleieGTf5oUlqCnv/OBHXRx6FILn15v/wnBGOsm24Ud8c0dvLyevzBvKQMsjFlQ03e
	W+HxAOQrnV6HIcXaJvh57st1AN/ivUrFLVX+8Q4bhav4Z+wKZabNEDos7zV13aA0DfrRDle88dD
	Yzly8GtcIj2W+Flzdw0WtW9XAXeYvMxudiD6SN3np3gGKSs/FBss+2IpNZ7X7NDDq54aSqulwUj
	xHVlHa8jCJIpYXmRrCElLexUI0obMDrlbqpt86aq0FBUnj27W1+t6EsikOaYZLRPSBHuETRKjYs
	SCI9sqskqY7yoRhyvSvUh7WfWee471d5z0Ecnnlig1xYHFIhYgfaq+6MuWJ8/Y97n2UKoFff08U
	WfRi7vrjZ2fqoYZFjJxoOENo94nuphQKP7bHRRAfojGuZR5yemgSQDcxIsba4XT0cLKiAFT50i3
	r55E9cLlA1CUpZn6MINQs8nSNAnAErIxnxGAxzebp2H6paGQkWkMEOUtLWCgtwP91BBATE+F/vP
	Z9QbuQ3E3RKjWL0rNS4RP/pJb5pkCzTp8Azy4knFn8SkGAQ==
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr23801211a91.36.1798726503548;
        Thu, 31 Dec 2026 06:15:03 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:15:03 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:53 +0800
Message-ID: <20261231141254.3381544-2-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
References: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible string for Facebook Baliisland BMC based on AST2600.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index 0c53ed2bf420..2522bdc0dc4b 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -86,6 +86,7 @@ properties:
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
+              - facebook,baliisland-bmc
               - facebook,bletchley-bmc
               - facebook,catalina-bmc
               - facebook,clemente-bmc
-- 
2.43.0


