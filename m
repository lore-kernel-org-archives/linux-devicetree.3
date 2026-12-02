Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225064;
	b=tsAeE3sgL1JtoGSGKW/UCOl1wZiYJspgRgfb0LELwLh53aol8yjTLerhX1cywncIDJpT
	 OXZTk42qZoAifsnUvG6yRHe7IeS2Vjh7zKAVAlSFzpMcsnCjn9pwDuN5GPegkdDgiVfJl
	 ZZsE21gLfpS1P09P9yUpk/Maf+SksSe/yyXS2ROFo720A9azlwbs97Cf9zh+gAFFbJZBW
	 umlcivnM1TsCWrd3PJUiSDTzZpL+rReGCyDZqlkTJKvnCLVevowKhFHQ4Vtgcu6ex6KMR
	 K9Srew59JboVsNCUOOkVFmS+zk97PxAc8jmQtvlDlMj3vRyk4+oqzZkSoed1SPKqaKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DCmq8+tI0GsDLmC5TIvJ0yIUUdlwDLnhaaOl2uh4o/w=;
	b=tpiyl/ujeAz9mL6KBjS5mswwcztIcDlXVpbFTUgw9bo/BJex2zHqOJMZ1ZL09lZvl0rU
	 d5mSXIj0RVJ0s3EII3/esh9mJXSndWu4GTZ13Ry4HEqs4MyAhQMWPJ2YOuxPKfz4zsTSC
	 SuZNf6hmB9xYTYmpuXewcNJDdidqsa77hjFos12hBK8AfTiKwF4X/qqkVXa6EtateB963
	 /Q1L1ffeDrCyCA0bt9yvh0oaYpMHO2ys5ckcR2v1ScocoZbEZpNS7igDUpDDnowGYCHt9
	 nxOcwxo/jdkZNImOr8lxLlyQ4XyKjZHIFf/ne2jxA4PmtJ69EKtgApKMn1AKyRr4TVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8hl6Ch3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0193E606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8hl6Ch3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A841F008A0;
	Wed,  2 Dec 2026 15:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225063;
	bh=DCmq8+tI0GsDLmC5TIvJ0yIUUdlwDLnhaaOl2uh4o/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c8hl6Ch3B8wanqEYkgUJYy/kKa+l6AHC5xoPGDct2iLSmvsT+ny1DXavr1LxrA0lu
	 8n2L4235G9SVguu7+7mEFwqomfQcytLq02yH2GpD7hh92qqEu9smCqKS0qiD8ZNdnk
	 h8nOFrXOfN2qHxdf4vVb4bpUtXWIqlaZmQfofWnoAIfbqCyGV8zTEf7ed7Ka53ZUr5
	 DMy/z4D3qiJHHM9I3HiKlw5yqrwbMo01yVJbxjHCoivey664bw9xyfjT1kkW/2a2fF
	 haAO2OyZ+AuKv0/xrQgm3ravDOfdqlgr6G01W8MU47/bWtORB5DWPQbjuY2g8NCjuI
	 G/vijAuld0dTQ==
Message-ID: <sashiko-outbox-246086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/22] arm64: dts: ti: k3-j7200: Fix QSGMII overlay
 by adding SERDES PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-1-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-1-0b493387347b@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:24:23 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: ti: missing SERDES PHY on cpsw0_port2..4 in J7200
  QSGMII overlay
--

commit 9308aaccf0ec64c66667e093bd8f8f0c3d7d8571
Author: Chintan Vankar <c-vankar@ti.com>

arm64: dts: ti: k3-j7200: Fix QSGMII overlay by adding SERDES PHY

This commit adds the serdes0_qsgmii_link PHY phandle and phy-names to
cpsw0_port1 in the J7200 QSGMII quad-port Ethernet expansion overlay.

> diff --git a/arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso b=
/arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso
> index 6432ca08ee8e4..4824d53c95bb3 100644
> --- a/arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso
> +++ b/arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso
> @@ -32,7 +32,8 @@ &cpsw0_port1 {
>  	phy-handle =3D <&cpsw5g_phy0>;
>  	phy-mode =3D "qsgmii";
>  	mac-address =3D [00 00 00 00 00 00];
> -	phys =3D <&cpsw0_phy_gmii_sel 1>;
> +	phys =3D <&cpsw0_phy_gmii_sel 1>, <&serdes0_qsgmii_link>;
> +	phy-names =3D "mac", "serdes";
>  };
> =20
>  &cpsw0_port2 {

[Severity: Medium]
Should cpsw0_port2, cpsw0_port3, and cpsw0_port4 also reference
<&serdes0_qsgmii_link> with phy-names =3D "mac", "serdes"?

am65_cpsw_nuss_init_slave_ports() skips disabled ports and calls
am65_cpsw_init_serdes_phy() on each enabled port.  If cpsw0_port1 is
disabled while any of cpsw0_port2..4 remain enabled, serdes0_qsgmii_link
is never initialized or powered on and QSGMII link fails on the remaining
ports.  In k3-j784s4-evm-quad-port-eth-exp1.dtso, all four QSGMII ports
specify both the gmii_sel PHY and the shared QSGMII SERDES link PHY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-phy-cadenc=
e-torrent-ng-v2-0-0b493387347b@bootlin.com?part=3D1
