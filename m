Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0496D606A31F
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 04:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lRY/+jFo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjT040rX8z2xqt;
	Mon, 07 Dec 2026 15:00:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796616020;
	cv=none; b=E7sktdngl62PYCiRu1Gkofohoe1FkKOAIKNB0ss9H5dQHUm/UbPQkmPCqdrR4f91YWpWqgIkjrAJClYo9V5oZYrFNuJBJBJ/Zi3uUm/J5NYySLMAEyeAaFoGgtt58OboEZWcgb/4qXoKtGU8GIrSDvi8VakM4rKxeCxzUsLJcuR0PxeCuseK9q/kZ6YTEVwNGkurXrsosLozhjxJuv3U5EPTbtAS07iVHVAimrP/8qUqS+7BmadswnJhZ2WhtzfbiXSb6FhVVjipN3hWLCS8pzSgV70onaTP4LqPYuCGAWKWrVOU8tCM4Z46E1g2AvQWR7CxkUpC5XvyCmR+8E31dA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796616020; c=relaxed/relaxed;
	bh=ms6UjMxlo8RcuC+dbVxdcH5/rPsY6VZkI+y2eZ9o/zE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=h4D3XD8eqUrsIum6lINRkq4qtcBRpK2MP0MapjHjTHk+4rOyJODLQEW0zVcAoWaHQmXzLyRqEsYNVhOaz4N+9cB4Li6WlWnOeiG6ea2gb3Xu4OAg/vfpdV+wACvJNcZxT/CXdOvYLDcG2761khC+a1EEz3LP1xtyzAI9xrXkmKcFI6f/8iPUOZX/qKR3fCuzfv6da30Yq7phBMxpxJGpSnwW073Gr664Q2Znu+/wGoIpBVA6l0ynPO9FGeuHTklco1t4uLk5hglQhfokieJCWIgfeECcqpT86WcwoT1fFSESNfOlsEuIW5ng+v/QLOJMgdrB74l7hCI/SvrFIZLNbA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lRY/+jFo; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lRY/+jFo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjT030Wrkz2xNC
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 15:00:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796616017;
	bh=ms6UjMxlo8RcuC+dbVxdcH5/rPsY6VZkI+y2eZ9o/zE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lRY/+jFop9JU7EL4/XHixh+K5DUjZ1IgDWL46yN7sT6vrAVAlrh5xogJaJBYVsY7a
	 A6mUaJ2I/Y+8AEpaHMtOr08sSLaDunUCk8LF0tOkrD5yFpzpsHhqTz/CLPdSW7Pcvh
	 zr3FzUhUkdSK/5JJMV9C9JCFt1KXq8w4fvfH/45e573cXU85/1qyGsj+WmnXTCT4+P
	 isfb5+CgCDIfzz4QjIiqJ0LhlOG2Zt81G/gKpxDUQpBhwN7LcYrqYQzL+yRRNrJSae
	 TQQJN0eFc2Tb1zSt9BDAYirMZ+F5eE4FqFz4e/MFnO1RmAJTkbj8Cr1fkrqr81b2Nx
	 VuD9rK3fbObXQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 0FD066062C;
	Mon,  7 Dec 2026 12:00:14 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 maciej.lawniczak@intel.com
In-Reply-To: <cover.1795114204.git.dawid.glazik@linux.intel.com>
References: <cover.1795114204.git.dawid.glazik@linux.intel.com>
Subject: Re: [PATCH v6 0/3] ARM: dts: aspeed: Add Intel AVCRP and JNCRP BMC
 platforms
Message-Id: <179661601496.3080525.3700341792338017875.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:30:14 +1030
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
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 19 Nov 2026 20:19:37 +0100, Dawid Glazik wrote:
> This series adds initial upstream support for the Intel AVCRP and JNCRP
> BMC platforms. Both are x86 server platforms with Intel host processors,
> managed by an ASPEED AST2600 BMC.
> 
> The first patch adds the board compatibles to the ASPEED binding. The
> remaining two patches add the board DTS files and register them in the
> ASPEED DTB build list.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


