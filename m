Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229394;
	b=xHE+6M++xlpqeT9IRVeadJvG0zSDO0dxfGtxwAB7wBR8ZKR6u0SBANY12MytfpJA7/mN
	 SqKODHI29M8D3hpK+ybYf5EbIajQERAiq0roflXRfaY+j9nKqrVrFJoPo0qayVzTVeWui
	 Bdjp9/y+OwDTMqmjvNP5Jnit4BIiZASfKunkYgCyyYObIF0sL7vOIsySxO9kJZ7wKGvmd
	 qFzzuhAIKtQf+XfHVDQ+Q1ivIIwxb6lykY+6JVgkQ/K0ot8QqH7L3wD5QRTswE8jLVZRD
	 z0oaNUE+acDx37I8jX+LRi9dRbuKnL8Qzmr7l+wpPZbctC4z4zqptm+qqEEE6RLAGXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
	b=l49jRKcMsAVWxIbEfq80XszM+LMYH8/7SECP5UnjCKpO9U6U5byrst0MjmndJoZ9Fif4
	 VopKqCczYMb+qdTMORjw/+S34w0P/o2Dx+bMgTywIQgWbe8oOZvheMVtvl+yhxM6rZrAh
	 vMQgOFhTnfBc4B1jZNxyRG4eRme3GPm867TB+YHhiMf5wv/twPgao0YSIF2zhdo76k0QR
	 0pikjo6DvCYgyAfX+82p66/6R7EfO/VdRxFeOygfJu+JwSL+HqsAenlTdsrLZkKlyyit5
	 WVehjHu4Iblrjio6N/d1It3ULmqMROAD3wNWdI/uY4I5kIzkwzX32ciNmKOo+WS0E1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdLZV+eL;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1B2606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdLZV+eL
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05bc71e01so16777285ad.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 22:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229393; x=1797834193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
        b=IdLZV+eLxRM06EDPUwNuHqQR8Y822W6bJMGRfIAJdou7s5TBk97FFg5o9mG8pAhiIk
         EaGEoy4dp6BvWypQ7lQXcehX2kReu4zdE1uQOz78J6Ifewc68ZzRtysCPPCdOIm/aMSa
         DrnndcISDLics2ayxIIKQvhmhDVXhgb5ic4hZEzDNRKzGZWwSQcdE3MMBZGPSwpdQBNL
         SfbnVp7/b8jYEdXcXicWCNig+PpaEOOPGmgwoGJ4cVhVuAzI9i0ynN7MwdhtB4BCYxRH
         y4g2448K+fr5RnUyH7SAosrGiO6hwgu4pAwn25R9REKOpERaHh+doN1FbLnF+eKAiVhG
         swoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229393; x=1797834193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
        b=biYAFNZEBXvCSfAYIaUjQ3rE6vj5LmZpMaxAgkhwoXlXRn52hl/Vbr2CDkg61c91W0
         M/LHw9hdyb2ST2j7h3aYcKNa7EI0WIrby0XG5ktKPTd33k0nlgaKwowTdbW08Fpvc9tU
         /a6ARInDMrvPR+trKw9IuYPJwRblbYCWIVxwZzwSBlbRUVplJVlWmv7TEKcbtoYg6ArS
         ufbUF8d6mCxLn+7kJqhTcKZIGCdOA6J7aXD7v2SRl+piccyvyMydFTXTiCVXAi5cJ37G
         CXmEriKgfapXOEIESsz9+5NQH9dfZOW+iq8bHqv74caePTEZYyuTJjOe33UtVnJNzJVF
         uKGA==
X-Forwarded-Encrypted: i=1; AL+hErEYG4duqBa96XWQQUjP51keUvDp/o8+jouz4TMHyTXGDT9LH91OCq8WttfKi62309r9+RTfKTR/jPYS@vger.kernel.org
X-Gm-Message-State: AB4q+uGcuiVjTtXXeqZOV+RP1Ht9twrbXe08Ov2nDKnrWj+1xyMOWOH5
	a+QZRH45k+4pKl9xNYVrqt6nL2Z/xH+vsLwdu4B6DpuU8szMIvhNTRo/
X-Gm-Gg: AZFdTZcoXq+fEbtMg9UQNCT8DARSGCEnPBO1GHffBVLTTMApnKQOvgVaBPA8ZyzM+Nm
	ypjLiSOmukBC1yO7omORYeKoIKmNE/rp4mv6dIxSWPO66AWGEjGhjVolFFLwDj2zxHN+6krjJzz
	JxfmYWi8BZSByvovOmDp6+c75jwy7qxgilqr4WTONunqXNXhm24kAGVkAMcnqsh28DBFHqm7CUW
	YE8WxVPmxKLM4MXcf7tZ2SvJJULytaBZ/LeVFUmht6UXvLsbXgqBb3Cy0w8CWZFbsaTs5ceKrqJ
	T4/HNf7mzxrEarENTi2pLFX9rI1rP7GWh4BiVmiAsy+BHxCetg06Y3Zxct5qNyCGDBUE62rmx/K
	1ZcpnHoyHDLzSLu3hLnZCpgy7ISF+yfmV+QkUYyaslUhA80n7onq8MldSk9dC8ViozkmySNdeGV
	bbbsbXiDbaRyKquMf31IVvruqYgRy2AhvAeCe7T3xAZZ/4QcDcoLPJD+wrGOgSwNlfd3tEc1k09
	4aVaHEpb6a1vVPoEF4QMvABaKE2uNZghzfhNK1ICTM3HKF2dTxR2pRS5C4BdwSwaePqAm7yGmwT
	2GQZxH3tnFJ5lzEHmyy9wDAYU0jK4psmDwfa1yE/NbCTwA0RdeELcv7YMxdMUboHjkUjzBTY4HG
	e4NbePq2EufuDEl1TMlbs08KFvgRnk010bGZC
X-Received: by 2002:a17:902:ebcb:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f4a920d7cfmr43475495ad.1.1797229393054;
        Sun, 13 Dec 2026 22:23:13 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:12 -0800 (PST)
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
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v5 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Mon, 14 Dec 2026 14:23:04 +0800
Message-Id: <20261214062306.1936887-1-shanchun1218@gmail.com>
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

Tested on the MA35D1 SOM board with Linux v7.4-rc6:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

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
   - Disable the channel when a cyclic transfer is aborted.
 - binding: put clocks before interrupts in the example.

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
 drivers/dma/ma35d1-pdma.c                     | 663 ++++++++++++++++++
 4 files changed, 747 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

