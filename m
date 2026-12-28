Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468337;
	b=hefFV4woxCwZrjKt+EwGoLXL0vM3ovGrZkaXu5oGzD3+TgpBqPe3h1EY5uG8ovHj3zH6
	 20i+1uds923Phyk4YL7mxfCDmnmlIDGuZ7eik1rGHiaW5Xl/K1dMruHGCpxBGdWtKp0W9
	 BX5eU3euTaPE7rPtJ1eK717VBnoCMvKy5lLZEX/jxX3V/kZXgZ14zb2pA/Q7s7nfcH++c
	 FnZtERTLfNhZeVm/+ecTqFp/2r/fKcIhdeUAcLkh4ye4t6/cLd9FaKI8/TrsW+Ezyu8cJ
	 O/7uIRsmpycNxuz2TMrQqxGxwVBHQCKmxZ05sdBhJ3r6E1aZ7mYTA9U7DTn+LMCREFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jHa23jtv1j7QvqnH+XTS6eSCLrgHJYF/SiHO1o7s8b0=;
	b=gB4CeWw9Efcw8VJxLTcGzc7/fFa+ievYTIhwS/qd15vqi+sojhJLCOh5kDoKl1iBPL53
	 VauuBmQKl79Rm3dQKhNS4JDe2B8Cr0H+pY2s/vbEiD7keawqpZU+erw41R5+MyroEG4Gy
	 RB89yrGNRrjSAKtceoFbB23uSoIxaLOVjKkzmWRsXhHmrOiL4pMAwXCbb1JqPTWPDVMTe
	 SFuPjrh5Ks7ujXvIhtDDqISlk1Wiref5FIRZmEU1Jh7R19wp6gax2/BMypYwa8QlA//fg
	 DGDFT/rq1O+euhtrVesWEygDSOD4w77YmEbbvChsOTmC6bne1R0EoeTVPtUp8UL8Ojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUOMRCQk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261BE606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUOMRCQk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BEE31F000DA;
	Mon, 28 Dec 2026 14:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468336;
	bh=jHa23jtv1j7QvqnH+XTS6eSCLrgHJYF/SiHO1o7s8b0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DUOMRCQk/GafRPX+HWV83p73gW1qTVuCoU7dL9BRFNuHS2F5zdXCEV2O6220TTjLA
	 45fwRmp0Pn+Ffw5ar/pVuLmTlZrIZ2wI916UZTzV1m9s0Gg5DkQxah54TDQCcVzzVN
	 2ChLOJcVV2Xg8yjLIqAdtmdhEkQAvHU4+YdLPesE33kHFCx9BBpqIwDyAX0pD0zmVd
	 R3pWRs4/eZB7oj68xmEbQYl+Tq+rFrkiNsnEOlY7elLXMI6cBeKYoLPlu0/ehxNHXi
	 hhvUHSffWCLFQjPshZu9NYi63oTi2kPPdcNPuqGPDLEHBNtQvowSGM0PQmZlQ1RCr4
	 z1q9F68u/afRg==
Message-ID: <sashiko-outbox-290533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] riscv: dts: spacemit: k3: add USB3 Port A nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Iker Pedrosa" <ipedrosa@redhat.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261228-usb3-phy-driver-v1-4-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-4-afedf9d632da@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 14:32:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: dts: spacemit: usb3a omits phy_type contradicting dwc3
  core
--

commit 01869a9ba307f2359dc3cd8ed3f05ee92809bc9c
Author: Iker Pedrosa <ipedrosa@redhat.com>

riscv: dts: spacemit: k3: add USB3 Port A nodes

This commit adds the DWC3 controller node and its USB 2.0 and USB 3.0 PHY
nodes for USB Port A to the SpacemiT K3 device tree.

Link: https://lore.kernel.org/r/20261105103125.2727341-1-chunyan.zhang@linu=
x.spacemit.com

> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/s=
pacemit/k3.dtsi
> index e89d2cc5ca8cc..26d7bdc5fde37 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -687,6 +687,44 @@ gmac2_axi_setup: stmmac-axi-config {
>  			};
>  		};
> =20
> +		usb3a: usb@cad00000 {
> +			compatible =3D "spacemit,k3-dwc3";
> +			reg =3D <0x0 0xcad00000 0x0 0x10000>;
> +			interrupts =3D <118 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-parent =3D <&saplic>;
> +			clocks =3D <&syscon_apmu CLK_APMU_USB3_PORTA_BUS>;
> +			clock-names =3D "usbdrd30";
> +			resets =3D <&syscon_apmu RESET_APMU_USB3_A_AHB>,
> +				 <&syscon_apmu RESET_APMU_USB3_A_VCC>,
> +				 <&syscon_apmu RESET_APMU_USB3_A_PHY>;
> +			reset-names =3D "ahb", "vcc", "phy";
> +			snps,dis_enblslpm_quirk;
> +			snps,dis_u2_susphy_quirk;
> +			snps,dis_u3_susphy_quirk;
> +			snps,dis-del-phy-power-chg-quirk;
> +			snps,dis-tx-ipgap-linecheck-quirk;
> +			snps,parkmode-disable-ss-quirk;
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Should usb3a specify phy_type =3D "utmi" like the sibling spacemit,k3-dwc3
nodes (usb3b, usb3c, usb3d, and usb2_host)?

The commit message states that the dwc3 core never parses phy_type, but
dwc3_get_properties() calls of_usb_get_phy_mode(), which reads the
phy_type property.  When phy_type is omitted, dwc3_hs_phy_setup() skips
programming DWC3_GUSB2PHYCFG_PHYIF and DWC3_GUSB2PHYCFG_USBTRDTIM,
leaving those fields dependent on reset or bootloader defaults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-usb3-phy-d=
river-v1-0-afedf9d632da@redhat.com?part=3D4
