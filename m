Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951272;
	b=v3K031GcxKa9hzL1Cqt3rYVVUhdgDLq9BJgqiEKie0paOBFBji/iXUtE3iPQ23HYcFoe
	 i8paSljh984asZUyAVW1DcZ9K0XhgGgL6QPsdZX6rImQQ8iFwO4Nbt0QVuThIlgJRt6I+
	 TiNrJBVf+WygDAvvOH9aa7HXDCui1DciIacE3s04I7VpT9jPNfUOpGPuGTg/PG71OLE51
	 IqnYgLek5N9eC/H/9OA5s8fhbNq6iklGdnzq8gPrSS/R40ShmOgemDFS9oaFvPNFLs9dp
	 QGC9Q8xWcGd2xfGIPESZ78nPyDGg3OoapTsYb8WuL3rJPqq1ug11yf/94CquiCGWZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951272;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
	b=KEzS/Cze7CsvB2kMlwwcXuWitmVSIxjVfTSKlgZ1BDNgOS1w5MmehYGq28WuUYAIwbyR
	 A3s7D27Nqr2ie5CEBr8hfPvzdLugV5/lxBUCo+iLVbUVmF6c6ogPpUzF+9EYnlcOadBE9
	 bPYx2ausWjgazsh1dS3K5D141BZBiPuzdWW7GrpjDfkZlH/Yi/FXMcij3cLabXHolvQoJ
	 u/jb54bMcRAnZ+zCp/YMP3hqgMrsKy1oVqsHHbanI1bmLy0/NmeurCu0t0jI097hQ+1u7
	 z/zH1Bl5X5cARORvNgplSlun4GfXBUwjcU7p3PFuaINN2csMsh+SxO55kVEMokvVGyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5501E606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5501E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b360828905so3274397b3.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:07:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951271; x=1797556071;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
        b=gFIQdVJIbIA4YsX8NKpm6QS4eYtgnM7PHCnpd+M3fGqy27swdcfR0wb1rf8TBW/mzR
         C9gohpDJI1Urx1JnqzAtHgIOSDSz8e3cbs+0/cA/LZglTBSC2vbEeBYuoGjsoZkIRnI3
         NdUa6hCFmawv127AEijQI4tj3EDNYLUgEDN+1P1CdkGev6Q0OtVyBwr1EYL0MW7cpRKb
         LRgC7sgze2ezBHejDAumAVF+3mBC9HgOvVA1Z0huIhUkGG6ipPYmFZ1iCv7oaj/mX3lM
         eRvlaHKXP4JXcKxrTPbzSGFd7Bi8yyj4+RitS/fuhOe9Fh+5sY1NXkd5l+57DPH/PfWj
         oRyA==
X-Forwarded-Encrypted: i=1; AL+hErGGurnFrmUI3J7tC/Vdnc//LHcUE20nnTE1vE29Kra+NjBF5W8xSGQaM4oevX7bFh+WV6wt4O71OP4k@vger.kernel.org
X-Gm-Message-State: APuU4Z8FQFKIRtPUMdRSQfikDEZlvdDCZ35SNBHkWymDw07e40JNCxcW
	+vdiBTRDZh9V0g6hv5mmJrlroGM2Vz9zrSyPvgrLKzlkBgUxM7j524pb
X-Gm-Gg: AZFdTZc6h49RnfuibaoYQhonGkGs9jZ68DoD3dsfpSMZhOWV5vuHHWprjFf4BgVI46O
	bJ/V8ftosXameHFKctL1/BIZ8a6bjokBljSuwSLDTgIWoIhrqIYt2LuXVCCdpEBIsZ3iv7PpSyO
	Mih/7oGse4l+cGvMTRs6i84xYHMNsmLT0F1anqNX5QtT33TZvSx4F6sqq/+1wKKBbRfXks4L2Za
	InyW5xCbGSa8jqtzm/VszMDnrC+gusXhS9828E7YSE0ZTqNfBXjrgEcbutzBD4kUpxSRFZis/QS
	XPsxYSL9PE1jtK1t4yh0SxCnCyuG4kDuUa5BIGd6b7q0NJSh7hu2YqkMmWwcLippr5OpX7DEKeE
	7Xx4DIVQs7UkYPe0SV+RVqncCLJ6WHmldpF6kwILXsTJdUvy2mXt41PGSJRn+zfG00HYaQWs8EU
	e6pDEP8mBbYpXP8oJOoQ6RCT4BJycoPV+9v21BKOiSbVOvceo3nsr//5KVh6XH3TZmJO25HcY7/
	JEQSHfdv3x/CojVHs8HcToVo1xls2JzwP/BlNwuBGgXrlusSnc/v94oFzwNH+o+UA0JqPTSUHrF
	iuUK5o3d+8DdphGVCWC28OHP9TrbZcMbz5E1T0oXpqTVa+3CEpnSTpq7bkwp1p0fkbabVfX6kUz
	cGQB0njSpYUnAjzE77I8dl0y74xyJAF8x7kZYce01vdIR+WT/9BgxcRXoCFMu5kTrncddjcUnTZ
	o6kU+6tCn1Il5NA+FFao9NtPBw
X-Received: by 2002:a05:690c:c057:b0:8b5:6583:a09f with SMTP id 00721157ae682-8b75eb2cbcemr3654257b3.100.1796951271213;
        Thu, 10 Dec 2026 17:07:51 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:50 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v4 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Thu, 10 Dec 2026 20:07:46 -0500
Message-Id: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNQQ6CMBAF0KuYrq2ZaaVQV97DuChlkCpBQ7FKC
 He31o3i8mfm/T8xT70jz3arifUUnHfXLobtesVsY7oTcVfFzAQIhYiKEwIAvzVj67oL11VmrdV
 FaWrNorn1VLtn6jsw92h5R8+BHT8Xfy/PZId33fu3cX649mOaDphEWhGAi5WAHLhAUjXaApWB/
 UCtMZdNRSGVB/HN5ZKLyMEUdQEZZlLJPy6/eb7kMnKrda6sgG1e5j98nucXgzi4xkUBAAA=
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
VLAN changes, in a kernel without lockdep. Wake-on-LAN can't be enabled
on these boards, as the PCI function can't wake the system, so suspend
with WoL and PCI error recovery were not tested.

---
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
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 386 +++++++++++++++++++--
 8 files changed, 654 insertions(+), 25 deletions(-)
---
base-commit: eaa70393761c84ed0860f2a13dc54836eca039d9
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

