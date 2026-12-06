Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D710F606A682
	for <linux-aspeed@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiKGeZHW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDD24F6Zz2xKQ;
	Mon, 07 Dec 2026 05:24:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796581490;
	cv=none; b=Bdv04h0n0lTueipzcDyHcl/081XZeeIQ4Ljke984SQBPpMupk0lKU8Whoq24NfrBPldgTDgMnPQgmiXaDu2JKSK+CVnS1r6yuQbSUOj3Q4zTgcogmiZzDWftfqnEWmPT1LBLCFSyaAFMm0M7/EzY5Xn2ALrJJCO+PafmH6lo/D+cEwLZUJZIGPvqqIdNCzx839xbt7sHMiI+3DAXOrHAEbVQjaDI5VcZiro3m4t+3RCz734PFbK829KNNGnWUQmFQ+iiokuoBU1SR02Yuk9tU9kvCN39PKQ5jcyQXATOKbSCmHxB0EMIJNTMZY6zmx+dMt+J7KmCkGDpRCKSSG8Q3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796581490; c=relaxed/relaxed;
	bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HwN96SP5Q5XzAtrx/N1X+gwhBdck7INh+5aN0dLIssLMogd36kgOq2fOCzVlQqzs6JEE2jWgQmkJ/hd5vY4DlQvcrLyHm13LlOGik4ZQj/I1xaBWxoZt6jLQ/IEk60DpjjxDd0VgGV0D+j1Q2SudHFSmjlvUncrWiht9uEHW4y2mSfmhJQmIXNV++znZSRqqyXnwYMROiWYB0KZX+1TTYs8GDvZE2Z4ZbaMCz2FVkIT8bHlDxxW8SLRo/IURzVfu0fVfigYGX1V//CKflF0tfbWV2cU3yf3A5FZfX15LlsTGvxTTQDMs6XXuvTbyzfZWRLD25phMcUORqH2ee+u8vA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiKGeZHW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UiKGeZHW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com [IPv6:2607:f8b0:4864:20::132e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDD16Z3bz2xDD
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 05:24:49 +1100 (AEDT)
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38699cf08dfso3883842eec.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 06 Dec 2026 10:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581488; x=1797186288; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=UiKGeZHWvj4/mf7CoRcF02+AiD3ZgfdFpDp7CyEiYaeTeJgV6cfm8T/Q9S45gJUG7L
         gT66jjuDl6iM2RdVaM+fgFPcXmy1ZNVVpoCECFHIhK/JTJQjTUEd0aRlsZokK9OpaEKR
         jVjgAgLjH84zLk/DG0DAgOtLzVUXGntmGkWToyB+41h3gHzIXwamARey36rmwqmaTtQZ
         aj5tkVYoxTazhl2W6MJv3M99eEuSXSOPseWtULPrhWT30hlfkemgiWFu+j3/ONf6tBHO
         NRNOyp335RDhrHY8QR7F8wgr3MwHrFNm2TPtKNXvZQolg31a/NnUCbfsXZb8VS0QeIa4
         zdUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581488; x=1797186288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=Asv6t5H5sH5K+Xb+jO2+e528OEQTymqhXaoNzgTQDg6or4N+BCV/j1r02u8RcyPhtk
         kWKePAOyFXGiFbYCSWU29JV3eoR3F90uLua+hARD1crZitzRDLSgrNGiaJUxqdR7gqjM
         BXcOEVSssBCQYLKqEopvf3zazilmmY6a8cgTa5N7gKjRHKDODj9mzuG0dnAHEN/ODyUU
         NcLH8dnLndCpIqkmV3Qp4WtLJlGyKSNjpysqQ9A9K+8wjBrWTN3wGBxBhfOu4urMwxRi
         k7xKCxTKrm03v5lLz4Ts4yHUX3UdBdrnOW/v8IB52RyiXOiZhwY05A9BB5SLxCAC79Vk
         d9zg==
X-Forwarded-Encrypted: i=1; AL+hErEvjTxwbFukzXQRxq8Wo4bs7t/8wpyD7/pUR5HsqsQouIlzn9tbtWd8c2XqSj9tXgj1Y3FLJboDTLzh8Do=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uER1wsMh6fFrxZKhve9coq1us6a9WCGfEiy/YDveO0TSHI6kEpw
	j0oKIeljNCDyC6EKBYSa5Ppczu9XIZCbdAOvTwFQd+nJQ3ol2g3ylbQb
X-Gm-Gg: AZFdTZceN8m4RHrKFd6zd5v8xs51NtyRDHnmvvrjTCYCJxZTcoqy5Fezpx+gDprpDLf
	pVKzHxfXpwONCFs6Oub6zBwR2PPExdH1ayS5TCGx+yRuyIEw/z8U43v+ICdbxAn1H4ghfY8XYXO
	xywOOCyRQ0L9Bf4uR6mjUFgj9p/ZWxksltwHcK+VMO0z/equDWJU+4meSx5PAAcCCupoc97uQ+d
	j/42f2l4qkP04waWNa8joOb+dYsjoBGk3ibuyoFbmK2JI3VRO7132IophTCVlw3+VQTmUWfbsZz
	1qH/SiRHNEzhBW7vAMrrhyTJbMWhHlXG+2WW1Aq/nfODGu4n0qSI5PHZdPw4ClLNIn/zTDm+ORH
	P0RzD9mqOm280UwWfHIo3AZyLQOZ8tAQDwThqaoKVA7Y5+c6XnTCSlsm4rkKVjTXNLLCOC1cSwy
	s3+4ZGHPsPPEWXodl9pFU/TWmrt/fjvz9sTgQDF5/ArXuO/sgeyIq7OIXvbAQBNxRyDluap1pKH
	lqSD6NA5v7aqarXq0rTA23LRqxsV1VtNIA9XexdqoFFwaZvfvvDuItf99TIjxcF2Oi0fKQsGgvQ
	wkDw6YYOstSpFugiz6Q5Yg3JN383BpDAAYM+PtJQAer67q8=
X-Received: by 2002:a05:7300:2a93:b0:389:9662:df38 with SMTP id 5a478bee46e88-3899662dfd1mr1663305eec.5.1796581488043;
        Sun, 06 Dec 2026 10:24:48 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:47 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 5/6] selftests: firmware: Add AST2600 SSP counter test image
Date: Sun,  6 Dec 2026 23:53:03 +0530
Message-ID: <20261206182304.105150-6-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Provide a minimal Cortex-M3 ELF source for the B650D4U SSP bring-up
test. Use the same vector, stack and observation addresses as the
driver validator.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../selftests/firmware/ast2600-ssp/counter.S  | 40 +++++++++++++++++++
 .../firmware/ast2600-ssp/counter.lds.S        | 18 +++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S

diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
new file mode 100644
index 000000000000..32f2fa8cbdd0
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+#ifndef SSP_RUN_ID
+#define SSP_RUN_ID 1
+#endif
+
+.syntax unified
+.cpu cortex-m3
+.thumb
+
+.section .vectors, "a", %progbits
+.word AST2600_SSP_STACK_TOP
+.word reset_handler
+.rept 14
+.word default_handler
+.endr
+
+.section .text, "ax", %progbits
+.global reset_handler
+.thumb_func
+reset_handler:
+	ldr	r0, =AST2600_SSP_COUNTER
+	movs	r1, #0
+	str	r1, [r0]
+	dmb	sy
+	ldr	r2, =AST2600_SSP_RUN_ID
+	ldr	r3, =SSP_RUN_ID
+	str	r3, [r2]
+	dmb	sy
+1:
+	adds	r1, #1
+	str	r1, [r0]
+	b	1b
+
+.thumb_func
+default_handler:
+	b	default_handler
+
+.ltorg
diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
new file mode 100644
index 000000000000..d6ecc6ccdfbb
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+ENTRY(reset_handler)
+
+PHDRS
+{
+	image PT_LOAD FLAGS(5);
+}
+
+SECTIONS
+{
+	.vectors AST2600_SSP_VECTOR_BASE : { KEEP(*(.vectors)) } :image
+	.text : { *(.text) } :image
+
+	ASSERT(SIZEOF(.vectors) == 64, "invalid Cortex-M3 vector table")
+	ASSERT(. <= AST2600_SSP_STACK_BASE, "image overlaps the SSP stack")
+}
-- 
2.47.3


