Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749194;
	b=e2e4MJrHp5Gcgk8VaAlaxDh43mgoGXofSc6w29lv9iDj/jhEfLJHcw48Jr8XttXdl0kv
	 rCYU4QplMbtH4Rbkw1ohShu0KVji7KAc/efW570JVUZZln9HltL+ARVIS+Y7PYYmDE3AC
	 Cic/wbzUjNnTSCVdNK8/++dGqMzzP+VTzBnOeSL0pIvd23KHKryYYCGmZRZmeE7OPVQgQ
	 Tk3gzn4RcZGuvjW1FcALRpgneXsAMhrpjnSOTKOMNiufk2Kh3YGwK8C3GyZvgLScYNksh
	 eEeLqlcThGX7Cq8uAAKQF7d9sTqLYV9+j9nkHE586f7pTfhf+tPEbC2qGfVtuWo3eZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=;
	b=WG8lXiMqrnMOJ+IHwFpr1Mz0tMN2NHlAwRuYQGwWSXFX2qj2mmo4HOymREsIfgQDYC/Y
	 AoEttoAAyor4tDhMmdL3tqlvftObpwkm7uggzZKlyn2kd9H23w4T/CdV4BundkbAHkgKq
	 yNuokXs6SVDYH8E4PoiNvsZX0Aq8cS79qdiEECQHO8TB3aFV8hcKrAv4pSFbh1EtLoxoc
	 St9chKMuTuFi9F6TC1HcNWOw6B7ujWNATdaupesDGUArNyS93X7Nvs5/JMUCx1xnnAshe
	 T19KDEVkYESxJmZhirZZydtyWSSQ6tENFr9ryKUvpOBBba6MAdyWerx4jVvpv20/hxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O1x+/fCB";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBB6606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1x+/fCB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf36e63so7514146eec.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749193; x=1797353993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=;
        b=O1x+/fCBWHHQF++c5sgYCvDCGiKYitThtVk9wjXgZiaS5lCqlOK6vGgNBneAwZPZp5
         J/satMjg7LgZvz2uaP/WU+z0n2lZNKZplC9U9NPxybCu5O7jePZo4byKx/2+5Sf7sNiy
         eVFOrwf1jLkD92lcAZgDOBfnDVmxDS/XUQU78DrzsW/vr/yJseHN82FhQeW+7kFblmOs
         qSEIUuPxFD0e4t/DV8xS6e38e/HxlgYoD1wUVEpCYjFakYv+PLQ/jTmmRiRb2NVYmWWa
         hI+XJkwmHXnyJNKK32roM946toAkxk9bUCBqE/7ip7uR66DOnOXoTPueaE9LNnnfKMfa
         eWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749193; x=1797353993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og9rQtKHxy/lWG7kC7zAQYYyIuL8ktJObYpkE3VbPyA=;
        b=X/SF+ORNrvuJUABkjBUlEDR3O1tWdL9Khm/Mq00txhsJ76qyAspDu4hXiH9snWoaFS
         n8WbTFpx/iFOwgOMttq6zCOwvuHr9uUT+i97tRw2idEEmyMIzGxCTNTrelW0JEM6NR7D
         B03457/gtcr3m5nWFFiCRpvDfZPkbkpAS9nO57jNFDoKgoutZYM45Rjm/10PK5J34cJw
         3X58p3wEeBoGXn46J8eX5oVHB7y5DKufGjCm6s/siv+IaDzJ2tSmzCz9r//nqzUcVypv
         eo8POZpnRZi5oC9HMRdBJcfzPhtK3FM7fmEiM4vBOLjAMwIR+7RtOGe8q+av8x/OK5ci
         t+DA==
X-Forwarded-Encrypted: i=1; AL+hErErY6TQLQXwViKIeQx2eSMLIcu1EtNFf1sSY5ScaDcR5c6dJqp06E9ZjvnDR3JuxuRfH3GdlfCvhJwk@vger.kernel.org
X-Gm-Message-State: APuU4Z/BzmTLzDMJcqqlHzeE4sn9Gv4kobcs9iEUOmSAwy4JpZ6BklI8
	euAlCNfTbB5MyyT9lt/LPUmCk8HEykw3KHtl7/G3e/QxTS0kKxncNRDk
X-Gm-Gg: AZFdTZfJVauWJ4GEhMqzuBfnZWjvexcZWEjYjNW5ZGZQLww8bcFlNqwev0Wdfa+pEnD
	MYDxx8frTWDfleu/v6E1MAiyIScTgFHqFJLRmuClSOTR/M6TlOs6wxbLB5HMZ/LTBvCZ+ub0SuV
	BlNJVaDgt4IsFevTSQZsmKF05uXXiM+mpW6K+qMKwBnTvTbVe3/+Si79Uwj9WGln0qro3OQtWsJ
	DMK7qG5RT24O1M4YyIdb2LF1+QTcwF0uQ9v5t01Nt1r+AUSfq8XjnGb98z2/ZD88m08WUfsEeOl
	ZpXkRD2eLrT0DPl57g/qshY55UFx39ekA3N+MxVoiqe0XroOQN6GMPbFSWnJf6XD8LRYPtZITu3
	wcLTvgXB7KeD5QY+whCPsrrJz4rSzfC5F9X+lU4+BEG0uqpSWgjt7Fjsp+2ohjwfreeIKCczOtq
	pcToy0D7+RSeF5eQEant3k3gWUgXULLOlWimdPY5dYYx4jEMuaVMAXXkNA10UmaYp/vTnSeX2sM
	ez740w3rHDJ0Qd7zFmvE7R97WDkxKGcGMEx2lUk3fVge1QYUYLF7yifk5N9jTA2BL+MgGIqggfd
	RgGiQFDzZ4EkVxZ7mN4COfWRcXFUAziaEt1PXh8Pep6TsDfp1Y165DwUwDCU7Oo2iaS0GKdksaE
	=
X-Received: by 2002:a05:693c:69c5:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389bc40ca7fmr98556eec.39.1796749192528;
        Tue, 08 Dec 2026 08:59:52 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:51 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/4] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 16:59:44 +0000
Message-ID: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series adds the devicetree support for the Rockchip RV1106, a
Cortex-A7 SoC aimed at IP cameras, its RV1103 package variant, and the
Luckfox Pico Mini B, a small RV1103 board.

It is v4 of Simon Glass's series [1]. The clock binding and driver from
v3 are in mainline, as are his pinctrl series and the serial, watchdog
and SARADC compatibles; the four patches left are the GRF compatibles,
the SoC devicetree and the Mini B. With no v4 since July, I'm carrying
them on as offered on v3 [2], keeping Simon's authorship, with the
review of v3 addressed. Angelo Compagnucci has a Mini B running v3 and
offered to test this [3].

Changes in v4, all in patch 2 bar the last:
- List all four arch timer PPIs: with only the physical ones, a 32-bit
  kernel outside hyp mode takes the physical counter for its
  clocksource while the vDSO reads the virtual one, and with the boot
  firmware leaving CNTVOFF nonzero user space's clock ran about 146 s
  off the kernel's on our boards
- Jonas's review of v3 [4]: gpio-ranges cover only the pins each bank
  has; a comment names the GRFs the syscon node groups; the eMMC, SD
  and SFC nodes take default pinctrl. The SARADC stays without: its
  inputs share GPIO4_C0/C1, and the pin data (from the vendor kernel)
  has no SARADC function to mux them to. GPIO4_A0 exists (EMMC_D7,
  ball U3 in the RV1106 datasheet), so gpio4's first range starts at
  A0, not A1
- The GIC's unit address is its first reg address (Sashiko). Its other
  two points on v3 need no change: rockchip,gpio-bank.yaml allows
  rockchip,grf in a bank node, and for the RV1106 the pinctrl driver
  takes each bank's IOC regmap from that node, never the parent's
  rockchip,grf (it returns -EINVAL without one); the gpio2 delete is
  tested below
- The SARADC compatible is rockchip,rv1106-saradc alone, as the
  binding has it (dtbs_check)
- Vladislav's Tested-by on patch 2 is dropped, as the patch changed
- Patch 4: the SD and SFC pinctrl go, now the dtsi's defaults

Tested on a Luckfox Pico Mini B, on v7.4-rc6, SMP and UP builds: the
kernel loaded into RAM by U-Boot, the root filesystem on the microSD
card.
- The arch timer runs from the virtual counter (PPI 11), the one the
  vDSO reads
- The SPI NAND: the first 10.25 MiB read through the SFC match the same
  bytes read by a 7.3 kernel; nanddump reads as the mtd device does.
  Nothing was written to the NAND
- GPIO: a line that exists is requested and read; lines in the gaps of
  the ranges (GPIO0_A7, GPIO1_A5, GPIO1_B4, GPIO3_A0, GPIO4_B2) are
  refused
- The pinctrl debugfs files (pins, pinconf-pins, pinmux-pins,
  pingroups, pinmux-functions) read whole, gpio2 deleted on the
  RV1103
- The SD card and the SFC hold their pins from the dtsi's default
  states (pinmux-pins)
- reboot restarts the board
dt_binding_check (grf, arm/rockchip) and dtbs_check with W=1 are clean.

A note for anyone booting this with CONFIG_SMP=n: arm_dt_init_cpu_maps()
then WARNs ("DT /cpu 2 nodes greater than max cores 1"), since a UP
kernel takes the MPIDR as 0 while the cpu node's reg is 0xf00. The SMP
kernel reads MPIDR 0x80000f00 on the board, so the reg is right; the
RV1108 is the same.

[1] https://lore.kernel.org/r/20260729133609.3465563-1-sjg@chromium.org
[2] https://lore.kernel.org/r/20261203145959.700574-1-weihong.guan@gmail.com
[3] https://lore.kernel.org/r/20261208133033.2212023-1-angelo.compagnucci@gmail.com
[4] https://lore.kernel.org/r/77db5493-8f9b-45e3-b313-a90f7a2a8187@kwiboo.se

Simon Glass (4):
  dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
  ARM: dts: rockchip: Add support for RV1106 and RV1103
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
  ARM: dts: rockchip: Add Luckfox Pico Mini B

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/soc/rockchip/grf.yaml |    6 +
 arch/arm/boot/dts/rockchip/Makefile           |    1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   |   89 ++
 arch/arm/boot/dts/rockchip/rv1103.dtsi        |   16 +
 .../arm/boot/dts/rockchip/rv1106-pinctrl.dtsi | 1398 +++++++++++++++++
 arch/arm/boot/dts/rockchip/rv1106.dtsi        |  339 ++++
 7 files changed, 1854 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106.dtsi


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--
2.56.1
