Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109688;
	b=2RWee68zDmBhPUN8sI9/X+y78AH4F61/ygcROK21kDJIhV52MxJkC1ubVSdw3PLyDY16
	 x+OiE2KEOZ/UvCobr0Y7x/Im4n+c5A9CQzikH9gJzigKYZNOOFArMVjppa7ZQW9W2PjBc
	 LdBKt0Eo12BHqoIq9gNSh46pmXlVrDtxHEgOD/LjvR92T0kXKt63cmxflYHtzRyLEP25D
	 FTFXTMZDpsm1Tg5fZAfuqJhQWfbl4VDz9qIn2zLSBDH9TDJS0M30L2s6Yap1KMB9edjzS
	 qKwoFlxYdzFp5x/ED+OqloED/wEWi/m8BgiXCcCtqUYjqL2ePe+YcXzEBqvbBD1gLtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109688;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
	b=chGzYhKo+h+LzhgSOnPNT6KZ80owj7V89YPmjWlY/8OmNSIgE56lpPEv68uvyLM8e+TZ
	 Nhrxe7NXnRo4/HN6Cr9ShQX2JjVZfbBUBGCKtKVr+apASRtns+p0Coo0/uXapEQU0iVqW
	 u4GmqQ8xjZrQGc4xV6KIXD0ghqxDu8HEqv3Vc7R0VXqCl8ZnsR1v2EmVvU/cpZ8UDE6AS
	 jRKxklRhhdrj6YuGlYu4ZMmiH3aJtNG900hMF1Yjwuajkg94D+6wSYfOAXrvjioSZrtZH
	 xrrACrHJpXI0xKuBuK+EQY9FzNJoLbZKV/rv46iKA4t7kchhgIPRHdA8IItEO8UYyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E15E606A68E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E15E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d86f5328so76186807b3.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:21:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109682; x=1796714482;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
        b=BLdGZ4zZgwWmWV0MLU1YcDuM1SDCAhOk/jZNmaYPyWRIVoe2hVB3YH9MyTHs665pd+
         cE9dBzY/SioNs6ZmodX1xN3Innwe01Tj7ERZV7h5VyjndUd9EGtxcSBJr/3pPUYHpTpX
         2ywycE2LMrx47XY2uztU3Km4iqTyO453FMdjr+telHtF56WQTe8og+XQOl8Y3grfSWJn
         pjF0SkiisColdlKmk4nuQ0jhrYCVp+LQXA2Emmg59sDekMsWvyBIBU7mhY5FpLWrCUVy
         BBlF0qqPUjRBdRQn5G1QnME/Ep0dTJ0CKSnJ0k4HqmRpEt6BAd+tVYgtBh4LxXSh74A8
         SC0Q==
X-Forwarded-Encrypted: i=1; AL+hErFf0CA60FnEO2tSgRO0RmgTOGsQ21uNreXffiVjsN87vXOcvEV8tCw+3BFS6GVX574kAbtEooVbKgqK@vger.kernel.org
X-Gm-Message-State: APuU4Z/TKtOAgglaYaXBd0eYtE1aJKcckz+8cTmF1OiJFvzCuQeKMvQm
	oVZexCGgVeavGcmSCj/8mV5K+mW5QIPdYKCaYsbuuFc3bWFErOpqWiea
X-Gm-Gg: AZFdTZc8STtGWDHsFQRTy7eqexc+J9EOBj4/aF4HfkvWGBxLAPCDjElE1amPUlQDYkm
	40onKuS7XhE6wUDyOWc79KRJGQtS5BoujcWmjSYFYpE5GSxi8yIuo4pTmI20uZgkHQ6M7Hauvsv
	52bFT/zB+Ky1TzeAbWUFLMl7AjK+CobAiVyz02H0q8GOnnMsDW9foZ6wKwsKq2BAAPrkFgJwFFi
	P9qY5yvYlGdAZox5SNKr9RAcWLQAjbA7JZb4vBkbL5DMv2KvUl7JvEs/0qdtlQ+RVsqYP7yRQiF
	IrSzAVcuhPtcU6RqKrwIDfHFqb9nh/KGm2yrYnCxVp+pKSix8kxahoLYKyE/zfBunuiemDgsd4+
	qsyPjhmlKam4aRSv9Vdx/8KXQe89HA4Kqj0R5VQkeLuE6OOXz+gov+O/PjVouqMOszzGPUdNxJm
	CWLTpOemi6qCe5VvWmT455DMdFg0OjVisBfOKs4iMQDzIHJSEVJ8G5z5E7q8EU2d+sAZdplalma
	F9Nb6b9YgObh46dh6SthIZAVoJ51DVU+uFwOy1NEBLKVnalBx2cEP3FtuIlQOl5pLE/L059+HDo
	+btTHUsj2Q1JVkQGYxs3DFCURH/AX/58L7HnptM3WgZCPZeDNgxtYv/SR4phAvD3Gw1bVWTDmX3
	vtvDBb1fUu3puyBeoyGyUoBs9EgqsiYH8KH7TofxPUMbTgO3eZAsjeScVS2NL/rfLPUD68SmxKU
	gZpGyVsJRu3El7QRwFNzNNw2A=
X-Received: by 2002:a05:690c:6d87:b0:88f:ccf7:25d9 with SMTP id 00721157ae682-8b520504b49mr194480457b3.60.1796109682090;
        Mon, 30 Nov 2026 23:21:22 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:21:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Tue, 01 Dec 2026 02:21:16 -0500
Message-Id: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMwQ6CMBAFf4W8s5t0SSTWXzEeYFlglVTSomII/
 27F42QysyJpNE04FyuivizZI2TgQwEZ6tArWZsZpSsrZq5I2TlH0/AZLdzJt0cR8aem7jxyM0X
 tbNl/F9h7pKDLjOvfpGdzU5l/O2zbF7/KnS97AAAA
X-Change-ID: 20261116-e1000-phylink-9d5ccc98baf9
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII interface
and its own MDIO controller. e1000 only handles a PHY it drives itself,
so a MAC wired straight to a switch port fails to probe, and a PHY on the
bus never gets its own driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 attaches a PHY
on the MAC's MDIO bus through phylink, and patch 4 disables EEE, which
the MAC cannot do. Without these properties nothing changes at run time;
E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). Both also ran with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP, without
warnings. Suspend/resume and PCI error recovery were not tested; with
Wake-on-LAN enabled only by the EEPROM default, phylink does not keep
the link up across suspend.

---
Joseph Telaak (4):
      dt-bindings: net: add the Intel CE4100 GbE
      e1000: use phylink for a CE4100 fixed link
      e1000: attach a CE4100 PHY through phylink
      e1000: disable EEE on a CE4100 PHY under phylink

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  90 ++++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |   8 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 +++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 135 ++++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   7 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 325 ++++++++++++++++++++-
 8 files changed, 591 insertions(+), 12 deletions(-)
---
base-commit: eacacbbea61ffb13e053f9dca732f007b924ef8a
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

