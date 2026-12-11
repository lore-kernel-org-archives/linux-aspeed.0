Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C44E606A33E
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 17:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWhSHlZy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmGS60zrxz30Vs;
	Sat, 12 Dec 2026 04:15:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797009350;
	cv=none; b=cH4wlZ6dHQ2Y4nil9pUGUQO6bLUHOTVtiV8Oon9YLWEKXdvhVSqhmpKKcWraIZ0a6NiWeTQQhf7MksOd9xpD0Z2QaxrmR+7dGiZgWTjSDADLSR372xiMvjQb+4RRMQoC2sdN7i3Sf8ecDuyTAQZkXnZ9//jgCyKh0CQnSV6hOM5ki1lxOdnMcG2nuIt0giGEt4fkPYu6Jb/Dd4XrZ7rd+EXtfPRlk9blt70Mi4byM2oqunjRIe+EniyFJaHRXZZOqfXAJiTFgfxiTBKAnUMrb74Q42rf0TJfK1xVYkgW6NqIzfMSyft0XB5qZdaDMwzp8DQJJVP/52QvPw4SbCykpg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797009350; c=relaxed/relaxed;
	bh=Q38R+ixqeEOkWgePuTvJHuS2hCL5g57IClbdmUqAc9w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mmvqma09hSG/GzoJ+q5skBxoBUWSAFU1mV9Bqg6E8RWX/DBhtzpYFvxHJlpfJAyhAMEvQkSVPJvn09BwzLenhslTbDf1OKR2uY5dOsaw1A/wHVYstjlRymYYUFfWIPYH8Dpz1vq2ahHMAbekYxH6sHNhNFSghCWtadI3NTyUcW47EuIvs8sxGKjUwirsvzEpYTRIbpy1fa9uWpnFUfs+wCbOoELUqW3R+S0fPoKaQppsVS2rlwNlHlGrTIlDz4f7NsvOooEtZ8XClSbI3v6crd0ngsULGBQdZjp6gpuupkpTgKSbq29rCCVqCIT4C2/3l5SOUcnrvUXZDakU9XT+7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWhSHlZy; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWhSHlZy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmGS51bjDz2xjv
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 04:15:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE1B1438FA;
	Fri, 11 Dec 2026 17:15:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0476F1F01565;
	Fri, 11 Dec 2026 17:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009346;
	bh=Q38R+ixqeEOkWgePuTvJHuS2hCL5g57IClbdmUqAc9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NWhSHlZyH0FQ4hw7MnsxZISFYe+vV+9KKreZU3/HbGERH9JHHBCfmdoI57JCiVkFm
	 nIqA/z/iYIlmkseoMp+NmM1DWHOr8i9HP2EsVePZlLMIlvjwbCseaZgBc0XiVMWb9u
	 bpxWBHdPsvw7QEq9rAUknpaQGlmHs3TS6crjVgTG+HBWEeSSPcfr1MIrnTYsIcsre5
	 S96S5BmMCGCF5NgrSmEKq4QdOsAQaiq7oU+6uyX1+sDvUow7vXwEnXfUw4Pil8D2Uj
	 OLAbAjPsbM1djZq73cKgPtyQmG74w1h6vSnktluLH/q9k4xMkvXDhRui4EYXy3s4pC
	 pco08P0gv+T7A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Thomas Huth <thuth@redhat.com>,
	Dhananjay Phadke <dphadke@linux.microsoft.com>,
	Johnny Huang <johnny_huang@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/12] crypto: aspeed - Use software fallback when cryptlen exceeds DMA buffer size
Date: Fri, 11 Dec 2026 17:14:09 +0000
Message-ID: <20261211171522.144882-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On AST2500, aspeed_sk_start() copies areq->cryptlen bytes into the
fixed-size coherent DMA buffer crypto_engine->cipher_addr (sized to
ASPEED_CRYPTO_SRC_DMA_BUF_LEN) via sg_copy_to_buffer().  Because
aspeed_crypto_need_fallback() does not check against
ASPEED_CRYPTO_SRC_DMA_BUF_LEN, larger skcipher requests overflow the
DMA buffer.

Return true from aspeed_crypto_need_fallback() when areq->cryptlen
exceeds ASPEED_CRYPTO_SRC_DMA_BUF_LEN.

Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
Closes: https://sashiko.dev/#/bug/linux-247abe65-4d73-4579-a319-681f18a90b2f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/aspeed/aspeed-hace-crypto.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace-crypto.c b/drivers/crypto/aspeed/aspeed-hace-crypto.c
index e7d3f611df05..ac20452f4259 100644
--- a/drivers/crypto/aspeed/aspeed-hace-crypto.c
+++ b/drivers/crypto/aspeed/aspeed-hace-crypto.c
@@ -49,7 +49,8 @@ static bool aspeed_crypto_need_fallback(struct skcipher_request *areq)
 {
 	struct aspeed_cipher_reqctx *rctx = skcipher_request_ctx(areq);
 
-	if (areq->cryptlen == 0)
+	if (areq->cryptlen == 0 ||
+	    areq->cryptlen > ASPEED_CRYPTO_SRC_DMA_BUF_LEN)
 		return true;
 
 	if ((rctx->enc_cmd & HACE_CMD_DES_SELECT) &&
-- 
2.56.1.987.g2ec0ab4260-goog


