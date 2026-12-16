Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10747606A327
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWlugUfS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq03X5XDpz3cJr;
	Wed, 16 Dec 2026 14:37:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::431"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797392248;
	cv=none; b=AtKvGB1sqT2pxXL8Pf8XgJWcUgwE6Jii8Wc27VKfQ8Yv3WLxVNzzyzuXe7s3DsugTrt6ebrdLgGzQozTyixfCojpoXI9VKIcI+t18HT5hKy5V19zHSH+RgxGQTzaoigoei+CVEI6hM5x9OhcYEgCv7tYZUz52g08avusC1ntipcUFqB2KCr8d5OdKtXK806ItH9RvTZzwqFRNr8IZENMmfl4REGCgSupRz/u8dvVCY7cgAMdnrCXHqDzjTEdXM78LdNLoWh5Ih0ytTJML8y+Lt8LktFxmR7rrS+kNZGg84z5YulZyf5tE0CUBnICvHkUVyK9+lf/DCK2Yt0Nw4HEfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797392248; c=relaxed/relaxed;
	bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=abzAf9LxRNezGhnJzbQGEkhwDsFfcsYlZE9+nyduVpnTnNUGdBLZD4RlYZMNx0bAVgkv2cXXC++ImoDvOqTsR5omV1xt8BEN96XRzn29XmWIMPnmNmPpdZnjTMQ15SdIyrldbG09sKwMLHQq85hNmhLawHJJbRWKLZvqTpLkRJDpOFGrxr/JKqmTxjSSgCKYyXVx3ZgBdx/H0z1pE24n1nW9T60KgGYl1VWkmWSXcKnb8U8EQi8nyK6sR2w87DUVfs2G4hsxGWWJYPZhGrxajJuEznrAKT+PQgBCdlZZ7ADTd1sVR30aTCHMZiupOTSIjQAJfy/SC99vVBMpvUTRSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWlugUfS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWlugUfS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com [IPv6:2607:f8b0:4864:20::431])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq03W5f9yz3cJD
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 14:37:27 +1100 (AEDT)
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so863171b3a.3
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 19:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392245; x=1797997045; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=dWlugUfSMJYKnJ3JLIFstIg9tfyOgJrRfeARRn3h6wpkFIa9Nmuj4dNVdTYNW4k2JK
         sKtsoVC4v5XTavaHSi4/W2zUa6xkrlWrT/N4D1U9gDaHu3WVRk+Mss7dWO3tKmAkjvT7
         dZnGvJ7Fbt2gkyjHtpI5LNrsjxBbU5MLzzxa9nqhEvXiO6W3cenaP8NgIq1gICJBln10
         M+yI0j9xQHV6vf4iiuLU37Kx5QsSa1aJRaaiBxysdpb3h0I5dFK/Y1woHPXd58W3itaQ
         v2XX4envP1dXyNucKxZWb/P4xbhabfUCCAvz2oBjyCMLUi6ahvMvFUhL44IZb02N3JP7
         kEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392245; x=1797997045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=mYteAGgkGpXv+Ha9gCU6kweom0QSoe2SGBhClivrZGn/rG1m+0/lLXlaeUGgBe0Aue
         xV/gZiOnwcaWXBT6OwZNCZVACBCtUw0WaKQJ8lRJF5cHUAfIkDtTd1OTgu4rDvBIIuNE
         iy9637qdJULWZsX/iiGUbqKNSr/sZSE8LVshuVgz3cjlCth8zBg6dbHMenxfF7BCoKBv
         OsZOAg29f7JCEMPiQ7F4ymGKDGHuAsZJycayDavBcPySPx0tuAb7/xvkQG4zRy9/fBFA
         nF0Tt/x5NwvN2eo+75QwMN9cioAWmebQyeDp0stQzCFkM4cR7b0ft0KVP3C7yUxjGpEg
         3vkQ==
X-Forwarded-Encrypted: i=1; AL+hErE3jFmbgwLB1zxWaF1RAeQVl8g2dTl1uO8yp5JPD/jcjZlyMPSVYHNrD2tQ2Y3s3V6EcKeFOFHR9qxRgmY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEq9pWiDIYqsQlY98OxdGuQSlBHTc66fCPMls5OUuu0r5aoEUSu
	kga3QJLxY8trGwVZ9sZd9Ccr3FUV7wwQytDKlONHNmBoDIBqAFmnPmyP
X-Gm-Gg: AZFdTZd9FwU5BdQXDI9DhCVjEQga5UxepXFxlfPdcq+InyUrqKwrIqLPGpgpHQd7j/B
	aZxUeILJMzRs2VJe22wLWjj5PrxS/2dIY+YufBpgGqyhki9RN99nTwqXzBeJGPg/SHRIUjAwfu8
	phaJvEHXGsPv/gW78f5aR1FQ4BmfDHe4jRThQlezRBvNzZHeBk9DnprLOUMT6aD7sB92z6ToKu+
	w0A97pEq71ul0PTih5ZUyzYTC1KgiAXDKS0jZZhP3QhOKnYHQhrXqNHPRVo7DhIfkA4PHLe9evG
	3VC3+jpHL6oBH5Xk7jJn+zMhbxXcVJFCRSQmlIFlAXPlCCoRcppN209fNw47fUUB7qgbyUq8dKI
	U4/tDgKb2Kdi+cPuwx9WkZy+7VhHhVv1tP6Dm6pO6eMmx7utzsmB0LvtrgD5V04uT+KneUJ8e3P
	ENf98gyJfFHWgJYdRPHdVQlGRRFzIV+ATcF4EitEbAIWIYPc+k9807r1uOCNBjfASizQUeOc6cE
	ww2IIM++LQ6zMDThVY5PX/6p7HpI6ZA9EwB/TmtmL97P8vEf3ZW9EshOuCbWXnCvZxDw93Imco9
	9xUSQnUDjzq5FweZQQVjmkqWIyNKotCc2oVvz8ou9BrCpyHRxXIkbXZIj8ugnN827TBl
X-Received: by 2002:a05:6a00:9a4:b0:878:34d7:697b with SMTP id d2e1a72fcca58-8f0a3133378mr730347b3a.41.1797392245385;
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 1/3] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Wed, 16 Dec 2026 09:06:57 +0530
Message-ID: <20261216033659.46486-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The AST2600 Secondary Service Processor executes from a DDR window
configured by the system control unit. The SCU also holds the core's
enable and reset controls. Require the SCU reference because the
processor has no separate register block for those operations.

An enabled processor needs a dedicated DDR reservation and uses the
SWVIC controller for queue notifications. Describe the transport through
mailbox references so the SSP does not own the shared interrupt block.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..cdef0b55270c
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3. Its reset,
+  enable and DDR window registers reside in the system control unit.
+  The DDR window maps the reserved memory base to device address zero.
+  The software interrupt controller carries notifications in both
+  directions. The DDR window registers do not describe a protection
+  boundary for untrusted firmware.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. Both the
+      base and the size must be multiples of 1 MiB.
+
+  mboxes:
+    items:
+      - description: SWVIC doorbell for queue 0.
+      - description: SWVIC doorbell for queue 1.
+
+  mbox-names:
+    items:
+      - const: vq0
+      - const: vq1
+
+  firmware-name:
+    maxItems: 1
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+required:
+  - compatible
+  - aspeed,scu
+
+if:
+  properties:
+    status:
+      not:
+        const: disabled
+then:
+  required:
+    - memory-region
+    - mboxes
+    - mbox-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        ssp_memory: ssp-memory@99000000 {
+            reg = <0x99000000 0x02000000>;
+            no-map;
+        };
+    };
+
+    syscon: syscon@1e6e2000 {
+        compatible = "aspeed,ast2600-scu", "syscon", "simple-mfd";
+        reg = <0x1e6e2000 0x1000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges = <0x0 0x1e6e2000 0x1000>;
+    };
+
+    swvic: mailbox@1e6c0000 {
+        compatible = "aspeed,ast2600-swvic";
+        reg = <0x1e6c0000 0x80>;
+        interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <1>;
+    };
+
+    remoteproc {
+        compatible = "aspeed,ast2600-ssp";
+        memory-region = <&ssp_memory>;
+        mboxes = <&swvic 0>, <&swvic 1>;
+        mbox-names = "vq0", "vq1";
+        aspeed,scu = <&syscon>;
+    };
-- 
2.47.3


