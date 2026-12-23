Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E811606A338
	for <linux-aspeed@archiver.kernel.org>; Wed, 23 Dec 2026 05:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gAfI3g4l
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvKcB0PvBz3bbm;
	Wed, 23 Dec 2026 16:02:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::532"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798002138;
	cv=none; b=GWiOjQ8hKhe7uoBCyo2gFPAHg5tjXCmY/8svSVMLQsiOWVSSioA3AsnWXRgfsg+aMtPjUIVga3uf63MYoXj/CDdwGM0PNqpDR86U9TYzVc8fYHXHMuVj+FNW7oQmWsYnJa94CnIroWQ9OebZFKzHdWPt05YNXfaOWkIpg5/KJGldFr009HO0raR7oxP0QwkIh+M3clbGAAvoLeBPuZLFwR8gdytX5QrOvocu+thqkejFYJa6jivJBUaKHlCJwR5cBEEbNk93WCsIUeENeh3seFtTbftcoVv2aRUvQs5sFk29QOIluBOv3Ek2VYhsIDeHy/epJjlvOyk5sFhCS/9M2A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798002138; c=relaxed/relaxed;
	bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=Zn/A4QsEzlyHth0ltzrRymVyaOg6caE2Gifl/DXJ+GdOekHvEUYKr6sooCuNl8bdhSyRDzsfEZJTKJb9cOeEVd2y/ngERXokVqXrgHlRBFpBhx1We6eBzgKQ38c03aLbn/onOOXEsmjpVMJlC9rbAJvXRu5w1CESUKyuDf7vdB94v2ezT5qFo+dT69Q35wnMYDrhCx9c0dW8zoo5jSOPKplZYnNUJpOuz4pdlqd05L4mRha6pzrMj7J/XIsGiiacu4oiHBtyi9oX1wO5Mk3+9Wz6BCHS4MPOP25Vy20Qq77eelEx3HkuClRtZDPcxdfEpKCvddiwM0O+EcubRf33fA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gAfI3g4l; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::532; helo=mail-pg1-x532.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gAfI3g4l;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::532; helo=mail-pg1-x532.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x532.google.com (mail-pg1-x532.google.com [IPv6:2607:f8b0:4864:20::532])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvKc86kptz3bb6
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 16:02:16 +1100 (AEDT)
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso586188a12.3
        for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 21:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798002134; x=1798606934; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
        b=gAfI3g4leiqZfbv4e+hnWoP4ot38Hs0YDWFJGGyomUfyDNaB1OpKJwQWr3C0bORJEs
         5yKFeNbJg41WtNiLjV8NyI96f2Zk0pozMnDyKVrMUijunZ/IWdaPbjidTls8UMYySPsZ
         Vl3sysffMQPB40thhdPzFeC7KsFW82MzmBKu9q4QMMRc8beN/hESrbvl/ES6O3R/VucQ
         ZGeMAezaWpDP0EjltAfDgLomdu8KQTva+/zkaSTKPaVTHZOR77ur5vQ97oUZ72AyTZoD
         J0orT3lT2H9g8TYs8W0YY4kdYriDzRh2feEIqIhupd9wwA6R7t4LT9LTigCzEzEX3AaV
         Dp9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002134; x=1798606934;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
        b=GvHOutBjlaWtjXhb5d+9dMwOtn9CErTLKlm4uiCRdk6L5u5XiwLBAQ/mUITmcAb3aE
         5MuCpdMRVYb/OMcYj7da3iTODB6SPDKHJUEIvuaVf8ZDVtTIIhKhsSv3eyHuJXcpxzCy
         ZeHPHZWQuf4BuibUd1w3HIsr0IUiIFTFWVhe5sa/Oy6Y2G5cBN5Or1IMP+/wFl4jLrwU
         quwZrSG7vbF4oDTGM2P/PIZVZl8hZZV697dkSgmOJKh1EMPvkf6lLMEB2j7NNALh9Mon
         7sgyJpT3gaMp4Pv46TGCyVkX9tIFkrL48A6eFhxRRYqOdIUhBkFGsL+wqQW5jqSdQNNo
         ATIw==
X-Forwarded-Encrypted: i=1; AL+hErGwElBilrUWic/o1d8AjbkvLcoPFj8w8c6qMCd7v/R/F+ZkW5YrMIn9w+aaGsDnd/MISPcuOjNxR59Mlao=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGPBAUuSUtdyd3ZFUfPSq6uNFPLKVFOXBSPqdIbrWKLQtq60pbJ
	ycRSaVfBQUtL/jnWf2fXmZRvQVKGpm39iLOVDG3ILfpUbHcIWN9gVF16BUvpb45OyiU=
X-Gm-Gg: AZFdTZfLxAr7p2Wkd95IShiIoT/7m3rixbmLuJUO1mfWTeMxlT1WnUYrLC6GiTFND4Z
	3cTC7nUDc222M78CwubS+n1A7qjfc7NhIoxRJLU8rB75tbYiwTNu0zZ2R5Sl+2l8y+Q2aGbjcwn
	d9ft55oTAkFxOm0bJgrGng6Ip/dtNPDu9RinNE00nkYr3RjIDLgeFEtUDA8og84Joz0cAXdm76b
	9ok/PABs7u694ST6MSMmpAcKoI57OLxSL9oOLAFHBSfLGm31hkeuFMvk9PrvDOrdRkt/SDJNEA4
	BiZgbSid9KwoUpcybSDnCHYvVx6R/nLHITo0NDABzNWOO3DpSMa/1Npy/3cI9Qyh6ev0ySoeLjL
	qPiP3QMoDchxBhcxNNAi/ys5jEdx2dKWVWhxso2RG6Q/zHpiUYoPFGD0LvafveJHwk38bAKobjY
	NJjzmmkJn4lfD0762xvHaSFclL0JEjdKMGqwy1j3O3/huLJkaAkLMX4nYOMEtAOD+u30y8wnd2Y
	knFgjjW0+p2Q5UrSUrZihRyRSX+U2rFh9hno5D0qoeYAQBRX0q/E2ojNashVAkf3JxwKzyQt+y5
	Wbcv+z5AhtPlr92Hvam1elIB929TID2NGqbqeMDnf7qx/mTeNzdD3qYu3SSj9UVfIuSJshUWBCI
	pm5CQNNHBXtIh9lyGUZiSZD6rGcZpNkQfkFQ=
X-Received: by 2002:a17:90b:5185:b0:3bb:a327:a34c with SMTP id 98e67ed59e1d1-3bbbb7dab94mr3845577a91.47.1798002133851;
        Tue, 22 Dec 2026 21:02:13 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm14653387a91.14.2026.12.22.21.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:02:13 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Wed, 23 Dec 2026 05:02:12 +0000
Message-ID: <20261222205600.1-1-william@wkennington.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the AST2600 datasheet (SCU040 Reset Control Set Register #1),
the PCIe reset output and output-enable bit assignments are:
  - bit 21: PCIe device PERST# output enable (active-high OE)
  - bit 20: PCIe device PERST# output control
  - bit 19: PCIe RC SSPRST# output enable (active-high OE)
  - bit 18: PCIe RC SSPRST# output control

Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
output-control (*_O) and output-enable (*_OEN) bit numbers and named the
active-high output-enable bits *_OEN.
drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already programs SCU040 bit 19
as the PCIERC1 output-enable bit, while
Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml uses
ASPEED_RESET_PCIE_RC_O for PERST# reset control. With the swapped values,
any DTS referencing ASPEED_RESET_PCIE_RC_O (19) toggles the pinmux
output-enable bit instead of the reset output bit (18), breaking PCIe RC
reset on hardware.

Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
ASPEED_RESET_PCIE_RC_O (18), and replace the misnamed *_OEN macros with
active-high ASPEED_RESET_PCIE_DEV_OE (21) and ASPEED_RESET_PCIE_RC_OE
(19).

ABI impact rationale:
- Pre-compiled binary DTBs are unaffected because
  drivers/clk/aspeed/clk-ast2600.c maps numeric reset IDs directly 1:1
  to SCU040 bits without referencing these macros.
- No in-tree DTS or C driver currently references these four macros.
- External or out-of-tree DTS files rebuilding against this header that
  referenced *_O for PERST# previously compiled the wrong hardware bit
  (OE instead of reset output) and are fixed by the corrected numbering.
- The *_OEN names are intentionally removed rather than retained as
  aliases for bits 21/19: aliasing *_OEN to flipped numeric values would
  silently break any out-of-tree DTS that worked around the swapped 2019
  header via *_OEN (20/18), whereas removal forces a loud compile-time
  error so affected consumers are audited.

Tested on real Aspeed AST2600 hardware with PCIe root complex enabled:
verified live DT reset cells (18/20), PCIe RC link up, and downstream
NIC traffic passing with 0 errors.

Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 include/dt-bindings/clock/ast2600-clock.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/dt-bindings/clock/ast2600-clock.h b/include/dt-bindings/clock/ast2600-clock.h
index f60fff261130e..262b98a5a869e 100644
--- a/include/dt-bindings/clock/ast2600-clock.h
+++ b/include/dt-bindings/clock/ast2600-clock.h
@@ -118,10 +118,10 @@
 #define ASPEED_RESET_DEV_MCTP		24
 #define ASPEED_RESET_RC_MCTP		23
 #define ASPEED_RESET_JTAG_MASTER	22
-#define ASPEED_RESET_PCIE_DEV_O		21
-#define ASPEED_RESET_PCIE_DEV_OEN	20
-#define ASPEED_RESET_PCIE_RC_O		19
-#define ASPEED_RESET_PCIE_RC_OEN	18
+#define ASPEED_RESET_PCIE_DEV_OE	21
+#define ASPEED_RESET_PCIE_DEV_O		20
+#define ASPEED_RESET_PCIE_RC_OE		19
+#define ASPEED_RESET_PCIE_RC_O		18
 #define ASPEED_RESET_MAC2		12
 #define ASPEED_RESET_MAC1		11
 #define ASPEED_RESET_PCI_DP		5

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.47.0

