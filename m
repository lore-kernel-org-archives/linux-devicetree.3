Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861031;
	b=nPWwZIlfTYhYDM8pow5fJ85L8d3Xauu8wDyFjMwPOXu8TVO4Ri60W3tiyrY3iwOxZSjU
	 9FzzfTa8GE2xaIIFDQGllCuvCFC3zJ5TdcXoaiEe8PPMsBi3wDObxBDt2Gpc1LbT33cX9
	 BXAF87lDGuk5vntgB1WNPvT84NjQPNiE30yj0u7eq1t6XZFd00IPTueYMho48y28A/SGp
	 dXZ0WyXZ3Q97TSEEiKO5sdLLzEQ3S4z5egj2OAB33WMga4G+86SiGNszOfb27Ii8SpXGl
	 sf5pL2uRQGkMfPvzvy4OY0d9FPj+HR37ELyKlRPWM4RTfIiqEq9htblw3LD1kuyOeEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
	b=bg2T7Q2onbWo7tQTJbjJJOIeaM9xNxG/YOfVmr4MfKbt4CdB6avRC/imFz+iDZiNKi8e
	 zUixvJxGRijj+CoHrYxGEVIeBxLYAoJXtR1VhTEu3toY0jlaoCK/mvwlIxBRyE5SU7Y2N
	 L1N6wJS/9tPowC1HMbVgr3nr3haQD4c6pg9UNlvYiV/ShD306/XSVKxoL3s0eatEwqXQG
	 wSMlbzRaZ61uXha6UYf7eRxXRTou0NiQ+RjyPhNg/KZctuM709VgdFte/OMIwO0WbjYbc
	 IVTokZNGjPduAeFdnYDZXkOI/Sk5MbbG0BmAmI6KRin+OkD9Wprdqe3axRtu6Omb+wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhttKJxz;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B471606A33E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B471606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhttKJxz
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1098707b3a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 16:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861030; x=1797465830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=jhttKJxzW9mRH4iBMc/xp3ZIfezody00sJOFelWyojyEEuYwEroRX1G9TzB/xEbKW0
         znXaxS/vqAlzW7sQmMrp/oDODOnkwX6cNNXF4pYJLjLb1dN/nYaPuJEvRhPrElSxsQ7+
         5+stZz5Lohp2svtg8zLiTQKxd5Kz+LjOlBUS2gvTTX+4D6q2SLDPsYqIqQ4x8kmiihjO
         2Fjjtvh+DyJcinnCstGrh0YzoJ7LkksJTDWdgvmGkAOEXqukX8IpOC3WZjE7cDvA4A/N
         0fJ+RZVi2oJZ/2gZqyVrRQzWVNRsn20CraIFEdPn9HjUm+k+AEOtUmzC9HmrtusM/Wuf
         EIww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861030; x=1797465830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=GhaBe4L13/9LTQyU2cR4NQoum3pWzUQ4tNNs7S1V1DIrOIDEtkoIuzK3A7y/mrjl7H
         vnlRwuWRZFFEJQq0SCXgMAUGJIZxLPYBc1FVbtrWJJhf+qKToBfPBdDYfraeAysrzGoH
         qCu4DCKUZRpVN9joFuivXSh8iUTeMBMo5YDFzqWEd88k6VeDkQ9TyaC97xUZUBC5hz6J
         S5FvC/rt82RWH5DxKO53oD1imJTkvgSx1Oa5YZGoEgSGcMtUPWKMg3lC6U1uGU4v57mU
         X4hvjYcD9FiWNM6Jq8qYghe61ienLHqpC6cx9Mj25Jed1UPT/+/R0ubs/eshuryFoO+I
         i0DQ==
X-Forwarded-Encrypted: i=1; AL+hErG5qkkXD0MIp9iVyQMv94JQb6pLmI62+9SU0aj8xGQ8wUHB2faiG9E330V2nIWFXQqSnT5Jm3UTaems@vger.kernel.org
X-Gm-Message-State: AB4q+uGhM0ryOUOg9r1PkBI5KcKbaKZ7x1nAk+R1cUyRwsNDLAE7xncQ
	rpDJD7sZzPfZ5wZsANGGu9eHl4v+1QeAzYwkoxc2LfJI19ARI47GFSLS
X-Gm-Gg: AZFdTZcvpc3lMAzClRdlB11qvcBX0QkokkzlzZOArIavlwoufVgjhoVUUCi9WKsd+mK
	+GuEKFXZw7WXbkjLKHSBOZ37/NbqgK8Lc4ulYL13vxRFrQW6CO5gTgOxXFMnqzL3t5c1j7Kse+U
	Zem71+JiyrLXlfioGQrTxVpuOJH/s3K8t5tEEbeSax/JoI4U4bStP9V4ZhrgJ9NBrNq0Yy3Htwa
	Xa5TzNH1+nTvo2QmxL5EWLynF6tt03/UY/Jp/QFIWUgdB9J+QbHUaao3qsS73jX4aUbsVdFuH98
	e9g2VDGEzHHMKQ9OQ0UA2m7+u2LyL0suTEBEgvkVJ59JgNyZ6BlGN8M0u9PVbsXRnmVM1gbTfPB
	XLM39yTLsWrZvIrhHTlrI/nSM9kCL1o8Ns00sjMIlV2mPPM6a2/q22fBUhEG9JF9Csv8hUVJ7gw
	6k+Cc8lIg0BAv4Bs212g/VPPr6vd8/M7JJtanDK4+F34RJ572vUrjZtrl/nK5zhmjUSL4VczD9B
	D55MpwuTXN73cDZbkImW2rpLsIQSnxi5ewHktAnXUBbYDp8U8JIwSejMxpPAwTaSB7KqgzrUbEq
	/u6kBauXjrnYnGf4/xfcz/6zi6341XfK77rO6Hke+zs8vtg66HZH4HBzm3mR3cz3SMMSEMUj/YI
	BoooTZO3s4zyy4Ws=
X-Received: by 2002:a05:6a00:94d3:b0:89a:19ae:10e9 with SMTP id d2e1a72fcca58-8e5000a73a9mr4422483b3a.38.1796861029755;
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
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
Subject: [PATCH v4 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Thu, 10 Dec 2026 08:03:40 +0800
Message-Id: <20261210000342.1841100-1-shanchun1218@gmail.com>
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

Tested on the MA35D1 SOM board with Linux v7.4-rc3:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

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
 drivers/dma/ma35d1-pdma.c                     | 685 ++++++++++++++++++
 4 files changed, 769 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

