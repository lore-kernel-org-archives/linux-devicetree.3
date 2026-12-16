Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457215;
	b=0+iI39sonWC21dffRImIjFgHbYt46AM/RMl5qkOw46Dd3bEl/OsDWY/fuELc97HFYC5A
	 q9pLiXFVK06r9Vuc8tz55qEaTwyFj/3dhVrwTYhPvYpMnLHeg1S4iXnYoeOGFydAzWwiz
	 V1DLTPxJPzxjiXNHi4sOUszcevDS1Lt1Tafnci5QerorVuks0KgxHa4MYxp4KOnLP7Uwh
	 l9qsNsOn5OJAj/rty9oiPEaz5GtT6EYNpJ3FXjd2ZnZT8pxEsFm0kcax5YiCaPHm+ZgJ0
	 owPq04WJE36YXmv8VtPPcPAb5WDyTiD6io0Wl7aVlkbi7SFRj006cHib739+qB1ZZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
	b=ap2MtRkZL8lIxvtJ6jOhOQcIuOjEDaGRF3S3SF0WoXtI8lyQUMR/e2O9OQ3ThFFiSJOu
	 S5fWMLDohd3r/dL6HXTXqsfjNtwa0AB9n29UQvDJcU0N69Hd6CdMEYXXpaR0RCuMXkAAx
	 ArBmZZQi6VHa1I7CcRI/W9lJIAiKt/Ua+k90ZLxLB3EJ90TzNlofnpMVQ56X3KNh5vBxD
	 Zzdu4r+fC4LtYq9dIeOfgbDCeyU5REb7Yywk36XDy0hT2hexu7RPZFvIy/ewlhz3s7hrD
	 rVkBDGQ5Ds5ad6bfJmoDjys4ULi7AxxoesxpCrHf3ItaEkVoZUWqezNeM7q5tt9qUIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsTKkD0x;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5EE606A68B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5EE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsTKkD0x
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c567956a12fso20053566b.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457213; x=1798062013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
        b=NsTKkD0xatBsvQhPyYMiCVJs2uvopEg6InMn+XGjDQ3eVt8QKKIUFfBv9Jm+kogGL+
         5AvXHlKyy5r8Df++wqhBiriHIopuTVEMEAfA3h7QH1JxkWYah1SxUfP+O5HSujUWxrcl
         ofGOZbPvWtePO/W5SOSDeX7kACC0o3Q/kmgMJtbgrtWZwGQ0obSvQDT6wAWrPcpCKofH
         hHz8Pnt3UX/Ya9on6ISaP2dPR+WpbvAMVo/IVWwtZvDaq0DTxQ9F5FeBiYagvucxQ6hE
         NxoPYOkE8MtCA8fjtUcw7/czu4SQIjMGWFBpcbgMQzqBxEnptai4GLKsNgFvtRbOiksQ
         E+xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457213; x=1798062013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
        b=PGRgKBnH8zifULPl77iozcqcn55GLNM74qAH+TgBCrdZTVJ1T5S60tgKhONf15eZUc
         IElTQzp4UC9a9+dDBvGnmNva8B0OeAU7W2tB5I3C2zroVBoiXFO94I/ei4qLlqE4lNcT
         vcre8yUcDrk7MK0TynQ9DgR6cFZYvbq9Esl8PQP6EfNIiCkuSHiEbP4pvPfOREOX7cES
         NuBtZMIytpqM1YCYRhukRVxbk2q7oqXTEjpm8BE2AfDVdz0kzeFCPSWyHEbFKGPjzfhY
         g2H70yG1hp7wHfJKH2oV6VHR+K43/N0X7FVJmWnZdqRTwjOsVGEl+bh/sRjGoOmtx3bQ
         6Z8Q==
X-Forwarded-Encrypted: i=1; AL+hErGcqK/adhAKLRLyESMetbU50Y1/PDaXJBJYnTZQNL6u0NCaNDb7Pxazoz5jx05XpbJFJ8hCMJvxcGiX@vger.kernel.org
X-Gm-Message-State: AB4q+uFz2L6R+8mKuAM5EDSVxrDnqDmIuXx0qa0UQrWfiXCdqEaCerQX
	S8w6uyg2CChtEcQJVLhdJCrXdn111NlZhEUY6gSVkL+/HDnyLxN4eVd4
X-Gm-Gg: AZFdTZc4+HwP1BB8J/heL3mPu43R2HEm9/okdHVLOAe6DfEP5vQhnBpMtOmbjAlTZ5A
	JvdGAoNMaL9pPzSXn2/tZhOB90WrHXENKiisMk1YwP3jqKvZVYDaTgLrx+wfsfxGu1knhsqcGhe
	2R6H2JFbGI2bdlRXDUvfD/34WnNiMTVtFt0UnRZ2JF2OhpaWNHG7k7+xVMXQDFOdVN6BKOa/XE/
	aKeVslRr5h2Q781GJhRAjP7hMW2pgyPMu++1EElzjccUVnprPpAknllpIaQ5Eg1jF7NiJNaBm9U
	Qoe6UCaYbLRmh1m2Bq+8RzFaTdSLf+OgomZaajry651SxFLzhJldwU9cl8NhZsz4quT+i3PTFlV
	v4RFWV1QBNkPxpXpOVWXMeOvHLQp6EJurissqm0XKVb8J42Ji+gxcEv7HaxcblRWU4BHyPfirzJ
	MX3VYbg952+R0WWE/PvraJVTkxFdWrbc7HzuWq45Q9LJ6APQDXk4g+1uDtohyKc/E4wTmMQxLIc
	iMXA3JyBRxzbHIjqz3eSmleg6EZUm69bz4m//+B+p4aXJ6ayorYi7EoB1yBC7O7GM8FkfdCv63e
	TqpTCUAbYNLzjczn+Hs7O/90jQInu83CTPOchW08KW6oYoJaBg==
X-Received: by 2002:a17:907:608d:b0:c55:dfe7:45d5 with SMTP id a640c23a62f3a-c567517d445mr295769466b.41.1797457213300;
        Wed, 16 Dec 2026 13:40:13 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm115115766b.6.2026.12.16.13.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:12 -0800 (PST)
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
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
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
Subject: [PATCH net-next v5 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Wed, 16 Dec 2026 22:40:10 +0100
Message-ID: <20261216214012.273316-1-wafgo01@gmail.com>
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

Tested on RT-AX56U: v4 on the WAN port with iperf3 TCP 940 Mbit/s both
directions. v5 on the LAN SYSTEMPORT (with my local switch patches):
iperf3 TCP with the router as endpoint, RX 909 / TX 620 Mbit/s, a 20 MB
HTTP download with the right sha256, ping up to 1500 bytes, max MTU,
10x link down/up and reboot with the interfaces up.

Changes since v4 (all from Sashiko):
- add a .shutdown callback, so the DMA is stopped before kexec
- open: stop the DMA before the rings are allocated, so a DMA that does
  not stop does not leak the new rings
- when the rings are leaked, orphan the TX skbs
- RX: enable the 2 byte pad after the RSB (RBUF_4B_ALGN), the IP header
  is now 4 byte aligned; RSB mode field is 2 bits
- do not set RXCHK_SKIP_FCS, UniMAC strips the FCS
- do not set the EEE/PM bits in TOPCTRL_PM_CNTL, no EEE support yet
- read-backs before the reset and flush delays with readl()
- probe: use the resource from devm_platform_get_and_ioremap_resource()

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

v4: https://lore.kernel.org/all/20261213104515.2030408-1-wafgo01@gmail.com/
v3: https://lore.kernel.org/all/20261209080642.24787-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 +
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1230 +++++++++++++++++
 5 files changed, 1326 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: b7b7a42a794cd3db87b993dd6ae806271a039263
-- 
2.56.1

