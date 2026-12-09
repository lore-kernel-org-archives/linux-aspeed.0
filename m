Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BD1606A31A
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 22:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=AQgW24/p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl9DK1BC0z30Lw;
	Thu, 10 Dec 2026 09:16:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=114.132.73.137
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796826527;
	cv=none; b=JOlyvl2yLmczeniqqb4BqoN+CG/l1d6TUpqwCMC88bh45Pcz9c3itE/wKhBuFX8N2b+ijhvgMiZACP+FbSSPFbdiB5S8jIFFRqM9aPh6rDiGDke8Sl4s5IqBGDD8OfpMFZPvkV7i28uIVvyGu47H6xPyL+UOIfMCqimWoxfmVoyKGnePBQN1tkW4zy0FMUEajJng0uQPUugZ9wTdgokR0iIr8fG197s63moTBwdeFbVGVjRBd03VkAN2VAxfBI8upqqFSsv+n2IGw4RC+LEDFjF5KvF0Jx6Ku5qzzxXScYhVAMxEAm1Nj92l2rLKDjb1bJvv/TZvMhpflJVoRkE2uw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796826527; c=relaxed/relaxed;
	bh=W4nA5tLvCUcgrMPUagCypqsx5Rza9uiUI7vV1v+Ol20=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=V9ckd5b+EI/5xZOIihhi7S7GxdI0taPtelkykk3MzMpoEAHKYdIVSgnUtXH8HveESMIN66FG9TvkC9INnoylMq60nrU3JglXzRh6oNwrFP+v8S7/YTUmctBCroHwiZNZYylBdOes9HPmWZxfPgrFGd3V9/AMWLdQWEMnddtLsUqHILTxd+rP3t8ASZeolZJgjAjMZvO9NWyciJb+IV+yQCm2pIS6KT3CZqUTNohteZ+lcGyXzYgFvo7NjihLRaTiwDwnFXlrKg5lWhp5XZgwYBgA+STnljwM0ep6htU/uCsmgAyk9tjCM8ZI5bGJj9UEdFqpdn9YNsJy4ttTwW3/Dw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com; dkim=pass (1024-bit key; unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=AQgW24/p; dkim-atps=neutral; spf=none (client-ip=114.132.73.137; helo=bg1.exmail.qq.com; envelope-from=goumin@linux.spacemit.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.spacemit.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=AQgW24/p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=linux.spacemit.com (client-ip=114.132.73.137; helo=bg1.exmail.qq.com; envelope-from=goumin@linux.spacemit.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 485 seconds by postgrey-1.37 at boromir; Thu, 10 Dec 2026 01:28:42 AEDT
Received: from bg1.exmail.qq.com (bg1.exmail.qq.com [114.132.73.137])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkyrB0mPcz2xSF;
	Thu, 10 Dec 2026 01:28:41 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796826502;
	bh=W4nA5tLvCUcgrMPUagCypqsx5Rza9uiUI7vV1v+Ol20=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=AQgW24/pki4ioG3dJms8O3DGqIHls/Q+6LMi29KeW2xXqYz0dDnZe6as6x7+RyFqi
	 hDFVCfoyTEtlC0H8B/9XKB3UVuH2roYWB0JGJPigLVtwJ95ka32SNVtuF7cUdqpmIV
	 B2pBw1NldJ0Kaf5B0IWz1GT2qdAR/QQpOfsHltsM=
X-QQ-mid: zesmtpgz3t1796825963t542bcf41
X-QQ-Originating-IP: 0VK9kuBCwRDVNOVNR8W5hB12m9V2sAri2TkA1sa6Et8=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 22:19:20 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16740004421753303775
EX-QQ-RecipientCnt: 31
From: Gou Min <goumin@linux.spacemit.com>
To: Krishnamoorthi M <krishnamoorthi.m@amd.com>,
	Greg KH <gregkh@linuxfoundation.org>,
	Mark Brown <broonie@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	chrome-platform@lists.linux.dev,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	spacemit@lists.linux.dev,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor@kernel.org>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	YH Chung <yh_chung@aspeedtech.com>,
	YC Hsieh <yc_hsieh@aspeedtech.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Akshata MukundShetty <akshata.mukundshetty@amd.com>,
	Maciej Lawniczak <maciej.lawniczak@intel.com>,
	Wang Yang <yang.wang@deepcomputing.io>,
	Yixun Lan <dlan@kernel.org>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: Re: [RFC PATCH 0/4] espi: introduce eSPI bus framework
Date: Wed,  9 Dec 2026 22:19:20 +0800
Message-ID: <9FBAA501C911673B+20261209141920.770591-1-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260804115259.4065638-1-krishnamoorthi.m@amd.com>
References: <20260804115259.4065638-1-krishnamoorthi.m@amd.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MuaVFG6ep5hsb1+NJOv2/lMVSEX4akH7LGmHx8usIRXq1Pk9m4ah+59t
	AQKA9Tp1Rg1oupA4Xpg6LhW0cQHvRc+wKfKtTLKtJBBvxpacx1f29aCceLkRSadMqK735SK
	vL5sdBfnHJw4nnqHOiiCSUkEiYMX96ptDrljXHXt1nyS5ow4bWPHXSEn1oDDQNHg8V1DtyN
	USS/sLHvVv4/S/bwtLOF5nSMlu3gZk45AxGYcaizUMbrPnGTdHYhLg/kL/QMY1dWbUsXKdg
	W2EaO7ZCZKTu48kG1mTDrmqZJZqocQ54c6LktSewaD8AnLwX5xREjYoOUAO1iyph6aEyQFD
	wHHzUPfbetuCrJwF34jl9BpOmeoDsH+KkD4YSTHJ3JifCZxcTuJFCx+TpsuCfB2Dm4YdOn/
	Lx0VyoOAiMkMPRgCtdvh3EptJpfOaSIUHPDBRNHbe04EtafKu4Nl1KHwKOSuKxrKDIq8oRq
	N/c++PxpoxA5920Rsk+R+UErqH9guXfUVFNdUazHboiBtgSMRLBQOGnmaojCgqthcGuqe2y
	QtASIU/pP2+An3rli4D0S6/Z/crXEKAVFWZvVwQT1wP8muSkV4Z0qcVEzafrA03rJL0qq6m
	LoprzbyZ6Bwju0dtnwkNeLq7J6WgwfE5F1cVqfXlA9/wJecAZ7Ttet6TqvDlG4qdwMe+qcO
	WM93dVXQM2M4g/zfIHG9DvVuik+QaCiBqzJCqnRdOwQVMG6D8bnVjZNPOwlSQ/n041ddXQk
	kEl7dXb05EKlEz1ziICoJ/noFKoODfMVOAwE4zAgefVU3XgDLcMjRVzNPV4kenf/FdZHGjz
	PCtNleirJSxtZwU+l+orVri39bKUimbTg2XxrgtK6WwfXeBByx9V8iBfGKKBb0Bealiaob2
	SUlcPm1HfXc6cENpxfHUC28S4dncEekoURc+qooP6n2hYSnjjIiqxXNvmznRHxiZe8goJ37
	qxljYZfFL48jxZELobeJO8Yoxy3pEX/KqAVn4KVc8usc3iZDTD1+ipp4HUx/A1IAh25qOme
	zomrZcbTohXHmjSsxOOaoL11Xen/5PpqhYlYS0LJtm+Q4PODV9zjCyyln9DCyo5IlS1oBAw
	ozA//g83zlUvfkYccndFntfP2Ja5WLDvC6tpPnCnw0R
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 04, 2026 at 05:22:55PM +0530, Krishnamoorthi M wrote:
> Feedback Requested
> ==================
>
>   1. We chose a dedicated bus_type for the reasons described above
>      (capability negotiation, four independent channels, asynchronous
>      ALERT#). Does the community agree this is the right direction, or
>      is there a strong preference to extend the SPI subsystem instead?
>   2. Is the blocking notifier chain the right mechanism for event
>      delivery to slave drivers?
>   3. Any concerns with the ops table design or the -EOPNOTSUPP fallback?
>   4. Naming and structure of the public API in include/linux/espi/espi.h.

Hi Krishnamoorthi, and maintainers,

Thank you very much for posting this drivers/espi/ bus framework RFC.

I work on the eSPI support at SpacemiT. During recent community review of
the EC keyboard series for a laptop built on our RISC-V K3 SoC ([1]),
Conor and Aurelien kindly pointed us to your Host-side RFC as well as the
ASPEED BMC Target-side eSPI series ([2]).

After reading through the threads, we would very much like to align
SpacemiT's upstream support with a shared community framework rather than
maintaining a vendor-specific driver under drivers/bus/. Because an eSPI
link typically connects to a multi-function system companion (such as an
EC, BMC, or Super I/O) spanning several existing kernel subsystems, I
wanted to share two real hardware cases we encounter on RISC-V, note a
few practical differences we saw when trying to map K3 onto this RFC, and
ask for your guidance on three questions.

1. Two practical use cases on our RISC-V platforms
--------------------------------------------------
(a) Client case (SpacemiT K3 + Chipsea CSCE2010 EC, Host Linux owns eSPI):
    Alongside its configuration and command registers, the K3 eSPI Host
    controller decodes Peripheral memory and I/O spaces in hardware into
    local CPU-accessible MMIO apertures (with hardware rules such as not
    crossing 64-byte boundaries in a single transfer and strict access
    alignment).
    Above the controller, we have explored two upper-layer paths:
    - Device Tree path (on the public K3 Pico-ITX board and the partner
      FML13V05 laptop): running the ChromeOS EC protocol and feeding
      existing mainline drivers including pwm-cros-ec (cooling fan),
      i2c-cros-ec-tunnel (smart battery, etc.), cros_ec_keyb (keyboard),
      and cros_ec_dev MFD cells.
    - ACPI path: exposing the same EC as a legacy PNP0C09 ACPI EC (ports
      0x62/0x66) and PNP0303 i8042 keyboard (ports 0x60/0x64), handled by
      drivers/acpi/ec.c and the input/serio stack.

(b) Server case (SpacemiT V100 server BMC model, firmware owns the link):
    On our server platform, low-level platform firmware completes early
    link initialization and hardware decode window setup during boot, and
    UEFI exposes standard IPI0001 (IPMI KCS) and 16550-compatible virtual
    UART devices directly as pure MMIO (QWordMemory) resources in ACPI
    tables, while display runs over independent PCIe. Under this setup,
    Host Linux does not load any eSPI controller driver and simply uses
    mainline ipmi_si, acpi_ipmi, and 8250 over MMIO, while the peer BMC
    chip runs its own independent OpenBMC Linux stack on the Target side.
    We mention this mainly to note that a generic framework would ideally
    allow such "firmware-managed link, no Host OS eSPI driver" server
    platforms to coexist naturally.

2. Practical differences seen when mapping K3 onto the current RFC
------------------------------------------------------------------
Comparing our K3 controller and upper EC drivers against the structures
and espi_controller_ops in [RFC PATCH 1/4], we noticed three areas where
we were unsure how best to fit them into the current interface:

  [ACPI EC / i8042 / SIO]   [Generic CrOS EC]   [IRQ / GPIO / MCTP / MTD]
     | (atomic inb/outb)      | (sleepable)                |
     v                        v                            v
  +------------------+   +------------------+   +-----------------------+
  | logic_pio ports  |   | Window / IO API  |   | Shared alert / status |
  +------------------+   +------------------+   +-----------------------+
              \                   |                       /
               v                  v                      v
            +-----------------------------------------------+
            | drivers/espi/ Host core (controller / device) |
            +-----------------------------------------------+
                          /                   \
                         v                     v
          [Command Host: regs + FIFO]   [Window Host: MMIO aperture]

- Hardware MMIO decode windows vs. command-register interfaces:
  periph_mem_read/write in the current RFC primarily targets controllers
  that issue each transaction via command/FIFO registers. Window-based
  controllers like K3 translate CPU accesses to a local MMIO aperture
  into Peripheral cycles directly, subject to 64-byte boundary limits and
  becoming inaccessible while clocks are gated or a link reset is active.
  Handing a raw MMIO pointer to upper drivers would neither work on
  command-based controllers nor enforce boundary and reset safety, so a
  lightweight controlled-access wrapper in the core (that does not block
  background link reset recovery while an upper driver sleeps awaiting an
  EC interrupt response) may be helpful.

- Coexistence with existing drivers on other buses behind one Target:
  On Device Tree builds, once a generic drivers/espi/ exists, ChromeOS EC
  fits naturally as a SoC-agnostic transport reusing the shared
  cros_ec_lpc protocol helpers extracted in recent patches. On ACPI
  builds, however, PNP0C09 (ACPI EC) and PNP0303 (i8042) are already
  enumerated directly in the ACPI namespace and issue atomic inb()/outb()
  calls with interrupts disabled. Beyond binding dedicated espi_driver
  modules, espi_device may therefore also need to act as a background
  resource provider (supplying logic_pio port mapping, irq_domain, and
  optional gpio_chip resources) without duplicating devices already
  enumerated via ACPI.

- Shared alert handling and post-reset re-negotiation across channels:
  When Virtual Wire interrupts, EC events, and future OOB/Flash traffic
  share one Target chip, status registers often carry read-to-clear side
  effects, and IN_BAND_RESET or system suspend/resume resets negotiated
  target parameters back to defaults. Coordinating single-point status
  reads and post-reset re-configuration in the core would make multi-
  driver operation much safer.

3. Three questions where we would appreciate community guidance
---------------------------------------------------------------
Since our familiarity with other architectures is limited, we would really
value thoughts from maintainers and patch authors on three points:

(1) Follow-up collaboration around drivers/espi/:
    From our use cases, converging on a shared drivers/espi/ subsystem
    makes upper-layer reuse much cleaner than keeping vendor controllers
    scattered under drivers/bus/, and we would be happy to test and
    validate the core on RISC-V K3 (window-based Host + EC) as a second
    architecture. How do maintainers view continuing in the drivers/espi/
    direction? Also, Krishnamoorthi, do you currently have plans for an
    RFC v2, and would it be convenient for us to collaborate on top of
    your series?

(2) Coexistence between espi_device Targets and existing bus drivers:
    Earlier discussion in this thread explored creating four per-channel
    child devices under each chip-select Target. Given ACPI platforms
    where PNP0C09, PNP0303, or IPI0001 are already declared on existing
    buses rather than bound as espi_driver instances, does allowing
    espi_device to act either as a parent for sub-drivers or purely as a
    background resource provider (while keeping Host and BMC Target driver
    models separate, sharing only wire-protocol definitions similar to PCI
    controller/endpoint) seem reasonable, or is another model preferred?

(3) Supporting legacy I/O ports on non-x86 ACPI platforms:
    On ACPI platforms without native port I/O instructions such as RISC-V
    (where mainline CONFIG_INDIRECT_PIO is currently ARM64-only, RISC-V
    ins*/outs* helpers bypass logic_pio, borrowing a real PCI0 I/O window
    risks low-port BAR overlap, and an ECAM-less virtual PCI root bridge
    fails with -ENODEV in pci_acpi_scan_root()), getting legacy 0x62/0x66
    and 0x60/0x64 working cleanly seems to point toward enabling
    CONFIG_INDIRECT_PIO on RISC-V and extending the indirect-I/O host
    matching in drivers/acpi/scan.c (currently used for HiSilicon LPC
    HISI0191) to cover eSPI hosts. Do architecture, logic_pio, and ACPI
    maintainers view this direction favorably, or would exploring MMIO
    resource support on the driver side be preferred?

These are just preliminary observations from our hardware bring-up, and
any corrections or suggestions are very welcome. Thank you for your time!

(Note: For anyone interested in more detailed cross-subsystem background
and diagrams, we also put together an illustrated companion note at [3];
all key points for discussion are included above.)

Best regards,
Gou Min

[1] https://lore.kernel.org/all/20261204042112.2985112-1-yang.wang@deepcomputing.io/
[2] https://lore.kernel.org/all/20260313-upstream_espi-v1-0-9504428e1f43@aspeedtech.com/
[3] https://github.com/gou-min/linux-espi-architecture-notes/blob/main/linux-espi-ecosystem-and-subsystem-notes.md

