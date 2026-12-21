Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.250.237.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890016;
	b=b+hmr2+0HWU7w9sApCpNMh97xaxfC5ZtSxVCAwUj8JBIhDNTPacmlGsti2pjJ7m7J1Pl
	 H8GE0f6yZx8nY9FB5NMn7xAnFNxpxwRNrgCBKk9FRKycAY3ksdV3KYiEm1EV6eQ7+o7j0
	 qu8rTr+NGCiWjp3PY5w78yqA53gS3atrdyKQ7PCkQ53An1p2TWO4n8V6/C3SaZFhi+Xxl
	 ZJa7q0KWrHhSeM5+flFIjfxzon8htvRLGZckBstmIOmIcZzJRWynREcOcx00DA/TlnIVb
	 BbhqfZz7cueduIdOfxT9amxuil9SndXi8boydGJT3xwAQa0kABUkinOKxLzY9du4LbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890016;
	h=DMARC-Filter:DKIM-Signature:Message-Id:MIME-Version:From:To:Subject:
	 Date:List-Unsubscribe-Post:List-Unsubscribe:Cc:Feedback-Id:
	 X-CSA-Complaints:X-MJ-Mid:X-MJ-SMTPGUID:X-REPORT-ABUSE-TO:
	 Content-Transfer-Encoding;
	bh=FSmWKibLZGlmccokR+vF58mI1KxbN4IhkH9jrtTO+fQ=;
	b=kgk/N2osdD0uaWubdOROlbzlbFUeXtIInWPl8KtNHld5x/VPtDNt65Lq8zABqiqN/EtA
	 scFRHs663hY4kurX9SfV2RAVQt7JBZxBFU1Tpx67cQFFD4sYqZEADz1cvjSMMaSyh1K00
	 5LA7b5L11xb7sjspY2t/pMZMOVJTrATE+zjXDcOSqj7v0V66YOPES9WWXRBHGhlII83tc
	 SBrEeZwdCRmarbjP8v+QgOFSvgBWNLgnK7yC5RCMknUcZ8EzX4UC5b9BSpIePp11rEncs
	 lGu0mL6X9NYpR/hKasnwo6/kSHz5+GYynLBQgvVaJkYGhn9KcDMgVJ04j2FyntANxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retroduction.org;
	spf=pass smtp.mailfrom=a3529079.bnc3.mailjet.com;
	dkim=pass header.d=retroduction.org header.i=alex@retroduction.org header.a=rsa-sha256 header.s=mailjet header.b=R+DzdSVP;
	arc=none smtp.remote-ip=185.250.237.59
Received: from o59.p38.mailjet.com (o59.p38.mailjet.com [185.250.237.59])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7435C606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7435C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retroduction.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a3529079.bnc3.mailjet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=retroduction.org header.i=alex@retroduction.org header.a=rsa-sha256 header.s=mailjet header.b=R+DzdSVP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; q=dns/txt;
  d=retroduction.org; i=alex@retroduction.org; s=mailjet; t=1797890012; x=1797897212;
  h=Message-Id: MIME-Version: From: To: Subject: Date:
   List-Unsubscribe-Post: List-Unsubscribe: Cc: Feedback-Id:
   X-CSA-Complaints: X-MJ-Mid: X-MJ-SMTPGUID:
   X-REPORT-ABUSE-TO: Content-Transfer-Encoding: To: From:
   Sender: Subject: Date;
  bh=FSmWKibLZGlmccokR+vF58mI1KxbN4IhkH9jrtTO+fQ=;
  b=R+DzdSVP40beosD2M/uZlwoaQncUeId1b09qC6Ir3fFTYDYlsomAsmf2w
 ujhTLnn6gYj6cyGa2RM/pd4WszprDcLQBL/KxBMLrJCEIiQf4egWCX6NfTIH
 UiDAqFxvFjK4/rPLdI4AdzGdaGCx+xWyX2TPwBVLDhVzcuCWdknkW4Q/NBaW
 I/dow3L/4G8d0UOhXrp0DCSed20Njsuy/JL2VexZpNXKzwV4ymHkMcmrcgF9
 0VZLIGlQTz2myAKz2hPkjUgB8QRfDO6LZ/smDpiqslQQ++rNzGmOBZ1WAHW7
 37i2M7erCAc9H6pOLlmpvFmaLd/TceQuYl0ammVAoLNPw==
Message-Id: <2b0d97bd.AV0AAKnwFvEAAAAAAAAABIv2H-IAAYKK2DYAAAAAADXZdwBrKZ_c@mailjet.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Alex Rau <alex@retroduction.org>
To: andrew@lunn.ch, gregory.clement@bootlin.com,
	sebastian.hesselbarth@gmail.com
Subject: [PATCH] ARM: dts: marvell: armada-385-linksys-shelby: add wifi
 radio reset GPIOs
Date: Mon, 21 Dec 2026 22:51:54 +0100
List-Unsubscribe-Post: List-Unsubscribe=One-Click
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Alex Rau <alex@retroduction.org>
Feedback-Id: 42:3529079.3193463:MJ
X-CSA-Complaints: csa-complaints@eco.de
X-MJ-Mid:
	AV0AAKnwFvEAAAAAAAAABIv2H-IAAYKK2DYAAAAAADXZdwBrKZ_c0CIxBE0qRKm5s2w6Ar39sAAwunc
X-MJ-SMTPGUID: c1ea5b5c-9658-42ab-b627-22a8eee3802e
X-REPORT-ABUSE-TO: Message sent by Mailjet please report to
	abuse@mailjet.com with a copy of the message
Content-Transfer-Encoding: quoted-printable

On the WRT1900ACS, mpp45 (gpio1 13) and mpp46 (gpio1 14) are the PERST#
lines of the 2.4GHz and 5GHz 88W8864 radios, but the device tree does not
describe them. The kernel cannot reset the radios, so reloading their
firmware or recovering a hung radio takes a reboot of the whole board.

Describe the lines as the reset GPIOs of the PCIe ports they belong to
(pcie1: 5GHz radio, pcie2: 2.4GHz radio) and mux both pins to GPIO, since
the boot loader leaves mpp46 in the PCIe reset output function. The
WRT3200ACM uses the same two pins for the same purpose.

Tested on a WRT1900ACS with OpenWrt and kernel 6.18.68: after unbinding
and binding the PCIe controller, both radios load their firmware again
and clients reconnect. Without this patch, neither radio responds until
the board is rebooted. Both radios are also found after warm reboots; a
cold boot was tested on 6.12 only.

The test used a patched build of the out-of-tree mwlwifi driver, since the
unmodified driver hangs in tasklet_kill() when the controller is unbound.

An LLM (Claude) helped find the reset lines and draft this patch.

Link: https://lore.kernel.org/r/20261023175302.2102555-1-mikysal78@gmail.co=
m
Signed-off-by: Alex Rau <alex@retroduction.org>
---
 .../dts/marvell/armada-385-linksys-shelby.dts | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts b/arch=
/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
index f1b1f2241..f4a636df3 100644
--- a/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
+++ b/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
@@ -142,3 +142,26 @@ partition@180000 {
 		};
 	};
 };
+
+&pciec {
+	pinctrl-names =3D "default";
+	pinctrl-0 =3D <&pcie_reset_pins>;
+};
+
+&pcie1 {
+	/* 5GHz radio */
+	reset-gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
+};
+
+&pcie2 {
+	/* 2.4GHz radio */
+	reset-gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
+};
+
+&pinctrl {
+	pcie_reset_pins: pcie-reset-pins {
+		/* mpp45: 2.4GHz radio reset, mpp46: 5GHz radio reset */
+		marvell,pins =3D "mpp45", "mpp46";
+		marvell,function =3D "gpio";
+	};
+};

base-commit: d0fd217d21c00c6c6214b785a7fed441839130ce
--=20
2.47.3

=
