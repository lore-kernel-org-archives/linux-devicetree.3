Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579492;
	b=NSewvkcAOsv+fgsL9tu9vjPXSb8RXVIGEMuEGVrEFMfO8YOaUzLLEHrIY5bbyYOsE8GN
	 e+XMOVcjhLYatha5lowHh17T8wu+LOZGAPIHFhqnOGHl7wCSauIyEK2SS1BUcRFXLffeV
	 dpywx/IP1Fhp4Spdj6eMzohcrMFSXjhQaAX4lHJiO4FyDeDm+Zz+1M4x1LbWh7zq2gD1j
	 oATuChvzpfQpU9nsRYDkWMPqDaElkmzEcm/EcZfG5gY288lsIPE1sgqB4YAcM0rPUnCX5
	 5ckl9pm49Bul26o7moAVNvfAeGwrIkzeh7QnmN7M91TmcULhCiQpomRGREZw9kgTBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qiAvnol686yhiO2mZsWew8I63tqz4LnCdvVszyf8RUo=;
	b=hXRy8vuX8y67SGGuhlehlF8Pq4k3nyymKCckpCLfCdxw8A3Mv/kCv9o1u+doLJn8eAeL
	 ei7NS8lSBqj+COc5V4u1yg+FEaWiCs2UxGZ3zALWA+aldItAyhBl9eyPUOxD0/nC/E4qu
	 pFPXU19ZPDuMr4HMso/D78eXRqbriC0nZNccrYhCnIc8dPVTHfdYiNgby167Zr21oJSSI
	 FmXdhzuKBjKEkjr8cEcvnXSSU31IPr4epElK1JwtHV9i3tyt16NWFBcf/yESO7W+P844I
	 c47mElBss4OkGqot+KnvzC8LPhEVnVFhd2m0JOmF4OyCJgSk9/RJb4oUEmP/gOU0aGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TaTmdA/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0875F606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaTmdA/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755C51F0092B;
	Sun,  6 Dec 2026 17:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579491;
	bh=qiAvnol686yhiO2mZsWew8I63tqz4LnCdvVszyf8RUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TaTmdA/lBfA98HFXhpKhQ+5mUPQo46IYqeXtNDo3Ac6RzHw7NsEsVdQT+GwgTwojj
	 BDmSF31cNG4bLg7pR8/cpDBRtJsnyZTgLVeChn/zetiF2G3lu4BuIABPNuCkw7ES/s
	 rgTVubgAK1p8ZFLGqjVkhYYzJ0R66tYtT6Dswh/PNIiJjtZMKc1SPHI3YD47FdauwR
	 p1m5/2dCKK4Wji62gs3Vhi6zI8dbrbWPIsE+1yLcC6ee3a8SzGI4UZaQkNUeyultML
	 X8wAo1v9PotbCkYHplj/0q4P2xhpYoOAoNfP2XnZaWDfUACnuH/0a7LC/I4ArTlaqh
	 cfH8h+VTC7+jA==
Message-ID: <sashiko-outbox-252679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: rockchip: Add Mixtile Blade 3 U.2 PCIe
 endpoint overlay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ricardo Pardini" <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-4-49e5e73f3968@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-4-49e5e73f3968@pardini.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:51:31 +0000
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
- [Low] arm64: dts: rockchip: undocumented vpcie3v3-supply on pcie3x4_ep
--

commit 10a71bc7c346a8301ba2aaa392e82fc3a56e3f48
Author: Ricardo Pardini <ricardo@pardini.net>

arm64: dts: rockchip: Add Mixtile Blade 3 U.2 PCIe endpoint overlay

This commit adds a Devicetree overlay for the Mixtile Blade 3 that splits
the U.2 PCIe 3.0 x4 lanes into a x2 endpoint on PCIe3_4L and a x2 root
complex on PCIe3_2L for board-to-board links via the U.2 breakout board.

Link: https://damwold5pt25n.cloudfront.net/blade3/file/Schematic_Blade_3_v1=
.2.0.pdf
Link: https://downloads.mixtile.com/blade3/file/BLADE3_U2_Breakout_Board_Sc=
hematic_V110.pdf

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-e=
p.dtso b/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso
> new file mode 100644
> index 0000000000000..54c6e0fb40fea
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso

[ ... ]

> +&pcie3x4_ep {
> +	num-lanes =3D <2>;
> +	vpcie3v3-supply =3D <&vcc3v3_pcie_refclk>;
> +	status =3D "okay";
> +};

[Severity: Low]
Does adding vpcie3v3-supply to pcie3x4_ep introduce a make dtbs_check
warning on rk3588-mixtile-blade3-u2-pcie-ep.dtb?

Documentation/devicetree/bindings/pci/rockchip-dw-pcie-ep.yaml enforces
unevaluatedProperties: false, and neither it nor any of its referenced
schemas (including rockchip-dw-pcie-common.yaml) declares vpcie3v3-supply,
which currently lives only in rockchip-dw-pcie.yaml.

Since rockchip_pcie_probe() consumes vpcie3v3 in both RC and EP modes,
moving vpcie3v3-supply to rockchip-dw-pcie-common.yaml in a preceding
binding patch would let dt-validate accept this property.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-rk3588-mix=
tile-blade3-v1-0-49e5e73f3968@pardini.net?part=3D4
