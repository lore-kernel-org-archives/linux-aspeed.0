Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F321C606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 12 Dec 2026 06:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=I0Jy1vdm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmcG31xGCz3bY7;
	Sat, 12 Dec 2026 17:38:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797057499;
	cv=none; b=T3N/n7cbXfBbHvS192BVon63P4JCjQ+qFeEkXzfODgN4XK45yWQcR69BqpHYN97/BsO4qbSHwVsQLNZJ2w0nUYOcSwWn/1x7eW4GJFfFpJz0PIUEPrlRqhKEpj3P7+BjYik7e248Gt3RTZKNZWG1939zl9wQxZVcJcAFmk5fFsyvI+p5lv8JqwYWrIA/ji6CkVhPV/ykU0MjcodcMq3xae8YmJLF2n6/eqksh/CjqukH98qgA+quw9Gg10I5XIJUhxnUCyvhaeYgRYDs5AtQSgNwpvLxdkGct5DXcMueB529DpzmFLEApkor18apsise9mQ9DNgx/FNzIOPOSm3GMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797057499; c=relaxed/relaxed;
	bh=RrscvMjy8YndOeEcdCZVae2MKURrneA5H3IY8RQ2XNs=;
	h=Message-ID:Subject:From:To:Cc:Date:Content-Type:MIME-Version; b=WywbypEKR3C7tdPYqN5Y0P9jviuIpcoQOCftya9eXM9SeKbu7e6Axpt4dy7ggI7o9Kd0iOxIR2rl3Fr77lIqD3N6b5gCsBJlyMNOWM347ZiAxY6AuBQIvZeJ3Vi4Kata/d378oxVMFoqFTS6uv7v+vErO39kOoV90B1cNPHStGplafZjMzgBOz2qiWQagccchuQgXmEwmUGjF9BCIj+Y3/Eb+zB0+4JcYnb9mgbGKQpivckMO++ZXJDD7YVg5TQoSwPVp+duEa523MG7iKw74xLD5B49hbCWJoAWSqDe93zIqLZN3tg5ztE8Pfm7uN/nlUwBZ/QMfD6m+oJbSqO7kA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=I0Jy1vdm; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=I0Jy1vdm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmcG218Jnz30WF
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 17:38:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797057497;
	bh=RrscvMjy8YndOeEcdCZVae2MKURrneA5H3IY8RQ2XNs=;
	h=Subject:From:To:Cc:Date;
	b=I0Jy1vdmKOmLQ+NZ/Qu5t2wbDnVeBBknNNLQe/LrNLAKVk5qtg6mZqN7t90zzmISj
	 1YdamkUc2rez62JwN2nds6zAu78a1wq4TZZbEhRdZB/RV8KaZ2zZiDEc/1k5B2Aqc8
	 fQ93bwelhRL121Fa352UtkJk9V9X0KvqmvJnkXu/GuqUSMHD3lCafNN9ANBTdeMx37
	 b45iR24cbC/POc73azBvkgYutODHVRAmnRMQhbBS3a4bvRAi8O4H7TN8U+opP4FZ1v
	 nBbj5vqOwUcnmHEqKaw9Bve9mIXgsp8DjQuM4o5MHhO8Vz0BqKNTbwkXX6wagnOzgS
	 LxnEkTrBgVBZQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 4383B60866;
	Sat, 12 Dec 2026 14:38:17 +0800 (AWST)
Message-ID: <16cef29f19d4844fa4817c7c05405a7b19fd34a6.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of arm64 devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:08:16 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

A couple of updates for the AST2700 here, chiefly the EVB flash layout
change to accommodate larger kernel FIT images. As discussed below, I
feel this is less drastic than it might otherwise be as it's only the
EVB that's affected, and better to tackle it sooner than later.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-arm64-7.5-devicetree-0

for you to fetch changes up to 5a0befde4391369359c16ea3884d55b801ff4179:

  arm64: dts: aspeed: Enlarge AST2700 EVB kernel partition to 12 MiB (2026-=
12-10 09:39:51 +1030)

----------------------------------------------------------------
aspeed: First batch of arm64 devicetree changes for v7.5

Significant changes:

- Enlarge AST2700 EVB kernel partition to 12 MiB

  The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the kernel
  FIT image, which is no longer enough. With the LZMA-compressed kernel and
  ast2700-evb.dtb built from mainline at v7.4-rc1-132-g05441d697f7f using
  aspeed_g7_defconfig from ASPEED's SDK [1], and the phosphor initramfs fro=
m
  ASPEED's OpenBMC SDK, the FIT ranges from 10.8 KiB under 9 MiB to 69.1 Ki=
B
  over it across GCC 13.2, 14.2, 15.3 and 16.2.

  [1]: https://github.com/AspeedTech-BMC/linux/blob/76457d3afe2bd4022ca82dd=
9eb8fc48b84f0e9ab/arch/arm64/configs/aspeed_g7_defconfig

  The fact that it's the EVB is a mitigating circumstance for the breaking
  change.

Updated platforms:

- AST2700: Add reserved memory regions, fix ADC trimming by specifying sysc=
ons

----------------------------------------------------------------
Billy Tsai (2):
      arm64: dts: aspeed: ast2700-evb: Reserve coprocessor, IPC and VBIOS m=
emory
      arm64: dts: aspeed: Add syscon phandle to AST2700 ADC nodes

Chin-Ting Kuo (1):
      arm64: dts: aspeed: Enlarge AST2700 EVB kernel partition to 12 MiB

 .../dts/aspeed/aspeed-evb-flash-layout-128.dtsi    |  6 ++--
 arch/arm64/boot/dts/aspeed/aspeed-g7-soc1.dtsi     |  2 ++
 arch/arm64/boot/dts/aspeed/ast2700-evb.dts         | 36 ++++++++++++++++++=
++++
 3 files changed, 41 insertions(+), 3 deletions(-)

