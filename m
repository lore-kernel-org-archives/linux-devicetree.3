Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205610;
	b=00ST0YK0uq61a9K++lSG4D3XmIq8FLE+LIlnYBgDizkpMvZmbTGEN4Xjo3Q0mD9hw94f
	 o1O5ynMunF/iay06ymyutB4a5GgJsTu1k5ggqk7BadWXq4iCY1DJLv3IsVaZ53ZUbIUdy
	 iuw6RC5nF0DvCA1nCMaQGkWV1HvJ2ZeovuAXfUVnfWRXg2u9RXzNWES45oET2sQ1/m32u
	 pSK1iBYferz/8WxYFUTYPJkeUami2a5Enm1m3IdYAT4GaoyPZjiDsdGWkB+sJpir2cH+7
	 t14foQcM9H2BYUZ1zODCF3mL96F8Ny+GCxnDpcaGp45tF9oh7JnbKyobCXYrQuxOwhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IwwbxVt/nRkFp+ayXWJD0jmGOZ+0cOQjasbsZsUBjV8=;
	b=0lSvlHAYbOYgLzg0CgcxZocC9gmHjMgZmv7iXJMCrs853nLNhrZr84E7SVb/YqUYhDQh
	 DeePwsnYOsJy0p1SVKb7rCVyvLauFLoGdHAisvJ88MIukN4GugWDp1piUg05Kl/7gYoQA
	 7K27XMWwMY98ecNvnv+p33BWPzhoIl5Hf+ADBbesPLAbI1SWBHIZ9ISUHWxz8AIZ4i+uU
	 Egh+MydTslqvhlBcJL35ov8rJMgRVr2tD7phUQ8ITIfdWymGd9JA1CY5QqzwhB4zagPAE
	 amh2hX7r3Qf3dFCvpLzS+cZoxSePp9bMW5UNOreUov7fWhY6nwdn8IXKsrqZDMkCD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFKKjgMQ;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF3D606A32F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF3D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFKKjgMQ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1733814566b.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IwwbxVt/nRkFp+ayXWJD0jmGOZ+0cOQjasbsZsUBjV8=;
        b=gFKKjgMQiAqT+wWrwPYJZ8mHCwBGmO3q3xwWdUXM+kDv5UvNMX7tga5OzaIH5w4ciE
         dwGx0gq2icyhAbhU00Zwp7iWWgiIMAf+rTcsl/jU76uIQK/PLLJdrl2SCJrpl+fYjecQ
         CH0n//oteyoNemuGgShh3UC7xfmc+TEwHJ8EJTYnm0V8Vp0rLLgwi91Rr6I3L0Y+18ab
         RHT/aN3WFYSYtkHgEhxJuwVjcWSXUXhhAIzcIOU0qZ/G2YR0ei5SfPe4rNkR5euZ4fQx
         0NNLB18ZQzaeIbneJ5JctAdrl3n3X1iTfnROus2pzJxNO1f3jpBwM+HBZrLOTUdEYa+i
         DcyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwwbxVt/nRkFp+ayXWJD0jmGOZ+0cOQjasbsZsUBjV8=;
        b=UjXULqQCDFSq+u3zcUJDTr8WbLnnKgKu/lZfu6TWZ9x1hEfUDLJJDUPxEj0N2vvoCs
         7+ztWtbspDQ7NfrcQ/yNNo+b08/wmeot9c3eM1fbAylx0/oGutsQiuTKcCiInSA8W/W1
         BH2QzX7sQWNwIBCgX4RjZ3C04pduc79p00cKjV0V+uiKWTrRmkJ4DlhdxxzpBUFFpfdk
         AA2WZg5RaH03HLvxq+YizSqE/75CzF0U12G2ivJUp4wAgfJ6lByTisBTT8SDLklk/S9X
         o+0QBphPlDZS+rJ+FpmishgfoOSjf23QbU/tHi9esdTfpAuSZ1AciA5X9LMeBzuUWv1T
         +hGQ==
X-Forwarded-Encrypted: i=1; AL+hErHnmWs2nHQI0y94nOB6tLxkO1XHYvwsQID2usTm0IXJ7bxFyiJI5dZjt/mciCi4gMb+E9hApn4gY7+Q@vger.kernel.org
X-Gm-Message-State: APuU4Z/OFYlOMCdCL2XkHm06AJtrUOlUbOjughC6Gi3CypNtHVa+G6Lj
	jpb/d+dHhfyPgQVtbbL0JuSeAb8H7+Jgk4QkKm/WPR2z6soxPk4dWnQO
X-Gm-Gg: AZFdTZcfUx1zTn1d0tCd1qxqX7LvHhRrH6l7+hqCKgdpjYxvx7JZY/Rzy86Kxz6toKe
	6/CgoRDd/BRTzXMWK1UT9SkFDwHK+e25+7EuE2vUqGZdx0mBATbRZ/7KJYm3ULqgw4RpYCCGZr6
	WayjZxiKDoXqTfK+wU8/NjtUaYEsO6TaXMxylCkdxISAFg5D2yz5WqE2OXRqTk9BaIMLoXRtSHQ
	YiHNF2uPpW33OjsRExkHgPQpJ0itWrkuPt9u0kCrXYc3jGKRe1u4EuP1Xv9r4JkGuYre4Drtlz/
	7Z9RAMCf5C2yNC4slTSB7rRasZH7X2sSP9mALI9EDlv5tF8qpLQE3/Za6uWi0jo6XOf+L386hLN
	cQI1l5Ul41pse5WDrWWpUXkqdQJ0EojDClPY3b/xbAozSFvBuEIUQJ5mnsFghaKBC3E0mUVzq0O
	A8BCW0t+xZQTzcvwe7xKzjRVXXreaixqUZiTHQDpfit4z4Q5d7O4gWTU5Tu8cmV7mqrFmHPT2lN
	DVvmgpLNhLR+ztEapwZnk+XvPFO3G+QqMnUxST/11fpLJ+e/ApHC3YZSBLMI1xWmsGJ88dMMX32
	SVNvwT/QJEQQJHORDT3g1xfZAencqvmYbyWngcBL
X-Received: by 2002:a17:907:3e92:b0:c51:f490:cafe with SMTP id a640c23a62f3a-c51f490cc10mr1040885866b.11.1796205608490;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1313240866b.62.2026.12.02.02.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] arm64: dts: broadcom: bcmbca: add TP-Link Archer AX6000 v1
Date: Wed,  2 Dec 2026 11:00:04 +0100
Message-ID: <20261202100006.157858-1-kudzo51@gmail.com>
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

The TP-Link Archer AX6000 v1 is a router with a BCM4908, 1 GiB of RAM and
128 MiB of NAND. Four of its eight LAN sockets are on the SoC's switch and
the other four on a BCM53134S; the 2.5G WAN socket is on a BCM54991E PHY,
and two BCM43684 Wi-Fi chips sit on PCIe.

This series describes what mainline supports today: the buttons, USB,
the four LAN sockets on the SoC's switch, and the bootloader and firmware
partitions of the NAND. The rest needs driver changes first and will
follow with them; the main obstacles are:
- the WAN port: the BCM54991E is on the SerDes, whose route in the
  bcm_sf2 crossbar code is still "if (0) /* FIXME */", and bcm84881 does
  not match the PHY's ID;
- the BCM53134S: it is on the RGMII pins, which the crossbar can connect
  to port 7 of the switch only in place of the SerDes, and b53 does not
  enable its Broadcom tag when its conduit is a user port of another
  Broadcom-tagged switch;
- PCIe: bcm4908.dtsi has no PCIe nodes yet, pcie-brcmstb needs changes
  for inbound DMA and for MSI on the BCM4908, and brcmfmac does not
  support the BCM43684;
- Bluetooth: a BCM20704 on the SoC's high-speed UART, and mainline has
  no driver for that UART;
- the LED controller, which has no driver in Linux.

The LAN labels follow the case: socket 1 is switch port 3, which the
device trees of the Netgear RAXE500 and the TP-Link Archer C2300 v1 also
label lan1.

Port 7 of the switch is not described, so until "net: dsa: bcm_sf2:
don't warn when BCM4908 port 7 is not used" [1], sent to netdev, is
applied, bcm_sf2_crossbar_setup() hits WARN(1, "Invalid port mode") at
probe.

Tested on the router with an OpenWrt build of Linux 6.18.55 that carries
out-of-tree bcm4908 patches (bcm_sf2 and bcm4908_enet among them),
booting a DTB built from these files and the unchanged bcm4908.dtsi (the
same in devicetree-arm64/next and in net), with the bcm_sf2 fix above:
the board boots from NAND with 1 GiB of RAM, the NAND partitions are
found, the four LAN ports register with their PHYs, TCP between the router
and a host on LAN socket 1 ran at 941 Mbit/s in both directions, and the
EHCI, OHCI and xHCI controllers register. Each of the four buttons was
pressed and reported the key code of its node, through OpenWrt's
gpio-button-hotplug, which binds to gpio-keys-polled. A USB 2.0 stick
enumerated at high speed through EHCI, and a USB 3 network adapter at
SuperSpeed through xHCI. dt_binding_check reports nothing for
brcm,bcmbca.yaml and dtbs_check nothing for the new DTB; with W=1, dtc
shows only the unit_address_vs_reg warning on /soc that bcm4908.dtsi
gives every BCM4908 board.

[1] https://lore.kernel.org/netdev/20261202095743.157195-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on
    BCM4908
  arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer
    AX6000 v1

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax6000-v1.dts       | 113 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts

-- 
2.56.1

