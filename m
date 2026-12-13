Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE804606A32E
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 12:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/g8t4gu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnNNB32ZPz2yks;
	Sun, 13 Dec 2026 23:46:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797165978;
	cv=none; b=P2kQgjWxfVCH/2cuuDEH7Q5eaOg0ub8t+o+5o09iCy/upfB4AtuuGD01s06qB8pX2hgbvMmsYzdOXu05ZxxAX7ZSPsGXy4cG92iNz9iQjt5N102x584/9P1yFfjRmm7renA2iOF0dFH16uSTDtTRzCRJSdAiRsf1MAxpnPwd9AzqSeVRAP7L6ls9y4Iw+T//DICNmyFoygVKGev50ItRhINnNvgL4LryM2e9+GhqR6iNXL8cwG7drOv67MYcxElNtFSsVZ544vBEmlpSnFgYDrY5+fZQI3HANIfodNmzQSSokBNhVvx18VsXSK7QvWpcrqPFIuRJPhw2JPuv5dP7iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797165978; c=relaxed/relaxed;
	bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JPwDSfYb9ILqDha8xzTqLKoS4sOwjQHlt7auc+oxkP01hWOnsFJVExdC0NoVmnZ0W0zB6Uys1mjVJmPPigNahlmFdJ++hY5XQWgvSUNQnovaflxivS2CbAdSydJUE0LodnQpKKJBua9HtOuzGWvwqCNPs1Jh61Og4c0VDWPQx3tUu7vOCOnIATRero1Ksm3QFFFcHEGYERXKfkve+8Zn2nDWCEweOH2wq6Ci6JEamByMaWCTxUCSaRRfCWVo8QGqDRd5/I+E/nS0IQ7mW89PRH+wTViiMGezJWz0aqiSdHchkH02DxxK0/sQ+leaqWLEK/nvG2Y0O48bQ13yhKo21Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/g8t4gu; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/g8t4gu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com [IPv6:2607:f8b0:4864:20::132a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnNN96CMXz2xfX
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 23:46:17 +1100 (AEDT)
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3282db206d3so5679825eec.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 04:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165976; x=1797770776; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
        b=b/g8t4gu9hFQIGTkA02p8WNpee2bkCiYOvRaEwS0QT66lCgf0s7PNikcDyuz9CgbI3
         ehCsgaaRdlJErWucy14ljKSGK4NQTm1tz65phmiEqrQ4++ehjhHJJ0tVLtuOcbjpr8+B
         QsTpZxr8ZixOTmDDWSWDwovPjGKmXd2B+/oYG6tnOREKxIWKlDmnTO17iLOciu7u8Voz
         dRWB3K+k0Yk6CEvVkDJDmXa/rogM7lZ5c001A4l7cSqxTOxOkLuzruy8fcV41/8rvhN8
         97XdvywRWaWbODL7mvHqeeVo5FlPZa3AGyDhuU49/gPX48AzujqxvI8DC73oMM0wsmJf
         AcOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165976; x=1797770776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
        b=t9ljW3MUbSrqnekDqdBTOgLQIDnf+4bfkQZpOX5bKYRWKFaCGkpHuHa7sxs232oGnO
         3qNaEXFk3hxTnEi6ZdP1EB/Ak77SFMNZM9vnfc7cExO1qICsDYWYtsQxZgTFDkf/sv3D
         Yd8IA6Rbxx5pWLssnsw9dNeJFWyX6+oNFipdgnPbwielVDshJK/iXmSjsY38n0ySNSuY
         uTaDtjVP9vyNJ4VDuHf31Zfb7+OKA5wszVfIdyZb0jTPdF5NJuN3r3juBfKQZ/HbUctE
         iO3/JWNtLU7Jx9xyAEvc8scRLzrWtOyso7qDqO0ldaQnw+jU8vyi1CHQrVz6M97b03a9
         0/sA==
X-Forwarded-Encrypted: i=1; AL+hErFJFT/t0Brx01tJiWg+BDmzCtTzhCeXV08d9mYzAq5ou6HyAdwRlUgRT8Ek6+UajGefFbQd72nF+bHzPkI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGgD642Zd53zlj2DgboagNZdXxhXHdWN0uH230IxRIBDdU+zks0
	79NKbw6R3Gu4SupCzLlGWKbAOh99ueJPyeJuE+0mGbT6LAs7bPpfocQx
X-Gm-Gg: AZFdTZdKWTW2xG66iyHEEIb5noTDBY45loAmFsXOBtExVeK1fp1JgC+9s4Jtgub+mtq
	OzA0Tii+tB8z3pbIzs6nyJr+E6Fq3006Dw5caOMjixo/PazpUAFp4rPQeqk1OQw1GdCT8AFF2rn
	QsJcFlGhES95BZMyk/ycydimZn6bRxqCHwYpvECaABWR1De7n1jqy0NRgkAWWTGAQOXSxOJqzVc
	DXRh2OyJP3pFgFhAib35QE8ekrG9qF0ZsDg/Geug2zNxZBkt3bBm3ncCBlCeC4KJgaX2BYJEOFo
	fmEWQqXlRnjcGRfkA9AJLAmUVTFBXfqQSW3rhQnWDR6ybuu7IgB/5L0BgWscmXBddUqgO6Ps/42
	fjNOm5uRA+KDn8yFqllS0TyH9a0Y42R0fzWZ/wXXQnDwnwFW/sy2XVRFSIN0p3EppxnW9YGvkLM
	GzcS7SYq/63XK+6I7QjIFrj3x7fTjY//OsYgQKypRRMeyKaRquAXuej0yI98qKdNhiozSmBNiEQ
	e5sYa6w8rBxZ7GaSYnOJEGzh7/U8gxE50DoaXUfYNKVepU0i04VvkBX/oG4cIMJ0H0WJDVwmvSg
	bYxOjo0bQJYqeIWVtM5rp8g8tq8lkOXz1V8seCp8Jase358=
X-Received: by 2002:a05:7300:bc1a:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-389fc93c449mr3825090eec.18.1797165975813;
        Sun, 13 Dec 2026 04:46:15 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:15 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v11 1/2] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun, 13 Dec 2026 18:15:40 +0530
Message-ID: <20261213124542.127482-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
References: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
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
index b7e70868e..c2275d7f4 100644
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


