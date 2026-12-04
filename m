Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397061;
	b=QYgCvQZpllx9onw7GL0C6Jf8znGMmw6Q+Vl88TO2pOmZpfP8VvS03HHDEqBynULITR2u
	 VXA7F/mLftT2eMEDFbyybxmBmxEog/+AWI6469fiOPEzC2mt8Jaq3jzE0fKhXa8FgdQyU
	 NAPCZw67YrCVwFcmyfo3XhnOXXks2oyT7Y4EYzKvv40EMVHW+WaWebibBUrioFVKWjwnp
	 yiMzlqHvqX8IPe/5aOdzaN2pHlJlx4XdMYoNFLtYQhqai+/GoRukxGjLczS+0x0scEY4M
	 Yvpk4LMLqMlglwW0nObe1HlohnNCO4WAuCHVtZGQM/zwuESc6TnRNpatjd868XIRcgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
	b=W9zh1dzbioi9KrFZ8vxBYA4rDrxeorcnHUWpqDFRYj4AztQTDc5wIxy35WxWqRlZlCnI
	 JIqNwrGSHeZbQ2L7NRhFoCYpwQDW+3qOgDarXUptqZXWN7gW+x6ziTMLfycv97ryZxYyu
	 8Lcl9Ly7cr/YlQNVJbTqdJq5v43fKUGSyxoejMOBp5FfOwWT4mkK9/sggQKkn0k7YrTD9
	 oGkoxGl4O7nKho6MbPo6Km2H7iG7Aq8e0dPAh2aBhTqhXbp8i18dFSF66o/MhowEXk+hB
	 fdytTRnOprBy646yE40cDPSL9n0uokXnjSPBYeEBvCgyM2eD5Je2oXRQ+aIfN8QHAag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkkMr2W6;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFCC606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFCC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkkMr2W6
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5198302d38so176629766b.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397059; x=1797001859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
        b=DkkMr2W6uXRQ4exzYIkFCvRIeXfo+ikoY3/WFZC7tJOCbcLRSIfeYa3Qx3jAYmwuEq
         DKyfdDtdkfZsqzbACBSYeOO/ZfafWhSmW8t1maCv87EOniBq5/K9JoxI7bZthYUMk1qc
         Zwg3GDQB5q2+Yk2doh15np/ECifElzuZdIqvESGfFOMUDLNjyiiFWDtUussBhcJED2Rk
         lYYHMgYG4pO92ppW7hNVLY1asc8cTI0QVnpOdKylOoKpQBsempJSMRBZU0JtQkb0jDBm
         7nApwdMIp36732qW8BnKIqsAJKkC4zJQt+fQ5Gl3NHZ18BBVAi4HKFVphl5UanmHq05C
         2cWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397059; x=1797001859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
        b=D7lSZ1Z/GvI9jBVtET1ytRsYMIGwjo3CBPjxvA8r+VdTCSnOQ3h2hSfQ7d/p8I3ywx
         wIvR8ZG3JG4PXzj3N9k02XUbKoc6vwKtVTtvLPghGxx4Aid/rApaBtMs6GvNhJ3yVEPG
         f0MTk8nejOFt2vHRe2Qnm4oVLAXnovHsK6jw5/WbFfHjkhFMVBuuGXJWCP/O1xPi0y93
         D+BBPqy9mKWsqQWfEWhruTovd7KtZxWNVissw8cWcCT7aqN3oivsuf4nBkF0X/iDVHOZ
         3ID6uTVVsChUUbHnu1iNFt1IkCQf/FT9GHC+m9ZLVAsLR7RJm6ktozP3BdVtp7PYtXtV
         SfNg==
X-Forwarded-Encrypted: i=1; AL+hErHNOLAkxYgf5B1TiGROiE7U5PtpBvRZ5sPggnbQ1HmAfYSO6EwBe8YsMjJcE/x+e9KC78cu2Qeg7UXI@vger.kernel.org
X-Gm-Message-State: APuU4Z++KG9KuI6QLri0GUZaqPLpnZNZjqNRoP0LmlFAxTbKEXVSQlsk
	CvKgrX0Ydwcy7+Mm3OILcuGDWDAzSCdgNQoUTdSAzPoUA/crKCSnYlSs
X-Gm-Gg: AZFdTZdhwLAQgdVqHon3G/xf29WrVT3z3q72j/FPotS8KPNkOd6Dg+rnJXvSvWP2tpD
	FnbPPNUXupgtSCZfNqlvyAliako3ZPEjulg+MAdbwgVwCJptb1/EcyQuHIvqU4k1DIru2aVfMny
	KtxprZ1nPX34dVIAHv/wlYdOOrAnpU+vuPaRQMRht9X7C7BLYATNNEGzbQK3NWvVspIR9aAx1Fa
	njpyfiIhHu3ZK+XyG5qzzcxyCAbSPtBhrAPiVo4VTiWoyDz1BqoWA5iVgV+874EC3EXDIELWCYr
	3C6bK1yJE4FfJNtjlkhGLLn9Qbfab9rDZ5H9okDCoPahKsqZk7RYpi76IyXrvB47luVdxJKNlQt
	dYdsD3eOYijfYXCcPjdT5xdh0W0q543pHHKYOw2RzxGF6JJEKwAGz/uHwVsQeJuF2rY3e+LEG+3
	ihD/WvqMs3sL6wjEUiNmRLGVeJXylU8qOgZV67E3o+Ot0HfW5gr2A84HMNq3Z0AByf2wRs0RN4P
	zYmT2tvqKbOglX+CIT47J90kv2Mt0ytg0JToI96uuCYU6DGHIQxuqu6i5LaGJuFKZ2MtbUkUOBK
	XiTZ5T/+i/MhESI6UA2eAEK4pdE=
X-Received: by 2002:a17:906:ecad:b0:c52:76ab:1f26 with SMTP id a640c23a62f3a-c5276ab35a1mr20686266b.21.1796397058895;
        Fri, 04 Dec 2026 07:10:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7050sm130371366b.38.2026.12.04.07.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:10:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 0/6] ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:46 +0100
Message-ID: <20261204151052.393800-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family).

The stock CFE has no PSCI. It parks the secondary cores and releases
them through the GPIO GeneralPurpose register, so there is a new
enable-method "brcm,bca-smp" (same name as in the Broadcom DTS).

Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only) and the WAN
port. LAN (BCM53134 switch) and WiFi are not done yet.

Patch 4 uses brcm,bcm47622-systemport from the series
"Add Broadcom BCMBCA SYSTEMPORT driver" sent to netdev.
20261204143652.386911-1-wafgo01@gmail.com

Questions:
- Is "brcm,bca-smp" fine, or should it be SoC specific?

Wadim Mueller (6):
  dt-bindings: arm: cpus: Add brcm,bca-smp enable-method
  ARM: bcm: Add brcm,bca-smp enable-method
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 .../devicetree/bindings/arm/cpus.yaml         |   1 +
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   1 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  37 ++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 124 ++++++++++++++++++
 arch/arm/mach-bcm/Makefile                    |   1 +
 arch/arm/mach-bcm/headsmp-bcmbca.S            |  36 +++++
 arch/arm/mach-bcm/platsmp-bcmbca.c            |  79 +++++++++++
 9 files changed, 281 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
 create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
 create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 515c03e1389da18d7b6c7fd771358b06c88f58af
prerequisite-patch-id: eda30458b90e0f926a5e6b535feffd678d7136e0
-- 
2.56.1

