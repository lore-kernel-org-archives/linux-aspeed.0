Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFF9606A686
	for <linux-aspeed@archiver.kernel.org>; Tue, 29 Dec 2026 03:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=pwGBnNyW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyzrJ42hbz30WQ;
	Tue, 29 Dec 2026 14:55:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798516528;
	cv=none; b=gVnuuwfz2lmsA2HkL6a+cI3SeLngqvdF7CyQZSzcaRnFiy0Vys7ehDCMy34hTd+darfYpypLyLaX9pEdMcEEFdec5kwAJXJ1izz1vCJXwxKKTrUzOoDxkLAwJNAKQswb1TdSe7iUKiKMhWvc6u6jj3TUXR6H2+PjmgC+a+kumzHAYGVOkPsT35LcmaUMgMU3PYi0STY9aaYk+TvZRXkqJV6TaLUE5uJbaW+uSipjDAyqNVJcP7rvD5LrgqGO+gybV6aYzRUcc0yks8FqyS7FewKu/lauTa8YYw1K/AHCrLZ/gudzAjGsTzhm/kXaJGOOdHaWS+SLdDf2DtW51W7qCA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798516528; c=relaxed/relaxed;
	bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=gsgSAJVIPtf72vK2TJn8I0SIv+M3ZxKimtyvtmqWPz+Fh6vMSi7dhx+Iya5lu8N1leVkWbt2lC7mYHo3LbQQuo6ImUNlV4s5ZBUVisHc1oj/ZfSH4mkr78YL7OYsorgTD3RUsxWAFLRbxkZLYZEL0+YnEydY504SeH3FRMgBYEbtBn1fz9LVpOcSVUW68eBUqI6u4FJO62WkW8uL2W2uiylXvkloKaXaOY3m3qPb4kVYW6NIVGc43pljCp/Xisxm6X6OKo5x//tyTkcX1f+fCsmLJL1OSWnhPi0RTFKGfsCyip8v4D9l2ct1vmfjl0Bx1Ip/CmTbhGYmssah39MERQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=pwGBnNyW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=pwGBnNyW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com [IPv6:2607:f8b0:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyzrG4rBHz30Tf
	for <linux-aspeed@lists.ozlabs.org>; Tue, 29 Dec 2026 14:55:25 +1100 (AEDT)
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b271e573adso2629159b3a.2
        for <linux-aspeed@lists.ozlabs.org>; Mon, 28 Dec 2026 19:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798516524; x=1799121324; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=;
        b=pwGBnNyWyoKc4CryQge06Nz2xlh0vigkMLWyD4bYAa5rZsEUf7JJP4IKhN5Ngej5Ur
         7dVZJzbzfy+RKW3vE6wCph5TT17RimIIKO6y6aecSmoXrVLGQHcOJFOmxwyVpxiIBLla
         NtQzkj1wgAGso2WxlVQmr6ykGm3B8KH3he2YtjNv0+uxZ7SbUd0DN2aql2FnGX4exllk
         tLaPTfGjmgzgXEG9QXfjJxRDi9TGBNOPgpjIZ8tCV9NLN+5+mb/pvpfVCqUEVcxPZwTa
         LPsu/ey93OUeAOq5ojbtCywZfD1OIvD+OqaUxw4iWdL39DIs6h9DocJDJIh2VxESM4VT
         vCwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516524; x=1799121324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=;
        b=U2WfXTdKQRo7wmbgVQdLpWvzByD4AcCrBC0J9QJnRCX2jrV7LNvKroe0yREBuyZzIm
         vaqkams6PCCl+izlzA1QHYn3ebrHiFtny10FUDmv6/FiVJhb0odfj6sCpKcWCOLoH3y4
         py/7vf/PQP8GI8wYbJaV1GPc6aHXwlP9uOSuUC26x7Nv8Ltk3kv55JxI2zhgOsWsVXFM
         fIO4DM5fN52Pz36umB28xgXwfmnqM3O+Ova7UBVcGDh39wuqQyeFq2v9VN8dW81Kp0Bx
         bLSt5aI5Ey34LxJqZpG+i/kyic+id6uyyW82ikUZF2JRXWQF5pmOpcZTkqCHbSuz0DS5
         RSYg==
X-Forwarded-Encrypted: i=1; AL+hErGyiUBY2o6vex7ZfcOhjr5B6fmYSiXA4g6O7sQjo8DC0c6zc1GCxP1JGHefo9fU4uL9204o2R7d4LTybFU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEJ0S+Ztl0z7V8u+QeCaV/8LsAxBNuIhrgOTrQxpNqkUBMW0BoN
	fGauyHKcAfZjcBweIBxGBX69r2n3pTajXtiPPNwVVPnLvX0Vb7CXXddP+oaaUwVDaeg=
X-Gm-Gg: AZFdTZfandlZJIe8fsk8NPmzidvx9jcdYmBD4fSy9Oau7wc7nbWnsJY1UZdKP81ZAPb
	LW6EJ9csRJnA8yFIxfDpLqM5PlofrpqjSsG9vXtTbnj7gKC7Jx0QiNeJ7kWsSpOeZuieAdgGK+C
	405U0VxrlhFGx9WWgsjpBZVMa1EUFz0S4QU28xXGABORR77Wv6q9goYmX0fk3m7G+ljj3cqqNTW
	NZQ9p6Xnli5aKu1VBk7VARzJ8FLWyylH/nfJ7YAsp2qShClS8vPkEDJBELiDSQV1eeGqmSIQB1e
	bWa0EcyH6QB4yeBr/j0p661JRJ6Cuqwuzrl9dkud4taSpWwLmZSv7SxtXqN+0XWj8ihCjcVDmIO
	SEl8pAoHiPZGRIxS8QSv4I9/g4ZVJEOyqnF4P2JtLCoZ1cuGKFaLQMHz9lonpvwx5FRho7v67Lj
	eN8NlGS2198muzZccji3sgvK6FKVYXmzbqyK0ywopnvae0Pj5D97BiklLYtvomg1Intypb8LdM2
	fFloj+CfUbzBQB9gBx/BEbt1PUQopYl8aEuornWm6pIjOxD6OIVk7vD25zSOpaiTnL6GAnANU4j
	iH70CiS9xumWRdyDsBZU0tvzyiFzYfqpjbB8yLfJgu8rKVXL3iBwJzqvVc9HKDzVQkgs+7NtAv+
	i0f0pj5a7dxiiEHTpH2acImlKwxzRUdVUxQg=
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3bbbbad05e1mr18254651a91.60.1798516523851;
        Mon, 28 Dec 2026 19:55:23 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm50649421a91.10.2026.12.28.19.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:23 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: aspeed: ast2600: Fix swapped PCIe reset bit mapping
Date: Tue, 29 Dec 2026 03:55:23 +0000
Message-ID: <20261229035523.2429806-1-william@wkennington.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the AST2600 SCU040 Reset Control Set Register #1, the PCIe reset
output and output-enable bits are:
  - bit 21: PCIe device PERST# output enable (active-high)
  - bit 20: PCIe device PERST# output control
  - bit 19: PCIe RC SSPRST# output enable (active-high)
  - bit 18: PCIe RC SSPRST# output control

Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
output-control (*_O) and output-enable (*_OEN) IDs in
include/dt-bindings/clock/ast2600-clock.h (21/20 and 19/18) while
clk-ast2600.c mapped reset IDs directly 1:1 to SCU040 bits. As a result,
a DT referencing ASPEED_RESET_PCIE_RC_O (19) as documented in
Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml toggles
bit 19, which drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already uses as
the PCIERC1 output-enable bit, instead of the reset output bit 18.

Translate the four swapped PCIe reset IDs in clk-ast2600.c so the
existing ast2600-clock.h values remain intact as DT binding ABI,
matching clk-aspeed.c and reset-aspeed.c where reset IDs are mapped to
hardware bits in the driver. Keep the existing *_OEN macro names
unchanged for ABI compatibility even though SCU040 bits 19 and 21 are
active-high output-enable bits, and translate both pairs so no two IDs
alias the same register bit.

Tooling disclosure: Analysis, patch drafting, and changelog text were
assisted by Gemini and reviewed by the submitter.

Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Leave include/dt-bindings/clock/ast2600-clock.h untouched (preserving
  DT binding ABI and dropping the *_OEN -> *_OE rename) and remap the
  four PCIe reset IDs in drivers/clk/aspeed/clk-ast2600.c instead, per
  Krzysztof Kozlowski.
- Dropped Ryan Chen's Reviewed-by from v1 since the fix moved from the
  binding header to the driver.
- Added tooling disclosure per Documentation/process/generated-content.rst.
- Note for downstream trees (and stable backports): Aspeed's SDK tree
  carries a downstream header swap (commit 77459a9770ff); trees with that
  change must drop it and rebuild DTBs against mainline ast2600-clock.h
  to avoid double-swapping.
- Note on merge context: this shares one adjacent context line in
  aspeed_g6_reset_deassert() with the pending patch "[PATCH v2] clk:
  aspeed: Add dummy read after reset deassert and clock ungate" (merges
  cleanly with git am -3).

v1: https://lore.kernel.org/r/20261222205600.1-1-william@wkennington.com

Testing:
- Compiled drivers/clk/aspeed/clk-ast2600.o with W=1 KCFLAGS=-Werror on
  ARCH=x86_64 and ARCH=i386 (GCC 15.2.0) and ARCH=arm and ARCH=arm64
  (GCC 15.1.0), 0 warnings.
- The SCU040 bit 18/20 mapping itself was verified on AST2600 hardware
  with v1 (PCIe RC link up, downstream NIC traffic with 0 errors); this
  v2 driver-side remap has been build-tested only so far.

 drivers/clk/aspeed/clk-ast2600.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2600.c b/drivers/clk/aspeed/clk-ast2600.c
index 5ae7b775812f5..218343291c738 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -377,11 +377,31 @@ static const struct clk_ops aspeed_g6_clk_gate_ops = {
 	.is_enabled = aspeed_g6_clk_is_enabled,
 };
 
+/*
+ * ast2600-clock.h swapped the PCIe reset output and output-enable IDs relative
+ * to SCU040 bits 18..21; translate them here to preserve the DT binding ABI.
+ */
+static u32 aspeed_g6_reset_bit(unsigned long id)
+{
+	switch (id) {
+	case ASPEED_RESET_PCIE_DEV_O:
+		return BIT(20);
+	case ASPEED_RESET_PCIE_DEV_OEN:
+		return BIT(21);
+	case ASPEED_RESET_PCIE_RC_O:
+		return BIT(18);
+	case ASPEED_RESET_PCIE_RC_OEN:
+		return BIT(19);
+	default:
+		return get_bit(id);
+	}
+}
+
 static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
 				    unsigned long id)
 {
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	/* Use set to clear register */
@@ -392,7 +412,7 @@ static int aspeed_g6_reset_assert(struct reset_controller_dev *rcdev,
 				  unsigned long id)
 {
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	return regmap_write(ar->map, reg, rst);
@@ -404,7 +424,7 @@ static int aspeed_g6_reset_status(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	int ret;
 	u32 val;
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	ret = regmap_read(ar->map, reg, &val);

base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e

