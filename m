Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689410;
	b=wbYW+1KNGxki7hv0sagJ4QBgSklsvTVxOMt4qxsINhyeL7HuAoVBrZgfb6vGy4MIXfMc
	 ZTmHspXxpFQ1QIykaDSq8g3IFpaEyvf4opQZXWTRCpfOyj3KsIyKxiG/3wmlzh63KMhGC
	 zRrE65dy9DJwtYK3cQFM04o7ehOi8iel0gnZVY/LcD9itwgLI2oDwBk69LgRaIXNSyNID
	 SxZTJwDraEhSWce0xC/MgOuFjuN8JVo39qSosMB9l0jjXAM4PFNuC2gW3pKWjSr68QIlE
	 Jem5hn0nKkmkLI91DCouuCWfaUyQpmBHVe+wLCqwiIzV6xX4NEmBPv0hQQ5sJW7soNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689410;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
	b=CF9tpnJRevYHgJi3OT+TX+knMzfuq6cekSk3LioDccWkk0OZgL4k+6/pIrMPLx2Am5Iz
	 6lFvnKPzNlRNey+KpwjTfHwjMxFkDLSVThcbRh2XZOWPSSrHtPTWvft6tQ5i4ZeWnUcBt
	 8jg+FgFEzywqlUS51vQ4wQ8wf3S5iOoqV/yDZJZ8J4SVZBrakq+KClPEo9ncVJ20jpDeQ
	 mfkVsxvtUShsqxtdg342B7/iR88OvZVUMVJiLHzEfVDVpAKCJrNynATV0VeJzU15DcEMT
	 BGhoLKy+NmCj9Y5xAx6UNoQ7JdmLmQO93UpkRK4QxfD4LycjPjpDH+n6WC7+lWV2bSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00424606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 00:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00424606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94958650b09so312136885a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 16:23:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689409; x=1797294209;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
        b=C8sNwASZWlJqMN3k9ypbrntKXn7G6JpGaVQGYPpZZTpXtMPn6uo3l7VX/Xqoftzj5t
         IBCGdtxJMR8N7BDs24yulwoKbnr8S/S/qJzZl3fYF7OFIC/WXvBrt7kmxTrVIp5p55dd
         sZ3pTVlTc8iaa7R5YIz5xWg0iCo3DFIoli7wsUpOQUVrwjH3LTuq+pC7kChvnqISC57h
         tnDstua9/Pw1f5HtymDmaw3Etgvkfgzalug22mDdpbV9UPsOkHMRyLWV+/3UC68Bp7eD
         EqRlDVsS2PIyT2MXax3mZS7mUkp7a6hhtWRmlYUf2bMNS0Qhx5/61SVljea3Y7KNhARr
         +KVg==
X-Forwarded-Encrypted: i=1; AL+hErHHDkvwnqtn5pVEx9dTypDihaBzDqf+GSv76hbBsGjCDcoUDS73fdaFJcdTIVvdzxGYEy0vEUUVSd9F@vger.kernel.org
X-Gm-Message-State: APuU4Z/xaTyvaPt3SO7LBPMnvBGfPxbmAQz6McIzZqolCMB1RRfIlSrm
	LkGMUjqBdHzutoyEzbukSoZDWaYkP4L6mDamkbfCll9QHZRJr/Yb/k47
X-Gm-Gg: AZFdTZcSU552LANb0qdNGEmVAHmGpN3g9sMJ0beiHRu/kuF/t5QB8XFsBiPIz6V4m0R
	vdYEESvVkmAei7oW2qvqBHkPYWLpOAFiMLoZsQTZuvIlOzOLHVorpBedZi1n7n5ZrqdfmCGrMb+
	H8PYWAzJlSWLx9azS2NuE1NE00ac0aU5RBFnM1DXfEfnENlvAcmjiS7fyDAAfqOzok0NK3qzKNy
	liAv5bYeJq4mR6o2bFUWkrRQ2zAYdMT7O2Ua8bu/EcoOLNT0aHh4IgFF67FgvVfLAL5ZqjfYtqD
	OEvtfZXdKjCRT0BqYkZg4IIycKtjXBENIAehmuD0QDCBrV9t5RNOtRXJNnipboGyJx2z6WXq8a5
	SnS8253SlWEk4IxM9a3B4LMEuhtt47yUSlqI73nyLqEw1S7KKc1BEX5p8M5lbnuLnlUUyc1d+15
	lj+L5UuD7SwrcHjPs25RD5iJQWeOucMDkJPTmN7+Ewfy+itvVJAcYxsyehnJ1r903GErOxGUQvd
	ynzO8SccLiB9VJXR+AeVGU6B0WjOiJvffW0MqSVr4cFCNYMkXzCBpLvy8LIsUxLv9/ElXUBV9d1
	6Goxl9xrvtU19clnzrA1Y+ck9Fb+C+EH7W2HYNaPqTo/6Zm2paYAuT0vr0eqrjkjlctsILGDrhB
	5A1dAczNDuZYaM9jk0ckbZ3UCZUBOw3Iw5PVtPntIQ6lgFxG6tBwE9v1rp3DA8FIPWW5STYadqj
	DB6UC5n72oCSdIVQBKvbPbIUk=
X-Received: by 2002:a05:620a:4606:b0:949:a254:706a with SMTP id af79cd13be357-94a827d7337mr2046744685a.14.1796689408709;
        Mon, 07 Dec 2026 16:23:28 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:28 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v3 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Mon, 07 Dec 2026 19:23:19 -0500
Message-Id: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/12NQQ6CMBBFr0K6tmamhKa48h7GRSlTqRAgFCuEc
 HehbpTlz8x7b2GeBkeeXZKFDRScd127jfSUMFPp9kHcldtmAoRERMkJAYD31dy4tuZ5mRljclV
 om7ON6Qeyboq+G3Pvhrc0jez+vfhX8SQz7rr9t3J+7IY5pgNGIlYE4KESkAMXSNKiUSg1XEdqt
 K7PJYUoD+IXT4+42HDQyirIMEtl+oev6/oBvR2TFAYBAAA=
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
with -EINVAL. Wake-on-LAN can't be enabled on these boards, as the PCI
function can't wake the system, so suspend with WoL and PCI error
recovery were not tested.

---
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
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 141 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 369 ++++++++++++++++++++-
 8 files changed, 641 insertions(+), 20 deletions(-)
---
base-commit: 2c78a44e7cc8b2a45634d0979d8472d55fc8dc3f
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

