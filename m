Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608546;
	b=S7JDYHkiQkbZM5q/S6W+X9hrnjg0cg97czthRwiT/GhK5SmJSM+BM9urWPXi1ysKliE+
	 WYkYW12dsPAwh5WFzM8nWWDbX/QhgI1VTedj0KRxKUxI0+ypZq8u2OJs0rQTMbQu2JV5+
	 umoAojM+45LHYSpuQ1zq6gH8ZRQlMu33mKYEyLK1nf86CcbqygvFeekh/OUyU+SBmImJm
	 a8XujtMQv5fbS19hMpqUYSMNKROkqV77Xip7B2K9nvoYb7uaQW+B8aV3A2owuqzGkzoRS
	 hzeo5g9N8Uul2Yuhyq1d4BgkblLald5seiplbXfoV0KyhXQ+T1cjp+15aSPh5p7E7JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=;
	b=lULTOaqWrNS90NtZU370GQ2ep5rzb9JNebpsazwBkpU6qo8cuzq6sMmSot3Mvo9AFHDC
	 /n3H8LZEZFBXZ8UMtnGDn1QI4k495CxXh3FPvqNH5g24h/uCU4toMolqnTKu/IrkAuhZc
	 uxifXF7k0pupZKjamWE+JDJFlUOLDkQsa8gVJZ2UwelQMZPUneMI3KyjYBqQXBiV7h0CG
	 4M1nhXOAuEW9fgfmxkXNY2jhHcLxbR4pxbazm16mBhM+/VjuN0wcoeud9H7/nVoG4/742
	 8KNCsuqgrrm8K1D3wGH9sFNLUsGMrfgRoWYbYPE5jh124qZ/iEs+Clm1xJzdsi6KSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlQYt8wo;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C927B606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C927B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlQYt8wo
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ca0025c1so365300366b.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608544; x=1798213344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=;
        b=xlQYt8wolKz/G/5GfHJFa8wp4UHHTYKV7nLAReRjaFjVt0qRyYSMd2QsSF+TPD8AOE
         JuzeZsYRZG7x+O4GkDMYgjhhGHxF6inE9IkMUTyDO5ypz6otDebh/taE63jzMNw6bIDa
         XizsR4hfTs8ffF0cZ/zJk2wLZZlVsSnoOUi87qxvmlYovWOKPZJKUf4paIQwqe6FG+QF
         HWuRAp4C78vTLY0NsEbXcwPD11R4VFjpgf1LIb1gAbyvFp8SSU2AeM6XV6Vmbpz6yU1X
         BoT8QBkv9+8Eq1KgM7oiIs8RgaA2nEt1OJdMkssKZBLqM7EqrtVWXvT8MZwosdXacxzz
         Mj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608544; x=1798213344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=;
        b=LqLiUsJTdkZNirrNrx8gzSjBUf8WPLq8eOnVdON9PSIessGVZUEbneD5hzG6wSH/oL
         k3sz3Cc7zZmNIY0hJteaKV22yiGH4AbvI2smk69AfSi6UcQ2PsTyDnzJ6x3YpyGvnidP
         +eXnZFaTKUAyqrfsDHlg+BYeNrrISbljO1eXa8hvFa8IqZUCMUXtr0bBs4RoiXfs3LKn
         HWfyjdKodiRGiYVDUcZ+cdv5FbeHKAk1Q+ciHxj6jLhdzC8NwflPOK/Kt863ualBDtX2
         DXwrWZ3kKfp0tX7kSxLSQTdvo8xhAV1fysQNkFUaHGBXdzbdFLnwCPqO75U0IqmwGDTk
         xJnA==
X-Forwarded-Encrypted: i=1; AL+hErF5eqU/w/WO+MFHZrtQY6RBFHDX4gRvaPe8idum9FEJPut9+PhhMSoOuxqXbVXtvNdsynOoERg+nwlt@vger.kernel.org
X-Gm-Message-State: AB4q+uH8bGerie2yF8jNsOP4ECuJYFTg+7+2l2JaaG7YOsasd1VPnPCt
	vYqBu/LYENDDt+LGYUygvSiH3iEpsHXz/+YxSDh8Xx3IziqCe2njdJHqvj5V3+LSC6A=
X-Gm-Gg: AZFdTZcMbDb55NXmdcAFQLO8CH8PqvS7z9NVDWT7Qmxx3Hkmc+W05szBLei2OWqk8KN
	i4ZNWSalTZdwLggjwTL3/HO7AY431E2/QW6WxMytjk4dyl0EV5lXGy97OXmuAaeWKUwmEtrVFIw
	H/OfNN1lCFlpVQKOY/D2Wz0zmZT1wap27v0kgjM75AbhnQiWAqs4RmzrHnqt/stcBxXuwye3O5f
	3nKfOKwbVlicxoQ7Ih9CNCMVPFsgfuONSjCOcNCL6+NliYHBWL2Vr9+5R01CkulmhvUQ9gjsmne
	qNCcM53Vbi63mU9T6G14i7ZNLhghc5vZLokTD+oPi6S2OBaQhKZRKl08v51fPY4ktgSAPnGfRfu
	WfIN6JIBXK55pu/3hcbLP9zXnsPDnwkLWtIhpLq1eJzIQnAn7RSwuKzez720DCNSmbgWlVuojC+
	GufsRp9zlc31xB3CH/gg5HZ7fhU0LggQGcIGNWnS0OYhzc/81B9UhWPQhK4IEHJOcCmc+/q1jW9
	FyvldYFegNKfApGTb8Q+b9JaKXNX5BPCV3wmUFC5lCN+BxzrzFYLtLTsGe3UkXAdKzHRiGLZEIR
	Ab590vZQXJ5W7iaGakGMFFKo6FgBlZER2edgvQdAn27+9654ysgjHxaCC950MtpDCxTUwF5d53c
	9
X-Received: by 2002:a17:906:d555:b0:c51:24a7:deb7 with SMTP id a640c23a62f3a-c56a3273134mr439746266b.3.1797608543862;
        Fri, 18 Dec 2026 07:42:23 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm47778066b.32.2026.12.18.07.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:23 -0800 (PST)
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
Subject: [PATCH 0/2] arm64: dts: broadcom: bcmbca: add TP-Link Archer AX11000 v1
Date: Fri, 18 Dec 2026 16:42:15 +0100
Message-ID: <20261218154217.559880-1-kudzo51@gmail.com>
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

The TP-Link Archer AX11000 v1 is a router with a BCM4908, 1 GiB of RAM,
512 MiB of NAND, three BCM43684 Wi-Fi chips on PCIe and an LP55231 LED
controller on I2C. As on the Archer AX6000 v1 [1], four of its eight LAN
sockets are on the SoC's switch and the other four on a BCM53134, and the
2.5G WAN socket is on a BCM54991E PHY.

This series describes the same parts as the AX6000 v1 series: the
buttons, USB, the four LAN sockets on the SoC's switch, and the bootloader
and firmware partitions of the NAND. The WAN port, the BCM53134, PCIe and
Bluetooth need the same driver changes as on the AX6000 v1 and will follow
with them. The LP55231 has a driver, but which LED each of its nine
channels drives on this board is not known yet.

The LAN labels follow the case, as on the AX6000 v1: socket 1 is switch
port 3.

Port 7 of the switch is not described; with commit acd017c2d4b7 ("net:
dsa: bcm_sf2: don't warn when BCM4908 port 7 is not used") in net-next,
bcm_sf2 probes without a warning.

Tested on the router with an OpenWrt build of Linux 6.18.67 that carries
out-of-tree bcm4908 patches (bcm_sf2 and bcm4908_enet among them, and the
port 7 fix above), booting a DTB built from these files and the
bcm4908.dtsi of devicetree-arm64/next, byte for byte the DTB that
dtbs_check builds: the board boots from NAND, the NAND partitions are
found, the four LAN ports register as lan1 to lan4 on switch ports 3 to 0,
TCP between the router and a host on one of its LAN ports ran at 941
Mbit/s from the router and 889 Mbit/s to it (one iperf3 stream each way,
with the router as one end), and the EHCI, OHCI and xHCI controllers
register. Each of the four buttons was pressed and reported the key code
of its node, through OpenWrt's gpio-button-hotplug, which binds to gpio-
keys-polled. A USB 2.0 stick enumerated at high speed through EHCI in the
Type-A socket; in the Type-C socket it did so with the DTB of the OpenWrt
port, which has the same USB nodes. dt_binding_check reports nothing for
brcm,bcmbca.yaml and dtbs_check nothing for the new DTB; with W=1, dtc
shows only the unit_address_vs_reg warning on /soc that bcm4908.dtsi gives
every BCM4908 board.

[1] https://lore.kernel.org/all/20261202100006.157858-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on
    BCM4908
  arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer
    AX11000 v1

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax11000-v1.dts      | 113 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts


base-commit: 5922e72ae0d52c4776094ec1068993d1f1647697
-- 
2.56.1

