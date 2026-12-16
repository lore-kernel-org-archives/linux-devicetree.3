Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436065;
	b=i3fflfDh/OXxu+xAGIjZjXCIAWRb37xmmUdyDN+lUlxJWwbuVhXTnU2Bwi5xTiSLXEqB
	 /gDYbrzt7Iy8y2615akkEQuFE1iCzlm9huh+NsTYRGTft2CGWPBm02Bk/S0IyDNNBvOsV
	 R2vNYtLKOJlWLYhkHUXc8RDKoSx08jtaYQA9BXtOstna59aMwmrPo+wpBtSpcLb1+1bZT
	 /VxVRAX4eimQnp8/o2/Tx0JFsnSHbNsn8eKo5NkTaEB7frEm3yrNxRkTawBdniV2xD38c
	 2NwGb2LrhZnxGc1XYMMrLPWjpWrHx8lN5NJCCIrxE/7/NBciI2O2/FpgzTx8VQwP5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=;
	b=MH3JPTlSJlj6ZGqQyCNZkkMnPr84GQ1GxvBEUY6BnUs0XeEyRhJ6jVJoWZAkMt7r8ARW
	 2XwmhV3u5PI7LNoqjomY/LJwnjIMylR8BROY/Iz7ArDWfUsZJIaUofkqLc62L8KZpRO68
	 JunQKo2yj6AqgPLDkMXkSPuMOEk3BYyk7+KyZTFkQE7aSbXo8Uq8jJp6vVzDoegE3XP27
	 0VmTMzN0XacVk48LIN9HXCanr7QT7QBncGTkJmRwP9Ci7+aydN3B5ukIof/Tr0e4GJ4gH
	 HLSlOkVX7v192yYvehJKDnC/se5Z8UATE13Anp830yJf4+inenGSERYMBKrQ5I8d+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mhYQxhvY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6076F606A332
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6076F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mhYQxhvY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1138399f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436063; x=1798040863; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=;
        b=mhYQxhvYIzxj6w7/t4Bf3skNvkPhhtVleUvhSc6lHVJgtSMDjajcAVzbD/C+XYiZ+m
         iRzZboZW9FHxpImXH1Cu6f6+BpDcwldhqcZ0BL4KGlyyMBhMCE/8Tx82qvgWPp9X9kvY
         1NBUl0hfhHnfOr0tIelOaCVDzfzmcLZNlL4S7B+11yLFD6u4/cgcZLwbWPQvw+ImWAyM
         RQ47tDxaEQ349n4FbAUbSP5xwyIpCNGMKyYt+K89wVk98CzuO6tlo75v4atqJ8DVD6xz
         dAMhRGknIYDMlFA/ghFw6Q4sns1dTm1XX3yVxsmxVpvzIIV/EVbwGEwEhcoX0upMjhrP
         p7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436063; x=1798040863;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=;
        b=0dmmhYr8NT1UUtYz/5elJ/Sqi3KjUzkXdtzdQg1dHgTbnOcRZtTnlsB7QGu+YURmXu
         y3mv9DxFrXgP4CuUT4fV3ZaM8gOcBzR7SAV3rsKKsPXfb/ga7p1d2pm9hb3sNPleIFFX
         BFpG7eO+Xlf1InBrBBgZuCAwz1bJ08ulTCrA3Adns57tCwbwH9nwcuzdilZ7zHG4SZRb
         IfzjGIlY/tL2/tt5vDDnxHtFSLM9cN/AO1Pb+h+o0xhLLuYa/RnytMC0chu0T3V/Qcj0
         xBM9EHqIShE7iPn4vW5JKinweO1+rdwQSaOqqVRcRVvmDW4il+n2cZiuxDv1UyeUH2p/
         K4rg==
X-Gm-Message-State: AB4q+uFEUmFynMufdbCof8I6r9UNWiSpXmkNRV58iRIUj3o2PAy/GhUy
	aKnfwC24YwCKO33Yq4moIpzfSOrIHMT7c+xZH1vWmvyDPWibhU4uQGYU+hQ/eiwKNA8=
X-Gm-Gg: AZFdTZfcJpPjpXLyQtkbWFA9bT7R9+cb/XCseXhMZiCGXUJioPPFnvODaZgONg1lwAM
	oz5ZAnBF64MandghNwaxr6WnI6apzlhnhsK4X6ClBSPAh0KXH1WYhxYF1Lr6CXfPuakzFMfqzJS
	KdZQZfFQ16Q5YE4RP/+rBCFZCTrvd2QLqf+RNGH03J5H7f4tgLqhilGG4rGyuP5CrnN2Vh2inn1
	GqfW+3e0DwNva9nT0xCwNSszpmooEbP7gqFquZiqoAc5qdLvyeICB49rc+5b/rtVcvWogxx1Oz+
	lP5f/Fclo+doApaHHUniPrVpYLCXRrgmvJIo0tY78U0RKV4w3SF9loGXNuwdaKFlc401EpkOltO
	aIw6rbDr9t1cHFmJt+0El5sex1MZe4/5qtR3scRXGnxMxERVpbBp3HAVE24JDIdbA9l5g1tj5oN
	7KGDxmIx2j3U9wvr6qDln0m9g5riOthGWzuwBQ1hoLYOWvxCW5e31p1psnISSLzK5wCrcUm4XNl
	JHwHwIfYbZi04UcnfAYd4SLUWw0FRZzzYGSC8t12IYs1cIyPa/sKACQy2+het8Y4PcTUkCHNeY1
	m98Unl3O9Ny5kabQIEwQ+gfZnzFxoY5JgOhbD9Utt9CVWux3W0l/JHWHWd0FmonBQqS4TzFCSe/
	2EA==
X-Received: by 2002:a5d:6f0b:0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4ea5d282ccbmr5524493f8f.26.1797436062423;
        Wed, 16 Dec 2026 07:47:42 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:41 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH v3 0/3] Add the MT8196 GPU temperature sensor
Date: Wed, 16 Dec 2026 15:47:37 +0000
Message-Id: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJmyImsC/2XOTW7DIBAF4KtYrEsFGA8mq96j6oKfIaYNcQvEa
 hT57iV2pUrN8kkz33s3UjBHLOTQ3UjGJZY4n1vonzriJnM+Io2+ZSKYAM75QFP9oCkcaZ0wJ3O
 iOkijnFMjGCTt6zNjiN+b+Pq253Kx7+jqnfm9yPh1aVV1PyPWFKRuTinWQxcAJGivNRtsr71wA
 pjhg1cevJUDC9JbUI6Tuz7FUud83eYvfMP2pT17WLpwyigy4AoFBM3EizXXU7QZn1v3xi3ijxB
 MPRKiEUrLkcM4CmPGf8S6rj/bDRhRUgEAAA==
X-Change-ID: 20261115-mtk-mfg-thermal-9f4a7cc786ae
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

No mainline driver reports the temperature of the MT8196 GPU, so a
thermal zone cannot throttle the GPU when it heats up. This series
takes the temperature that the GPUEB, the microcontroller managing
the GPU power and frequency, reports to the kernel, and makes it a
thermal sensor that a device tree thermal zone can use.

The usual way to get this temperature would be to extend the driver of
the SoC thermal controller (LVTS) to its GPU sensors. This series uses
the value that the GPU firmware reports instead, because the firmware
already reads these sensors. Any read clears the flag that marks a new
measurement, so this flag cannot be shared by two readers: a read by
one makes the other miss that a new measurement is there. A prototype
Linux reader of these sensors often found the flag already cleared
without having read it. On the test board, the value that the firmware
reported stayed within one degree of the average of these sensors.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
Changes in v3:
- Track the GPUEB state in a driver flag instead of reading the genpd
  status without its lock (Sashiko)
- Link to v2: https://patch.msgid.link/20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com

Changes in v2:
- Drop the <linux/mod_devicetable.h> include from gpueb_thermal.c (Uwe)
- Link to v1: https://patch.msgid.link/20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com

---
Alexandre Mergnat (2):
      pmdomain: mediatek: mfg: Expose GPU temperature
      thermal/drivers/mediatek: Add GPUEB thermal driver

Moudy Ho (1):
      dt-bindings: power: mt8196-gpufreq: Add #thermal-sensor-cells

 .../bindings/power/mediatek,mt8196-gpufreq.yaml    |  4 ++
 drivers/pmdomain/mediatek/Kconfig                  |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 35 +++++++++++++++
 drivers/thermal/mediatek/Kconfig                   |  9 ++++
 drivers/thermal/mediatek/Makefile                  |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c           | 51 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 114 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>

