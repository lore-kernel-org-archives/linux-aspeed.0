Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF322606A325
	for <linux-aspeed@archiver.kernel.org>; Wed,  2 Dec 2026 04:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=YuO6mejk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfPR23W2pz3bmk;
	Wed, 02 Dec 2026 15:09:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1033" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796183613;
	cv=pass; b=iPrsGJXZUoAZnMTPDZV+nndQq3TUesuavpzpJPdS3+HQs2MaJPFBg9B2lmGkdSPE6P+o6MD8yXq/0E4D8P250T/qe6LP9nWWEB3V1xxS8UQ0sBBFkPjb4wMoCVr5T+gDyKPXK/pmwClhrXzLMEjNpk/up2bmYHmEKVdEjva0x/HgM4RsN9/61EqiP8bdDeBlaoPL5MJFsQbPoRRt4+9jDRbPJGaTZzgDfp0FoclTMb71/iB7e1R8Fg/bbS67aFPW23pXB54x9qy67aXTAq7kld9RLUmQMj7Hkyvh2ds+bevw7VIdzfOnJjWu/7ldBzDFI8R1p7zalnMnSPtSMSay3Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796183613; c=relaxed/relaxed;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Q2w4RlDCqHxLtooyoTAasouMuNbef5Ud/eqixFKMat3RaQb27UPXp6XHzOmtfPDtnCc/PTJcYMMSBchTlO56o4BFipDM4YNkA4I24I15Ib1FyfgF212IBGeyp1+/Zbqx/ovS3+cvtS7AIbMA+FrtZd8sL0oQdms2Af92kcggiheTXsvhk3Ujttf6OJkXGVx84FAFs1Uim2fbJoozZe2HHktImZaDBHN2USkBP4xBZ5/3m7+9PC7k2Xr4h8dh2EdUBHC1IhmK5v2CzDpvZjuB+rugJ0sk6DxQj1h6rqZgr90LkYTyadyBDPGgl4Ee+VaMkZVffRd/06GfP+b68hF19A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com; dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=YuO6mejk; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com; envelope-from=paul@paul-moore.com; receiver=lists.ozlabs.org) smtp.mailfrom=paul-moore.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=YuO6mejk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=paul-moore.com (client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com; envelope-from=paul@paul-moore.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com [IPv6:2607:f8b0:4864:20::1033])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfP4X1X9vz2xMt
	for <linux-aspeed@lists.ozlabs.org>; Wed, 02 Dec 2026 14:53:32 +1100 (AEDT)
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5016857a91.1
        for <linux-aspeed@lists.ozlabs.org>; Tue, 01 Dec 2026 19:53:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=rmbvv1uLSEat/QJgE28wKytjMrI7+/54+tQoQk3KyhU3uRfMgNx7BoS/ivx+6d7BIj
         FbPsV43RM4Fg8wtgMHUHsny+/A/JyhYDGIGrbbQ+xGN7XzGeEVL+uzQW141S/dnNxD1c
         kzRcb4l5VXTDgoskCIeaHyFnuU5AcTQb38/8xyxvPk996lraom2Hj6CVlFqp8xcJ/Aaf
         bjkyQA7tSMX4C2H3yQLUsXF5K3ZuKaaWqkyniRpOo7VhMlzn9JLOO7ntEtwnC9s54rT1
         G2AFT6P9CbqwUx0A85APz4Jo0T5DcR/xkikMiL9he5Bip3TgLbN7v1mxduVwCHMs2B2f
         /7KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=RQVLT4P7WULlRD9JlgEV7fXD78ud0SJTzj89t/v4FrE=;
        b=ZqkpVUWuZHGLF/TtbNxbAu77sAy+gbrDxaCvm4HSJO+Tfz1MogOi51RVA8e7TQwMkJ
         maQLnuMgoL2zHzUWXsw+nRgItIQPQpocXJ7kjGv7ifTVqfO83xA4dhxoXZNhYgOuMlQS
         kThWkKjDYvA+bOFjm20LGkkAcyfHcdc2g8sNv1U5e3Tsyfu/9Lu9aRZnZOoxsL5yW77/
         2PZyZHVPE1chqS13HcNr5OVLApl8Se42hH7n0tWRtUYudakmxebP92FgGyG/YXRmJePi
         /vmi/pD8gy3Dx3lqME2Ea5a3awuimN7g1DOsrKCOJdof81SP+jx41fFxsFbIpzg2saWe
         zHHA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=YuO6mejkSHA/JSxUqoX72A9P2iyLnnn8/gACd1OLxMon+Mc8+zPxrPfZQJf23luZJX
         g/ftAuKblSYh8H1gvSKajy2jtVhCPHnCyRCf6ZUDjNYtCCh97+kS09syESuKkjEekfgE
         2/39ouCnXcW1byVvtdUpD9YZD7mHLA0RPKILS22ptmdIorpqGdZ/swZlkpjWe1QQpVpx
         2KbWCO/hqaun66sONWf2H7tPLpKKRMpeesPVLgo4DV7aDttixIzXHIxUBmlw1jcatpQv
         6Ndbfp1/Cu3pCHN0U1rP407r9KoKqXFREGO091c9fd0c90de8StywhTpnW4noO8TEU9F
         oipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=b4nUWr6MaRH3D6n81T6OwwQ0TlwC0iVoHNgJ39Hf7iCto7fbg6i0DyLA+xO5h3uZIe
         lH0DBOpCXSEEXdOzzCtaggwTfjeMzjOvniC37ro5njELn9Q1F+wJ6uUYLYozlDA+yPD5
         DVPic4DqDFT9VULmya/xlV5+9I5TkTse4oDkYmwEY+wgtkTXXzSxph2Ut9oS1rO3FZMa
         ANrNvbednvnnnPbG0LexergPAOX6zGwWBi90Bat4WX6bo3K3c86yr2j/hjWjpzQBjWvG
         xc60rAL9vFQ1KdZetsw7WYKzvlQeNcWJG0JrEdFGixKE6syRWtAQ0QcA0wfbdmjgh4ru
         v5kg==
X-Forwarded-Encrypted: i=1; AL+hErHoB5pU5VT4yQJTl1rxRmNqb7IUYZQgeqrax4xdODYYPr/sk6kheo2nJBRDyfoUH684V7vmBiJuyYE1Pww=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/T6wwdYnEL6KsPorwlBl/Wt5+3TIVXKIwbL5iBDbAKynV4L/Lh
	U6rlmgVzV2RrBDW2w/0Je0YtlB6w4gALpP9pVQlxLF8Sqv6aLldg6Md4Jk7Ka3rXYZAuTA5UAZb
	LDIBSzwdV2K3m/wLQO8e6dyOHUM7TtV8qy03uIkxc
X-Gm-Gg: AZFdTZeDPe7MVae1M/lcffd0cV2pQwCTo3/227BfVs/aT+K8fUv++L/CJgG7wfMfroE
	J1CLpgH8X+oCQhuqJpP2w2MR7BLlv6aCgee5df9CF6e6wGvmVnUDif5vixA4nH8AptBx95qxKaX
	RKozbYdt2QEsNGZRJMfrvIeDSujNDzUP7OeC4xwSZTZ041vHzTmQ0D0Ejc/wxH6TRyo9NqhzizL
	5cOi31cbq23TBoUh+1vFYrvMHl2sGQS51v+DjKFOa1fRGnz9ecMj+2aX4kSSTg7Nwq1CAUm8rjz
	InpqUdkX0sc2NaLzpdq1NLyeUNk3h+QagP0iBM8Axuv3RQwABBxEG1cVamztLsostRNp3ZJ9CwN
	NCRhDN5D6/VeOn9+dtU0mwnJhXYkWjAB16AFhP+zsstUd2org8unt54pPw1LfJm64btx5
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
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
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com

