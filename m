Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580014;
	b=tyNZd+4gnkq4ESCDoWSH12XKJWESSvaYJ0tW6AUhYkfhibNycCy4iAANQ51xvT5Q0olt
	 Bw0WtHaUyZSQMGCaRYBRUQhoBKeTtj/7g0sdcwZs6qo88r0nrtSkMG+2pTSMApA9UG4y9
	 4Zpg4vua8pePTcbJHJS/QdG9BH4XoPF9AjT+c8HOaBpxtN9ilaCEoIH+XT3L7ydZPML8B
	 StYtGQuVALxgMdFZTbUmgJEr7iPzh5SQrQsIBDFNDW8+sRKI5uYJELKedFviP7SGd/rfR
	 YjNNFG2enegmCs5VqWoi3kLUHCGz4sQOlnS4H9dkpY2sXaqk1xzkG67a0BsMY22+zlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=V+ixE88BoN0BaSBy2xUVeoBuMIpoL5Vhn7rRb4im3UI=;
	b=DZlb8Fofn3YVDaVC80mkdjHr3i4tpkVFyXoxG6ip6URsqcHZWo3pIDGSUczZoXDZuhnZ
	 fp/PDO3KImm/5zS6eTGLmn2MUoOQGNr/ZiNFusacXrIRKtOMi3PmV5nst+JmZ1+DsOc+k
	 pYVATAF7t6Hdgv76L/3fBt0IrbtLTHgzV3xfiRyYQJdqtJMwnFZ5E9EdY4oHiuyPQgxys
	 LN3KYfDUwgSvj1QxEhzoehdMcW70wnEBlthoBRGlYlH+LULt5j7SQiPRtx8y9ZW6gQgVx
	 tTCQw957MvhX7pYG+oeeLXeJM8NCXhGEL8fBg1lSW1golVOGxxhVmMKa62zGGcxiVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsQcQmSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19201606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsQcQmSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F2E1F0093B;
	Sun,  6 Dec 2026 18:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580013;
	bh=V+ixE88BoN0BaSBy2xUVeoBuMIpoL5Vhn7rRb4im3UI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RsQcQmSFaFmVbAV3ZSzVtnQjDos344iKiCJGt+oUolj+3Wuxmc65PK/RAxRfhe7mr
	 Ayif9u50Cpk35h8BLZdffOhOFiUj7ObAJ7e8XPgsK/o54FqhBrF+bRJYVqGATgD0Cu
	 cg2Y84nIvj7Zqi/gax5jLYn/zBvk8reFWDT0hhetpGOuSIvCtcv/E67SBWWxj7hTM5
	 RVMi9GSXqlAi4VtO3Yc56QWT6giXxj7Qcof4uYz4awwZL4SKMTEuiV/2lpUtr/1i74
	 pGCAqtL93ymIYGMzBOPV8V5IXSUH6ArOpOxOzYqaCi3DjgBwSN7P6Rldu5fL54WkBl
	 eD+/GU0rpuTTQ==
Message-ID: <sashiko-outbox-252687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ricardo Pardini" <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:00:13 +0000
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
- [Low] arm64: dts: rockchip: root port bus-range includes primary bus
  0x20
--

commit d60bfee17b275eb0289d22f9e811579f2b6ec644
Author: Ricardo Pardini <ricardo@pardini.net>

arm64: dts: rockchip: Add Mixtile Blade 3

This commit adds the devicetree for the Mixtile Blade 3 RK3588 single board
computer and enables it in the Rockchip Makefile.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3.dts b/arc=
h/arm64/boot/dts/rockchip/rk3588-mixtile-blade3.dts
> new file mode 100644
> index 0000000000000..34baa415754ce
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3.dts
> @@ -0,0 +1,1319 @@

[ ... ]

> +&pcie2x1l0 {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pcie2_0_rst>;
> +	reset-gpios =3D <&gpio1 RK_PB4 GPIO_ACTIVE_HIGH>;
> +	status =3D "okay";
> +
> +	/* ASM1182e switch with two RTL8125 2.5GbE controllers */
> +	pcie@0,0 {
> +		device_type =3D "pci";
> +		reg =3D <0x200000 0 0 0 0>;
> +		ranges;
> +		#address-cells =3D <3>;
> +		#size-cells =3D <2>;
> +		bus-range =3D <0x20 0x2f>;

[Severity: Low]
Should this root port's bus-range start at secondary bus 0x21 (e.g.,
<0x21 0x2f> or <0x21 0x24>) instead of <0x20 0x2f>?

The pcie2x1l0 host bridge in rk3588-extra.dtsi owns bus-range <0x20 0x2f>,
placing this root port on primary bus 0x20.  A PCI-to-PCI bridge's bus-range
covers only the subordinate buses behind it, excluding its own primary bus,
as the downstream switch bridges in this node already do.

Current Linux PCI enumeration only parses bus-range on the host bridge, so
this does not break Linux at runtime, but overlapping the primary bus
violates PCI devicetree conventions and can mislead other DT consumers or
stricter validators.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-rk3588-mix=
tile-blade3-v1-0-49e5e73f3968@pardini.net?part=3D3
