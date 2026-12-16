Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405747;
	b=MtY5YjAjyrhzpr5xWiSbaxJVbV1ZRbPxXutu7/Yo8OHBHQgx6WnSk6O7HOgloBvUe1fP
	 /T4k0+upek+x6uGMgDrZanWj6FKdFwT1WtMhdn0tE5nkuKb5c9IV0Bip2yT10dEHvladk
	 PaEHCU0ipdazv0NwIIzg/JIoFDAxW0Sm70V2mJN3himga6wX2CF7UbbRA0114/YxgYBGN
	 qI0JEOtA7ILEQf5IBH3+hMbNlxdSn86gn/qARxBZT93527cfVCMbIcFisQJz5cCD7YK+0
	 XjOjPNHmwdX2LhKpDD5mSkayjhhZMJML/XeF7MEEsWTkMkYhUUYLy4FA+PVgWbz2jiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405747;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
	b=Yum7uBEZaEIfBnSJ+d5f6+qC9+pn21NxeVBhtea9Igf1BFrvkkXAPoc9hfaUBMQUkiJq
	 4sE25eBZCQB2FHmyvh0uWF1fVkreMmMVGo+BjkbIJEIsvtJWtsQexU7F/Nnk0jgITgUvt
	 P64c4Yr1mcL86A8auJjrVaHXBA8X2CpWNM+KVtcAZGUjvKfy2l8iKYVFgtKh+Um8tknNd
	 54MKNqYEdxZIxVntTMCGaLzG2ZHhJaOUkNqZkB8qkmyxLegtmuxbL8jlYTx28+pGtovYX
	 QxlHkDOD2A6KDqfoFSBN3B0K0Jcge04iMA4uLakHvANxTlII90ifhoCfYaNJ8DSG8PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDA5606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921e7e4b493so17483786d6.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:22:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405746; x=1798010546;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
        b=Vvx7Gc/xtILAiPc5IUXrlnQ2O/qq7rGYUgIJuwb1xmF/Dm7L4/8PhyxIiWcarcOQeP
         1WEW57tSI07l8mzoNdoy30oSHqQqyM9Y376aVioEqABBqdUhgvuhFa+bSxQxRGS2DiOm
         ts2FDJ1wzk8UYaJKR3B07UBTKKKPXqGD3K7pf5RVVETxhlWx6qfLDtNxycosLiSwYGsL
         b8Zv0Ed+JXTMIe1k4TQCAkKfZ1lSyDsYrE9SDjjXGggvezFYPhgo2Is9tqTXSyQylIWY
         DXnQ2PDeIKL620ET1uVLnsTNisLT1OnodtsbYcuWa/3ty2GNzmUKnRHzQF1JTcwxK+bx
         74wg==
X-Forwarded-Encrypted: i=1; AL+hErGr6cB7inSywdgTinhb2YQkSwKwO3xHNc7UWd/+Q9RtV+GdY0OGIZPaHqx+azQG9b7wKyelgpSebt+9@vger.kernel.org
X-Gm-Message-State: AB4q+uGbwEDcqmFrK40xYhWpRxJlfX2IaK338qktqFW94Nt91zcNutpO
	u7RCQWpgGx83yuSiINUS2LjpdCCQiOL0R94WrtBmgYexn6IsQycfh8ay
X-Gm-Gg: AZFdTZe4T2EZcZ0c97dxBu56qZP7Ck9FjdQAxsxkOlZ+gI3cBtdvQIrO4W5lT/NptmF
	CZHOoNqRmaZHvMZZiCAV3RmNlYMALDQTx40PHv6P2vwBYMBaSB7wzPRpZ+aGw+yDQswYYjVkISu
	+4Cpz8CbSkx43iswL/pyacQlOlHi5Gl5X6vWET2osFCafO9OTIit6iMb38vU1zLjFIkGH4/JKQP
	kqXpHLNNEjM15mHM/doNECR2j+/yq8MISWzyKcopUWf5xcLQClfHisz72LzBTYBRBhTzIF483Zt
	pjPBPOa+hpV0YUDTx1/9REGlcSrMHCcJYQhBNHdVjps20tvFBmfOnF7sNuCXtrVx7EnHtNBnbfr
	RaQMwRJwtHh7nYTWrH/uZr5eyIEF0VW1dyjZ+8qT+bL+WUug2+Id4qFhbK2TlLbA3mABu2bhLTP
	Wv2Pr6KdvCMuaW9is4wFEI0IpF7pgFNV0nCtPsKajvUI61XxPeHnka7xw2aafqMMfgfAkXweR6t
	u16c47TI3A3DHEP262QI0WjfZbJIFyhI1v072kWL53jYmCF7hVPtFiAq3N4eKMf73tz/YDFLPCP
	EBqgMgClGZnMLBXotkIcqtit91vDRP92RocQKcecNSvuC9PNSdc+JoFbPGX+2+rEw9zWoiBYB+Y
	imUlkoXLolzc54OV6TUtU6be+Zo3z+o2tqI2/DHr9zSGYrA7ya9h19wraRUAWuhD+gcwDd8r/tw
	RyKagr2XD3+1wjSz3S6yWbFh7mgX9pHqt/anhxgudv7QhtOw==
X-Received: by 2002:a05:6214:3f92:b0:90e:96a9:4c5d with SMTP id 6a1803df08f44-924368034c3mr27551636d6.15.1797405745619;
        Tue, 15 Dec 2026 23:22:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:25 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v5 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Wed, 16 Dec 2026 02:22:20 -0500
Message-Id: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNQW7DIBAF0KtErEs1AwZDVr1H1QXGQ01jOZFxa
 aLIdy+hG9dZfs28/+8s0RwpsePhzmbKMcXzVIJ6OTA/uOmTeOxLZgKERkTNCQGAX4bbGKcTt73
 y3lvTuWBZMZeZQrzWvncWf0Y+0XVhH3+X9N19kV8edY/fIablPN/qdMYq6ooA3K1k5MAFkg7oD
 WoHbwuNzp1ee8q1PIstl3suCgdnggGFSmr5xOWWt3suC/fWttoLaNqufeLNhiPseVO4aaxz4KA
 LSvzj67r+AnRYHVKEAQAA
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
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
e1000 only handles a PHY it drives itself, so a MAC wired straight to a
switch port fails to probe, and a PHY on the bus never gets its own
driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 registers the
MAC's MDIO bus and attaches a PHY through phylink, and patch 4 disables
EEE, which the MAC cannot do. Without these properties the link is
handled as before; E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). v3 ran again on both with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP,
without warnings: the same tests (VLAN changes on the switch board
only), MTU changes while the PHY was read over MDIO or renegotiated the
link, and three suspend/resume cycles through pm_test (devices), after
each of which the link came back. SIOCGMIIREG for register 32 now fails
with -EINVAL. v4 passed the same tests again on both boards, except the
VLAN changes, in a kernel without lockdep. v5 ran again on the RTL8211E
board with lockdep and the hung task detector, without warnings: six
suspend/resume cycles through pm_test (devices), after which the link
came back and carried 1G traffic. Wake-on-LAN can't be enabled on these
boards, as the PCI function can't wake the system, so suspend
with WoL and PCI error recovery were not tested.

---
Changes in v5:
- 2/4: READ_ONCE() for link_speed in e1000_set_itr() and
  tx_timeout_factor in e1000_clean_tx_irq() (Sashiko)
- 3/4: hold the PHY's lock around phy_init_hw() on resume, so its
  interrupt handler can't run during the reset (Sashiko)
- 3/4: FIELD_PREP() for the MDIO command fields instead of the u32
  casts (Andrew)
- Link to v4: https://patch.msgid.link/20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev

Changes in v4:
- 1/4: Conor's Acked-by and Aleksandr's Reviewed-by.
- 2/4: the link callbacks store link_speed, link_duplex and
  tx_timeout_factor with WRITE_ONCE(), and e1000_update_stats() reads
  the speed and duplex once with READ_ONCE(), as the watchdog now runs
  alongside phylink (Sashiko). The lockless reads in the NAPI path
  predate this series.
- 3/4: probe sets the ethtool wol_enabled flag when the EEPROM enables
  WoL and the PCI function can wake, so phylib keeps a PHY up across
  suspend (Sashiko). Only phylib reads the flag. Resume warns if the
  PHY can't be set up again (Sashiko).
  The MDIO helpers shift the PHY address and register as u32
  (Aleksandr).
- Link to v3: https://patch.msgid.link/20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev

Changes in v3:
- 1/4: dropped "managed: false" (Krzysztof).
- 2/4: suspend, resume and PCI error resume check netif_running() and
  call phylink under one rtnl_lock() (Sashiko). phylink is stopped on
  suspend whatever the WoL setting, so a PHY's state machine doesn't
  poll MDIO in D3hot (Sashiko). phylink_up uses READ_ONCE() and
  WRITE_ONCE() (Sashiko). A failed phylink setup no longer pulses the
  PHY reset (Sashiko). open() leaves the carrier to phylink_start()
  (Maxime).
- 3/4: the MDIO accessors refuse register numbers above 31 (Sashiko). A
  failed MDIO bus registration doesn't pulse the PHY reset either.
  Resume initializes the PHY again before phylink resumes. An mdio node
  without phylink is still refused: e1000's own PHY code scans and
  resets the PHY, so the bus would have two owners.
- Link to v2: https://patch.msgid.link/20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev

Changes in v2:
- 1/4: phy-handle and mdio no longer depend on each other, and phy-mode
  also lists rmii, which the MAC has. The driver still refuses rmii with
  a phy-handle or a fixed-link, and an mdio node without either. The
  fixed-link example says the switch adds the RGMII delays (Andrew).
- 2/4: dropped the bool in struct e1000_hw that duplicated the phylink
  pointer (Maxime). phylink is destroyed after the PHY reset in remove()
  and the probe error path. The phy-mode error no longer names phylink
  (Maxime). Probe drops the carrier before registering the netdev.
  e1000_down() clears TCTL_EN under phylink_lock, and a link-up during
  a reset no longer enables TX again (Sashiko).
- 3/4: the MDIO bus is registered for an mdio node with a fixed-link
  too, and the phy-handle can point to any bus (Maxime, Andrew). An mdio
  node with neither is refused, since e1000's own PHY code would drive
  the bus too. phylink is set up before the bus.
- Link to v1: https://patch.msgid.link/20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev

---
Joseph Telaak (4):
      dt-bindings: net: add the Intel CE4100 GbE
      e1000: use phylink for a CE4100 fixed link
      e1000: attach a CE4100 PHY through phylink
      e1000: disable EEE on a CE4100 PHY under phylink

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  90 +++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |  17 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 ++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 142 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 398 +++++++++++++++++++--
 8 files changed, 664 insertions(+), 27 deletions(-)
---
base-commit: 7a58d2a78dcc87d7cf728cd4e6c11cd25db2c6ef
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

