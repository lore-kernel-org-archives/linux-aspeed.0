Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C45606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 03:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzNMa54p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzsZ199Gz3cJk;
	Wed, 16 Dec 2026 14:28:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797391730;
	cv=none; b=kTQ1zkrvAO7gb0iSjRnBn6omKHg2GcHfm/fzptCnN6iOXItN1FFhzTt54PsxITlU/oTjmA/+oKLSfgSkgZfMeT2HvQ/2vRY3MXJRgyTsjFYCkoJkzqGeph9/VwILmvHQ2swf0jewCP58nBCsvyvhqp6LCmDzrN89Oq72Wpw9MHVhUk1tgXnk+kKp4NVL1dmjn0DlfaUnnVpHXRWZS6dY50tpgw/ifJ4RzuN1sm6otPh6DMPmBon6is3w2vA8JBEAQuTipwntRE9idClnFmMFa+gTYDC/ztonNRoVinc9g4zk1mjW0K+6ozCsMPTJ+ByEZ2A4BKbtxuF5jJqZnkcUQA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797391730; c=relaxed/relaxed;
	bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=iGQqLC/rvyxp9dn9fBzC2fKhOtzPVn/cr6TBXHDeBEQ5KLmr2/8tpLK3lhjemf5buZpGyvEmK6ck3hkuiaCVGoMCwKz5Dpm3UONARXl2lf3p7QmPQkYUhqCdPLxpSdAa3mUIkfKZKN88oGZdwMKAnFFID66xeuVCJc+rOsq1qLXERr1nCOAA8Fda52Q3bA0kRHLvqmxWz45SfkrYnc5uFHETn6xpSXoRocFc4kzqQh/LZmuTmRo6Uor55U0L+WXt1S1X54aa6uLDvw1HF5ewvI88y20U/gDjZsIYdR5rxZhT3/WeWFuImXlzI8W+FWhVRPWv8Ovj1bty5mTi8FRwEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzNMa54p; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzNMa54p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com [IPv6:2607:f8b0:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzsX3KLpz3cJD
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 14:28:48 +1100 (AEDT)
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1049339b3a.0
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 19:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391725; x=1797996525; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
        b=rzNMa54pRzUd4Qlqlm6imA69e5/aYo5qolNkcXK6bqMr8vWvFw1mCzinPcWUtuWEbW
         MkKCKf6sY+oJUkB9yQZBKUDHUI4r6wcnbzt4CROmG4Pl96qjuCtNJndkORgmALe9b8kY
         aU0wIpGhDiPHYY09jxcA22lDFc3ZjAsDMEooCnAyk+bVjxJSbbxEOF3aqnkdb9L60ah0
         kE3f0DrjE9f94fTaoBvdo6wu3roGUMLSvZ9jFQbm9qW8FZkGuKAElEkwXRagU1ZbS9nP
         p5E5YJ+IJJbGcEe/cWKqnUaGjtQkJ86gXbubHSMKgbXlxYPmHJke95pq9lkeCnq+nArD
         bztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391725; x=1797996525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
        b=2bl9uj3erIkJJoVYp+f7fOJfMsDnvJPcWQF6BE0xgFAltuKaKjk3bRWAzkvndyagjX
         J8sbYEPS3WKk3IJsGfzckoLhzkKELu2XLlbWRlpRdoQN0KjzX2J0+EZZNV5LXMvxrkKM
         aQEg4VelCGc1rYMaaDfQF0lAko1J6KTiWRjaSxHCZejXdeJU/wpbNYkXmHpFPiz3XZmJ
         KVq6bzZb9j702vjT83MxQyysxHYj/ThJMt5vyoOVdCl/Py6rtAl8bhaNJqLFzyU/3v6t
         nIbvJUX8pXtJ0dbL+ScmNT/F/LyKrincFWgf89QDd/xOGJKQMTcHkVDZ/fl/hxwWvEnn
         aTWQ==
X-Forwarded-Encrypted: i=1; AL+hErH5vJRfDk3xtgQwu/4+PCSPJ2irbgTrCK//ugxBBDBT7AfbEfup0MfyszAt6Pl6yUyNzwlrqyNfwSOT3Y8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFgGquDUecO7m0tqFMXeBmAdPvWSVXDbia1WWqPmoRXeFXZtRCJ
	Ueh0If3KVtUsumvIaKu4G/Tkfg8qTMOanh4oFIl4jrxgMrpBeWAInIuP
X-Gm-Gg: AZFdTZcztKsjZbEY3cJIcO8j/e1T2z0yZuux9pDUylU7OiUW6WxPUT4caYJHOzirtxQ
	cBMsATAZuckKskaLe7uP+qOCGJnV/H7CXmlo/gqQqM9+7zWRFBuOzpG2WMPcPLwN8pjIBfibXzv
	/oUb+ectbyp3oDZmuGKsNj9k3aaVRjDixMC9DTEuepEi66zhm8uQ04MYQ8DM/PXE6qcTt2h/Tzx
	m7CrTNpbXwWvCkdnQBPNdP7kSEbArclp7AhVDBGv97FpvexGaqftM08eZLS1zkFf64Nxmpi3Wl+
	mH71tQQfl6grkAHeqMbJtIR5no8fpSRzsEzpDNdNiar1smbLx7HzNOrjwe7r6WnPzO0BhyCWIDU
	2VX+8v01Rc7DwybbsZllukIQIgFWf8UvEP2/RX6SR2bZ2isW2p6tTR1PV25+koGxWYavD5rxmh/
	ALh5Hxfa7vPlKlNEGSAkl83dNZkwvBT5Hr3nD3NtxpncauNS+2uZVDB2mwHsEBAdX+T/G0JrWt4
	gzR93PAguZ70XjTK1Y0uZLQXF+yJu4BgDjs89S2c2znrh8n1nlMnpQQhI+e+w9Dfo6OTdEu9oTh
	lBB3zUpSLFZhVyo6klvz7QAYct7LSulEIqdvmnGA/O9sqI7aKYlisAOs7EYA4uXqNqCn
X-Received: by 2002:a05:6a00:194b:b0:8e3:beab:f56e with SMTP id d2e1a72fcca58-8f0a3fc80f8mr752314b3a.37.1797391724600;
        Tue, 15 Dec 2026 19:28:44 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:44 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 0/2] ASPEED AST2600 SWVIC mailbox support
Date: Wed, 16 Dec 2026 08:58:16 +0530
Message-ID: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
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

The AST2600 software interrupt controller (SWVIC) provides fifteen
bidirectional doorbells between the Cortex-A7 and Cortex-M3. It has
no payload buffer or separate transmit-completion interrupt. The
receiver clears the pending bit, which lets the mailbox framework
detect completion by polling. Clients can use the doorbells without
accessing the controller registers directly.

The aspeed-g6.dtsi node and the SSP remoteproc consumer will follow
in a separate series.

On Linux 7.4-rc6, the prior revision passed ARM and ARM64 COMPILE_TEST
driver-object builds with W=1. The binding and compiled example
passed targeted schema validation. The final driver edits are
pending build verification.

A separate B650D4U lab implementation on AST2600 A3 verified both
directions of channels 0 and 1 (GIC SPIs 182 and 183).

AI assisted with driver revisions and patch text. The submitter ran the hardware tests.

Prasanth Kumar Padarthi (2):
  dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
  mailbox: Add ASPEED AST2600 SWVIC driver

 .../mailbox/aspeed,ast2600-swvic.yaml         |  63 +++++++
 drivers/mailbox/Kconfig                       |  12 ++
 drivers/mailbox/Makefile                      |   1 +
 drivers/mailbox/aspeed-swvic.c                | 168 ++++++++++++++++++
 4 files changed, 244 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
 create mode 100644 drivers/mailbox/aspeed-swvic.c


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3


