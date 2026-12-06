Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585723;
	b=2XLALVXqaEDvblT+/+lL/TyRAvcXrRYatYL4W0OlPiXRdByq72sU2xQEzAPhUBFrG8/b
	 UF96oP9jgljf6uR9BrwPbNCCR+BIMApnVn536/lRX77ncOR1KXfSdrlf6bUL08YI8HlUe
	 LXyUqOwCpffVC1231NEyD0jISSBCnbOngbNb6CUdYTfzgkG2agN6GaXVBQA4z2bY4m9xU
	 J5QslS39hDzK9cHPrp5XOAcDAknMUwf++iIMDIWObOrt/WUzxU0m+YjZI74OX0Hmg0N0i
	 Lvq6pGwlXNo+XjN8HN/3pNqeyoY3ONcFeNQkRzQ5iolcSMF1VKEOzmX63MLmV0bK1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
	b=td+Utn4Y70hOI3KSl3o8dXCeyQ4NDznRSJG0zUmiwUexGG7hIL8sCtcX46JXvEhPIZEU
	 HfLe0QH9WYzevQ6RzpA3EBwFi5SCdlN4R1aGrSBJZSxtt2Y0SLdPxqkyCqiG4E10J4A6f
	 zVJ1OOX4c68IKo+7pUMmvAECJmLeTNHRN9vY58dYVdWuU0V2gJyRddTEowT690pYOWsqL
	 +a57RWE6xeG5yHGqDAMElK3QTZSnCR4y3oUBBUkANzhEgdUH2fsepJOCuPaMUDLlPAKCp
	 xxUgqj01nStwh8ylRF/UNT8sNP055VC/l5wPIWq7EgzXCmx/c4t+0m0b9F4GkQqCukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUMN5TXx;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B39606A32F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B39606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUMN5TXx
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2189083f8f.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585721; x=1797190521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
        b=IUMN5TXx/Jr/vgsnScs1wtG3BWLxV8OocepOTh5MKJY6xbp0//aKPn2m8f2BNDDg6C
         fIEQGMvPLS16KRN3xYdVQdcDXXELN0PEYfVFseOHqUOthNjnufPWYxko0tK8zIov6C4F
         +1G1aEP6uPLWQTVz8I4W3qo6DahNNAmsnvv7r0UjGNxNM2s20VG2ryWJ3iE95i8Qzse/
         HtKbhlyJIWL8zcyEIu3zvoveE73S5JagCSgDbLb0FKPSJBhnO/+X5rVYmTtc5SVuhhtN
         kkkFKhWJlLR0tpZsiwnCyvR7Chef+vUGi3b5e1JnyIydj+eFNh6/q4XBTCsx3KEhu8Kz
         UiZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585721; x=1797190521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIOyqDSNq0LDBaOHEZ2/y3GRV6e225lRzaXgJ4MHG+Y=;
        b=LPBIGIkcqE2YGnT764yRzCsprgX/KYxa0QNlB/7qD1MqNtYSUHVOwWIJev2gqv3llY
         DQESD8fcbxKKEmSsKz/sYU1gEzW7E6h+fwyEJiE+Qv+h5b/fkFvTU7Sp5gnQgEOSE84v
         cdXrXLsmec2QWPEY24U6cUncixxf3a/X5BUWdZjzSThHp8HKe9EkjorGEL4NIBZk1QlQ
         JivKxzGyqG5SaIMfiJyx5/81LNlJlDEq/rOTphUpxlUxsJyJhGEytEYqoVORlA20gQ16
         1Lb0knQC4tNqu9eFFsJu/2fUmNq6n6dgET511s+b0MIVekor05/eCEHvZqaf//ICKMwt
         LS0Q==
X-Forwarded-Encrypted: i=1; AL+hErEwG0viz2VUE7P+YoWPJg0OBbX/ulgf0YaKmbH5lsPvmbD4iXCn0Aym7qViW3iy8mXCfHLcPtkJttaS@vger.kernel.org
X-Gm-Message-State: APuU4Z9RI/46fja9197aaMvHw6q81pH2j3BjpxiGm3ez6MUEFG2Ko2qn
	BowioGmHGADyZ8lGjktnL5QJBXN7B643vNAXrlmtXwQzXzT26xR1mLde
X-Gm-Gg: AZFdTZfT0x7i2v0Mn56aS/ul1uZsqJvHN/epXNed/rxazrfcb+KKjb7/lxFrR66dMjk
	o2+zz1ZWUCtnfoMvDuteLvkXG32wmLUuc/o4AV8oxv/Rc+CHsxXVvtxkvZzaZdLpZmX1w8xbzB+
	ygQnB+4RHc3vFZQ62ChoWQpWQt7FHx9KA6gBMO9QrCd5nvQLPpOB/Tah7EUwZvGiWaxwnR5eDRk
	i5GU83b7/Eg3B+TDO5xiryKMPGWD80e6cj7pQ0ulm71lV5z0uEoED7SL8DpaONecC9W7zLNYOe4
	isbe+Ar11zzyVKYAO6ufp7pV0fbdD3tJIEHyPOCso1lVRLvDFijRyJBNf+f8VjWT/Xx1vfRJqD5
	JP5TnMilFvizoNod5ZXT1om66ojx2OlYSq/6p7BK0ESJcvNMYFpdVaJ0+jKdiBROVXTN1Tg9/Hf
	OOaYuuIuMGiPv9H0OI3bnDple7EaAVjhBVZdia32T990nuwdAPkEJ5KSKNvz7fmDzbQEcH4g78X
	xpgoGjuTufN3U8FIP/XN1Mj1Subp9lZhFn9ZD6UUyMYHPhcxBdSWATMVZOBgtXUr4Cnv1RW4bKB
	q6JWW+Aoo8sN8Mb44A3swh2H8w==
X-Received: by 2002:a05:600c:6306:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bbeb8b9319mr161143455e9.22.1796585721446;
        Sun, 06 Dec 2026 11:35:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm12617021f8f.6.2026.12.06.11.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:21 -0800 (PST)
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
Subject: [PATCH net-next v2 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 20:35:14 +0100
Message-ID: <20261206193516.136771-1-wafgo01@gmail.com>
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
family SoCs (BCM6755 on ASUS RT-AX56U).

UniMAC is the same as in bcmsysport, but the DMA engine is different
(DDR descriptor rings, 32 byte RX status block, other register layout).
So I made a new driver and share only unimac.h, like genet and
bcm4908_enet do. Only one RX and one TX ring, no Broadcom tag yet.

Tested on the WAN port of RT-AX56U with a local DTS node: ping with
small and 1500 byte frames, oversized frames, MTU change, link down/up,
MAC address from NVMEM. The DTS node comes with the board series when
this binding is accepted.

Changes since RFC v1:
- binding: all six interrupts with names, fix the example (Jie Feng)
- RX: check length, SOP/EOP and error bits from the status block, drop
  truncated oversized frames (Jie Feng)
- add ndo_change_mtu, ndo_get_stats64, ndo_set_rx_mode (promisc only)
- reset UniMAC before stopping TDMA, a pause frame can stall it (Jie Feng)
- fix interrupt ack ordering, mask all INTRL2 banks, IRQ_NONE if idle
- NET_SKB_PAD headroom, max frame length includes FCS
- remove tx_lock, use netif_txq_maybe_stop()/netif_txq_completed_wake()
- named register fields, fix RXCHK/MISC_CNTL masks, error path in
  hw_init
- TX NAPI: no completion with budget 0, dma_rmb() after index reads

ethtool -C (coalescing) I would like to add in a follow-up.

The vendor driver is only available as binary objects, I used Ghidra
to understand the DMA setup and the RX status block.

Thanks to Florian Fainelli, Jie Feng and the Sashiko review.

v1: https://lore.kernel.org/all/20261204143652.386911-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   81 ++
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1143 +++++++++++++++++
 5 files changed, 1245 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.56.1

