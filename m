Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412891;
	b=S+h1RMKTclRdhu1v4AnHwJtN4u9GeChNq/3Do6Y8OeDxDOy34oP76b94/30Hj4NWnaQk
	 /hzMHSi03g8z7a4e1ijLflyiipMYsMJRTYh82KzCJAk+HqYoSVr7ciB4dsOlkMDB2WRS/
	 Ewz4uEgmqUjLPKv/JpIQHCcwRc9tMd0A8pOGMJC7kQn6rurs/cF4cVjpmDVVU8hZIQ4nY
	 iSqnjptgMZCVPqKWjf9wsFhZ+gIK8s/JgK9av4+nd4FOTyAc6ThgGGb/Y5Om8u7kNtBZD
	 FTHsc1UJWxZlNx8mUf9xAx/wpY7dMNWUlaMOQX1+aVIBByQIm9UF2PScN/2oCeaFEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
	b=LsZLTC9v+Bt6IXhNtRASJEqQglhQAj2hEEb7g2QYIHP7odNfGdTapb4sclnhsYgwpaRc
	 gt3SOLz5qdYPPe5uAGZxrzuDft7QR9RZBvxd8gsUY4YdW4ubMPuuNZ5IzCPEQG6C9vJKD
	 44C68TNkUA/pv+6hAEkEfHhI+DCZ7zAZHQ3dHKnhZ6ZTDG53wQyuM1ZguycmzHnLVzylH
	 qHj9dWjkbZ5jxZSNl/jPzs9VvqbW7cVIH3y+uc38/OCw6DSXhBj6Mua1eBYhpgwMSfyxl
	 qOGj6j809jJrIaXP7uBLT0oNZ1U98IGzmbxUnDNqEOaeQ0Wo2w47VM5ItyKOL3Tp84Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWcIdwFn;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C38606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C38606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWcIdwFn
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so1021779f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412889; x=1798017689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
        b=ZWcIdwFnT4elqWovrvsnRVrMQ2geMA1tXMQ2+ooCrWpWZcWUgc3e6oC4zH4TksRBVb
         TlgyVJL1UANc+syl99tEC/icwXYcX+id8J/w+T4AHzVxEUgsY+g5q22ROubeaH5OAci1
         Kh4mjsci2GonEQ9h5/jnYM5CWc2DnS9cvwJ05FPWtWfFMgX/5BKCmWomIqtoh+yQ1dKb
         VyQJ8FgO/poDJ8UZgbgcrKi3Km5FTgN/B3LveheXIGVK2jNbpc9gWv9NCR2E2e80jz3X
         IMgO/71ghl/Dyj4o7nOMcneAEvXi2j/4UN5nBi1/KBYgUf/ja+dDoMpOGaF+GJ99TLNI
         OOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412889; x=1798017689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
        b=b5s4ZeOGjrcE0kkwmi7DYQEsFnGsdRX2DfbUyJDHuydKKpD9o5rsOiqjoD0G76ZVVO
         9N52nPPVhy33AArZfWwoa8hkHbyqwShsgOFudqqnQ5Rbw+IrMpOtxQIaYTxPKu3QHb0C
         lKr9pRzwu2rBYndTCTiUhWZpIsw/WGvacHJBNGTNGHd5QK2UGTyX4oPg+ORrY9PLq7lQ
         Rkv6aJ5PzfBmKVP0Cp9AZAOvjHyRCuACy3/ZFS19fdz0rlXBjbLn50wEKjFRsm1yrYn1
         MueNCVR43j/IlWX4Xx0E3bY/eTQqzbfONpo8y7rcMl9menMdp1do53/KxGPJi/LF9uX6
         9qdg==
X-Forwarded-Encrypted: i=1; AL+hErHMIFraZX2GRh2xYNC71BD0sFbFBkVx2ux+qvHlFTXugGQfQMlxLtMiTVgXA+0oQVeyJt9P4sTiwE4N@vger.kernel.org
X-Gm-Message-State: AB4q+uH8vfySMHfhyKQ547uYrw9AXNnTiEuFABgRjr1FigSsiDDS59ya
	w9Mwr3qxtdQopnG5aKml07NE7CBHTl88dEUI+yC0s1xFB7hjOtH8RVb0
X-Gm-Gg: AZFdTZfbJcJQMrODEuALXevklDEqPuGZAP3N7W85X9jJD1ZYd8UUi69iSbfzCD+AWnj
	7UvmKz2ZlO5BtucVyCD7PvuCI0Pe5VtITm9ORQ0PepHO/BBMYo/+DwpEebvyxChKV4meoTJuWb3
	1zWJhDHvodpuP/08yRRsN7DOdqa5yImDbA4TP4v4s7IVAf1zVbwH042vrCEetgLCg96X1BqY5lF
	oPU0nYezGE2Gr9VQY3TmbsHtrglbK8j6kvzOphceiHaX4neJqvLz3EU0N88ZzVRLfDxbtxxUfBG
	dUa2U/wDVU1lD4ZawEdGOzkXz1uhP7olVoBE8UkcVeZ9zi2GKhyi8GNukvDwUKM/z2wo87T4Yv5
	xohrQTpW/iP8tNOxNcwK7om9VcNP/0iYgDH2Mm7ej6nBqBe/kDFNVZcFSWTa+48uBoLSBfcmytM
	PqubO/OBNEauvPUcRsd3DBpKqVd+BZSfqE9tNeLpoLJcqgV392oj2rtA+Sm7/+hJLNtn0KDCeZH
	vydpxOgi4idmHMom7t2uKDob4Krfo+OxFerR1BGtxyzB69Bka7foipZ3piV8PTjnSXkCM4726VF
	7HUCC8cr5/wUsFftxXYdtmh7yYSgHimMczSMHuDSa0gXsbb0N/vHUb6QyZYqMCnPaLm8Uz0PxAt
	4UKJZQwDJ/E7GAlvM3FuW
X-Received: by 2002:a05:6000:2405:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4ea5cbc8dbbmr3325373f8f.45.1797412889341;
        Wed, 16 Dec 2026 01:21:29 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm4292427f8f.34.2026.12.16.01.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:21:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/2] Add the SigmaStar SSD20xD clock generator
Date: Wed, 16 Dec 2026 10:21:25 +0100
Message-ID: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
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

This series adds the clock generator (CLKGEN) of the SigmaStar SSD201
and SSD202D: the binding with its clock ID header, then the driver. The
driver includes the new header, so both patches should go through the
clk tree.

v2 addresses Uwe's review of v1 [1]. It also adds the clock of the
memory-mapped window of the SPI flash controller, which the SigmaStar
QSPI driver [2] uses. The compatible still names the SSD20xD family,
like the gpio, timer and qspi bindings of the same SoCs; the commit
message of patch 1 explains why.

I tested v2 on a Purple Pi R1 (SSD202D), with the UARTs and the QSPI
controller taking their clocks from CLKGEN and without
clk_ignore_unused. The console keeps working after the unused clocks are
disabled, the unused gates are turned off, and the window clock is
enabled with bit 5 set even after I clear it from U-Boot. The QSPI
driver reads the SPI NAND through the window, and UBI attaches to the
rootfs partition with no corrupted blocks.

The DTS changes that use the block will be sent separately.

[1] https://lore.kernel.org/r/20261211153336.1657776-2-angelo.compagnucci@gmail.com
[2] https://lore.kernel.org/r/20261211204902.2497797-2-angelo.compagnucci@gmail.com

Angelo Compagnucci (2):
  dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
  clk: mstar: Add SigmaStar SSD20xD CLKGEN driver

 .../bindings/clock/sstar,ssd20xd-clkgen.yaml  |  80 +++++++
 MAINTAINERS                                   |   2 +
 drivers/clk/mstar/Kconfig                     |  11 +
 drivers/clk/mstar/Makefile                    |   1 +
 drivers/clk/mstar/clk-ssd20xd-clkgen.c        | 222 ++++++++++++++++++
 .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  |  22 ++
 6 files changed, 338 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c
 create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h


base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
-- 
2.53.0

