Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7571E606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S90YInGc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8Mp1DK2z30WQ;
	Sat, 26 Dec 2026 15:12:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798007156;
	cv=none; b=HWoTxCNvH7fpCitnEfdBAkWUWs2r5YYDCpB7sRLdq8aHSgU8aB/JmNc+3EO+j1XEuR8P9rC+fF3IFGPE02z71DausoRGE3eKZNf5tUEfgpF2FZX+Z/Mcmv1TaSrYCLA+FqSe1a+ObjdfrZ+9RW46i9ORre4JcE2z8duVBkBT40lUdrXtXVZC0c3DQ7XsEIBq/YB/UPrwp07A5aTpAxTyrfWUYSSJI2R/floL36o6V66KxQp5Tx+I43KzaiBxq6xUwxV1+iPKUtejU7+1+fzq9BAUlSLpY95npPv9xHiY+iMEqTRqgC441EaCzJkOk5PVkTp8f/1uhCx6HCH/a9ScJA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798007156; c=relaxed/relaxed;
	bh=3G27CxHyVyBE0uaVra4KCcDx0diou33v1r1HmNiNwk0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=jXen8BHg76CSY80zeIb2bsfNWwikumCBi0gt82jtOoRMCcINqng1M0m/hHM4qzzoBJarp8a3D51oGpB/JZu+rZcSKY3i7BlmTasiJ1OMAIxUz/BEsc8ZpjuFVlkHkjr5c9V4Dz4OGz/PH89KV/ptUOL/2TNpVn/eeCPGnqEaW9dP81kqM6ANLfDF3PORBxdlOcFoOEV0rubDRZNGUptZDOUQajghZVlBVDnKV0MVzF1mPVLuZjXKjSsMV6jxUak14ZA3av3kmFgulvHyeEpwN2a7/Ou5VC4Ri0aAlzFxGRvjyYvupC6VrhhrTK4XKg1v2UDtGeKMa9GoHY8SWHqojQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S90YInGc; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S90YInGc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvMSg480xz2y06
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 17:25:55 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D714C41463;
	Wed, 23 Dec 2026 06:25:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E07E1F000D9;
	Wed, 23 Dec 2026 06:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007152;
	bh=3G27CxHyVyBE0uaVra4KCcDx0diou33v1r1HmNiNwk0=;
	h=From:To:Cc:Subject:Date;
	b=S90YInGcjkfw1FbVpjW0ENmi0b5Ph5Oi4lQcv/TTDRKVIIjQAYQtWMkzEqBDjI47P
	 mFGCZIBNXaSABZMmMHVwdvUOMISmc156oi3wAcJpyCf5/uQvN8sMctceUKaeS+d/0+
	 w9udU63/mcidWI8CqN455JlhdFeQzDA7df9uHlYymsGDkjWE3btlHfW6hbNGcr5+A6
	 /3nQ/jfs6MLnWJiUU21taPs5hyQXQNbI4Vr8qaH8OXwhKbFCX5up6C+PgHB2QA6Gvx
	 8xoTzaDxnjHHrr66EpOu7zDSF9C4GIXrkOGKYskblE12Km12bplJasPMxU/mtmdpUr
	 qRvyvXTx74Qtg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: aspeed/hash - Remove broken software fallback
Date: Tue, 22 Dec 2026 22:24:46 -0800
Message-ID: <20261223062446.186411-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Ever since it was added in commit 508712228696 ("crypto: aspeed/hash -
Add fallback"), aspeed_ahash_fallback() has been broken in multiple
ways:

- It passes big-endian state words directly to
  crypto_ahash_import_core(), which expects CPU-endian state words.
  Except for COMPILE_TEST, the aspeed driver is buildable only for
  little-endian systems.  Thus all computed hashes are incorrect.

- On non-finup requests, it drops any trailing partial block.  That
  again causes incorrect hashes.

- For SHA-1, it exports 32 bytes of IV instead of 20, misaligning the
  byte count.  That again causes incorrect hashes.

- It returns 0 without calling crypto_finalize_hash_request(), so as
  soon as this fallback code is invoked the crypto_engine hangs.  Thus
  any further hash requests sent to this driver hang too, until the
  system is rebooted.  It also leaves CRYPTO_FLAGS_BUSY set.

So, if anyone were to actually execute this code, not only would the
hash values be incorrect but also the driver would hang completely.

Fortunately, this is reached only if a DMA mapping error occurs.  But
for the same reason it is untested and effectively untestable.

Just remove this code, and make aspeed_ahash_do_request() handle errors
by clearing CRYPTO_FLAGS_BUSY and finalizing the request with the error
via crypto_finalize_hash_request().  Returning errors isn't ideal
either, but it's the only practical option here.

Fixes: 508712228696 ("crypto: aspeed/hash - Add fallback")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This patch is targeting crypto/master

 drivers/crypto/aspeed/aspeed-hace-hash.c | 34 +++++-------------------
 1 file changed, 6 insertions(+), 28 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace-hash.c b/drivers/crypto/aspeed/aspeed-hace-hash.c
index 6f0d03cfbefcd..f57bb85671ef5 100644
--- a/drivers/crypto/aspeed/aspeed-hace-hash.c
+++ b/drivers/crypto/aspeed/aspeed-hace-hash.c
@@ -429,32 +429,6 @@ static int aspeed_hace_hash_handle_queue(struct aspeed_hace_dev *hace_dev,
 			hace_dev->crypt_engine_hash, req);
 }
 
-static noinline int aspeed_ahash_fallback(struct ahash_request *req)
-{
-	struct aspeed_sham_reqctx *rctx = ahash_request_ctx(req);
-	HASH_FBREQ_ON_STACK(fbreq, req);
-	u8 *state = rctx->buffer;
-	struct scatterlist sg[2];
-	struct scatterlist *ssg;
-	int ret;
-
-	ssg = scatterwalk_ffwd(sg, req->src, rctx->offset);
-	ahash_request_set_crypt(fbreq, ssg, req->result,
-				rctx->total - rctx->offset);
-
-	ret = aspeed_sham_export(req, state) ?:
-	      crypto_ahash_import_core(fbreq, state);
-
-	if (rctx->flags & SHA_FLAGS_FINUP)
-		ret = ret ?: crypto_ahash_finup(fbreq);
-	else
-		ret = ret ?: crypto_ahash_update(fbreq) ?:
-			     crypto_ahash_export_core(fbreq, state) ?:
-			     aspeed_sham_import(req, state);
-	HASH_REQUEST_ZERO(fbreq);
-	return ret;
-}
-
 static int aspeed_ahash_do_request(struct crypto_engine *engine, void *areq)
 {
 	struct ahash_request *req = ahash_request_cast(areq);
@@ -468,8 +442,12 @@ static int aspeed_ahash_do_request(struct crypto_engine *engine, void *areq)
 	hash_engine->flags |= CRYPTO_FLAGS_BUSY;
 
 	ret = aspeed_ahash_req_update(hace_dev);
-	if (ret != -EINPROGRESS)
-		return aspeed_ahash_fallback(req);
+	if (ret != -EINPROGRESS) {
+		hash_engine->flags &= ~CRYPTO_FLAGS_BUSY;
+		local_bh_disable();
+		crypto_finalize_hash_request(engine, req, ret);
+		local_bh_enable();
+	}
 
 	return 0;
 }

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1


