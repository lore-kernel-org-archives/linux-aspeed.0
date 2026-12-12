Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F4F606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 12 Dec 2026 06:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=gcXlaoDu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmbck3nvPz3bY7;
	Sat, 12 Dec 2026 17:09:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797055766;
	cv=none; b=aAGa0MSO0fV/Z63F0YpH7uT5lCG8OP0VTwo01O4sAxZZnE4vjF6mpm/6OwGxhL7Wh/xA7fwtdQJAVJ76+GkCu7xVOJC6PfhEjpeZemYs1DxONh+DJJ2OAJTnteCV8TO5FH/wLej9MFzUV57s//4vgj30+sNpmoIQ3e3T/oiL5MoYncpi+OKxEqhCtfKfOWPNGqh1MB+5jpQQKItCPbub72KkVbd7hhEzrW0saEnggeFp/+3nwVLIzOC+lzVqG3i2Zpt9VYDgK121iynzZUdD5PJpItXnMh/Zt25W1NkG4pMooqq9WuiN96T9Geh/tArJeNJnxH9kmdhUV6idT3T3Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797055766; c=relaxed/relaxed;
	bh=ZnXU4JDiXrWq9EtT52DJKEsoUYnIUWXfWEEXZ8H9xDs=;
	h=Message-ID:Subject:From:To:Cc:Date:Content-Type:MIME-Version; b=aFF41GC2XPYSzTclVJM0/PIByam1U49e8aJbvG7MXFs0EuMQa8btcPI4YyQT7sAWlzhn8ajQNXi+OflINwOZX1PWDkEZcEvZFQ+A8x09JAMfu13m6P2OlpSRzwzchSVr3MrguWn2GY7ewPK4ueDjwTvoXCDf/WPdA/zHfcJqSmVhkSO3Fgy+AmqnI/+23LQ5KCtL1P6TyLXhHSaBSifkuRq8g4fE1COxVQpIZW6Z+V00d266q7ZozLAFu9q9t4Tjx17xDoevIPzkecdDVnqRhxyJPOD0btHZ3/BlDIgDunAm0bmbtlwLnkbFpAoH24O+scxExdqWVbONp6TWX9rm4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=gcXlaoDu; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=gcXlaoDu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmbch5GLMz2ySk
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 17:09:24 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797055762;
	bh=ZnXU4JDiXrWq9EtT52DJKEsoUYnIUWXfWEEXZ8H9xDs=;
	h=Subject:From:To:Cc:Date;
	b=gcXlaoDuz+hqZUneWqh4SwlH7mEPhIXza5ZD466S0MAfDxya+maFm8uG+g3qhq8Ac
	 2sIuI1cv5HowvmrfIPXHz7pggxIpqQ6jMYj6QmP4RoV5O8+vuieSfvBYdjP4p8jtqZ
	 a4LdfsdBSjYPwwHcI4oXdV3raGcP4IB3YLyNenjmhCRFkdEI/jlxRkYT0g5dhc1Bt3
	 HzkFtyWnbGXOOc/qsyT5NXT5y6ASBLkOvl/ohthH0IB1i7e3DnG0UuMBDfJs/3hF9f
	 3X6MbR+Y39G2X0HuzHxRCrInpIBsA3afA45Y7Sakym5/QF2aaVc+M9IZVML4LP09G8
	 SK2lxE2JuGybA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 856DA60866;
	Sat, 12 Dec 2026 14:09:20 +0800 (AWST)
Message-ID: <e82fd43655a30b4136d5513bf93c1e475207fad8.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of arm devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 16:39:18 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

A bit of activity on the ASPEED front this time around, having not had
much time to dedicate to merging patches last cycle.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-devicetree-0

for you to fetch changes up to 5b5aef54019395591f2dd98b2fd60c947b8840b1:

  ARM: dts: aspeed: g6: Add missing uart nodes (2026-12-10 10:54:02 +1030)

----------------------------------------------------------------
aspeed: First batch of ARM devicetree for v7.5

Significant changes:

- Migrate SPI NOR nodes out of aspeed-g6.dtsi

  Historically the flash nodes were declared in the DTSI as a matter of
  convenience. However, that was not a choice of reasonable modelling. Most
  platforms overrode properties in the flash nodes, so Jacky pushed the
  remaining properties into the platform devicetrees and removed the flash =
nodes
  from the DTSI.

New platforms:

- NVIDIA MGX Vera C2 BMC

  NVIDIA MGX Vera C2 is a dual-socket, air-cooled 2U server reference platf=
orm
  based on NVIDIA Vera CPUs.

  - https://www.nvidia.com/en-us/data-center/products/mgx/
  - https://www.nvidia.com/en-us/data-center/vera-cpu/

- Intel JNCRP BMC

  JNCRP is an Intel x86 server platform with Intel Xeon host processors. It=
s BMC
  is an AST2600-based platform management controller on the platform's DC-S=
CM,
  providing out-of-band management of the host through KCS, network and MCT=
P
  over I3C.

- Intel AVCRP BMC

  AVCRP is an Intel x86 server platform based on Granite Rapids processors.=
 Its
  BMC is an AST2600-based RunBMC module on the platform's DC-SCM. RunBMC wa=
s
  chosen to enable a broader BMC ecosystem and implementation flexibility.

- ASRock X470D4U BMC

  The ASRock Rack X470D4U X470D4U is a single-socket X470-based microATX
  motherboard for Ryzen processors with an AST2500 BMC and either 32MB or 6=
4MB
  SPI flash.

- Meta Ventura2 BMC

  Ventura2 is a Rack Management Controller. It is a modular device designed=
 to
  manage liquid cooling systems and monitor hardware states within an IT ra=
ck.
  The system uses an AST2600 BMC for management.

Updated platforms:

- AMD:
  - Anacapa: Drop an EEPROM, add fan and I2C MCTP controllers

- ASRock:
  - X570D4U: Fix temp sensor, fan tachs, NVMEM cells, GPIO line names

- ASPEED:
  - AST2600: Add missing UART nodes

- Meta:
  - Yosemite4: Remove Floating Falls nodes
  - Ventura2: Add ADCs, GPIO names
  - Bletchley: Tidy style, add second-source LED and RTC controllers

----------------------------------------------------------------
Carl Lee (2):
      ARM: dts: aspeed: anacapa: Remove unused EEPROM
      ARM: dts: aspeed: anacapa: Add NCT7363 fan controllers

Cosmo Chou (4):
      ARM: dts: aspeed: bletchley: Sort i2c device nodes by address
      ARM: dts: aspeed: bletchley: Fix style warnings
      ARM: dts: aspeed: bletchley: Add second source PCA9532 LED controller=
s
      ARM: dts: aspeed: bletchley: Add second source ISL1208 RTC

Dawid Glazik (3):
      dt-bindings: arm: aspeed: Add Intel AVCRP and JNCRP boards
      ARM: dts: aspeed: Add Intel AVCRP BMC
      ARM: dts: aspeed: Add Intel JNCRP BMC

Dirk Chen (1):
      ARM: dts: aspeed: anacapa: Add MCTP I2C controller node

Jacky Huang (10):
      dt-bindings: arm: aspeed: Add NVIDIA MGX Vera C2 BMC
      ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
      ARM: dts: aspeed: facebook: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: ibm: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: nvidia: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: ampere: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: asus: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: inventec: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: Declare SPI NOR flashes on remaining boards
      ARM: dts: aspeed: g6: Remove board-level flash stubs

Jammy Huang (1):
      ARM: dts: aspeed: g6: Add missing uart nodes

Kyle Hsieh (6):
      dt-bindings: arm: aspeed: Add Meta ventura2 board
      ARM: dts: aspeed: ventura2: Add Meta ventura2 BMC
      ARM: dts: aspeed: ventura2: Add LTC2305 ADCs
      ARM: dts: aspeed: ventura2: Name the COMe presence GPIO
      ARM: dts: aspeed: ventura2: Name the USB-UART bridge reset GPIOs
      ARM: dts: aspeed: ventura2: Name the 88E1512 PHY reset GPIO

Renze Nicolai (4):
      ARM: dts: aspeed: x570d4u: Remove w83773g temperature sensor
      ARM: dts: aspeed: x570d4u: Fix fan tach channel assignments
      ARM: dts: aspeed: x570d4u: Give unique names to MAC address nvmem cel=
ls
      ARM: dts: aspeed: x570d4u: Add some GPIO line names

Sean He (1):
      ARM: dts: aspeed: yosemite4: Remove Floating Falls board nodes

Tan Siewert (2):
      dt-bindings: arm: aspeed: Add ASRock X470D4U BMC
      ARM: dts: aspeed: Add ASRock X470D4U BMC

 .../devicetree/bindings/arm/aspeed/aspeed.yaml     |    6 +
 arch/arm/boot/dts/aspeed/Makefile                  |    6 +
 arch/arm/boot/dts/aspeed/aspeed-ast2600-evb.dts    |    4 +
 .../dts/aspeed/aspeed-bmc-ampere-mtjefferson.dts   |    9 +
 .../dts/aspeed/aspeed-bmc-ampere-mtmitchell.dts    |    9 +
 .../aspeed/aspeed-bmc-asrock-x470d4u-data64.dts    |   15 +
 .../boot/dts/aspeed/aspeed-bmc-asrock-x470d4u.dts  |  381 +++
 .../boot/dts/aspeed/aspeed-bmc-asrock-x570d4u.dts  |   25 +-
 .../aspeed/aspeed-bmc-asus-kommando-ipmi-card.dts  |    3 +
 arch/arm/boot/dts/aspeed/aspeed-bmc-asus-x4tf.dts  |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-anacapa.dts     |  107 +-
 .../dts/aspeed/aspeed-bmc-facebook-bletchley.dts   | 1616 +++++++----
 .../dts/aspeed/aspeed-bmc-facebook-catalina.dts    |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-clemente.dts    |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-greatlakes.dts  |    4 +
 .../boot/dts/aspeed/aspeed-bmc-facebook-harma.dts  |    8 +
 .../dts/aspeed/aspeed-bmc-facebook-minerva.dts     |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-rainiera6.dts   |    8 +
 .../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts   |    6 +
 .../aspeed/aspeed-bmc-facebook-santabarbara.dts    |    8 +
 .../dts/aspeed/aspeed-bmc-facebook-ventura2.dts    | 2928 ++++++++++++++++=
++++
 .../dts/aspeed/aspeed-bmc-facebook-yosemite4.dts   |  100 +-
 .../dts/aspeed/aspeed-bmc-facebook-yosemite5.dts   |    8 +
 arch/arm/boot/dts/aspeed/aspeed-bmc-ibm-sbp1.dts   |    6 +
 .../arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dts |  328 +++
 .../arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts |  295 ++
 .../dts/aspeed/aspeed-bmc-inventec-starscream.dts  |    6 +
 .../aspeed/aspeed-bmc-inventec-transformers.dts    |    6 +
 .../dts/aspeed/aspeed-bmc-nvidia-gb200nvl-bmc.dts  |    5 +
 .../boot/dts/aspeed/aspeed-bmc-nvidia-msx4-bmc.dts |    5 +
 .../dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dts     | 1266 +++++++++
 arch/arm/boot/dts/aspeed/aspeed-bmc-opp-tacoma.dts |    9 +
 .../boot/dts/aspeed/aspeed-bmc-qcom-dc-scm-v1.dts  |    9 +
 arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-s6q.dts |    6 +
 .../dts/aspeed/aspeed-bmc-ufispace-ncplite.dts     |    6 +
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi            |  112 +-
 .../dts/aspeed/ast2600-facebook-netbmc-common.dtsi |    8 +
 37 files changed, 6610 insertions(+), 732 deletions(-)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-x470d4u-data=
64.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-x470d4u.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.d=
ts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dt=
s

