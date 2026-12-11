Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009365;
	b=0YsiOWbDrsm27muVpa6sxXuyVUHKQUU4xe/eM/FWyiAIkuoos8+i2YvVa1NkHCDzLWrE
	 9VcpHh7hhwq2+NXSrSlAjQ9hzn5R62cHpo96y0tFivSjLxYby5svgrxL9OCb2VOXerYxk
	 jMG53VJOeAdqQdSBwoddq+G6ZC253q7kqZM2Mij5whWCO0xxTvyu7PHWWOR4JY0jZyZJt
	 Lm5SRiK/yeHZ2ab7dBIBToIcUMbvQ/kqQPF7cN3VCcYWM8AURMqsNWpBVKJTyly6Vj9CA
	 UTi4W8xHXH6efxwRZULtjohQxI1gppw87G77hQ5HyplWcSZVGkX+OjeFGa4vL2iX8sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
	b=pmwGhHy7Ibn8y/hRU9HOJNutB9IXjqddA16Mna2gZABDmT5d103p86eBrYDQvtjTnUCH
	 qXmiJvqhMebm3dZ3jobdHKx+UoRvftvwC2+zLdgSSm22+T7LwYPakeogPtbe14a4ZSnQ9
	 pV2UxPSPgpEWR96JWf+kSxJZwfX62GL2YkQQ+PURJGWkNAldLHdtO3PtybqXZsz8kmiJ/
	 pU4VahL2xDNL7rPJGEBEhnB3ild6RsQPlBqzmwTPRVGqv/2o875JxEJ7dYnpIOjmOwNpx
	 SzmMr6bSUwvP+xOM8sa51dJZI9Hftznm4j0yQYre6N0u0Nlb5rWVYzVODrOu948sJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQXiyI1O;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51720606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51720606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQXiyI1O
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so10961225e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009364; x=1797614164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
        b=kQXiyI1ODhTQf7z/SNOTLUhdupOSOPeudv2BeDYGJ9Hh1/pVTutXfZz5RSEdjEO068
         1kRmketaTitMgXnimwuG4JdWLOCaFSSVm5zoAw4gEoXqRnP3sNLa+EMQEHJO4zptlIKt
         aVaAkTHBp+mTmGCZiTNIZkwMCNcKiPRrolf5tM8K46JPAF9E7N/aPb0Xze4Rm1vMullh
         NXAa7rFWyqw/jek+SKKvnxigZ9w9fUyG+ezmfs+DlDzvMyJt2GFt/35tsM0zKjeP5Z5l
         IXqOobguNyP7AP+bJT8kP/kKXEFcVQ2ZpxtSKuoQ8jiu6iC5PQ1bvR3K2+GDF2Qh6FM9
         YOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009364; x=1797614164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
        b=EpzmUvUHx+DaBlbnEHf7+MOIEL/7kuy55ilEENpz6ARs/bMHZwYNeSrF0VTZbXLnEA
         pd5IyfwmXfXl8s/TuDtjFVDUHcY6e6beiwkee7XbZMY4UcACnjqjfb8ASbtYtTVEV5aM
         NBcg3C+5DytIPoo9wGpULteANS7gnvzZtFOWCxHaM8R9kvcNlSrz12qjey2a9mjtCFWP
         zgu4MGO42HbrAplFXhXKXRoGTOcklZrvNwDb8kq3U9diunh0PxCbYa6kiHXG13R2bHsZ
         dAvCFbLdvSdd/VMdWC/4zVnQbrWFBNXC41EA1lY/EkK/GLVitAzVP+RNkUIAMDm/eprE
         ulyw==
X-Forwarded-Encrypted: i=1; AL+hErELwvKlzkmQObDvQNDY1vOCd42VbJE3Y3HbUQWYyCzIaZmVccoBdWxnaW6qnuBz8NQIYTef00t0LCfg@vger.kernel.org
X-Gm-Message-State: APuU4Z8rm5OPqjJsKIw3RoH3kl46U4uDrAHi7+kkYS54ezmqkKoEsoPS
	Ex9g07gD47GKDDin6KfrOTKSddQPtbMn1vqPunexsr33OoarU2623wH3
X-Gm-Gg: AZFdTZeFJ5q/rEIIDdZ+B3btEeSdc0UeLHcLfc8lNvLuF/1LN9G6i9GRpsZ0V77YqHM
	Trf82p9r/vc46yF62k6vKJJcMUiUWojOUz4WwOLFeEIVmQ/Kt2bdsvVU4XR4K0IE8HRhxuALvlC
	aKE7xmakIrMleO20oeayjbzar1wYdieGXswO1T2fZx7oY+S398VkFryON/5TTJsyOasEshaOTsN
	e1rGZnbhFis2d37CNBPRlK8NbZgg/3JC72hfK/Lkz+F9fjQv+tsSLpWFqrA4glI1hPNZn+vLBMg
	mPSZjGetWh6tCvZ+VuUFTUwtI7I/71utxJ7egtZsOzLEdt1VRU8AYv8igDP3wNNCCk1A0IhBv9J
	4/hRT+y7KHpv24zvSiB41V7u+gytoPCuInPHYxPjyXyLkpe23nkDEao3Z8GirGsKmENsETgLnMb
	Hppy7PbNlwJR5tjJDUiQ97kKjuqwn7zYVrZNi3A1MO3fdXy1jMSsjcxTycpCWygMC6vCaScbByr
	+2m/aXt2XsxAGwwQvcHHgGssEr88aDg3T6/ByDHcr7CbcGTge6s8IhvrA8kDFGTd8UogxDZ3rh1
	g6HxdNUFU91/Tsrot2yql7/HJzjMoZlkvpjG9xpDjWOG8botQ+RvGX6Conm3rJ+S+vMJQkh/
X-Received: by 2002:a05:600c:870e:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bc28255814mr62876745e9.8.1797009363627;
        Fri, 11 Dec 2026 09:16:03 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm51405225e9.14.2026.12.11.09.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:16:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] pinctrl: Add MStar/SigmaStar pin controller
Date: Fri, 11 Dec 2026 18:15:59 +0100
Message-ID: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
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

Add a pin controller driver for the CHIPTOP block of the MStar and
SigmaStar ARMv7 SoCs, with the SigmaStar SSD201 and SSD202D as the
first chips.

Each peripheral has a mode field in CHIPTOP that selects one of a few
sets of pads. The driver has one function per peripheral and one group
per value of its mode field.

No pin controller for these SoCs is in mainline or was posted before.
What the driver reuses:
- the pinctrl core: PINCTRL_PINGROUP(), PINCTRL_PINFUNCTION(),
  pinconf_generic_dt_node_to_map_all() and pinctrl-utils.
- the shape of gpio-msc313: one driver for the family, with the chip
  data as match data. Infinity, Infinity3 and Mercury5, already in
  mainline, can be added as tables.

pinctrl-single (bits mode) does not fit: it derives the pins from the
register bits, but here the bits are mode fields, not pads. The core
could then not see two groups claiming the same pad, gpio-ranges could
not map pads, and the DT would carry register values.

Sources:
- the field positions: the SSD202D datasheet [1], table "CHIPTOP
  Register (Bank = 101E)".
- the pads of each mode: the SigmaStar vendor kernel [2],
  drivers/sstar/gpio/infinity2m/padmux_tables.c. Where it disagrees
  with other tables (PWM3 mode 3), the vendor PWM driver of the same
  tree confirms it.
- the bonded pads: the datasheet pin list. The first 58 pins are the
  pads of gpio-msc313 for the SSD20xD, in the same order. The vendor
  names the UART2 pads GPIO8 and GPIO9.

Tested on a Purple Pi R1 (SSD202D), with uart1 using "uart1_mode1" and
a hog of "uart2_mode2":
- the bootloader leaves all the mode fields at 0.
- the driver sets UART1_MODE to 1 and UART2_MODE to 2 in the same
  register, and debugfs shows the pads owned by the UART and the hog.
- sending 0x00 at a low baud rate, the uart1_tx and uart2_tx pads read
  low about 90% of the time (start bit and 8 data bits low, stop bit
  high), and uart2_rx does not move. With the mode field set back to 0
  the pads no longer follow the UART.

The DT nodes will go to the soc tree once the binding is applied.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m

Angelo Compagnucci (2):
  dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
  pinctrl: Add MStar/SigmaStar pin controller driver

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        |  88 ++
 drivers/pinctrl/Kconfig                       |  11 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-msc313.c              | 810 ++++++++++++++++++
 4 files changed, 910 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 create mode 100644 drivers/pinctrl/pinctrl-msc313.c


base-commit: c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d
-- 
2.53.0

