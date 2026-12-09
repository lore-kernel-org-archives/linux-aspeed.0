Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC3B606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 05:50:26 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jklL84YB1z2y7W;
	Wed, 09 Dec 2026 16:50:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796795424;
	cv=none; b=Ax1fmx/BTyU9/MaQTnvviX59rIPpNM/Gw8M/WVlFeCrjMtXpewfpcA528GNKVsbDyJmXx2Yg1gx5MuVKyIGpEYVKWhcb5QMF08LsveWEacdfW+j957rAbz7FxPwnjCUcudw3MWZ5cwJYaLoeTEyg2mr47q9T5beB7fiKyemnbyA1rIKX+A3W/Vl3Y8J2uMS+AZ8D8NND+6l0kSlIYul6Fz7LJmgdm+cD6IxP4prifnjEF9ZiXtkqSd5nG5n2MPgkB2qJtoGVeBLbnZzpIGq3TqDvt/fqieOinVfAY4za2US272TdMIg6ikxpZm9DvQxqtSXmYDLrfgre8UVBHexc3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796795424; c=relaxed/relaxed;
	bh=y8RKVcptxdSQhv2k+Hv0hqT+hKeuxx/NcvSGgmaoljw=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:CC; b=cvLgpeIM5XYi6eQLOmTrkasIQj04Q9ojrtCl7psXQBlKIvAc6D4XnirpuFel2jcYWLmvk/IUNXD+05Lsk9Dj/9zxhnxe5pgMQGDnfpLjKq3/airEUgghDBIn6mOW/U1fOV3Tv97/EQgpflqbld58QV1JEGPWq96uyRXat9GssptZuZNDvrRXMt+R+RttvHdSFUe8EU49HpMBT88pTt9HeIumoHuAQLP7Nv/56qydNzCKEibuxPq6Eo8+DBn2AOofkk10R9P2pqh0TfFrlFI8+wf0tMbZYON3UA+4YyfZp9mJkT9z6jCDUn6RXltSs58u8W1+vmKCYtvZW23GSIWnxQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=cooper_huang@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=cooper_huang@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jklL749mcz2xrC
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 16:50:23 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 13:50:07 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 13:50:07 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
Date: Wed, 9 Dec 2026 13:50:07 +0800
Subject: [PATCH v2] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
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
Message-ID: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAA7sGGsC/4WNQQ6CMBQFr0L+2m/aIkVceQ/DopSHNCqQtmk0h
 LtbuYDLmeTNWynAOwS6FCt5JBfcPGVQh4LsaKY72PWZSQmlpVANmxBVLQQjdfyAn/DkxfjIuux
 K2zRnGA3K68VjcO+9fGszjy7E2X/2oyR/9n8zSZYMPVSqPilb1dXVhAXoI+x4tPOL2m3bvtQOe
 fjDAAAA
X-Change-ID: 20261029-ast2700-evb-kernel-part-63b3c998ea6e
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: Tan Siewert <tan.siewert@9elements.com>, Vince Chang
	<vince_chang@aspeedtech.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-kernel@vger.kernel.org>, Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	Cooper Huang <cooper_huang@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>

The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the
kernel FIT image, which is no longer enough. With the LZMA-compressed
kernel and ast2700-evb.dtb built from mainline at
v7.4-rc1-132-g05441d697f7f using aspeed_g7_defconfig from ASPEED's
SDK [1], and the phosphor initramfs from ASPEED's OpenBMC SDK, the
FIT ranges from 10.8 KiB under 9 MiB to 69.1 KiB over it across
GCC 13.2, 14.2, 15.3 and 16.2.

The compressed kernel is about 84% of the FIT and the initramfs about
15%. The FIT grew by 65-72 KiB from v7.2 to v7.3 and by another
85-98 KiB up to the build above. Removing glibc libraries that the
initramfs binaries do not directly link against could save about
160 KiB, although this has not been validated. Even with that saving,
only about 90 KiB would remain free in the worst case. The mainline
builds also lack some drivers enabled by the SDK configuration, so
further upstream driver support may increase the kernel size.

Grow the kernel partition to 12 MiB, which leaves about 2.9 MiB of
headroom in the worst case above. Take the 3 MiB from rofs, which now
starts at 0x1020000 and shrinks from 82.875 MiB to 79.875 MiB; the
EVB rofs image from ASPEED's SDK is about 38.4 MiB. The end of rofs
remains at 0x6000000, leaving the u-boot, u-boot-env and rwfs
partitions unchanged and preserving the location of persistent
data in rwfs.

The 9 MiB layout matched ASPEED's SDK when it was added in
commit e77bb5dc5759 ("arm64: dts: aspeed: Add initial AST27xx SoC
device tree"). The SDK moved to this 12 MiB layout in August 2026
[2][3], so the device tree again matches the images ASPEED provides
for the EVB.

Link: https://github.com/AspeedTech-BMC/linux/blob/76457d3afe2bd4022ca82dd9eb8fc48b84f0e9ab/arch/arm64/configs/aspeed_g7_defconfig [1]
Link: https://github.com/AspeedTech-BMC/openbmc/commit/f6671e0eb6a2c542bf3162df7c69906df7b301b7 [2]
Link: https://github.com/AspeedTech-BMC/openbmc/blob/438e761ed38644b77ba704c984cb607649bf2724/meta-aspeed-sdk/meta-ast2700-sdk/conf/machine/ast2700-default.conf [3]
Signed-off-by: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>
Signed-off-by: Cooper Huang <cooper_huang@aspeedtech.com>
---
Sizes were measured with aspeed_g7_defconfig plus olddefconfig,
"make Image.lzma aspeed/ast2700-evb.dtb", and mkimage with the same
initramfs for every build. Full results:
https://lore.kernel.org/r/20261116051541.3503805-1-cooper_huang@aspeedtech.com
---
Changes in v2:
- Explain why 12 MiB and why the space comes from rofs.
- Add measured FIT sizes, the kernel/initramfs split and growth to the
  commit message.
- Describe the SDK layout history correctly.
- Rebase onto the current aspeed/arm64/dt branch.
- Link to v1: https://lore.kernel.org/r/20261029-ast2700-evb-kernel-part-v1-1-e6f52742c575@aspeedtech.com
---
 arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi b/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
index b54915f06efd..f54d53077538 100644
--- a/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
+++ b/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
@@ -16,12 +16,12 @@ u-boot-env@400000 {
 	};
 
 	kernel@420000 {
-		reg = <0x420000 0x900000>; // 9MB
+		reg = <0x420000 0xc00000>; // 12MB
 		label = "kernel";
 	};
 
-	rofs@d20000 {
-		reg = <0xd20000 0x52E0000>; // 82.875MB
+	rofs@1020000 {
+		reg = <0x1020000 0x4fe0000>; // 79.875MB
 		label = "rofs";
 	};
 

---
base-commit: c127302e0cd4e2c063146ecb827472a0f16b8732
change-id: 20261029-ast2700-evb-kernel-part-63b3c998ea6e

Best regards,
-- 
Cooper Huang <cooper_huang@aspeedtech.com>


