Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649572;
	b=QHA2w2MapRbmwwnm17SooWOXvLqaz1pgxLgHakJkOGvkJ8oD+KWttQhUwKT4t86UAM6G
	 Kwo0KIFSSX5l10tFWmignxH9nyw6WsuJHWHDOz8W87NGCeWyEguSPWyRwyBO+8NEGaBWh
	 Q5lzOPe0SlG65AMNxoFwRJzq8XKVs/FnBwIB9dkOXUo1+n4YxRvVNqD+xiCfJJm9AaLRN
	 AzJFIvhnGuG8kZmys+3rCu9cGjKuCKONwyf4hFpaCb6eERXlfH/CWrX8E6o0IZcPU2hSH
	 Znq/UYkZ2isbKKrScbn1PfWaYbr48kuFd9v05cdIwki8A7ZiXPSk5CLbzHnD0syVsvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
	b=w2vm4IXZfTiRPEr4C3b/+djVSp7ilSJ6Wg3IvX4g+KABGbJkulIj+vNt3ql43VN5MpXu
	 jjEB3syT9eBgAiQXXmD92Ug8h/zYmYiBQ7Uo5HGxOuid3Xy9/nIc2DtiyTwrzdQg/S6SB
	 z36QDDUF+wwxgpGnnVyYLQnHiY7zDcwWZfijJuKxik/9uueI4lCUB7c0flS9G6UAaDA3E
	 3rIUEhJeYQcljkr28Akgpp04bp3TkqzzCSSEzKeVgUvB88SSNtcjCJ2URrm9AUSyRr5ym
	 KzlvflExvMk7u7dYbSJX8k3a/828FHtZJ6a+k/WpakeoI4UhOIRUgFY8IzigH63fWkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVV3JbTa;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618F2606A686
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618F2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVV3JbTa
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso52766425e9.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649570; x=1799254370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
        b=GVV3JbTaa5WR30+xQUoAcQEt3nPrJ+4Gcv5w15+LFNBChH32mSXFFofyFDsle+0JcE
         3AsSesBqvETvoh5qS3HVmoP+Dt9da7zMJo8OqGjyuCp1QU7ND3oKShQtAXlIxdka8EvB
         R2AagPUN/3COkqGznUbg81gIUkiu1v++gwBjiIOmcTz8AnoI+2tbM7ichygEgI1rbt52
         8MvsxjXjkA+/B4VJ3qLE88jj7pYjQMFnhfjL5OV7B798uZ5RD0HXyywjFk42gUPVBWbB
         uULTnq3qUip3aiVpP8R9ss/Q8GA9W5vKP/eA7MZtsDHqAtQOFPttbMuAaS1Ca2CiYoIC
         fLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649570; x=1799254370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
        b=HPG7+oL25yhwoj3NPF9gm80tzaMd1v1pMkPnM2cQD9qnxYeHDx0qGJTlUPJHV6RSvQ
         pv4D+f4NaKcu/LayfUU4fyY74YIcOr8pgxeUId95wUZZE56kFryCl/CSk3riNv/GTfip
         y34RUejRIlisBHYVIt649DRRVwN+ZOxeSkChyt8Jcq/3TNMGTycAw8pARZEtOBw6m1M+
         xIHYUQq9T4EpRRfEBTqG4LYlAMpyH5ac7eZJ4HmHXEW4YbdwR4NTeuiGap5nUYymmG3B
         bWL45+6QT7SSXROEZ3CaWyTesgL04mGi4bEzqBCaQhVw21AOn4wpKJ0PD6sGrvpHHWTw
         pKDw==
X-Forwarded-Encrypted: i=1; AL+hErFhl1HkMDL1edXJ/tu7fpcx3C/+uswAwmTW/CHzJ4PcxdqG6alTbE8S5KSWmXZ087C1ZpMjXlTL1Ydv@vger.kernel.org
X-Gm-Message-State: AB4q+uEMQLjd+q1MlawUB49SvYkNRFgfDZwU+de66FbB0KK/F5clN7Zl
	OdONfdCP5SJJv2cf35+Iqi1sM254l0XtJIR92pP1mFWJ2VjpBEMKr3Mh
X-Gm-Gg: AZFdTZc9oDAibs3ax8zDQAOTT5VDejx4W4TNqPjeInbGrTRNq3j5V4s7M8eA8snZuhu
	juytIg4ovLxqxdhezEXOkcWHffx4KC3yRqbzkyESRr5GP3d3bRX3pucoqF6tzjAxyWIDzWmCdfx
	3xNRumXfOhM7eB8ioNFedkiiqLrL8hbq1I8B5QBxxINvuoKvjTBVxXCzXEKmq1U8R7zGb4hdQI9
	5tg5N6N28XE0+Z9nvpoP6fHn05bX1hNApDfg0/CabhYSkH19SaZyU30C58dG6QLx2AozH8I7Jrl
	wJY5ZCPaCyv6Z3M801uOHS7BcRqJ+TSo0c7nFS5I4wNh2ZIOBPidtUAZKvZ+GwM+glV+NL93pee
	P/PMhNow67Nq0RJq37iLJqGSjj2UvQY7Ikk7v4tJfRnlIcH+hAKn22qyboO3abKetXfd0etVbqQ
	mUFOtqt8CP07xIKIsxKg4hSYVyyNDby9DXxml9Kgwe/a5kQMKVQ1j2CaUu4rm0wAadOc9z9IXsa
	BWqgKn3p15VA/+Go2JaVrql3cF/pW+36qDXD1L09ELorDpfEHARHuHqu43mo05Ik1R2GJA6GO17
	Q9hdnxn1jx+GtnJndBm3X+PW6/CsbMETDveh4ARHjtiv7yerL5ao23BlaC8ChsYQbrFWs2BLe9/
	GoyZpqA06Tgcd9tq+W3i0CQUWhoRNOWqRdTR3qzsOgdTG2VGt1OJyoN9Y9ctY8gtkIINnDo+/f0
	Nw3drQbF68ploZ
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdcf8e56famr428273415e9.34.1798649569630;
        Wed, 30 Dec 2026 08:52:49 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:49 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 0/3] arm64: dts: Add Variscite DART-MX952 and Sonata support
Date: Wed, 30 Dec 2026 17:51:46 +0100
Message-ID: <cover.1798555375.git.stefano.r@variscite.com>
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

Hi all,

This series adds device tree support for the Variscite DART-MX952 SoM on
the Sonata carrier board. The common DTSI describes the hardware on the
SoM, and the Sonata DTS describes the carrier wiring and peripherals.
The series also adds a Sonata variant for the Cortex-M7.

Patch 3 uses the remoteproc binding and driver updates for
memory-region-names (ebb21cc5d1c0 and 8396089f91fa). Both Sonata DTBs
build with W=1 on the base below with those prerequisites applied.

Thanks for reviewing, and happy New Year!

Stefano Radaelli (3):
  dt-bindings: arm: fsl: add Variscite DART-MX952 Boards
  arm64: dts: freescale: Add support for Variscite DART-MX952
  arm64: dts: imx952-var-dart: Add support for Variscite Sonata board

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 arch/arm64/boot/dts/freescale/Makefile        |   3 +
 .../dts/freescale/imx952-var-dart-m7.dtsi     |  68 +++
 .../freescale/imx952-var-dart-sonata-m7.dts   |  71 +++
 .../dts/freescale/imx952-var-dart-sonata.dts  | 467 ++++++++++++++++++
 .../boot/dts/freescale/imx952-var-dart.dtsi   | 337 +++++++++++++
 6 files changed, 952 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata-m7.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart.dtsi


base-commit: bb478272f99552bec6527344074eaa6811bdda1c
prerequisite-patch-id: 143f641804a1dbce61e7b35f686e07709b133544
prerequisite-patch-id: 05af0abb0c658f1a502d11505e71c2110d26c414
-- 
2.47.3

