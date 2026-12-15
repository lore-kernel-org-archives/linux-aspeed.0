Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02EA606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 22:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjk3GniV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpsbr20G7z3c1C;
	Wed, 16 Dec 2026 09:46:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::b135" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797374792;
	cv=pass; b=KCgGHrY00WroT0jCXNFTraOkctrSx0lFgzj+uvrNnUjCyJqq/2cEnbAf9ZsVjWp3RQ6w19/sdCYbMLkCC25y5ux50xP4TKrKjGQnnprmJwxSsuoCW8jg3KqEeKzvWoE5zztawed3sr9HLXnVm4ITMZ3zFGLEpdMVXrJbwrfwcyxfoBQfa6lstUbVYMM6PrAp6ofTm9f6t6RpCHVEKzM0ib++BxKCb4X6xA2SPpDAqjilZ7gepnRP3Icha5oqUxzEGk9H5l+3H3Wt9h/tUhecFyAoTCVU09w9nMNtiZG2toTohKgVvACiS9H2ADBXKgy90b5+hQ98QdUr7y4Q+8xA5w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797374792; c=relaxed/relaxed;
	bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=iPi/A1jmUYur7vKbTIb0BJM7OgOrzi7xej40UpESIIWM11gU9NCvrz/5ruHkTL0LNKWlOrjkB4SNYRhhAzpBmxiP53EoSbs7irzhJoEp0gb+mcaPhufqaB81t4cpSmU7MgTYoGMN+8oqksK4ZsMmOz1I0P4z6SLPH2H22atiEhQkhY7KtXcGAt7Zm0C10MHUOU/OiOAR6sgVbt2vXi8Cm0UsvES+adi+2yogN/g3wLyaRYYRFu+3artjdqvyVlxXWaA5fxgZYzgIqPwV/LLc1aiwvNqB+RLD8f7S54G3qb7O4EQMplYKgLaOKk4qsg114EyiIZqYds91iJvm9c7wzQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjk3GniV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::b135; helo=mail-yx1-xb135.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjk3GniV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::b135; helo=mail-yx1-xb135.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yx1-xb135.google.com (mail-yx1-xb135.google.com [IPv6:2607:f8b0:4864:20::b135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpsbp5FDRz30hq
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 09:46:30 +1100 (AEDT)
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67990a45e02so1449396d50.3
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 14:46:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797374788; cv=none;
        d=google.com; s=arc-20260327;
        b=Pb3ScumYDiV6gZXbfbL2/ulEK/1AjEgNgUta681uu2rpJ4EE7ONtEhv/nq4cZkXnBG
         peIvqVEur6dHnI6m9bzcDdMAWFJJJi8dZKLk2msTMF58d2idxIU2X1C4s+z5jdm6hsbe
         NCPv+5YEysqOxqJWBOx17ptE3YeW4YJ+sY5UEY5w1QYzmCUl02Ri8+0R6HiVwBkcGbGj
         UhNQDqSSfF0YuXOCLZIv8+Cl/0INe86ZfVSfAuFjWx3Tc1yHfroWcsNqAmfzWuK1cxEH
         Lr/dal6VmSaiCKA0UOwFQlD90vQ0imeS5ua5Tv/3YV5qqJKkMP5mvrBQHLgh4hIcdR2A
         EX3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        fh=d1PkZPVMcB3UFvvTfNQEGomgdbjvivGU0xRZc7FNwog=;
        b=X6QMMnQDH7PWIxuGtkk1wuSR+Da5PmmOl/8zCAPFoj9x5RA9CuEA/H7z5KaXBjYjMk
         LUYPEXwN1NPG1F7XAZ+U2pQnVJYYCS1S2GmwduJ3ibkT82rg72pg8tk9FQKsiwBqkhBv
         7Z+yB13UCYgbY/JK0JryOl2PnP8LN2pI8YH9SXKhQgydQoD+/OHMuZJaak5PfOeCMZYu
         zZHAKhjDfUVvGa6x5gaDwnT/D5hPsxFVLwsETeLd6xG4R+dkNPimz/z2NHrTdTUcUhQM
         F7wpiluG+hHRmm71SRtlkVuh3mOaJf/Kt/WlVXfwJQa23dyUQU6YuwCXfwLApKzUSsOJ
         duOA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374788; x=1797979588; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=vjk3GniVQUE86EN6nbPQDsSTpb02UT6854n1N5YSZw9tU8kuDP3ZV+ti2FZplBARBl
         TMp6MCbmZ31tIWDNHTbVjW1P7bpdZfEzmLBzSmsgh3It7eiQeX7lzFdyXq4TQfw7RkvN
         F42ml/sXWz+nWsALs06rYBEgR5hSL6yWqjsKgBXuJ+db/g+vOrWjBEcCyhS0k65amODg
         xBGoRYH8scu2lL+LGqy1S15vI0bioOjUXuypWzYtAxC2wlPD2qae0b/fIovtjIs2u6si
         YJhvOFYwwqGMCYhQJBMqnV3KluwS6fklzamKssK4jxQe4MDncRj+NutXXdGCl7TY9nqJ
         kZyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374788; x=1797979588;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=k12RgYvzswZqjactjKEj3wnc0T1crA03fL16IyzXOwsTgXOIWNg+V/wP5FnNk/4HYl
         G5zpGIToguH6Evj06CGyr+fDLZ1qQEOqeMhoq5S/Ler3ncsBoAbtYLEtmBhiPlxTUUOl
         ls6Qy8MWejvQwHZmnPKkBQbKGZwB37KKFf5UOtPXwN+EJ3m+Aju9SAtYgbiXIiTxvabO
         +mtr6WeNAoBQy5BDARqoy4Klpby6owxMRc6fD8Jju4/PVGxcx/F96/oob5qybeYPcTR0
         LHyhlPPt7Lsp8FK2R8M5edU+UTRpo6zLwQZVq7k4wMZCyCbxsMygGTUhli5Q3n3ZdGRq
         F5QQ==
X-Forwarded-Encrypted: i=1; AL+hErFKMDjf/V/jUksjqfm3xNkklRuBopUelNCyhrVar/wCUI9r9qkbUb0MYfOdGcBcHSgl1COwNAkMAqaTzek=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFsDn4AUzGSpqMO1jboKDcpPIbLR0kKScbJI57IFoUQdL/qKg6r
	4lpqKu4nZr1TicW54geKA+3q746xygiOUaNu751cGU11qQBfRBkfB0HWKLBYR4FdVjGNp0nA6tz
	T9/uNg2vziiJQdliCpH7FS53lX9Ud3NQ=
X-Gm-Gg: AZFdTZfLY+SwvKyU1FFjv9meDJX6AvAOJ8/O4cvvGIp/LnjQ/05GQQYPzQJ9VEZVCy/
	cUyhYcUOvv5OCxUWujHg4ZJVxrdfu5ylgxFuPgI9je9UsUupy69+uqUHv0x12TLYdMqvmuYTZS2
	9uO/HbNd4C6HhamNuDgep44cIKcIGKUTGrUx2ESnaxNfSyGMMmsfADkMiX0oPgAv25qHI/y2ahP
	+KV0f4Vh4KdtHFp6F12pTNIhVec6rBpm/AHGrRuSaI3nBGaggSFIUja5wKVZmmxoQl/iLPSIbTW
	1ksptFBMpXMYYPO3xmJhq76uKLqPKCOKRbZh0sa9vXi4M58JMPBG2Qv4wlC8kZxG0DqLDdPxrr1
	TRNeuj+YzPK4i4n7MNAmrxUMINqdj0Iy4o08hdEXXCRDMiMKUgMb1kbsjt4o0/L1oxpA52a4VHi
	PngfqC9g==
X-Received: by 2002:a05:690e:47dd:10b0:67d:eb6d:7421 with SMTP id
 956f58d0204a3-680a45206a4mr191869d50.88.1797374787849; Tue, 15 Dec 2026
 14:46:27 -0800 (PST)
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
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
 <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com> <20261215-handclap-choking-96fa99fa0ca7@spud>
In-Reply-To: <20261215-handclap-choking-96fa99fa0ca7@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Wed, 16 Dec 2026 04:16:16 +0530
X-Gm-Features: Aa3M54rF5_6tZr_XJSdDAuvhS26vbrp3uuY4ktxxk0p8tO3mKxTyHqaDUVmkJOs
Message-ID: <CAMFFDGh-o53xgBtgikKpHm4B3NE-cB2aWcxgpqixmBpcrofcHw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Secondly, this is fine to keep if there is a user and as required if it
> is always present. It's actually preferred to be as complete as
> possible.

Thanks, Conor. I'll keep aspeed,scu required in the next revision.
The current lab driver uses the SCU phandle to control the CM3 enable
and reset bits and to program the SSP DDR window. I'll explain that
in the binding commit message.

> That said, if this scu controls the SSP, does that mean linux also
> should control the clocks etc of this device?

The lab driver starts and stops the CM3 through SCUA00 on the
B650D4U. Those tests used the board's existing boot-time clock
configuration. I haven't established whether the SSP has a separate
clock gate that Linux needs to manage. I'll check that before
finalizing the binding. If Linux needs to manage a separate clock
input, I'll describe it in the binding and use the clock framework.

Thanks,
Prasanth

