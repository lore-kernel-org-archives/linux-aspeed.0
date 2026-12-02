Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA7D606A6B5
	for <linux-aspeed@archiver.kernel.org>; Wed,  2 Dec 2026 21:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=E+4YX00I
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfqyC0MBkz3bf3;
	Thu, 03 Dec 2026 08:04:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::42e" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796245474;
	cv=pass; b=KB6dBrrLuOqlYe+nuVyJms1UXQV5QMlr87WbvEjwsPXITKwsMSuVXk2ZZB0B+KLnSnEpjG9GFn7D+T61EjSkzzwoMlieNV08vVrjT90kH+SMgY33SK9syx6s4iUo/Vg0GudUPHSZLRUf7QdAWvMfb2PiuOAVhOxu8GnhvQCEfysXV/Ri92aZZwze+LU2L5LXC6oRHUUgzqjSkF+70viWVQjzpH+JWewU5B9TmivZXD4fgYOuLKie/e4+mHaSCpiNRy8Q07GgTvC+rTycGxL/btzR8EE/1q0s4SCHlaozCa6dCbHjb3qOEfTBHu5OYBWVnvDFJGXmW9JOHLfyTdoeSQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796245474; c=relaxed/relaxed;
	bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=mcn0JiCHh1YdcxFXMfTMMttYzA06dsWTDOsITTwl+B0754HgAV5qm8ARdxaV1+lejsBdrNdMayoQN4Md3nXbegCx5CJajxLjHQUKhL72ZH89jlA2ck8OYX4KEuj3HjD7vFfrMJ1V2nMVseGGpqIeoOCqbZcInFf7rlMdvYgZFrAitXWmOxQi/jpORcpjbZnPFsZLxWvMNHRybKS+9Sxj5twOit9Zu0Oh63+KgT7pdmrnz6EWmHGLqiBC1OR8t5H1aWjsYwq1TS7DegX2EB+kc5setQPVsq9IvltiysK5rVNOnY/WacdEh0DamwD01eLA2x7tWwv1cEuzfQ3ywfImGw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com; dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=E+4YX00I; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com; envelope-from=paul@paul-moore.com; receiver=lists.ozlabs.org) smtp.mailfrom=paul-moore.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=E+4YX00I;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=paul-moore.com (client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com; envelope-from=paul@paul-moore.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42e.google.com (mail-pf1-x42e.google.com [IPv6:2607:f8b0:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfqy96HYZz2yCQ
	for <linux-aspeed@lists.ozlabs.org>; Thu, 03 Dec 2026 08:04:33 +1100 (AEDT)
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so5465686b3a.3
        for <linux-aspeed@lists.ozlabs.org>; Wed, 02 Dec 2026 13:04:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=OFkJ4BdhpV01F+Eo3l6NcmxoODeGhQSJLdlaHq56U9rdY1im2vXrKOG9ej8tlU6ZoC
         5pQo2oUWnqMQ3rLkDgGwTtHkECyYq4tbEmoBGLRsXP+qDdeJbaPdta9hIvMYFXZ+nRbg
         LW6ITId/dJf7woYRNFXhoMNXQmYupo8GFBYmnJcYp6WuYjCS8uWD/szeZ9/Q62q1gD3v
         FXrHyx9rSM6gX9R8ROP329dJRh/yN8AG/baVzd44HHtsKgfRDQTFoXFL6fc124JDLWom
         W03b4oMJO5QdCnARXKI49rucrBKhg2/LUcECgXiz/8OqeQYDp61VMxSlPwpyp4MLgflC
         kMXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=RcRibfgsUSLFsT+aZsomCz/C0MKvMGeXcW0aZZbLlsI=;
        b=SrZP13EDsoC0H7YG8UQsk4MeL+t3nJ9iBqioOvrp2hpsB5PeDZXN7ruWu20o3runiA
         q1vkU612a7QKvhHoIIM7pBTyB8rItQw1UNqD1oXe0QeiCip5ZqPE3OWh9QVWtVkzecRM
         wmeMuEDpT86cukuOfaW3bfgPDMS07+sB+iZu/Kg//IcEL5iVhLR6pxDpbRFiLfSfQ0ZA
         QPIdS9e+G+F3UAOggYy+uvCoOvPbr5oFTE3vIndiZrLZEhvHUudG5xT1DUObgsqdp4JH
         ke+/tDpM4uZMS+U3C8MBwvqXZ3dqsfx0r217IIrANgFERm1jWEAQM0rpYt+mjubbcpI2
         fxtw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=E+4YX00IB+YJzjK6EwSOnsRzkN2RgN5o22BLV7aCtxA7hAQO3EfHl6nmxDh2vKYSf2
         zSW1g8IdP18wtyXd8Jh0rITQ18aAhNwzNL8DEcxIHuk30XF/KhBWYREdorRHsJNKxZP5
         kWEthK1QWTTx1nJaSNgLd+JTf0nuIStoqqDL3za3BmcR8gSunbsad1gVJrQQOy0si36w
         mjMZifVOM3Dv9TWcTT7kMDPx8Kf52VBM3UNs413CAuUeZ/DplR6tn2NTf1RLjXzdtTs3
         f8ag9p5gbr2RHxrBsbFh4Hj2JXyDane0MHe51csdYjQshDXQukT2iY74p7C2T1EZUuP0
         WZNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=fdNhFubniudbJ73q8JyJDBTS+45OT89xmaHSyNQhyNdQCTgG83hBcSqsHhOax5nW7l
         9Pf6V8wn6YKaXUQlWGW2Wsewwf+Jf0lo6HoFuh1uFnZuoMF1y2hFgTFroPqnmQcOY48T
         /573aYtDarG0ySqyKjQq+dLdN0mvgyzGaF6R12YJOJuVJoH/LjG8DS005l26q26n/yXV
         jqCiSe2sT8Jdomsg3bfE7h4HBj6YXVmyeQlP3k6IOYkEk9v7tsBHh5E+VjhDLwTe5qSQ
         b95tumi+dxU2TD8UdlCu+pAYUUJVfPQKqKxA/JIWVXRp6r/4HwPBjbSoY5BZbAhpwjZk
         qayw==
X-Forwarded-Encrypted: i=1; AL+hErHqZn0EydwSOZtm8jhp1hfsO506HXWDmvPuiqL6rhdYOHYXDYwcHlyiZWeNGpuEwy+hGInXPEK0weGmW6M=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z89eBA6O/4UIhtTwAKDa9ir20nL4KeLvRwaxiCy6GdnSJ7AFgwt
	zqimXfYV+Q8DVXROhTmqk+InjYd39MXMRGFAxOxZwqZkjErCrHq+FuP67OW3u0XKyFBY5Rmg9xl
	rF60OY2oX9XzQ9EOUObYf7d8ytQo/chCQUkh7i1s8
X-Gm-Gg: AZFdTZchxav7b76xMFgQl21t20DvnPisJWAtmWh1f90zxYObEz4qoGFTe/uhihmR3Io
	7JcmvMLMqKDWm9yhpAlU8n1EOym7TIGHpxvGvdzc6ymzDFLW9IldsDPRuLXzENIr84wvGqWcloZ
	8q2iece3cTWovinPc6nAlz9FzQyUbnuK/BAv9Uyk3CE1/CJLk9q9UCWtfq0sjMjTDYon4oA82LF
	yhqC8pgJHCLIN1qVtOwxSAx4+gmJPQZrGg7om/yfzYssulyaPYiByd5ySE1ePeQJwtOST/HWShf
	duzPds6o+TsI7vYkdzCyOy1as9a2d7XRiAKHo83whJaAFK8F2zBzGOgKvocgfWUuEXC2xK+H9xC
	eX25/TvVaomKLtRgDitzIsXUDG+GAXJgcK2ukdu4tHwi0GFW5B8NZ2be48ZIuNLcK5H/5
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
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
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com

