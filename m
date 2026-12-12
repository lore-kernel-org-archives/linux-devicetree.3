Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079998;
	b=dqHZARfd8uUZ+eVncHe+2MvsQL4wjWdCDr9UclqozbCaXd47SmDDdNJLezHkCKodfQUy
	 7NPP6xdj2+ih3B17++Zo+iERMsCSlXDj6KwKuAZ4r6LONhOCKCmItRG8ZOWpZqalN7KNz
	 oQ8ZD3KfHMrHAZpDq1O3WFW3xNlmhO+BTgkmMlaVc65u0CRxA38tb8k8Le0OpG+F/xaKj
	 7uQhVOkQ8IHCJ7gzOXFzsg47yItN5EMyyizzh4AaLlCriReVauRhPqoTjL6oq55KCQJqa
	 RyPe2sKLMKE/QQ0BdJ3w9nd/SjI/YMO43yLIemeqieIFebSaQJ0JN/GstvDqjpZnSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
	b=luWoXBMM5+obayRy/fcVHy03/SUsaGMk/8KStT22T1TlJBIleaFdnql/oGe6L5KIA/1O
	 tBKgrbJcA6vTaN1lxJMoDRaA9zbXk6bIG6doXgU8f/W0N2/3OPXh4Jf/Qq4qIwZEPVHI9
	 irWaKJsjiSIkqqRNneHlMexcIRRgcqM9pEXthFyi6lxAxSvkXZ5zNFrXpyDOnm2TKpU4m
	 IeWcqM7hDf4609hIHuaN4J5uZ5Ge6mLIGZ5OHcWJros8qSYLW1FTZLM+08hzgQsFRDZRj
	 lh9MJeJ+mZc+TfzkuaCwRd/31h1OVVB0Od3upYJxOJi1RBv7Y/GDHrUBHLdXETMWq5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aalXMe4X;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85594606A32D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85594606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aalXMe4X
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2027883a12.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079997; x=1797684797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
        b=aalXMe4Xi6WbumyVhPOM6UFeKOy1pgd3AIGizsuNDNbpsyPC79elGzNYOymKmyQdOv
         gFCyiVvadHYNzfd21UzF8vRRTnz3kwHUgMaDl4KjJVas+BycavVrpZHpS/mtzYv74izY
         QyVEw4FSDaRWLgQbYe6sBtMumzn3hryyHN+hSCN4KzB0s88D2jnliELqNjrxZXddSTDz
         Uwia9OhCjN72IJyZBR9dt0KJLBdDxqd6VuWznrcsWYGQ+OyPu+eHDF0GMErY4bPzTw17
         ErqitFiWYoSTTPCUW+72Rmi9ScOQuf4IRKModrJqXRbVSgMzUU9cjGmnkUh1/DbcdsEE
         dJhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079997; x=1797684797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
        b=FaFyY/94kSHRsBPeyFslnUdEp0bA3Ti0u21wvqOCjGJVuXHBNrESlux4pP2eDk60Zv
         pg69cxea+SWK8HkkpQcCYxqKnbrqSTaWyHSGLL4ARJ6F5LgCpPA0ReMm75FqCh8Hxnam
         crE5vd9Uv/oCcat2CC7LhKd3a9Wx9NRBsBaATkM2eF/dCoZc4eJUm/gtRwaOrOSgm2qa
         0pe+b2WJs82Ot3SP+/EZgoRnD33mhCmXTNtqbpl1gznd1x4TSF/Js/OlfwL3sk8qvJwE
         7duDl4xAvCbLAA/ih1jDzOBMkaZj94up5lQVT4qRk9PCXqHQj7edchzxdZhkqZf7B1au
         EAbw==
X-Forwarded-Encrypted: i=1; AL+hErHFRmWBs66qPsmpvcDfTfNQhBxlxrKxz1FboaDD/zmCnodHGQPNVxdHfOOOVes/Ymav+zMMttgSJrs5@vger.kernel.org
X-Gm-Message-State: AB4q+uFnL0uVMBcVMtGVd84z2zKrI1gLflonUxoyk+HQWKNYBAl8y9mL
	fvKO1EdxBuMvpyYulnr+3c1uC0bEu6Sd94icXoZ+CngJAFmG4ncCHqQE
X-Gm-Gg: AZFdTZeR+4ENjsxl3EnPjBDQ4UZIwsDG4RsL6t/b9a/w/t5EXMf0075J5gshQGkZXKT
	lj/M//n0BrQ79ie+F7q/8oSqTSudTdUFdaejSvwMqtBrC4M8LvS/pje7w08bVRH2EqPULTqc1a8
	FPuxeOa2+anf7A6JcRBIexgJHxW3X1aWhOIc3iSxEiD1ACa1qDX4q5XmTPpvjZP4FuTIujGd516
	HTmlSbtfmO4RuW+Rw30P+OJ2r2jZVSBVr2iE24PfSxx9aANOokiyMTKHXTg6EQNAf2zXRDUwkRI
	WgUnGmqPBGOtXZ0iZOZc4Ez6QOidTQJZvObCdsyH86cB4avCN6kWQzzB30vRSfx+wD7KGd1/W5q
	SdVDkubA81Pf8KlvhO+FIyNeCP90a04Ce0nmMSsRlpUGhKou9LdQF7h8EJ2eQ6dFzPUYgb/kHPx
	XYkXNbli7CKTLNgADQuzZPxpoHO58fNezID3zF5odGfAv1fKpS1EVe7j0EifayvXU6lz6GNwmD8
	UUSugodKXrGZyTr/YT1hGlL/ZyAHUhTuxRV7E8X+CugmmhkkU7GvkQ9si3UXGt8OkaS064cWB7h
	5u3S8IAKnl7OhV/M5WoYn2ojc6K/ztfkJUjRv4x5DUgerGs=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr704396a12.2.1797079996825;
        Sat, 12 Dec 2026 04:53:16 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40dffd12csm91793a12.27.2026.12.12.04.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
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
Subject: [PATCH v4 0/3] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:08 +0100
Message-ID: <20261212125311.1494299-1-wafgo01@gmail.com>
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
family), based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], it is applied in the watchdog tree.
I tested with it. The WAN port works with my netdev series, its node
comes later.

Changes since v3:
- bindings: add RT-AX56U to the BCM47622 entry, no own BCM6755 entry
  (William). Board compatible is now "asus,rt-ax56u", "brcm,bcm6755",
  "brcm,bcmbca". Dropped Conor's Ack on this patch because of this.
- dtsi: the watchdog is its own node at 0x480 like on the other BCMBCA
  SoCs, not a child of a TWD node (Linus, William). So the brcm,twd
  binding patch is dropped, the series has 3 patches now.
- dts: reserve the PMC firmware memory, CFE loads and starts it there
- dts: add author line

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v3: https://lore.kernel.org/all/20261209080629.24676-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (3):
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   5 +-
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  13 ++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 4 files changed, 168 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1

