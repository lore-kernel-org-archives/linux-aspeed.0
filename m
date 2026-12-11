Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B214606A325
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 02:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVZ+iy8A
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jltg13X5Fz2xf8;
	Fri, 11 Dec 2026 13:23:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::122c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796955837;
	cv=none; b=FsnyXWFXTXlbg8OH2H9ruaMtZzx1nfwrP3x677fmqD73XUQRZsi88GXtt3x21S6Pu/92Zifa7tYcO+wRaYnvE35Y0jz99rToP0M5eySIfoj3UNdH0TkEiaBUs6DPzjGqrLUkzyXKHVzWK+IG9WGHYqrkeXYHiuEynx+ASvM21aAPpMB1UaKUqXBqE0WTkMko/E3aIb2k/WkvdCihJg9E07DEuuRUWyhsgdmJoxAv+R/2IR6OgOVWBdySr7IRNn8zruBrqKj0YpCNU9RN5daKSkhviokKxYNy1FJY81xZoYOO/UdYvDQrmTBgrBoGFlLpx0dUX7z+XgVFOFO1xn9Ixg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796955837; c=relaxed/relaxed;
	bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=n3a861DG908mgZmHJhN+505RGs2CJstHOcBqZh9/eWcqd6wGrgIcx64zHuxpC+8wNBkR8al4mCx70Mh7umNykR4u2M6AaOQEf0eTXdLRIusUzEFF74gc0LifF98DRZfGnlofEjrdq+fncYnwLIA2TcvgYV4bM22Rij8PiGaplYywDEWAAtzvnzTmfYmbjOkP+UzG7f7CUI97ZaJrUyTNnCoRCLxukBRHf9zzhorZNsOiPnmY/C/KLMlwu5Yv75XROys6qBeINGL9kCdcWrS9ZlyFznACctESqk7YmD4PuyNtSTvo8kI9G5+fkKDv4f1QqVn5LhVf4KFAv/Y45CZY8Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVZ+iy8A; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::122c; helo=mail-dl1-x122c.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVZ+iy8A;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::122c; helo=mail-dl1-x122c.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x122c.google.com (mail-dl1-x122c.google.com [IPv6:2607:f8b0:4864:20::122c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jltg03hhQz2xcB
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 13:23:56 +1100 (AEDT)
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso392023c88.1
        for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 18:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955834; x=1797560634; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
        b=eVZ+iy8AuLOgPydmiKhmDEvCXjlWLvxNbB17ONEVtr17o35eJ4iSXx8BHNmXyyP6l3
         w00v0mn3Ed0kavTi8Y0U6GS1+o1nbFqo2w3h5uvpUfpdDljC0l5Irb0a8TGd6kx+xh4U
         o5oWo1QatJ4RCZ6h3bsbwSsmyebPI21i6maQ48TvKAfBeAiUysWTTW36oIckHlOS+c2m
         362xehSYP3V+C67pOKId14wmo8hppfxBRg7lhM8BMKu3qVuRtjx+7TzIBsGDjxAHwMSN
         qRkjowFRnYOGJOLF21e5Hu1bAns4G2aDULxwhmHXh6olWnoexUSggA3Jf1e3M8GydBst
         LlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955834; x=1797560634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
        b=07J9J9VwbHiirkMlkomfuEHxyW2BqMl2A749DXPxLNEW3I9ckTKjlLVlf6OX8KWwZ3
         aFbpDiesHsFfbiUxT+c+8j1MaPhRp/og8xQamHJoCYBDXiaJlm+/R7EhPt9kGlVzAXEG
         PLU0d31cjM+d1OhWF7uSAA0mmlnSWlt6fItR4fNCP4XO23Yi/6wuvc8TJh+q+OYSQD13
         0Uy3TyOzM0ykN/KzSw/LI4TBmhuZ9PelbjPvv+3+ZwX1+MVCidMt9akdL2ZzDpTmVT4r
         X18AROapRS7WxAbH+vMJucrmwSv5L6nM1kCiwekCEaoJ0GwBcqTsaSR5G9NnpYhVGv6D
         GSrg==
X-Forwarded-Encrypted: i=1; AL+hErEXWm1uyklYChFxXD4iCkw/KwSTOj9FtImp4kEYqO6CFP83Z0IrkYoAKtqJ3SjjswMi8rw7ghG16r6IzkE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8vct2rpTWJgybLhdpG1NFbm+R7TZ3hIG6KfVGHt6SrY8GOfZY0
	IJX1VZxO/TevOdVhLP6uxwfIAJcID/on49UfpUgAeUeacoLJ+1uOmEMH
X-Gm-Gg: AZFdTZfDy9X6FeXaP/EPwWr5qJSMLaR+87Rqmf/g9toJdyhlLe84spS445zBgbtaSBh
	Fi6QjlE5/+0plUK5jW+5Rep7ZV6Wia/29kk93i1lzlwLebXJYrBFcdHu7puuhL16qC/lhxNGBOr
	XfP+F5QBuIMaKOoiRkyJgnZXsIwji+2H/7Nq/1pmyu4o2GwauQ7xFQXeCXAe2aTRbqDaEUZYoq3
	ZwH3YYayLArCrQdBDyOZWfpKR5iozBUT6mUZRJdFTF5hOwyF7fQebusDz/kPgL1xMfvgaZapLWR
	/R8zYDBVorGbytjqd4Hi0oWXtIIFDK4dQzdEsv5aQCvthk104OB2Yq3qYd2Lc/x2JyQ5eq6iSab
	g7ODlfCs55p/lxl5WnxRTJznUv5+1d51QBRVhLWkJEUyimItxkXxJUcZzlwacvIRlPW+lb7/Td+
	YPaHe1XN/7+O4z7hMSh8umwtv1HY7s6wq7nxgnqkK/7hswoXESGF8UJP2sW3GOFh69yf9KqWd1q
	9XKD8kiOYq0pSOtcYkgs/dZNqaeufVSq5AXT5Ln0XUyhvU+7QHHofKEkqGcFIum9hyOh1sGFUS8
	NbyGbMbB6ptzx/qoWjekfZ0QEZg1njAZIUDrzIUYJ9XHb80B
X-Received: by 2002:a05:701b:4189:20b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b614db0101mr1405580c88.16.1796955833955;
        Thu, 10 Dec 2026 18:23:53 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:23:53 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 0/2] nvmem: aspeed: Add read-only AST2600 OTP support
Date: Fri, 11 Dec 2026 07:52:25 +0530
Message-ID: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This adds a root-only, read-only NVMEM provider for the AST2600 OTP data
region, for BMC bring-up diagnostics. It does not program fuses. The
binding patch also describes the SBC's NVMEM-provider role.

Changes since v4, addressing Andrew's review:
- Use readl_poll_timeout(), delaying 1 us only after issuing a command.
- Reject odd pair addresses and validate spans next to the read loop.
- Take the mutex during init; add __guarded_by()/__must_hold() and opt
  in to context analysis.
- Inline the single-use init helper and check the failure latch before
  every controller operation.
- Use devm_kzalloc_obj(); drop the runtime SEC00 relock readback.
- Replace the per-read SEC54 check with a probe-time NVMEM keepout over
  the larger of the CONF0 and SEC54 prefixes. The binding is unchanged.

The driver never writes SEC54 and assumes it does not change while the
provider is registered. The core returns zeros for the keepout without
reading the controller. I have not measured how the controller responds
to a read inside the protected range.

Two questions:
1. Neal: CONF0[21:16] is in 128-byte units per ASPEED's U-Boot otp.c,
   but I found no source for the unit of SEC54[5:0]. The driver assumes
   the same unit, a prefix starting at offset 0, and no change after
   probe. Is that correct?
2. Neal, Andrew: U-Boot's "otp pb" allows words 0-15 when a secure region
   is set, but this keepout starts at offset 0, so those 64 bytes read
   as zeros. I chose that conservatively. Can the header be read safely,
   and should the keepout start after it?

Testing:
- Both patches apply to the base and reverse cleanly.
- Host tests with simulated MMIO and UBSan passed: 8192 CONF0/SEC54
  cases, keepout filler, boundary splits, invalid spans and timeout
  latching.
- checkpatch: binding clean; driver has the new-file reminder and two
  parser warnings on __guarded_by(), which this checkpatch does not know.
- ARM W=1 zImage build passed. Clang 23.1.8 with context analysis built
  only nvmem-aspeed-otp.o with no warnings; the full kernel was not
  built with Clang.
- On B650D4U (AST2600 A3) v5 passed repeated, cross-pair and final-pair
  reads, 40 concurrent reads, and a 12-byte comparison with a saved
  vendor-derived reference.
- Not tested: nonzero SEC54 at probe, protected-read response, and a
  real controller timeout.

Previous revision and review:
https://lore.kernel.org/all/20261127025817.20090-1-prasanth.padarthi10@gmail.com/

ASPEED hardware clarification:
https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/

AI assistance was used for driver revisions & validation tooling. Patch
text & Hardware tests were run by the submitter.

Prasanth Kumar Padarthi (2):
  dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
  nvmem: aspeed: Add read-only AST2600 OTP support

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4

