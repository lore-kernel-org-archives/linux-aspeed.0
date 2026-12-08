Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4158606A33A
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 01:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03XQy1gN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk1LR2rVLz2y7W;
	Tue, 08 Dec 2026 12:18:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::112f" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796692687;
	cv=pass; b=TxVo29SYuFa3pO8rhsE3lYifte/bEYMXp0Kxctk6NYQL9iRY5EsAEl46b+x/4ZtdiKgVjw4h0mP5UaXmisUr2Woi9bFsx9jBtClfFElUIb7ldowivdPGdwZZrWQiKVSXVD/pW9Se3LdJkzFcjFkFsxOl2/d9o69n1xichUAXPG0p54CRA/LipE6G6PyZjxP3+c+gKh9avqB56E+PN5vEsw1rRuzTPCnBMYJ9+egpmcdbec44E8hm9xj7057jsSChDHRLeKtg3L8k9Pb2+CQCw/N/QZBLreT63r5WJQD/4euo5QH9gACOwGGvpXb18Rk/5etk4P8ncuIz4AmzzGHudg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796692687; c=relaxed/relaxed;
	bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=dM2JtjwKkCCKYIYg2ObMIbQZ55snJWXwXMsij4lmvgd8gGGnWVTi/eTdm0KilGeDhEvo68CruoDLe3Bi45whifqDFWvHS9FJ0dg8UkZMig/7hDuL/aWWPZJr+jmozMuIYKC8Kl5VEr+mqFULiWbFckbrQuN8PhhJv49BCtieZHSYaY5WRP7IaotqBlCMBMldEtgbjk2JuKM8Nn1/NT0tOhFyglsC2AjSJ4Q20aASUtNzgXcbWnxfvoIYadeNDzDrf7s9BMXiC/gjxP3WTZ3NkPkoZ0mgguEvVIqwiAkXjHrn/jjQnCsRNBviNDAosZ6R6WoBMYUUMMS1ErHp9Sybmw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03XQy1gN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::112f; helo=mail-yw1-x112f.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03XQy1gN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::112f; helo=mail-yw1-x112f.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yw1-x112f.google.com (mail-yw1-x112f.google.com [IPv6:2607:f8b0:4864:20::112f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk1LQ1PxZz2xqt
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 12:18:06 +1100 (AEDT)
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b4f4095a7aso31243537b3.0
        for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 17:18:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692683; cv=none;
        d=google.com; s=arc-20260327;
        b=gWtMr1yKXpP9NCI329AXXy0MyO8+L0Vqe/C5HKm7zvXRtQEf5f6tEvUwIn2fC1zBlR
         VRh8JWDyycXpMeIBYbqvCqqvnvbQV6BP15b2AZdyYxHgm6aPrnN+jzXlDstfviIJSvwt
         7FErmpMeM6Bu41dxUynu6xuUs82NtBVdhjlFTOno+d/M6ccJlXJzWe+WXHDZMYLUuxnz
         Ek1T4sqwAb67Of60f4zZJgCqQcBgfCLF6J9P+8cisWOr+OfKYy47S8t9cYg+uUWNE1b7
         YGhCQuxh0NcVZyXG7q1gE2ho47feyQUNhWGqQyTuFkvUoVOLuhkFXuyCkS+5PDfTEqFB
         UpjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        fh=psmoFerWapKvpy510QkFTDp6QbSeZD2qRp6pWyiYaBA=;
        b=rm2eRuKMIaMf02Pvez0imuQHdFj+os05NeF6koMNRqDRPw0HXYYe9pcg26ZWGxlmCK
         6Z0bxr5AMetHdT0lLBP0D/rQzJEdYoupDvKpP0EBNHAj4a3FmDseVw7f63f3n/ctTJd/
         cQ2lfSks5l1Ggymjzmn2sITv+Hzq0I+6wTt4UAl+vFxQfd2Eog6X1naQ9rOgE7btRaRe
         UdlPp3TM4QqxIAzy6PvuZ/5Hk/aTbQ7xtzb3cwGoeLsHUdunQXe0By7HMMudwnPYf44W
         JxwCxHA4vdkjy2omRVZPBMUa3hd6JQKdQHxxmXYlC2/uSlhYIBHToxBh634aMtw8Fphd
         fktg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692683; x=1797297483; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=03XQy1gNPhiQUw9I64pKi8EaEetzugmb5MT47Lp4EbX9jtMJiDEaUnEQ6LqscVyotf
         3H+mX/rBUmobgMuso1DLDzv6cFp7vrlFPy0/GkkkKYYoufn7dSTZGpiHuC+O2CWOMlWe
         ZBGnflplU4NU2MTDY9TnU3AsBRx4lNmuQ+1thbEgl29/OYzccbxLFXs37t2MHPj677PJ
         N+172+q76ep+cy5IvLJzmrIXigCqFipcPUNarkAmuS6rFddHlxXw2Brn/4su9MT1vlFE
         +veJhxhHQQzBpAMIiv1I2v0xxvaMRCOuNOURr9hwUidB7WXMY/2GnWlAKc43Eg6my6w4
         lLZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692683; x=1797297483;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=S82tLg3AxVT+pIB4DDdji1EGFDFTLGH90X+YJCD/iikYxhBwlp2JaE6hqTsJ7k2oMj
         RfFo38IwxKoVsiHmXD2SGXl0qCM5STmgs8wn/gXpJLS0Ua1xPr5Ntj1Yaj8M0mucYLHi
         9haYjq7JfIK0/Ot4JjByXq8V3iYqU5234wBVFuLbYUrDw9nzWibl9WPYIHIAWKiq3hET
         eRHBqSK/AcqVXEfkNL0xoYi72QtA/oHYcIrtPYxu1smMwbhV56pgzTZRa6xZUaoGm2+5
         6jxRFUBr5lg8oh352YqoDDns9ODVlKFjTQ+WhpwRok7CscHAvpw3t3RoCxQMlk0O2asL
         gh7g==
X-Forwarded-Encrypted: i=1; AL+hErE+4L/sOFpYU5EVWN0hTgy2L/pY7iGb5ozzmaJuGT0DulQBMloaP0H5lqilukIPxVb2cIpzmFZ/JyincHs=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGuRqix/APCCGZ2bIg5sxx9RECufQr6OqlPS8nNGMiM0xmV9D7z
	IjVHJynyJ7tfx5a3alUe5wiOCJrvXte3dyvYg85Thex2zT7EREzLAOAYR5RLtMmdY34uaLxJQVC
	2cJhG3CHnuCAs9cOvjtVsNV7KjICwigE=
X-Gm-Gg: AZFdTZf9CmxNLuTP3W+Sc03Xus7fXwdzTLxnus6exH0nb8+3cOBR93kZ70lspXc43L9
	M0/f1TopmMHuge5IL70HYQR3l6lsAAT3DbcLvGGWxTWWnKka4PMhyy0fOe5iCGRCofBCJIb1wn8
	LwB8qKqRcq5w/rF9PvHINtFN5sxoMq8z8oiJD6yGivsOGaCJmkBwn5QDDpy9xL5T6G1RLSYaCwO
	2FNHdtTLBTe3CbpWAfQRkevk0RN+w0w1164JrnE3bW+n6wMAXgwzKh3tmOsZmVAi7WItRCMXi9H
	RTYYln44PipnOl3QGMzpq3FGUGbhS9qvQ4euXEasKuM1ZZ2VLZqLzZ4ElhOMZsmcqXooTa3oEfC
	7733AmXkoeeB8I+GqhkMlJpEfnTB2fVeP0hygj/k=
X-Received: by 2002:a05:690c:6383:b0:8b4:c9b1:ba6b with SMTP id
 00721157ae682-8b660d4a910mr57487027b3.23.1796692683531; Mon, 07 Dec 2026
 17:18:03 -0800 (PST)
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
References: <20261029231339.9497-1-prasanth.padarthi10@gmail.com>
 <20261029231339.9497-3-prasanth.padarthi10@gmail.com> <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
In-Reply-To: <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Tue, 8 Dec 2026 06:47:52 +0530
X-Gm-Features: Aa3M54qujuW_liqPN9XFEt2evc1lbuJIFrR7ANW0LNCrUweTxMkBVP_berQZOYI
Message-ID: <CAMFFDGjtaDjE2bTMBomcbAue_djGg9RKDz2T1BDqW47CiVh8YQ@mail.gmail.com>
Subject: Re: [PATCH v10 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: joel@jms.id.au, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	ryan_chen@aspeedtech.com, billy_tsai@aspeedtech.com, 
	tan.siewert@9elements.com, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, openbmc@lists.ozlabs.org, andrew@lunn.ch
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Thanks for the review, and no need to apologise. You're right that the
cover letter and the patch 2/2 commit message describe the devicetree
in prose. For v11 I'll lead with the platform overview, the use cases,
and what's motivating the upstream work, and keep the technical
description short. I'll add any public product links as Link: tags.

Best regards,
Prasanth

