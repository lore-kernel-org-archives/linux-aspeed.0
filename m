Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38609606A322
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyyZ/7iw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq03m6lxqz3cJr;
	Wed, 16 Dec 2026 14:37:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797392260;
	cv=none; b=Hz4lsJTQp/J+ZcOTc4+u/qrciym3GQQRwWwtFUxmMa16m0vYYXZzXlXIq3maMBNTKMPMXpY8Lvb89HelDVF9xiFkjyo0wWXgZhuCWAO1BSaAucphH6U4+D0dhB6ha0+UyKrQ4HcXBpuEgee8TFs7uXMBVEKToUBTSCZEBhpq8USCE8vIOJHXzm2G5LhzV94gDlcpbPG+I4K34FYIV4ZB8cr5UHrTBrUxdeZM66nQcvOFzorhDDymN3tsjdYLlPSM4g8kZZeCZ719BZXk6uLsG1DdL4zAD69JOK62inrhNHXfLDN/+nDcplNKhbwmRtm/YJCS7H1rYzshSgxiwYL58A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797392260; c=relaxed/relaxed;
	bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=N7AelLK4tzFxHLi146aLMac0yC29ElegTH4tcP8/1RgMQ6D1q0S6gctit8PVUKUgYAeKQa5S9DHYo7iIdXMIhHZA+2q78HIdT1Z53S5YIFl6/1vZHtgfmodhaWR24b4ZhfF8RMprPtg+x6qMMzy5nf0nyTQDhs+SkphGJqNcTO4JE6HfzbnlEvHvrdO5xq1bK3pcvzJ2boGMKJDiKGwNUGhnHFJe1oYwE8R59DqdkbEQwGkIC7HL0vPrkHTdqMDQlnJtFR3aFzOudJTGWQiT7i2UD7y//83ddi6aAcLOU6GHnn99P0/Qe2oxZ04Egw/1ZKVYwBoiJk5leRQHBoaVEQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyyZ/7iw; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyyZ/7iw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com [IPv6:2607:f8b0:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq03m2K5fz3cJD
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 14:37:40 +1100 (AEDT)
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8dfe501002eso984908b3a.0
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 19:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392258; x=1797997058; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=QyyZ/7iwoORFT2QXnR+iUkfkaq6gHk59cofZJWUE6nNGhag0mk27DX7ONq4RAibyF0
         vbT3l3J+PWWntZO4s5bhtQ0WlGvc4DbixEm4UmXmsO3C9PSSxevkANOuVWhZC8N1xFKq
         e9XrVOhjA8hShsQ/ykV+P1ZyK8hf87aOLvBP94f8sujVe0Tw8S/Ic/3RIyWgziMNsRs1
         WMVHIDUpwAl04KAPdvauaOuYDhQqqM2UjtSdbIWzJtRWK9IJ80M+tXmY6Clok6M1/Vvq
         xmOUX2IcwQbyPK94iiMqUtmfeSiFmBbfu+X+XpSBKhKLwD7q1pLA0DhSxV6L3MBcfMdV
         dBvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392258; x=1797997058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=OUiYBTvMs99A/xuX8hnXvoQ+0r41PegCKIXmFdj4Jx3jgo3KZnnjYBeipxJy0aYDzb
         8NOX+jDV5PzlcBDm9QRJdPR9hGYUQABpTUP7UUlv4tbExsA5+Y0aGoaD5+6gxWst/Ao1
         DwaHHWPP98pGbqS5nxtP4DjP8oByNbocdmAwYq1y5RX+P2RzAHvk4dP4pEvDmBIHPhu7
         fHtH2S1/+sAKp+dJqAHw67oqd6TKsRyqUHiSVZHF+KqskC8QACRkPXk1vvE/93sW71iQ
         qL1igUZJQDhUeM4bPN032JdzQWvAvm4r5BQGWJAoZuExsYG0YPkW9HC6Lgr+fMRAn11y
         GScg==
X-Forwarded-Encrypted: i=1; AL+hErHuEjvrTwmoRSt/89yVu4QdKW/PLLacWBQfFG9fJO3oeyItR7Eu5oXc42wa+CNhBc7tEFwJ8UXsrYi3cXM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEfDiLfkz1dkffySJT4j175+bMMX9MEMBhMHD/Iqe0Cl2h5aCGW
	qnYE6v7f8AAPoSjuCZpPgr+qPm86oPLXX704N+PMcMA3bD4CLOuTRGr+
X-Gm-Gg: AZFdTZd1wL6OBeFUXCI3G3l4ZWAsaWkSzX7Dd6bWyAThs7Asp1iBDkjKIlAQvcu+ABO
	f5CLjyjrvQ6XYd79MHK7hgHH3ZRvMT8wmolx+hQt9Hv/RvVvCPASD2hbaHE//q7fTaMT8hRihBh
	b+S0eF9lk3QqQLed9bwFf/7q2/yrbvB91m+9pojjvhGqm/cwgOjNMTfaBIedYSBja8Bw8cHJraU
	jz6bTVetq5DuJdKkwZxZTjNxEJCWcFo+3zSrQNa+pds/r76QIZqsQoObZgItX6yiR5QgFdfIY3a
	7rsQUzzIZ3T/nYcIBKCV4Eld2DPR2JXlkaTdv3FOMWtEGdEvuZb/k9+eHQHDbx0AeBSYIgiRpx8
	3Qi1bR3YktX/Awit1PFUlrCGUSNReyL8TuIkzQ5/1diM3KDLf9z1/T3Gw9zLrBzbYdH9WrOjS1q
	p5WWuedlbS3qyDxUqY7Uu33oePxkSnpBxOk3RuMuQMUEEIX9SSoVToG0GCHPv6hwXZ3YJQy4uzQ
	p7fhegEbGEKaFK7HfXAz8ggDV31kzgzPCeML/p9vZfc/iF3nS1ddZKMN4q/RTjXLO/h+9gDG5gM
	KAV8eny88swHhf7BmxEoj65nNjlQxvs14G/R0PvIUKAAyQ+qydFJ0FdLpHUbGN8xCCEx
X-Received: by 2002:a05:6a00:1819:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f08d6c5616mr935634b3a.35.1797392258079;
        Tue, 15 Dec 2026 19:37:38 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:37 -0800 (PST)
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
Subject: [RFC PATCH v2 3/3] ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
Date: Wed, 16 Dec 2026 09:06:59 +0530
Message-ID: <20261216033659.46486-4-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SWVIC address and Cortex-A7 interrupt routing are fixed by the
AST2600. Its SSP also has fixed SCU controls and can use two of the
doorbell channels for queue notifications.

Leave the SSP disabled until a board supplies a dedicated DDR window
and opts into SSP ownership.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
index edf4b74f5aba..3b2e66c2460e 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
@@ -72,6 +72,35 @@ timer {
 		always-on;
 	};
 
+	swvic: mailbox@1e6c0000 {
+		compatible = "aspeed,ast2600-swvic";
+		reg = <0x1e6c0000 0x80>;
+		interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+		#mbox-cells = <1>;
+	};
+
+	ssp: remoteproc {
+		compatible = "aspeed,ast2600-ssp";
+		mboxes = <&swvic 0>, <&swvic 1>;
+		mbox-names = "vq0", "vq1";
+		aspeed,scu = <&syscon>;
+		status = "disabled";
+	};
+
 	edac: sdram@1e6e0000 {
 		compatible = "aspeed,ast2600-sdram-edac";
 		reg = <0x1e6e0000 0x174>;
-- 
2.47.3


