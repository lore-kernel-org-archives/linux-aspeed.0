Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FE2606A683
	for <linux-aspeed@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUOvT6Rg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDCX6HfLz2xKQ;
	Mon, 07 Dec 2026 05:24:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796581464;
	cv=none; b=VYoo3RwGsN6f0ZDztujMedKjeK8iMP8JibUVFGMo4j2NMZn0mPRhzfBqsUVHTMdop1JxUriFInG8wg9D2x+johwnHmZiE1wPWy4SWIKcq2d5H9afONbM1LBXWbWRoGwzYnxkJX3zFyfv3VUXHJo1KANEVFjiAf4gYJYaMTXtiZm13eFq+oKj2bdVOje+tJ79b3icsOzty0L+Hy1qsMET5haS9mlu+VMFSu1tiXHYkqcD6G40XVYJpPO7hCExma7ZdJnnXatYLutjn7Hjndkh4lUVsPtayCjlwvORo0RiU35XXRVHCOIeVpBF5RJfOEseDsTe2xjqWk7ttsymKVp7Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796581464; c=relaxed/relaxed;
	bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=akvShFRmIZy9sZBkOLBdujJKhmGfDJQqKQ7a0llFSHGET99gY0q9lAadRO3TBmLJCyIWXE9WcwjCCXcLWf5GNeQDgFshz2V78TCU4VnVqdtGsz8tyzFJSjP6y33L1EtRWiS5q/DnoRk/siwQ2gykObVNmgyzr7GPsNhNffb7H6IpdnXnERZguy831g0/aPuqhF9mEdZu+LedF6cnCifuPBZy3656nlhRak2OTpvcqybuLJC0ixP1Clx6LEPgaS0B4U3zlmqIWUmOu5AnC/Lfb7C5WpjJwCFuoRKboYxebs/C5syhemxAD5T/2DCZjRA4G7Xbq5Uu4NmL7l/bfyAB/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUOvT6Rg; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUOvT6Rg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com [IPv6:2607:f8b0:4864:20::1334])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDCX19zMz2xDD
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 05:24:24 +1100 (AEDT)
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-3874cf36e63so3905397eec.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 06 Dec 2026 10:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581461; x=1797186261; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=nUOvT6RgwOS2PqSf6M+0dKTtalnZyNkmCPo5+FrVMJAjCDF4U5BqJiHjApM3FoklTa
         T1y5ixQIDm9nEcZfH+6dedOBvSyrUJq2Mac6Z6H2esXx1NLlunG7CTisGo62K0QYnaAI
         X3KS9y9SKVqqnFZP2Ns/utKlGaHFzU++tBll0BqEJqXld5rx00rR34hLXK9ERrxGNt73
         2RjN0r0Efmmz7eO8vTO1qxRkN72k1wqu2o2tbHjbpYTYMMGGifyPBiaVtRmGb+ysn+yI
         rMyoyYJj+kFapiY8TfYJlo5WrgGiBDKoKrR/mvil240lSw95/m9gQgXtj1uMF79/K/Ri
         TrHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581461; x=1797186261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=j3k9YzJ07L4TWJq5XpXZrpNC+R4xWLvRvTajJm6nF7HlJpHEpd2m/si+HpwyV6SfpU
         stz6O52l8YUpQl8rn56EkQCN9JoMDkR1SWplVwpk9LVQnBmXytbuCsUmm4sESxzwYyvI
         +GtkAzNIyaovXjrl4cteVZp39/1XvmpM6L2j4K9bs9f3Kb1fXr9M5IK78knl+kH4dzGU
         YeIr1dhbuWrimgHx8YSXBuxl/Dw3MIw+ypKzuE1favO8SJAOhMCo3f1vc38i+OEIlhfU
         iWUGTgjzkuHjoTeYG2+3bjgDBCj+owRXQrBiaEiuHTlMiXlEBF5D6Kpg0Xg4Azf/3Daa
         i++g==
X-Forwarded-Encrypted: i=1; AL+hErEs27IBv5/Sy9rTNlQ2o/DFIvaVfWv6F8/Vq5PQ9Lpoo8RB9z5Q4cQro8zMwKqNz8DdfZpOJmFqjEBZCeo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHBKP/+8SUDteidG/gW2q+UBDXgCEhELjLM3X8Zj4QfCMYPpMDg
	RI26137TGGSDQgGpmv7S7UJKUmX+jcPGNgmyIta2vvhnOhtVCmYG0c1sOVODcA==
X-Gm-Gg: AZFdTZfapQWCmwQgIcO/hAQb4YVtCT5MyNmEWIoiChBy9Uta4qsHPzCEhCBSVCo7eaJ
	4ITqnVTivRr/Qp61ZRd+wjNk8k3w+6Mu0Ll/l6kjeWn5Gblxb5+gayvQYCo8HZqCQv9EqKk/Sjj
	30xrE3P2Ex7r08gYYBaeBGQpKy75O4CbolGq4t2zMpaZMmQcdgDuMhO3ic4ISovvBd6Odq4d+L9
	DQSjjvx1+1eOKUaYtif/pFgdwHfQ+F1PZUXYgcIvHQ6XKFiGrmrVdO0DqWyE4aJdMTP97jMNlDQ
	TiXxkZjv1axOsWie+p/AQc2Myx1VmMbSP9+LjeBZGt6Ow7vvaQnM0tS5Au3T6DEsMRTYFG6waY+
	frMxBbEZUyfPBg0AlQuxup36GWI/io7m8ajxXEDWKnuzoq6OeE4qJ+W1XDzTsqibshKbnQ50fal
	S7yXJwR+NmNIxpoM3tfLBbHnV6okR+DEsqyP74s7zFx1EmLu+mJHFN6PwjUC1Siry8lBdTCQp2m
	XBoHX4TQpTu0A83wmk1FoY0SuzgxKFoR13FCl1bWii91bYkA/xg7FdN7axlR+/4PFPuJHD/8dcd
	xjrV2ksOBurOP93HXR5uFMqo1pKLmTEohq07gvbGYYNE2R4=
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr8857530eec.23.1796581461450;
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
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
Subject: [RFC PATCH v1 1/6] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun,  6 Dec 2026 23:52:59 +0530
Message-ID: <20261206182304.105150-2-prasanth.padarthi10@gmail.com>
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

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..ab46a828f9af 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3


