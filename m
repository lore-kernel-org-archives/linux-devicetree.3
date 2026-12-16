Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403861;
	b=la9RWCKpwAHwhJ8k8Gl9rWV9hlyHsFgYbbonOMoVrCuqhfHQhLN7LT+rPnZvqThkCkUS
	 B5uqyVu3bSmuMWtAhi4PZLidjQR579X0DUud/NqyiUNV17R57IprmhLO1A4Gb1FP1v7rg
	 EB9gCScku0503ygSJu/oa0qzh59PqX37324UBqc3cy9cConaL8dr9XNLVp8gVnizMW2eH
	 Zd7hEFvqcMX595HoAjpTKY7XWWwe+8/dtDGy261ZZnHxok8zA4qC02QNPbFArLso6XjqG
	 8i3ppVD5qzBvFBFtMe+410uCy2k9zm+Hf8sMp+NXF23+DfvmZbu3KZddkZHICMi2BGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=;
	b=ZQlgs2N/aVCzuVaqFcgxPMZ9673fPgxtKkrEFcQzp1e6WU0SDPGgNdQQUe1VWV3KDdBz
	 zFZVr6mgXiSN+KpYM0ZbmrPxPOJlJi6zjnhU7Y/FP/DluC7ZI1mh7yWfj9ArRYPk4UwsJ
	 7p/RDC0L8wU2zKSL/MItH/YGOUHOh3aV27eVRfM/lqggWzsld5T2hvu0FwMJ+eHk2oQ+A
	 /cojcJ90ieg/nbSlPC6JtAiVnch5R0Oe9IY0Mdtq6NuXkgkAxMkXqQQdXXTLOXtu+Q2RJ
	 7NXrdbW54A+uJX+ne3xv2sDq5D82gea8jxZFuGwFH+yOaUOC4H7feuiL8QiVUmJ2RUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvlM5FmX;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D089606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D089606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvlM5FmX
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04f61282dso8522235ad.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403861; x=1798008661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=;
        b=SvlM5FmXV3ho9fHh5at0LUArsqCvSRZJnXW6Z8W8uGsc3ruNBptkA56qm7Vd3SOIoc
         PzmXfr3MV4e+12IK4YF8t814XAorUvJ1oFJU73h/RtJnSyj3L4FDMCmqX939WlvbWfjw
         AWSz439D2/AaN4W6Hha+Fj4V3qt9/0rI7EO07NXuGGCXlBSPHOTdIn5vxsjhLaHHOOyc
         uWa41YGYpZCs1qB+rLFQp8F0UabrUorRrbrArRpT/REBKcL/l+c3SiQ24Se3N+C9gtCk
         pH8zwIdVLe4tDfoWZKGdAvub479w+BukKeVXAe8lTDF1qh36k0N80DUwWVgA/kHcndTX
         XA8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403861; x=1798008661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=;
        b=ji9sCD6TEgBfiuXbG008eafS8ANPhyDe11Gj4STKgQmykt6sMvgwJLY3pmcOvheaev
         EduWsratB3qvKH28KxaW9NAKl+6zt4V5qb8ehm6IN7267PShYTpLBUz3MQslsxOALdXp
         +UPwxGR6h2o0T+xVCWjET4n7jq5hwhLSFOOtBWyi6NkioYeR/QfwZjhqhk8buaSiR0yB
         q4ZwdwVMAJewx9iCARFQmlbl1d3CN11YFmiuV7GRGCQFaDENueOxd12wD/7LFpoDa5Md
         iYS6+Tk9BGXBMCPqgxz8Fiu9xB7jkmiqze8IQtLaWSuVu35fLTLVOxWqjMl+V0jwzLlJ
         WPgw==
X-Forwarded-Encrypted: i=1; AL+hErEzIBP84tPiivtIKTWJuNOLfCfbBFtwG/88u3ldzMgS2CvW9QEgdzpE7fKyMG3/qsD6YMMP/VmgWlZa@vger.kernel.org
X-Gm-Message-State: AB4q+uGQGq7vS9z1OASKr5jZKlMJeEszRY9MjA5i+FmyOWlc8ZhWLNSg
	YFFFr9ExM+mHhspU5783P66scHXxarbHhTNxB9bpQEcFAMFccXlwDDNV
X-Gm-Gg: AZFdTZcYMIpkzD1/eumjAfVj7BaOvyDCPzMw1yMXVotr3bxJoxcENDjqn8BuRLmxyrY
	3Xz2A4sZn3QFJ2CKB/tSdivITlOWc2Bds/0GV5mLQHQKts27vUxrVWOjB2CrTQkJhtMgqjtMxxW
	isbnZJST+cMzkG8QzKP7wbXEViYC7Cf9td257PDGdrOMTCSH8zHM+k88XePq5S+SH7GtSwyineY
	vLCP7Wwk3ONqZcFH/mtUSb8vAEeXJsDlICIDoTGPTcTrt5N1KQ4SbpbHbU0+7DGdZhIN6Zgc4EB
	gADX8N48SwgRMn2VcyY8ve4jt9p0P8M3GW0T1pA9Oww7mZG7sA0lIJIS8UufSCBgHfdaqM9Oo9t
	H0kk6H5Gsl5uXq7u2S1o0cavUZtNVnJXDd36Zp1+eKR6PQ1m3nnok9wTlaWWSwyFhI9KXhnr9tI
	G8bFLVqKjdnDeSifhlJAJxZyWlqNI5wOijpTGoeb+Gb7YGr+WcZeR3PIlEEj/mKowCyg2KAZxQg
	cHItz8fbnfQ2FZZVAXrHkRimJ3LVR3BNHsfw6H2wndVGtWMrGfK6U8CaJc/B8aSgBmcMYLL/sGW
	Jutcoq21pTWbHF5vtpM2fuCq2IXsmaIF2MCA3OZaC1mPfpswOb4GySlmwVpKtrLUUAn0ykFOYTI
	Yl+0gt+MG/Xo356oQmduNL9SOmT+yEAC97Dqy
X-Received: by 2002:a17:903:184b:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f5212d3cbcmr12787825ad.18.1797403860469;
        Tue, 15 Dec 2026 22:51:00 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33339885ad.45.2026.12.15.22.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:51:00 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v6 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Wed, 16 Dec 2026 14:50:47 +0800
Message-Id: <20261216065049.2006988-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds the PDMA controller driver and DT binding for the
Nuvoton MA35D1 SoC.

The driver supports memory-to-memory, slave scatter-gather and cyclic
transfers.

Tested on the MA35D1 SOM board with Linux v7.4-rc7:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v6:
 - Address comments from Frank Li:
   - Allocate one dma_pool entry per hardware SG entry, linked by the
     next pointer, instead of a fixed-size block per descriptor.
 - Address comments from Markus Elfring:
   - Use guard() in the interrupt handler.
   - Use enums for the global register offsets.
 - binding: put clocks before interrupts in the example.

Changes in v5:
 - Address comments from Frank Li and Markus Elfring:
   - Validate bus widths in device_config().
   - Use a dma_pool for the hardware descriptors.
   - Drop the length checks expected to be done by the dmaengine core.
   - Use guard(), reduce the scope of locals, and use an enum for the
     descriptor register offsets.
 - Address issues identified by Sashiko AI review:
   - Take irq_lock in issue_pending().
   - Clear PDMA_INTEN and synchronize the IRQ in terminate_all().
   - Disable the hardware and kill the tasklets after unregistering the
     DMA device.
   - Disable the channel when a cyclic transfer is aborted.

Changes in v4:
 - Address issues identified by Sashiko AI review:
   - Call vchan_synchronize() in free_chan_resources() before freeing
     descriptors.
   - Add irq_lock to serialize the interrupt handler against
     terminate_all(), avoiding a stale status completing a new
     descriptor. Rename the register lock to reg_lock.
   - Use devm actions for hardware disable and tasklet_kill in probe.

Changes in v3:
 - Use dma_alloc_coherent() for the hardware SG table instead of
   kzalloc() + dma_map_single(); defer descriptor free in terminate_all().
 - Rename ma35d1_desc_submit() to ma35d1_desc_prep_done(); prep() only
   prepares the descriptor.
 - Rewrite the IRQ handler: read and ack TDSTS/ABTSTS once, then iterate
   the set bits.
 - Address issue identified by Sashiko AI review:
   - Terminate the descriptor with vchan_terminate_vdesc() when a cyclic
     transfer is aborted, avoiding a use-after-free in vchan_complete().
 - Request the IRQ after the DMA device is registered.
 - Use devm_of_dma_controller_register() and
   dmaenginem_async_device_register(), and drop remove(); a devm action
   stops the hardware and kills the tasklets.

Changes in v2:
 - Address issues identified by Sashiko AI review:
   - Program registers on descriptor start instead of prep.
   - Fix interrupt completion handling and return IRQ_NONE when idle.
   - Set PDMA_TBINTDIS on intermediate memcpy chunks.
   - Validate scatter-gather lengths and bus width alignment.
   - Fix channel request assignment in of_xlate().
   - Safe controller teardown order in remove().
   - Drop peripheral timeout support to simplify driver.
 - binding: describe the hardware in the description, and drop
   dma-channels and the dt-bindings header.
 - Use a fixed number of 10 channels and trim the includes.

Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>

Shan-Chun Hung (2):
  dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
  dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     |  71 ++
 drivers/dma/Kconfig                           |  12 +
 drivers/dma/Makefile                          |   1 +
 drivers/dma/ma35d1-pdma.c                     | 659 ++++++++++++++++++
 4 files changed, 743 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

