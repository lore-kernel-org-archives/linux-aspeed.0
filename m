Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51FC606A321
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gu6am8iB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq03Q6n2qz3cJk;
	Wed, 16 Dec 2026 14:37:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797392242;
	cv=none; b=YlCNCqRGSVuag9wJDAHBbmX7FSJ9n4TgLEWyWMibThQo19WcfcOQATeblEan0KrpZIgxIZMvOH2BC1S5kE3DDY3ITWphntzwU6V957dhE2nUPWMD7d2rhzE304FKZZ3jyWNlsGwgqMEPKmkGcO7XksojRlGmPDfUDWgJelWIf3r5ZsJmrc/NTrbtbUZLA/P7F4ALgfpgg5CcPkdabVcs73O0uNT9jPaES+/ThCrgr+NvwR4iICKacE3wZMgEQU2iSMeaTW7i6cOHLFdh6PSVZXyfIv0HktcetNcMMU8fs11WfyWEPdo8YJspP6u2MZnVgFHrew2nJ76c8pQtI0FPgg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797392242; c=relaxed/relaxed;
	bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=RJV067MK9tW592U5e9+4A8QCmLEdaxasSUGPmKepSXjDNpSqmgl5aWxOvwPdxG3LUhZz7xSIS4v6BH/KDb4hpLnWvw9xaeooSf63FYYLJQqyLXG8IGioVdwiLQ+zl0Sxf5mSzdSFCFFQ488tVhFJJqnNnWDQKIRxv7hRl/zQi9RcnF8Y0YAEbjfyGtwuko1unVQtNcDZGJri0n9f0n6LJIroe/XqJvTj5F75QScJNQw9oyZ4lJdl0Td3Wm298/6GVoxVr1+6riLKafw8TCH6LhDtolgI8A0DDfC0591e2NOC2AlomPKhCrWDG+sVSqQGLWYhfZmcRasUdMth3s89xQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gu6am8iB; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gu6am8iB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52d.google.com (mail-pg1-x52d.google.com [IPv6:2607:f8b0:4864:20::52d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq03P65jsz3cJD
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 14:37:21 +1100 (AEDT)
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so617729a12.1
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 19:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392239; x=1797997039; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=gu6am8iBj1eiXU7np3ftTqcI/uG5/iRtNi/qaxdwK4BjspbHOaNxIygELFcDW2dtyv
         j9x9Qi7zG8t87NsnuDgwLgO7TywuBtInNBhWH4emL9Uf98mwbgN5s1cZj8Dk6vpHxx2G
         mr7t1JblZsWJbyJjgjM+7IGHJWQVaPbk47Xe5g48Jr4Rbbqub8zRqRH7SMfkZ2QoJUvG
         M4hkpw5VgVoGjaybWYKr+iy3nHdrYQdMGFKskTt3I+HoOB0idjO7bUqMg2zLFjXJ8w1h
         bd8cpb+EHgX9QP1A/VPdvItBYjEkzh3eaPpmkCj/JPV0YkwhMX4CHUxJYuGYUFWsknQA
         dgEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392239; x=1797997039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=vO1v+HOJMi8qIgD8gO2M9KcxN/Kep2JhrUuj1/SsefLVB2vWqDqeD0aWxp1ooVlNHq
         uPIa5KrHlea8VVOjCSOEwnintWMX4/IQBdcYRKGF1L3xJ4lfziv+zvS+fPO9bxAwKFXt
         OFCViW9aZlphWSSj3yD2X7MLd/GLmnUrHjWte9FJsiOEItp4aksH2jYOe3W1bJmYHxQO
         uwTf88W6e4GLxDNICfYptIoHrIHsEv7hBEtytkj5ZPJNOWIPzyoX9uXVwhUnlA90JJbt
         cQmivss+aXIuypClRLtSniDoCFNU+Px8rBVAGQD3ZdiraRWT6/YnWzxgqod+/167s8rs
         AHYQ==
X-Forwarded-Encrypted: i=1; AL+hErEprezIsQ6l+1Qfzlr65FIgBfMS9d7wGxGWMGY4yOiz/FD1h8LmIux+zlnRGNeKLa+/0Juqay9lYrvW+yY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGg2TUBOtjAG0M/fXLuasyJjCB6dD/xyFxbqZ3r2YRkj06rXCnN
	KrY77LVZqkW6MyJBIF7UlEske3s0l3tXCDEZXtvWF9zOzTg2Vvkk8HYMcu1Gbw==
X-Gm-Gg: AZFdTZeD3Y/CUqCwltdiRczWWvZTQFXnv80i9MI0w5hu8QiuI2xvyMwDaeiF9GiMo3/
	xEC811yfloKyoenQ9l34S5mHasAyrbBY+VjuJ+SXbvAe52vHyx1Ro18CANtS3STHnhn5fjUbTwt
	U55AluLJzE35qrvoXtz0BWNAGiCrwS6i4uRDhP91hs6t+NQb0qXYtqZY+LdA6X7yrSgIWVyX5zv
	1F2QHXzxEJZuSZHpey+42s67IZZJg8qs1FcWOhp33doTvwP7GjR8U01QDEPdhWk9yX4xcp8/HJd
	ZBEJ1o5+Zt+DoeIqKiL6eCtC6TEbdQXTuqGXHVkm0F8sqwAMgOhURCs85xDUCIlPd/NKrKVqY6k
	iQ2Xbhwrj0xIFdyShpkzgMm1j6s9RxUI5v94+2OQl5mHYO6d5mEJS1Sb894yuRaflYzdyeUluW1
	ob1AZPxsF1MRwvUTHJqLmvv5BAnNs2TD1w98mHB9pGJFiL5OHPX21JB9ET1mFJXwWATEMcwxYKh
	8GoZ+1qXnQbJ7UheQa8THl7qY2k9Wb0lI3a9CfBG9iIL2BqtAX1gyVyzpuUL5q0FUcEQnMfYMTm
	G/ugQNSKwS4dE1YQjFas/DvRs4MHjTHiB/SR8bqavDiGn6mZIAZBiz3B5LPAGKP6tZcd
X-Received: by 2002:a17:90b:4a4c:b0:3b9:4665:f82d with SMTP id 98e67ed59e1d1-3b94c73a06dmr635089a91.7.1797392239168;
        Tue, 15 Dec 2026 19:37:19 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:18 -0800 (PST)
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
Subject: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
Date: Wed, 16 Dec 2026 09:06:56 +0530
Message-ID: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
(SSP) that can run fault-isolated OpenBMC offload workloads alongside
the Cortex-A7. This RFC series introduces the Devicetree binding,
remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
the SSP.

The SWVIC mailbox controller has been split out and submitted
separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
which this series builds on.

This series remains RFC because firmware loading and start are still
gated pending two hardware clarifications from ASPEED:
1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
   reset / clearing enable), is a bounded settling delay (such as 1 ms)
   sufficient to guarantee in-flight SSP DDR transactions have completed
   or been canceled before Linux overwrites the DDR window, or is there
   a status bit to poll?
2. Does the SSP have a separate SCU clock gate that Linux should manage
   via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
   currently exports no SSP-specific clock or reset IDs.)

Changes since RFC v1:
- Split the SWVIC mailbox binding and driver into a separate non-RFC
  series.
- Reordered standard properties before aspeed,scu and added a complete
  example to aspeed,ast2600-ssp.yaml.
- Cleaned up driver headers, Kconfig wording, and probe validation.

Validation (Linux 7.4-rc6 base):
- ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
- aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
- scripts/checkpatch.pl --strict reported zero errors.
- A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
  boot and bidirectional SWVIC doorbells using a cooperative-stop test
  firmware.

AI assistance was used for driver revisions and patch text. Hardware
tests were run by the submitter.

Prasanth Kumar Padarthi (3):
  dt-bindings: remoteproc: Add ASPEED AST2600 SSP
  remoteproc: Add ASPEED AST2600 SSP driver
  ARM: dts: aspeed-g6: Add SWVIC and SSP nodes

 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
 drivers/remoteproc/Kconfig                    |  14 ++
 drivers/remoteproc/Makefile                   |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
 5 files changed, 304 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c


base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
-- 
2.47.3


