Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5859C606A31F
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 00:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGo//mE3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjNsr1jl9z2y7r;
	Mon, 07 Dec 2026 11:54:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796604880;
	cv=none; b=RYvLx26oCrTBeHRfrAV9aqIGlz8eoKBcqVcFlpSIIpOlbqnCQ3T+Iab2flduPEKAx4pu6/OTyb2VM2GdqqikW/Qivxm5CRolIIE4kCXxjjMqyWtHZ3D2Pf+JsK4TZuTgWeXOPpE70GyfAC3mpGmYlvvQkIJdVyBVMj0SGb7p9qr2L3aW9cLPOoYZStPkCJHpZLk2YCnCQwRZ9KzJC1LmlQs4DgH54vf/0D0WGghNTPDT0i92VsPGDv4NxvR1dmwg/7/3SovUK0b8uEZp38uCQr8M1riXuuSX31DvRsQcxJpZGtWEVazJJHCbLBX9AEncjT31p3jgpl2fM02GGupI4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796604880; c=relaxed/relaxed;
	bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QqRe78mV8mQ57Llt/KqUxFOr/FtQ2e75I1D2JEDVZALGhHqmK7dHSCkWJWb/O9ZQKBbcioPr1rEvmokM5vFyfq2Sh7+rq/wwdQAEmZdZe9hc4s/y/212ldHOJXSJ5hmzYcBv8SRtTg0ymifciP/VeRuiJA3yKbUzlqvRaKAFoB8Aonqjk5e1Hm8zC9OXrtvygQ/TM/mu+ZNWAWsr3Qb1uZ10gMFyMY9SF44jtgPFnkIKf2WSzwwKXAVuyAWnhD1YNfINf8UlmkP6PZXVdwBhOlLS0wVnkz4WkeoFUVL9afbX0Ak0JSkJTuTJCt4oUuZvqbUFSClM7Za/scv12+thgA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGo//mE3; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=ericyunlinchiang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGo//mE3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=ericyunlinchiang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102c.google.com (mail-pj1-x102c.google.com [IPv6:2607:f8b0:4864:20::102c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjNsp6z4Nz2xqt
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 11:54:38 +1100 (AEDT)
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1782681a91.3
        for <linux-aspeed@lists.ozlabs.org>; Sun, 06 Dec 2026 16:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604876; x=1797209676; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
        b=FGo//mE3hypwZKVub2UT6jV3vFHazDzxQPrr0uyOHL7HXLyG0A8YgDNGZ8/Y12c0pg
         5psTfAom9JWRwha4i1kZtMOf/kkkOwKDKj26rAVB36Y1f0r0v2vz0sLS673cxz6naT8A
         HSPB2LgsYPw1479OLATjo0cTaCrxuG3RaXBOH8mAwgWSKdo0SlvKZina5BkN09lh0g39
         X2B2WhId6+nmcqJmvqn5cKQhNFYifA7qoMl2Pix28/61s+gl8/LOziOOH4fnAOpBRz+G
         tCMuL2it3LLDv4b12Rl9nnOWPnROPTtlc+W0WgrrAknFoFq+oNtOh262AiibRITqZcqM
         dWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604876; x=1797209676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
        b=SxdRUMyCO2pwRin9QsvVFRPuJvaxJKFw2Xlo82+Za8njMB+uAV7bBYz9Mxy/ULhgw/
         r7h0S8YZPH9piAejx4xB4d9i1WYEN0W9ENuSUmAiPw0C8uV1CSwPO/cEQRK24AxqGZ1E
         o4xXj7hIg+C2bjLwhCddexhYJwm1D4pvX3wjsdQfqy6PgUAmdgZ8pJWv1qs7JOUxQxIO
         NLC3HsudexhPTJkNTlEE7AOVU+qVubTlL1pH/g4KPS/yzRwQb9bMCaD1sWMxUCpyna69
         FXjPoe6TJl6f0Qv3JijwGhxbcvOmmIuH805iteJb0aejhx5yLzfCYhJWnijwgmRpSPkM
         i07g==
X-Forwarded-Encrypted: i=1; AL+hErFkwTk6iUjwS6TVtnvzYJ6VhaSEKhlAwLnCL7SVfS1lDkIePElxaH8YtiW0PPTn7uSM5b5A6GL5+7mveu4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE4hwx1fjsNA8nH8XB6o59yNAcx5kd7p0USS6NzWEERRIS2XXkc
	RxlskI3Q/OApnuAC4LPNlmavn0Pnm3LbA4DDdBvraB1aBPB13rbvZM5Y
X-Gm-Gg: AZFdTZcZtW2EncRA5KBDttr0fw8ZV0YmzLPM+j9eA2O0EDfwABct5ikJ199yCt2Ot/c
	gnYnq9i/mON0UUjinkiot4OimTvD57KdBCesKz2a9Z2Aj2nwhS8fX/heMPBJRTJRxs6bAn0bxJ+
	KZLEiEZMHN2eRGNYHWjmUEw7NnPpFH7f4+FNMXDuheor58DyYVmX6jAy1qP68OrtAOxKM4C/j4g
	Cxri+tgzYQtxH1+jfoupATTHxdApgnvMS1Kg0m+a1Hfg3XODKSsTJ24VCXV7f5FdFlbvFtQMLy3
	ZSJTvfouwycFrWpvlDGcb7zpWnABzMDrbFrbB7qlKJUjenRAmLOca0+Q9Lk83PoyGKr5s4Em5Zc
	pHPM0XK0F7NYXEKttMkfZCklVTRWc1qjpE1hbysDNv8iRXzqctRRgIrGdSB836qWMo89mBd2cV1
	eTSHvMOZ/7WAOYF+/xf/psO1wmNWyR173ESdGiXdSXA+0bIe0oWqP1tzSvUiYNf2fJ85z1E93FJ
	PNzuoNpFsLHeIvVrwylBKzqzfEDSJ3VPVO4eJq5vh0WYTAubkw64h2509/ZQIAss0DZwqfz5Fvd
	ddRJM9tUZ8uONfebZW5tpiY5gqXzgJMahyf6fx3I8s3KkOG57NawL4/8gjqTIPYnR0sg2WccN/S
	BrwVgqY+q1SRcSfY=
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5e0622dc2mr7344693a91.28.1796604875553;
        Sun, 06 Dec 2026 16:54:35 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm13721434a91.9.2026.12.06.16.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:54:35 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: "Luck, Tony" <tony.luck@intel.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>,
	Borislav Petkov <bp@alien8.de>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Mon,  7 Dec 2026 08:53:54 +0800
Message-ID: <20261207005355.2257138-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com> <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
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

On Fri, Dec 04, 2026 at 04:05:36PM +0000, Luck, Tony wrote:
> What's the use of an EDAC driver on a system that doesn't have ECC enabled?

None, and the v2 changelog should have said that this patch keeps it
so: without ECC the driver still does not bind, and it still logs why
("ECC mode is not configured in u-boot"), at info level instead of
error. What changes is the return code. The driver core reports -EPERM
as "probe with driver aspeed-edac failed with error -1"; -ENODEV only
gets a dev_dbg (drivers/base/dd.c, really_probe()). Returning -ENODEV
with an info message is what i5100_edac and synopsys_edac do when ECC
is off ("ECC not enabled", KERN_INFO). altera_edac returns -ENODEV too
but logs at KERN_ERR, so the message can stay at dev_err if you prefer
the check to stay loud.

The driver is probed at all because the sdram node in aspeed-g6.dtsi
has no status property, and no AST2600 dts in mainline overrides it,
while aspeed_g5_defconfig (which also builds AST2600, MACH_ASPEED_G6=y)
has EDAC_ASPEED=y. The AST2500 node is status = "disabled".

The other way would be to disable the node in aspeed-g6.dtsi and let
ECC boards enable it. That leaves the driver alone, but ECC boards
would need a dts change to keep EDAC, and an old dtb would still probe
it.

Which would you take: this patch, this patch with the message kept at
dev_err, or the dtsi change? I'll do that in v3, with the reason in the
changelog.

