Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFD5606A32D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 23:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYhgI3ut
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjyKC3txqz2yDm;
	Tue, 08 Dec 2026 10:01:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796661691;
	cv=none; b=k6cJ+0CZqMnfYPKswLI0zGfYPXy8hlHzkNpMIKUj/Suj8GVNJQlFj7SbR3YsXgqpQC4oxVFL1nVn6Rd+f3I+vqU8VR9AsrdXEHLD3aZ8vgWlFJ2qv8Tk/q3hnoSqZtCL1uLqZsBL8+13JfDkQOtRloge+wYrNVim6I6d+sHxu5Ue5wLU6k+2QmSVeBpr9Q5YZqWFOz4Vfibp5TZGkVCDQc7gxXBR91H2xEtTXVA/iZiARHUalbrog3ImbYfs7ojpKddc50kSyN1cKpLsSklRMYBGXUMKNFVW2f3b2V5Tf30iQCrj05j96MsFMQXfIyKwx4A0+bvFXKYyYn4uexBbvw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796661691; c=relaxed/relaxed;
	bh=/iObMg6p5WcQr8GjZL0kEx2Z/7dvy0hV3kKMVEhO0kc=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=bWUyJpLuXJgKRykHueLZ+TWJneyZu4vkqr3ExaLFCUJH6pmo9bOVlLkM0DILVGUqAm5hes8n/gC9F5szv9U7xBmi24UKLRLrd2YAdFtgIrgNRto5ZscQVTF4QRIHrdR+UmcFBSpEojQCraEb0CDzBvtzu74i9mr9LXKGRkcMjL17nCALKnuH5R722GZ1RUu84rbIGZ4jkMaO4VALK3Ch6f4hyzvO7FL0W9YU9ZBmpTBm3MyQod4bJJ5Dom9iprtSGbrli1cp0DCNwzDQOJafVz1hyOuWzISYyQVHqn6GfWqqaFmsTPcGiiI146wFT0vRuxSGcHPZxO3X3YqSNYqqFg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYhgI3ut; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYhgI3ut;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=konradybcio@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjntL27d6z2xSS
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 03:41:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DD6161285;
	Mon,  7 Dec 2026 16:41:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170171F0093B;
	Mon,  7 Dec 2026 16:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661687;
	bh=/iObMg6p5WcQr8GjZL0kEx2Z/7dvy0hV3kKMVEhO0kc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GYhgI3utHfiebYp5MlAogRlMUcKMD3BMsb2VMqnoOEF3oevfT76x8vbZ4YBYXCZ6k
	 o/neEtSi79rOlNktYtC/SPK+0QnvqJGZb0OsLbb3zeE6MCavbqn0oZKOEqLJpmEkVI
	 X5uY/VlOfFN3W8ddtKOrsWX0eXz7WGGEwHubwUevRVqT0jOPB8TJRTvDwK16Ee83d2
	 GdXoPPGZAhjmTqLmde7sU6jptN6tjHiCABtSw/zY+cBqOwlD9sMk/Amvn9XS90FWlB
	 EoPjnYEF5ai0O+oUkGiXWH6uBeTLVieZdtTu6HMI3lcWGwDMCXO5T3MX5UXkTIWK8U
	 KkN2kwN8xLoPw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:38 +0100
Subject: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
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
Message-Id: <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Tan Siewert <tan.siewert@9elements.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Taichi Sugaya <sugaya.taichi@socionext.com>, 
 Takao Orito <orito.takao@socionext.com>, 
 =?utf-8?q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
 Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Martin Tuma <martin.tuma@digiteqautomotive.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
 Mengyuan Lou <mengyuanlou@net-swift.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>
Cc: linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev, 
 netdev@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=1849;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=yGOV5pBZKyk2JHTYo2bCXKKeABUb1VosmM72TkviGhE=;
 b=nMl5PU7tKv/LLtXkB7SYCvncISGj3UpGOiSxgq9oWfVQyF0Lp4bGLtD/Twpu0AtTaShVaZ6pA
 oRu9XV7n6fPBhC0eMAGKbYj48TIGGNNRdmrJml8RsqRvDeJ+CMVv5Jb
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/acpi/x86/lpss.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/acpi/x86/lpss.c b/drivers/acpi/x86/lpss.c
index fa0f1b61614d..b5cbcdeb45d7 100644
--- a/drivers/acpi/x86/lpss.c
+++ b/drivers/acpi/x86/lpss.c
@@ -431,13 +431,13 @@ static int register_device_clock(struct acpi_device *adev,
 	prv_base = pdata->mmio_base + dev_desc->prv_offset;
 
 	if (pdata->fixed_clk_rate) {
-		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
+		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
 					      pdata->fixed_clk_rate);
 		goto out;
 	}
 
 	if (dev_desc->flags & LPSS_CLK_GATE) {
-		clk = clk_register_gate(NULL, devname, parent, 0,
+		clk = clk_register_gate(&adev->dev, devname, parent, 0,
 					prv_base, 0, 0, NULL);
 		parent = devname;
 	}
@@ -450,7 +450,7 @@ static int register_device_clock(struct acpi_device *adev,
 		clk_name = kasprintf(GFP_KERNEL, "%s-div", devname);
 		if (!clk_name)
 			return -ENOMEM;
-		clk = clk_register_fractional_divider(NULL, clk_name, parent,
+		clk = clk_register_fractional_divider(&adev->dev, clk_name, parent,
 						      0, prv_base, 1, 15, 16, 15,
 						      CLK_FRAC_DIVIDER_POWER_OF_TWO_PS,
 						      NULL);
@@ -461,7 +461,7 @@ static int register_device_clock(struct acpi_device *adev,
 			kfree(parent);
 			return -ENOMEM;
 		}
-		clk = clk_register_gate(NULL, clk_name, parent,
+		clk = clk_register_gate(&adev->dev, clk_name, parent,
 					CLK_SET_RATE_PARENT | CLK_SET_RATE_GATE,
 					prv_base, 31, 0, NULL);
 		kfree(parent);

-- 
2.56.1


