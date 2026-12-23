Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011274;
	b=Gx2P9JHaWto+j+klOulDgV4y/LpwE3FenHXKGtUH2nxqHiNEHKYLwk4YWrAupsfyAw0c
	 ftgWEWEb+97UbwjHOqU8u9Wwjk9x7UjkDP7UiY4iD/tZ6t+HlyHImsC1v0qqZEJ0Zi/Y/
	 gxFRXDJxZIGaDa0dKHECerI9mdpMCZCAv1dkVX0Ertz6j0b9IXdmE1AWQzXVulNxeArYa
	 KHpoDQsrQytqoOQtjEhT/yRKQ3D5+rhiV08IJ8iKAhoKsuc2D9BOLxwqsNNy7beWWXKR1
	 fHxaOIMHo9mu/0HkOvctnk/AY8ZVQ3ipNp/WuouFO5pjoQI9i9LDZ3nJyBTTVgGwSrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=;
	b=2yH6ZmxD9KsJ2Lh36hJ04+IZPCQgoJg8KD8pnBSybdHnT8bfMPOXw1dXDFHVvp4NtaL5
	 iEc5Ftw1bW9R+lz5rJ2bL8zi5tGfvPjU7mJLSEOhYdR9P0lyoJw51+WiWiZglUnzDMf54
	 kp5caAHFM2XDx9Ixu+a0f7CWhql5QofwSTD2q38kyytcos62TrAklNNN0eiXiOf2HLQ8H
	 1A/o44WAkvDybV4RiBA+cL4f2UqX4aBr+UjFf92ThXa6Q3ZoupZJjeFscCDtFssvmniTB
	 2Nn1tJvkUvSwMHXwayGnIuo5DPKz36iNITbWUqytqEOlQFcFwTtwMjTkrFThQxoqFOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrFLjP+4;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A82606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A82606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrFLjP+4
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f262056765so834383b3a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011273; x=1798616073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=;
        b=WrFLjP+4v4XXpY2bVnKg/H5LNPHkRTe2eqFiIj8LgzblUKg/eGZ/lnArk9rfME2p6w
         KLXwQCcWxWawIYXUINkV2JsZhUQuVLJwf0rG4GhSTY+tpyiRFc7M1T0Oym8P/Gd9BQJE
         p+oSidmlRAZOtDv2MDIE6jmyY56QfnLVDL56WAfeyWtxBlQ4dgKu40uFT6pvgXQ01XSk
         kV3AXJ+FaRIvuIJp78XP85XsJTwo2oSMdXCE7pydI+JxWIHoX1g1dCwfUEsNE9LSHt0v
         Oh5o0U8hN94YEVmYu2lOYzensBEWpHKVIiZ2OOl4Vq/fpvgnpdSIbrVbKUFgUz7nEHY7
         HnIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011273; x=1798616073;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=;
        b=ALw8hdsO30Vu8x2Hu3025qgEDt33yrpJcbPIuxiU9IUnFsO28m13Na+AcL8Vy//tpT
         cC2hCZXOVGtlQuLHb9EuqUOHNm2zbkGg3qUAevzX1CrPMnctNeNG7zgkzy782zaI84cu
         qhQ2P2nQMuvAfc/cUVTjP1XKzflMOzMlKmtI3CCsT2sEbJKmCSTZ56i41f3Ii+mAuED6
         RhGSWegh4R+Y3uxQXkCErnQAJ8ABhdy93iBfK25MqwYwnF+X3I/hrZ//ruJgxzgKI9Sp
         E87LHhmfkyCsiBKE2wKMmniJQLykm/JDWhCtd0LlYBP4TbrrV/NYSEll3RFqokPuenFo
         jD+w==
X-Forwarded-Encrypted: i=1; AL+hErEfMq6gvqNo0Yy0lMQV2R4lOSzOx3HzN1PHyx02Cez+WdKw3x8AmgR8JpONki/ZrklE13RLoQ48L412@vger.kernel.org
X-Gm-Message-State: AB4q+uHURxfxRvW945t7lpbs3FxSH84cicD/ShbJjXRkPcKqi84oOyxr
	StKF4NYlWHwy+pxuWeVN07L3zwf5LU8UKsSnjnUgZoNk+iZqjIlXW5vw
X-Gm-Gg: AZFdTZc6xph1puYLy1yqgAjf3htbS3Uv/92eziea0pQlb+1StAHBUkiqdvGTgF9KXI8
	M5AXLMtPhP6ond1VdZXoX5PDJ0r3tIlvij8zFvhikGUHTYLB8CXAHMy1puGxbUCFZTrJfY+rxhI
	vjm8Umcr6aTeA62Or2i9oKIv2cSwofVfves6r4GnN/zq8VW+L73Fhx4o72nUPyUAnpARPwMnI1f
	3e2i/gRPXKcXKzsqJ7cQuTZgja69+3j9szeFBM7/JA/s6n8+CBNVfZFeNTUlzXkpHBVXiXYUVvZ
	h6oA3NGNbqqOptXvpE2s7J+urtCzGE8EqwJhSoERgl8uZnc2wUBhGb3hi6NzvGd1vkRGfxp9RJ6
	rcy+6pZkyfPjYj0ieMTq7+y765XrRPMQRyPFkKb4b6fYKs1a+8CnbYOheaEa2VjqlVSV8cHpMEp
	/ACO+5l2bMzqroTTdMzD0XeAEvZlQ3HNtgc5odfA10fB7+UUvP3106I/4Tq6gGR515+RulXb92F
	DEwmbb9TpkOuRAtjf35S9AIq431SaC8ja8Xyk+f/WNUwi/vq9Hp1iY4L8bx0dviwfHpCtHy/lZm
	vWUOz5n8Xf5vOYuhxlOXkxQR1KU3mhonP2kCUVZNDVyf7AvqQYdDj26xzSpkZv6iNNp3E3LmO+P
	mRofNsyD7lZxnNheHGF7+xAG0r5Aqz0RXcwzw
X-Received: by 2002:a05:6a00:92a7:b0:8f2:2bfb:dcbb with SMTP id d2e1a72fcca58-8f274d9ea24mr4237100b3a.12.1798011273248;
        Tue, 22 Dec 2026 23:34:33 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm10174763b3a.9.2026.12.22.23.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:32 -0800 (PST)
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
Subject: [PATCH v7 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Wed, 23 Dec 2026 15:34:25 +0800
Message-Id: <20261223073427.4053504-1-shanchun1218@gmail.com>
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

Tested on the MA35D1 SOM board with Linux v7.4:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v7:
 - Address issues identified by Sashiko AI review:
   - Disable all channels and interrupts in probe to stop transfers left
     running by the bootloader.
   - Reject address widths above 4 bytes in device_config() before
     they are used as a BIT() shift.
   - Avoid taking irq_lock in issue_pending() when nothing needs to be
     started.
 - Always program the channel in scatter mode and drop the separate
   single-descriptor basic mode path in ma35d1_pdma_start().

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
 drivers/dma/ma35d1-pdma.c                     | 662 ++++++++++++++++++
 4 files changed, 746 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

