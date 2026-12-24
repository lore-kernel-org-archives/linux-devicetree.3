Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097609;
	b=TOBF7TP2rGivAMhW0z8wkwEuSp9JtfJvplKD3tljhzBjp2+9gbXowTSsdLYL5ywllIs0
	 0+H99w8tH7uuYPURNZv0jPWkSzAFol+uBAid7usp/mRWckdxBeqgMA4RZ+qr7b//baShj
	 HwuCvL21ex/rA759eVRNHKPmyX4E6UZ+pDWubGN5847u2fepw+NKjAalr4YINT+qK065m
	 5bBEAgL2IqGTcNHPNUMKXRujrWOOTJXQSjiy7eNi06FQ9TMq/nTXWBGBtNnBCAA5SmoIc
	 HxjGtjLz6qciiy1Pt3Qk8YE8VZ+adEoB/oytowLn+q/+i0PZJFXW06Ywmbw4FbP6tnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
	b=mJB93FLFyK/G8FMjC0H4fmmDrrvOMxkyX8fU1vhhOoBBOigfJqYMIlDJe0Xf9cRwBAWI
	 J0GKZvCAlThudcJMMMC0vGjMgg805LUmJd9epjsqlXht6HWU0gALSbzIgVAhWCkKIegEN
	 noGKE2aziSYb1wO/my3e8YO3XJ/Nmz7MiTiMWAH3HC/rQPdZzbK/fU9VgKfNkLZAS1ULw
	 27JOex9Xo6e5kJRqLs9OZFn834+WtLKwqU5BbX/HSTn9Z1TVRDHaeYd41UXQFUxUg3IFy
	 IbIq7beiCkkwIC70rYFrZDHz4FMzLpn5ZZoCbrDOsPBuhyNsovDcMPiu6lkJJkyCPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A72E606A326
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A72E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6041913eec.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097609; x=1798702409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=n7BhNDgWjurh7IF1g7Jf5MpeOaFEUbX/QPG7Xbg+vvmmKnWOROQkw30g7oXVn+6XaN
         sOi2+k2Xvv0BbBkBhIvrH7P+VVMH5FQkoNG2W1oWcFO1C6OtRoeoRA9kb2A/AWeDz2OD
         QEC7DftcZgjxsoCheoDVRXFcOgplO+Dp+4g+usUU88eAwUf0Pveoo9WISx5U6Xnk07Fr
         jQROpffOfflS2vEiLF0yLJfvkloovsqxgpzKhBqKeZnMTOqTnVPBGtt8QPbZVQ77kvV8
         VOlRg8ohgN4gbKLq43ZSMEn45LRt22m4Cn2MEHUDvpabBnLgNUJBztVujvXQE5hHgpK2
         4jzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097609; x=1798702409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=Rcndy+D3gc8BY7q9xx5/YdOf5303Ou2cbvVkiGUnXf4omGCngFqTl0l4h42qSAm5J1
         NWEnvXVPd6jcyrz3+Q+TcI+5BGr8ODwsev39roMGQxjDWWhlsx1ExwCVlHsIdR1ggwA8
         SCyKDrc0I8l5RgF8PIsuLCw+3XrLkwWkSSHZVfJOZsTRg45MTQadnf1q93Wts8ksoJIK
         56sUcWqQxD5xIdhme3widmGmDLFdnFqDlVsRdOLAx/IlRnB7tRhPUe2MrTMlSYd3pIgj
         jWsFjl9v513ApnLj1YsMBfOVuio3DdN3qJC73XsHt9EqWEkPs/Rt+MYnuM6g28ZoV4bu
         MXnw==
X-Forwarded-Encrypted: i=1; AL+hErEDbVUcjrwol8ji9g4ynw30Gkt0dSui13c9uSmYnvzuSfNpIEwiuu18Y4DgJ8n8P2t3SMq1EH37YJe+@vger.kernel.org
X-Gm-Message-State: AB4q+uGXNZ3tr0k1YzEmSOcIsK16vRxURaNerxVPOJBPDx/QCd17xeY0
	1vzHGBeKsZ9p0Va8y4D3bPUx/654se14tA4hbmKWTzaeykrFpVMMAfml
X-Gm-Gg: AZFdTZftV7tWgzoRt7YvK/tHJZc+uDzIZWPYVJ+ot6AzKEAYFkkFI35B0VF6Aa9REpA
	AGdWkFlG5fkrRg4q8CjD8mvdOkokMcoR3vcLZHEPA/IV9PpUsB63Lm2s9yvPZ6aLRwZeCGjN5+F
	avf9Mxe7FZx9h8QuAt8bB8TeJZuZr6y62oNJbzeC6VydZB1qONbZ140gSdcUOENru2YpFcf2hlO
	K4LAKODHyqdzw7m2xPFoAZGrsFm4KJYSnxoq3Yv06qkJIX9kTz+nU5B795YLanaQUcCp03di3X0
	Mw6VC5HR2bHw3iUdyOkIgKYSmGeEZA50Jhq64ZJy7DY7mIxHjvq1LyqXOXj1Z7hTCp93+wuzDxq
	PvFP+H4/7skOSN+AyyvJbVAnbFORZuIVTaFVnll7GGSrCiXYHC0dwP+7rHlbYPeLO5+VfMDGyh5
	4sVaZoU9Naig88WBXz+IO1cvT0iXNWDFsgl6Ub/03HmaNvuLYqXcb9HUFeCRE9bukTDsXUjWdOo
	adjHzE3aFfvAbkVinr0/QcAjldVE92dwWd/G/BSNe1mpUuAox8/eBvsCJuR9y4FPMUVdYloROmg
	lFxDARU8EKxX3ley9yzydcD/QRCPOOEqub/EM/RmthuBtDo1tiqjgNlTB9E2UMe9rYeEmVtiYyQ
	ayX5jdi6j5BZTjYK0TyCbr/495nWywyTpwOsNEsuRCTj4RpEXlbmHko/tl6A0ofKYKw==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr11626542eec.5.1798097608459;
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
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
Subject: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Thu, 24 Dec 2026 15:32:52 +0800
Message-ID: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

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
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 42 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 297 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.53.0

