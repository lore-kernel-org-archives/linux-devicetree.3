Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022147;
	b=PH54CUxwEdPEn+uL6J0PlEnUNEMwwDDDWMsX+b4htu5FI09DbvRDTk6CteX2qRl3evpZ
	 y/ux/UtTWBrFpWbE6ROAOilmGRFkDQ5dic0RVN3c7wCtiMdu59mR6MHVXVM5OEH3EaFcb
	 C+0UmGUySe6LnqlM9ZUu7ZvkkFmPXJrRTRUR+UFhsz6QkPn0dZvVLXElzvH0nWKTKuG9R
	 ytR9aB2RuIMCqN8ahbxtEntj87U2XsR/HwWRSqFPNPFdV6EJ0DusJFaT6Os5+TM/Pq0On
	 ph+say2ghy2m9wWrPuK1wyQQNSexpr/EyFwHxL+0oer/VMcqfR63HjhvYP6maMe9m4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
	b=KIoNdypFwg5hhPewTI/orsCbIen2ek/KnA3fWqvlfov8xS9EoosoM3nhJM/oJlTATWrL
	 fnqfWDPelSZDl4a1+0icpHfBGp+DcwK1cJedTEr2m8sOUeabLIsskPLk3eSG9eyomFOlU
	 I+wVhS+LRMOtchueM1F1PEaFD+lAlOrWRDE7HcuDsxoFQKPfZ8uuPH7/Ouvh8C0QLECRT
	 Y8lVVA20bky+JjfrlA5bLxgu6mI/Xe4g9wyDpGjy3qgkPDcP126rRml6nx8bh+MUc4mn/
	 ddoU/TolwlIHX4q7rw1UdIBXruLP7o+mCAFUfE2xEVwo1nfOlznYUBXpV0pp0TX+Ddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBDh8Wla;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CB2606A32F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 20:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CB2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBDh8Wla
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso9984785e9.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022144; x=1797626944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
        b=jBDh8WlaYPOyo/DRtpEaUY8c5fETbGSBdMWCfFeySZcvDOz2h4RdNCl8hbjM55DaLr
         cZEMP15SHOFSUrWbsuvMcvWEhiSNosShJoYvD/QX16UA+V9TfUxD3SWTCRyRKKCm7fg3
         Vshm+x7mk3ck7un2nqruTbWv4frP9EaDApI8yrmlKex49LzPS90FakYLuY45GVxFHJXy
         xHED8SFLbl+aTPzueCrFqNKpgKCwRxSQGsPWtgCKnFo3JoiugL2RdM7Fey5dL0Hbi8MS
         VtEHL4tlnkNfhu3mh8L1FuyxSe9t29rQH9kb1c4gQ682RoEhgzMWjP+sksFIyDgTAvVK
         t3xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022144; x=1797626944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
        b=CWOVosoPnbzIc/mYPf/mQ2ye0Gkw9QkCMYDLsmg6iYsaNQzcc6Y31RymEJwaCmduay
         wSVz1XgNGTv7m9aoWk3H80WZU0Lh0x3cRf6/kQ1iwWlk++nsC16IOO8FFt0MAtrJTHaP
         xWsJgBJwigoKrk95ehTchEIGkBpWDPWXy58HRW7cPUR6xeMUgXe/2mnCvIrWem4TZASy
         4tBCFwvl/oRgx2d2JSaS4rYZdjX6pVu2ARMft8/3+HD42J8AqxiN+LxJ0WyVILzOrOvB
         mRK1+BSdkgQs4R7RuCid30c24Xd7JtNZPf+4A6BYphICuY+djq7JsDAbBdTmIn88QY6d
         Ohtg==
X-Forwarded-Encrypted: i=1; AL+hErHY7EIV52F2ppPlRgF6pZnu3eemJVinYpJzmCggvGNaI9JRpo5MBPMCZl/B8G8WF/tGR+Ba2AlhLeWs@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pf6h5nwvk8ZRoe6xwmBa+3r4JlAKlEMcOcbT6LvXCtExEibh4
	kb9cADKhdKskW9VQ8IGPDuCsftAfiNVJuajFjVOD1Yx8W8pviv7aOqE3
X-Gm-Gg: AZFdTZdtzSzoJlx2JCTaLAX4ULv+7ggag1UqMgFJ1aXYlxphAbv+z8YhdWRUQAam4O2
	c3H4KTNTAIImIRm/x6UgpXOaCiahpb2eoPKoBgrAYWF8uBlVpUeS0CbMrPlETA8x/FWRNrkP1bT
	TXiQWyNSDJkaSqDtPSoS8qhKaPUvHv0/mew2mQz7TnEMEkK2GKaJkZyu3UNxlsjswun8WtdTs4j
	WvAkpPJ9Zop9ky/IGrSioM/SCs5L6GVGpPLw1v7jAWS9yUrUJ94bUUW94QdePxLw/rbROw/pFxk
	akmSI6bW6AOLNzw+Lqx/5fhpuyihpn2lb2OTotIQAfxNDJnq6SdY5/MTGRN3glSYrc4LCySEziP
	ln6FLjpoDUzpf2DWjdlq9HmS6aqmxyjv1a243rV964FUqFZDaeN7agfaWmneoOabFl3MeqIS5mB
	mxTNsQit2dAFlQmfuS+1DyVoj8J4twYoX+hTDAhurUQ2E32jEUxBAHa/KUhxR47nvbU2myveUeT
	5hgcUXB50EteCPSQxALiKtvfB9SzupNO4FO69rEgA/kjZA8ddV0DmkoV1Oc7xqLIAToLsAii512
	FHumIU07OZhNsLHWAIVLzumQdyJNBQIgnLqLqkeNpVXu8Va9jWw=
X-Received: by 2002:a05:600c:a00b:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc27babde4mr76802355e9.33.1797022144406;
        Fri, 11 Dec 2026 12:49:04 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] spi: Add MStar/SigmaStar SPI flash controller
Date: Fri, 11 Dec 2026 21:49:00 +0100
Message-ID: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series adds a spi-mem driver for the controller of the boot SPI
flash of the SigmaStar SSD201 and SSD202D. No driver for this
controller is in mainline or was posted before.

The controller has two parts that the driver uses:
- FSP, a command engine: up to 15 bytes out, then up to 10 bytes in,
  per command. The driver uses it on one line.
- A memory-mapped window for reads. The read opcode, the address length
  and the data bus width (1, 2 or 4 lines) are set in the QSPI
  registers.

Commands and writes go through FSP, split to the buffer sizes. The SPI
NAND core already splits page writes into random program loads (84h),
so the small buffer is enough. Reads that fit the window go through it.

The older ISP block of these SoCs, which sends one byte at a time, is
not used. The vendor kernel does not use it either.

Sources:
- The datasheet [1], table "QSPI Register (Bank = 17)", documents the
  read opcodes, the modes and the function settings.
- The FSP registers are not in the datasheet. Their layout comes from
  the SPI NAND driver of the vendor kernel [2].

Tested on the Industio Purple Pi R1 (SSD202D, Foresee FS35ND02G-S3Y2
SPI NAND; the chip entry is in a series sent to linux-mtd [3]):
- The vendor UBI root filesystem attaches read-only (0 corrupted PEBs)
  and mounts read-only. The md5 of several files matches the running
  vendor system.
- Every partition gives the same md5 with spi-rx-bus-width 1, 2 and 4.
  Reading 235 MiB takes 68, 49 and 40 s.
- Erase, write and read back of 13 MiB of free blocks, two passes,
  pseudo-random data: no errors. Write about 1.3 MiB/s, read about
  6.6 MiB/s.
- A warm reboot after quad reads boots normally.

Only SPI NAND was tested. I have no board with SPI NOR on this
controller.

The controller has two clock inputs. I checked each one on the board by
turning it off and by halving its rate:
- The SPI clock, from the PM domain, is the flash clock (SCK). With it
  off, FSP commands time out. At half rate, reads take 44% longer.
- The clock of the read window, from CLKGEN. With it off, FSP commands
  still work, but a read from the window hangs the bus. At half rate,
  reads take 8% longer.

Neither clock has a provider in mainline yet. The DT node will go to the
soc tree together with them.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[3] https://lore.kernel.org/linux-mtd/20261211103629.353092-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  dt-bindings: spi: Add SigmaStar SSD20xD QSPI
  spi: Add MStar/SigmaStar SPI flash controller driver

 .../bindings/spi/sstar,ssd20xd-qspi.yaml      |  70 ++++
 MAINTAINERS                                   |   2 +
 drivers/spi/Kconfig                           |  11 +
 drivers/spi/Makefile                          |   1 +
 drivers/spi/spi-msc313-qspi.c                 | 391 ++++++++++++++++++
 5 files changed, 475 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
 create mode 100644 drivers/spi/spi-msc313-qspi.c


base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
-- 
2.53.0

