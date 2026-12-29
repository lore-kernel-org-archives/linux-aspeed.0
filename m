Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40210606A31F
	for <linux-aspeed@archiver.kernel.org>; Tue, 29 Dec 2026 13:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4Bj4eyq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzD2s47Dhz2xlq;
	Wed, 30 Dec 2026 00:05:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798549525;
	cv=none; b=HwtmKwnoT1UdkJfywmsc14PR9yCQjpJt9piXWLGRv8jNEjfEqVYpu20oLsr1gE90CyLGb8UzPW6mRygWufpGSf34RDMWUnds0v8uQvHaXr4YiYPZL9HWs5EIcE95f3dy7XW18mrGE8X63rCj7rvq1wCzM4j86JHzh31TAUmxiIarghEFNzX4F9STnTckcSTtHf+9l/f6CH1py9pqWfAt+0BNfvQ4v7BbNqlvrmfaPy7u6GuyhSWZqmdmXEvdvhpvWiBbx83VG6BBRksGGH6rOrEH9JdaRTgqGTYtJCMFc3bT+MAWVxSrpuYxCoQn//Hpby/9NE5GuswxGTUMoP237A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798549525; c=relaxed/relaxed;
	bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc; b=An2N+quLpcqQESueDxhn0K/gjK35xkcqviHyLsj601CimaEIVGRtMTkASsNJlWm1Ne1Ze1oVdzKnSnx9ybzB4kgLw+CEsDUQkk6L3JNrsaz8kzM9M+0TIGICU2/FKVIZurpWdaZ89H3SNvpwQVUhmhT+cdUqUXh2IKemW2L6VdqPxVbG8QhVQjTKBx8H0ZR4J3BCueXWTDvL0oqFCS7YaCWokl67rCdKLT077tZ4SW6xp794o3ZvwDeN9gnj+iEnFwumK1pt6zH34FTQe+BS09tj+42McfUFOHAaIMyaqS6TDgfnUPfaPLwCZlFDp3nQYrkeX8QJvx9UBGyQsc/pCA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4Bj4eyq; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=potin.lai.pt@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4Bj4eyq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=potin.lai.pt@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102b.google.com (mail-pj1-x102b.google.com [IPv6:2607:f8b0:4864:20::102b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzD2r0l52z2xSN
	for <linux-aspeed@lists.ozlabs.org>; Wed, 30 Dec 2026 00:05:23 +1100 (AEDT)
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so3732559a91.1
        for <linux-aspeed@lists.ozlabs.org>; Tue, 29 Dec 2026 05:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549521; x=1799154321; darn=lists.ozlabs.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=;
        b=U4Bj4eyqaVS6qo16p1bPlyVukRsvC1rZCQYBrtr1e6CvTnO81tZ61A2RdC69t7wQ54
         xRVsyEslccA5WcLxcmVbEYhPGXc9+a4cJAk4a67BNsuLRRRtFyAq1GqA7lv/DFeFFYxo
         ETNaagm8TtG0BSToNKmV9wzhyC+NJteqC/6QStvt7s0ZdOzQJhG9S/tyQ8toj+XTkEnw
         AVvD61xV/KM8MPpNHhi4kK1MHhHNbRGAMMrY0PfSXZ/gUTePjQ5iLRDsYelybzD7TNM9
         RRz20wuBR2HZgBibgXqnY3VHydDTzdwBrwPE94w9AzOGuS5I89+01cN7As1r9AdXyvWR
         HExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549521; x=1799154321;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FGrmSDJKwg1VwK8wTtg+yZVGtnO6kAFoJ3QN5Jz8z8o=;
        b=RsxJwefiF6asAHJRJB+dpTXsRHUjTEwYB8F2qp0FQb3W4rpP8DIkLsggSoDyLnan5g
         1kdJnTSGoS0qaSJJsDmFedM7fDPNg5XXltp6wIRJDOPQzdMz8rIa6FNKFeuIeRsjd8vJ
         qOoPojeuctDWLUrKb04DZjTj9rKN4zIWnJxbu9Rih0dSTcgr5fRUCbcm5mkqhJy4fHyn
         iRSHS9/ezwo1bcslk1RixPgP3TM+g52I2o5k/aFAg8/zoAZxNnDqq2Ta3PbYSI/z0smO
         6PDDUZAj5mM/Xbs9BMh99JWFAK0zsk/ACuGTrIFgy9NKRInmXIiYDhAZovKunawfcFdz
         xtjg==
X-Forwarded-Encrypted: i=1; AL+hErHy8B8CS1GO7O8Hkp+y2P2+D1PoLsLnIJHuUgWAvgdtelE1rQ87YSdHJav7yRmmxza5D3LdrJSZqhNjQyg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFDvH+qE98mPkhgxIWiUsPwoZ1bJGsMIi3FJhDFCheL1btpKmAj
	Fo5+WRMAqtQWEs6SADLGpbxDtkvpTPu/+XBdRRY1wSxuf8lSPPZJWljc
X-Gm-Gg: AZFdTZfRR4+6cibiVNgkR2zTelrEKwgGJOQHRUi3W2BM4ERinALjn5CjUkLVQmbEKeu
	tLJuGCXGzIy6ehJPTfXQYMO9YWqHyDXP8LNY36D+fp6OlpdahDRbITOzTmx4ArL+BXjTQTmvhsH
	UZngMOhgSaarTqsbHrSpSfVKGpsST8YqiLSxil62PkJLTRKPZWKqie/WkZ/YGhQWviRe1sNd8fv
	7m5oMtoO+DrO+9r+t85A/j+oyHlWBWQqfTxOqaEm4Qj8M/6qFClukqU+DYUOxiIXlGHziL71ZqY
	dtOqinj00t83TGF2ceRMI5tK9vZvsthYLGZ+6VmYqMAZg0sH0qps6yj4sypcVSJLtDNNGlwuxUr
	EaVMxExYYxo3s9psysRwF9aPTsigXZI/KcsrVgYLvSkhjKuEoyY7kNul7/h7Kk59dKhdhOYbt/x
	5AK84l7QzTDTMjUR04Z1ooZ5AwsXrdE4TiLPzVIErX96iwXxNnrZrs8Wv3SMY8dxxj/nx+KOmzj
	Wr5xSemZnsuQF9Pp68ki3Q3VahDdM+w+g4+rP72syZnb8sqbxBdFIDZD+n4ElZUN1yu0NRXMFfX
	PpKi25wQUBvlw5KxpyTvlgFoKzmy/rKeLnC6ajIF8d9cgLoyAi33zdgf0bQVujhrwZkmDVf1b8D
	N0rQ/VTsXIi6N++is
X-Received: by 2002:a17:90b:1c09:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3bbbb6b9a25mr19712261a91.42.1798549521066;
        Tue, 29 Dec 2026 05:05:21 -0800 (PST)
Received: from [10.10.15.228] (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm48613123a91.5.2026.12.29.05.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:05:20 -0800 (PST)
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Tue, 29 Dec 2026 21:02:48 +0800
Subject: [PATCH] ARM: dts: aspeed: sanmiguel: Enable MCTP over I2C on i2c12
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
Message-Id: <20261229-sanmiguel-add-i2c12-mctp-controller-v1-1-453d8e9daf59@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHevM2sC/yXNQQ7CIBBA0as0s3YSmUS0XsW4QBjqGAoN0KZJ0
 7sXdfk2/29QOAsXuHcbZF6kSIoN6tSBfZs4MIprBjqTVkQ9FhNHGWYOaJxDIasIR1sntCnWnEL
 gjBd9vbHvtTKeoJWmzF7W3+Xx/LvMrw/b+k3Dvh9JpMWZhwAAAA==
X-Change-ID: 20261229-sanmiguel-add-i2c12-mctp-controller-5678ef961af2
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Patrick Williams <patrick@stwcx.xyz>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, Potin Lai <potin.lai@quantatw.com>, 
 Potin Lai <potin.lai.pt@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549517; l=1093;
 i=potin.lai.pt@gmail.com; s=20260522; h=from:subject:message-id;
 bh=SuYJL3DJrOfWjadnMv/6+KczNEhP2B/DvXYBp77VnaA=;
 b=RVMN7zYpELdcr12vrrcTmwhwBacZCyWLmVcFjUPngNFKhuc4eyx89LYiZmbM+qY3C5Qgw5hqn
 5/9G/TK+fc1ApQWeVuXqth/RCs8jktJf0dMP32oXf2KXvd/HkxHRY6B
X-Developer-Key: i=potin.lai.pt@gmail.com; a=ed25519;
 pk=j3/nMxzz1ZPpp1revghyZ8IqOnwi6RWfuxXN2XrNMRE=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable MCTP over I2C on i2c12 in multi-master mode with the BMC's
MCTP controller at address 0x10 to support PLDM and SPDM communication
with the External Root of Trust (ERoT) device.

Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
---
 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
index 3cc6e772cc8c..54b00e5c4e4a 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
@@ -537,6 +537,13 @@ sw_config: eeprom@50 {
 
 &i2c12 {
 	status = "okay";
+	mctp-controller;
+	multi-master;
+
+	mctp@10 {
+		compatible = "mctp-i2c-controller";
+		reg = <(0x10 | I2C_OWN_SLAVE_ADDRESS)>;
+	};
 };
 
 &i2c13 {

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261229-sanmiguel-add-i2c12-mctp-controller-5678ef961af2

Best regards,
--  
Potin Lai <potin.lai.pt@gmail.com>


