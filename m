Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158724;
	b=L4cGxNx21rGjJb4ymha+xyxA/hX6C3/ht3HY6zCjMwtvK6bjFXN0hPeYj0TRywTr228E
	 Xs1E5waQBvdjQAhkspsU+OZR2c+lh71WEefc32+/SzMKAMtld0fMo3zpP5t+lvrwsi58q
	 wuELvNGpDl9E5G8JKzRFBf7zNi5yJcwfgOO5HYtmjaybRGHLSJ+/N3oWg5parnpf6Wyus
	 fLpqJ60JXhwzmyybshIUTeWLeFxmXOMCXB0nCEJCiFQOS+L89HK0m5SiWltGNRWtS+1jc
	 N+VsA9HL9W5KCxInmPoD6lsZqGwAnfKpibj4kSduvva0gB07e01AazNVGx28bbWn2RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
	b=VGhBLU2Vsfl5+ron8S4/hcxD0pf9u5ZcEVQP58TANzURk7OcSoLPmOPvQ1A/2Zji+mEa
	 h47A+KNhDk9dJbFNrt+jtBh235ZmjGFZgRoF9cgpW2zpZW6rCRr3cipKDUWhBvqdG7vUA
	 NX5Le/2h0IvgT5zpK3SxyPU1D7Jhj9Dj4bvJvVz+CGfxqRJF52A5XJgLwsz4/dxm4C4KV
	 /NC/Zknp1RHkimFPFWd0crO1PDTDzIzd0JFH2E8bvoHzWP/E1rtbIYym41uzLn7wWoQv2
	 3MH1Oa55yON7iFRR/q8cwfYXr/E9+PJMBrXiKaZMRIBVLzCOHB3IUll8+a5XKVZ4+FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVVLVfwb;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1D5606A32C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVVLVfwb
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c521de65d01so388501466b.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158722; x=1797763522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
        b=GVVLVfwb5lN+ttpnpGYjyc3Kr+2gvzLvW9I2rK+B8y5HYh5k8pBATqkB+qoSU5zF/c
         Gy+jXki32moNGUvQY69d3Ve2MgCqQxLhYYioF6Rp0qeRLvD1wrH69ShNv5mfRUvHgCfm
         rrTbdcIhDzOYXC0RW5cvmVzLRlYqG6WKbKAn+t8KSIi2o2bPUuQX02WI3Ah7+/LJta+E
         f35sdhmarhxbGP5zLTU7WZ9CbbuqhWEigV3kWjE59unmzoSkosquN4Fs3JfYRJOsUfs1
         TXc4m88SlYXa78wJY1gsz8XbbNI4qmfAt6zSheBmCoB8TdzlNchB8z92GgRP8NuU/aHj
         zcKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158722; x=1797763522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
        b=CvxEHxbJn2V/YHmc9c2Oh8iPRIw8u/TFTWO3JSQrUj/gu4Fzkb9HQBa0wBopT6lQwE
         /C2RtERftIB0lZr+vYOI5nGGwN0RLYHkmRaojiW/KU6ILe1F53Gbb3DFBxaJI66K9lTp
         7UYvvBe0Qt9G6QK57fYcHYnKg9NNxwRUHALz/uklDi/ZITtcBQVVI0skPQqcTUmKn6RR
         TMU1sbqJmS1ekOqddpeNSmcpHV65c59mS2Q+e9afvZw+lc+nesQl2cRjjYjG8sx/pljf
         2RMo7Q63EtPY1Eje/CzU472q6ljfr+N0UulizKNo+03OX2pcs5hHKtioDoEv6+zI2FHY
         nhhA==
X-Forwarded-Encrypted: i=1; AL+hErFENjAM/1FH5gkXMFWh4m2ym1gJ3lk4qF9vrRU72sdaG58+rjA5jBrIeSuM9pxMUfePkiLScaLVcBAk@vger.kernel.org
X-Gm-Message-State: AB4q+uGQb4ourx+CikLTu3jyqP4AJwEv9g0Fe7lb4DveW4fgy0iad3eG
	zKaICWg7RFdH73JM7qjzbRlrIYYWfyV3XKFle4rsnsSNpMYWf/8aMgyA
X-Gm-Gg: AZFdTZd5aSsv8wLDLsti7IZYAZbiebReWpxcARwViKKfBVYK2aOIPuUK2I9AQFwlEss
	OBj3GioH10guuxs8bILRr4vESeN+04aAf2l/IgEtMdVJRBzSlL3zRNgotvld7mJ/2TovL6YJjmR
	EXf1cZ28TBSlGqnpY8o2h6uIa/cjqgIQmJ9Is9SDWvhDq1rsHp8ALChNQ3VrbcmztFH3xMhwide
	V4Uv+zs099Pnpc8BQ1oGOsHZOmtlus47GmCGqDDzHnRWHGO7AgrXnn11iZw6d9zedjytcgg8ksu
	jNORHOj9kO8zGyIntScmwQlsINEkSYd2xNyLXkcIzG7FOZIxInQLP3FeLuZ/oWSX36VAs7a/KrA
	GJhrkq03eP/sI0lx8ZDqVNc7rA4IoNGnfRniZJH8s5RGsRav5mh7ZhzQKuHxQFDCH6e3rvMH0uX
	iBZEiBiyMozK664Ch6u4WPul9fcLVyZcv5cumEivk5jsnmTT3NSTp6dOZM6eIjrn+azuY/A8eQ6
	5XrQCrnlt7cWXVGEqB9qVM0VuGUqTRVHHWClZ6+WO62lddCEu2D7X3ru8B/Y/o5sJtoiKxK54DK
	xIi84FVwejxGGxwSFSSP/wknHw==
X-Received: by 2002:a17:907:e8d:b0:c55:88f8:755 with SMTP id a640c23a62f3a-c55eddffb48mr241724166b.42.1797158721888;
        Sun, 13 Dec 2026 02:45:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm56115666b.52.2026.12.13.02.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:45:21 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v4 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun, 13 Dec 2026 11:45:13 +0100
Message-ID: <20261213104515.2030408-1-wafgo01@gmail.com>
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

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
(BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
engine is different, so it is a new driver.

Tested on RT-AX56U WAN port: iperf3 TCP 940 Mbit/s both directions,
ping up to 1500 bytes, MTU change, link down/up. With my local LAN
patches I also tested routing and NAT between WAN and LAN at about 1G
line rate.

Changes since v3:
- stop: if the DMA does not stop, do not free the rings (leak them)
- stop: disable TX queue again after TX NAPI is off, stop it before
  register_netdev()
- RX: read RDMA_PINDEX with readl() for ordering, reset the descriptor
  status when the old buffer is reused
- UniMAC reset: do not keep an old SW_RESET bit, read back before the
  delay, same for the TOPCTRL flush
- stats: use u64_stats_t
- Kconfig: fix the name of the SYSTEMPORT driver in the help text
- all from Sashiko; add Conor's Ack on 1/2

Changes since v2:
- RX: do not drop frames with RSB byte 0x0e bit 0 set. It is not an
  error bit, v2 dropped all TCP frames (ping still worked)
- probe: stop the DMA left running by CFE after a network boot
- RX/TX NAPI: ack the interrupt before the last ring check (Sashiko)
- TX: fix tx_cons ordering with smp_store_release/load_acquire, drop
  too long skbs, try_stop on a full ring (Sashiko)
- lock UMAC_CMD read-modify-write (Sashiko)
- set max_mtu, RSB and frame must fit into one RX buffer
- name the IRQs <ifname>-rx/-tx
- binding: describe the interrupt router, drop the mdio node from the
  example, BCM6755 uses the BCM47622 compatible (Conor Dooley)

v3: https://lore.kernel.org/all/20261209080642.24787-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 +
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1212 +++++++++++++++++
 5 files changed, 1308 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1

