Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844862;
	b=e7KWVNVacVqN6jHEyKZaeiKlNQVTEHQNNbTyDrUIIW9DbGfA7C6LpZWzhiONOFT5/sAk
	 JY9Y5ZPBphEHb15mwpYWA1xyGtJY9da6cEcjP0cKM55/bTOOHDmZnahjjGMnzgFzO7e8s
	 DKkNGxkoKMGsnUK14xZxD2Hgr7aoXG1qgLa06vjIlIOSArBJCCx1SMEVmDkGn94XB2ghj
	 ZGS0tOSGigAn09ASyn7zX5Kwg5tqvAN5bJwoUZZbvnsuK/o7skRMdSaBpMxuIeARqZS8m
	 xLQXEcSB1YW76AkcFpbRpuH1T2xy31A1HUiiJD2gSWxkWFHwSRhzBzxPRGyvoiZaMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hOR9Izm1nQM2aHwtob4eaUIbwqydzu86iJJ/e4+OnGo=;
	b=NMrUL3ITju6rspc4aRaL1NlOWsMT4D80WE4H8o8rDF5u5m5k46CRBrwMGODwPDZHJHT5
	 nFBVOacMNkiF2l8jmchp/zqIIsNEI0ldzdNS/DgsaziQfRJFnCxacWsRdRooSY4yIkge8
	 JAVz1Md3gaiWdaz7EHEAWO/S95Nu08sT2bY2gdqFrJsr5F3JHFijc3cId6hCTrr7+uRue
	 veYygq70EUuyXrVDw9taDPUY7Xih7PHBec7zl2VKlHdqg2L/qrAUuHMPbL6UV+Yl5vk4O
	 Qo0fSl0dTJE9Zu3RzD58MPkbUzZHotdRh49buuaSY907yMUXzyqAEGQWh3tCPgQ+ANQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTHJjZNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C552606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTHJjZNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A5F1F00936;
	Wed,  9 Dec 2026 19:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844861;
	bh=hOR9Izm1nQM2aHwtob4eaUIbwqydzu86iJJ/e4+OnGo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CTHJjZNjUmmct4Byko8db2Jea6e7JBKlW6hwfMO5d6cSiBQShvlzFSMwW5tTigRRM
	 tYCwtgksvnJr/OYxdL4QU+FONwo4n5AFWnnrdEfu/PIPncCSA5rhBoEBEOqwpPg+1o
	 fRY/MjOOwljqbgypjOv4s5Iqif9lliC0+Hiu3xsaUI2GNQ5w30Hx74LfqCymZ7jTkm
	 MgdlD6O7IJdqB5Zd+jI2OTiUuKCIPUc+uSvjRzn4NX0NWfWc5bUYf7AIVd5P1zfpS7
	 uJMtfLbUpszDJkeW9EVdcsi8XpfYSEVOqTbPz1TagH9/91H3V5QmMCIdW1TKLa3ESc
	 u1MEqStgUR3GA==
Message-ID: <sashiko-outbox-259505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jennifer Berringer" <jberring@redhat.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209192408.2214327-2-jberring@redhat.com>
References: <20261209192408.2214327-1-jberring@redhat.com>
 <20261209192408.2214327-2-jberring@redhat.com>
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
Date: Wed, 09 Dec 2026 19:34:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] riscv: dts: spacemit: undefined pcie*_rc labels break
  k3-com260-ifx.dtb build
--

commit cf0105c1a4f889d258093fc66faa2f5730b90419
Author: Jennifer Berringer <jberring@redhat.com>

riscv: dts: spacemit: k3-com260-ifx: Enable PCIe

This commit enables PCIe nodes for the three M.2 slots on the K3 CoM260-IFX
board and adds the corresponding pinctrl configurations to k3-pinctrl.dtsi.

> diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts b/arch/riscv/=
boot/dts/spacemit/k3-com260-ifx.dts
> index c5c5e6d449186..4cb7dfdcf7acd 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts
> +++ b/arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts

[ ... ]

> @@ -76,6 +84,43 @@ eeprom@50 {
>  	};
>  };
> =20
> +&pcie0_rc {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pcie0_1_cfg>;
> +	num-lanes =3D <4>;
> +	status =3D "okay";
> +
> +	pcie@0 {
> +		vpcie3v3-supply =3D <&reg_sys_3v3>;
> +		phys =3D <&combophy 0 PHY_TYPE_PCIE>,
> +		       <&combophy 1 PHY_TYPE_PCIE>;
> +	};
> +};
> +
> +&pcie3_rc {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pcie3_0_cfg>;
> +	num-lanes =3D <1>;
> +	status =3D "okay";
> +
> +	pcie@0 {
> +		vpcie3v3-supply =3D <&reg_sys_3v3>;
> +		phys =3D <&combophy 4 PHY_TYPE_PCIE>;
> +	};
> +};
> +
> +&pcie4_rc {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pcie4_1_cfg>;
> +	num-lanes =3D <1>;
> +	status =3D "okay";
> +
> +	pcie@0 {
> +		vpcie3v3-supply =3D <&reg_sys_3v3>;
> +		phys =3D <&combophy 5 PHY_TYPE_PCIE>;
> +	};
> +};

[Severity: High]
Are pcie0_rc, pcie3_rc, and pcie4_rc defined anywhere in k3.dtsi or its
included files?  Neither k3.dtsi nor k3-pinctrl.dtsi defines any K3 PCIe
controller nodes or these labels.

Because arch/riscv/boot/dts/spacemit/Makefile builds k3-com260-ifx.dtb
when CONFIG_ARCH_SPACEMIT is enabled, these unresolved label references
break the dtbs build in dtc.  The prerequisite K3 PCIe nodes in k3.dtsi
need to precede this commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192408.2214=
327-1-jberring@redhat.com?part=3D1
