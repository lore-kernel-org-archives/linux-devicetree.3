Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898679;
	b=QOIVvnB+CE1DuB9ZH41XxYylSQDGJ4bImeokbudR785r9UTSZJjZYOdBHFgu9+tO4KAL
	 1jvUifJPFwkIqW3y14rco8YFaa8btfG+VUQG6fKzXtxGwD1o5QLDDRnCuK1ipJs5MhhU2
	 9ftRPqTOk5+vKunGkDKNXCblnJCQTwdb5ej872tz0rJhCb+WnImIiEni2VnJSOx7AnE18
	 pLeL/orw1eW1tRVjPFzG8hFVlb4PXgxq74epqiXEF9GFV3EztYCAYmYmG6UzRZ4Q9El6m
	 OXvSK3jF7FmECNp+LyiiGfX3iGHU7cdfno7xrd0WCB/3n8wu+gc5WaDmT4+hkCCLesQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
	b=ThgqgnfqIyCtBrB4rYhM6MZlocgN63izfFwBsLFtzTErKHvjRMYLjs68hvtaWhcRWmI8
	 JOofGL71najmV//7f+JDaLZBEP7vHKl56CQiUXHsO3IBFWEnQbdOIRB/qKZGyZBxOWAxb
	 qCkVAgxB3nYphlfJzsMKZE/Qg7BWc1/UgZoL2lTEUZC7SLnPZxykNefmT7UPUsbiRA2pk
	 Pfxt12usTQWa20gRg81zg1pTyiDbfOcjg0f/2+p3L/R1xier02Kk3f1msx50tpXZB0+Bv
	 DpdfLA5HPTZWqn8KYiU4erjstBFEbwiNXXT0rHDpLRFFFNVjPde3o6xyebDIDLb68KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLREzWBH;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA7D606A683
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA7D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLREzWBH
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f8c4dee3ceso5679535ad.2
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898678; x=1799503478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=OLREzWBHYRPMCGL2g9ROi6FZtYbYHiAdFxvVm2LVvCm+ol0oZBG7m2tLeiVBFH9cBd
         b62y4yu7qTYb4FahMkO+7f4MgIibVU2jE0lH/SOjjUKzFZGjeKWl8jSt3+WKKAt+bDt2
         bd5/ICYot8Zbf6zqRFfjwZCAAUD26h/rKcaKa0d436Au3HjwsIFNelfSdnebiU84Q3Xg
         Ss/Y2oxYjAcS/fcu+WVq85vKNxC/1cppahcitrxdpf5AY3m5preq7Q41vy+llA35X3OF
         9DFQ4XG4dXFl9zyp7PFT5GKKSNKK4dJCmmDj0Ipng4sqVRBBgrUC8P7B+oY8BreHU0mJ
         Y7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898678; x=1799503478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=zaI1GTumyDWoUsF1O90nNxUPigg084b8c8VGQklmlw3dcp7YEkgOpB2+013jdUZI+f
         0xzsT3PlGWM4LLXUh/koDWfwbNsk3vGj9dtqhOkUS4mDIcg/QqGpTmHTtr0vuNLYTUGH
         XXkUAge4dOITy0R44KaSGdABaXrc9cSGYLhGQIe5nHH0rav4qpzQb1tMLI9BE3eYGuWT
         LVw3e+B7G4LyFAhEtLQBC9wdJGsYm+XesVTWJNSEEGMPcInTen7WzFGR00ZyqYra9QN8
         vmmJ1SMTf/TH30T6Vsa1KW9F4hvP3tY4NTNWcepckiOc3x0xWNBtOUwJJiiOBjujLCPy
         7U9g==
X-Forwarded-Encrypted: i=1; AL+hErF54wIwRyi6mlsVp6zVB2DlykPlNNpny5GKIf9hKHTsenIexmOHfPpnitRIPzrY/crUb+mnqN0ZO6bY@vger.kernel.org
X-Gm-Message-State: AB4q+uHcP+3i5tF58UJt95hceD4w4zWjGhFshCDTa02FznE48SbDShkW
	JeDO3KNzAfxGrd9IYU4BwUS1niIGvw0lBZC8vCh/amwkN6yS5WQUq9fv
X-Gm-Gg: AZFdTZfwe3qknCK63VtRMppT05I2URYVFc4bJNysOmacLlLsFWdbOmrAIqJzv1G0fax
	Rtm+FpOXGSaAHjBKMs4QO8q0P1IxZK5bQHOfTJ69GpLKW2WULGq6oa2dLzCviS4gMbn+5qn/sQ6
	LS8tVyQnUjrutpoeO04Vfzsx7Xpc9bA0lDqhQ9S0tWPqs2jRNmWB+TeK+qWz3gXjuoOAWXebXpH
	5jIXGWpr44aeoCgU+44JLrZz/E7FF7cqCEyP+t+fyWXzmXlwbigrNUv2R1RFfievTgxSRsMAX/o
	F0xUP+x+gMNXvLt9BqbvMbUIEBjMeXqj+VJvPkNEx6lh7z27ev1EJ1jUXlV+GEObFuygok2NdV1
	kHuBhexWJr/G0j+/76jSvFxj9vSHC2b7i0P0GRQkaPSfIGM0lSH3Obe5ZymRUOfilnXkssov7rZ
	ToVaJTbFKDf+JSyy21JAnxh9AcnE9MaYWHvNdsYJ4u4rmTQgTpYLpC5DuofuQmDJO9Tr8CX8QPT
	70pJwDOWRYAhj0ALDUdQtTx+YjzA4VIplk7HSwHGDIjmEEwW+z1CoySHKfzIIIZCl+BuVZhe8PO
	sDEoBjGCljQ4idOeu+7Pz6Vwmi0fwDfP2adkoY+Bk6tW6VFRjEOSgDFSsGaInjlMI6KwLvndz+l
	c8fiakZzFG+KUjk7lvk/SS4psYW6tMahd6Rgoiiy4z35jhwdP
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f77210b946mr260972935ad.3.1798898678004;
        Sat, 02 Jan 2027 06:04:38 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:04:37 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Sat,  2 Jan 2027 22:03:55 +0800
Message-ID: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Changes in v2:
- pmdomain: use designated initializers for the BCM47622 power block
  (Florian)
- Collect tags from Rob and Florian
- Link to v1: https://lore.kernel.org/r/20261224073316.285601-1-hjf3108@gmail.com

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 44 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 299 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.98.0

