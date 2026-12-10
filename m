Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907713;
	b=XwRgunvcYFeqHn6xPjdv8HL5xSJ/bOD6OPEBs+q+1OnK6c3zdrzbhd+Oy27YJhAIeQo9
	 qZq0na7FiLExvl22Znn8dha9gSpyzIiRcib9vM9+E0QdRbMoqYaOY5JYsYXSq0IjcCvJi
	 HicrjWo+5QDGO2dFeOd9AFLCjxTKu1kb71/oPoSuejhiNHn2orTLGoG56qBXM1g5W6t0P
	 J7GEE+Sw0JZ5MK/JWedUOollCp7W5K/7ioIBRn6WeyIFy6+JYEA8hD7rlRXqiyRE8YGCU
	 azzm10sOrU4EfqBjYwhOlnnPbJ4bT5snx7UqunthstyfLDRX79oZkUjDKR1+NjO8P9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cR3LW7UJmKOkNiMVTV/0czywIFOaGYmZ3Vev0a1ghzY=;
	b=bjH25nyZG/6739OO/rXIgDF0cB3iyTQHEwyE7e0pTDqgXXL8ki+QdtnAbcAaAINSIb+h
	 Shv0upH4aDyrkef+TszgH4XlbuzsUGVYyUZsuSgICrXxT6XIoxcmETyoLJHmz2nLMhKpH
	 BewNxS1+Q0TZa/EGwV62kP4iCoWxDNpbthxlS/wlorZ195/R2cXwishh2qlov8f16KO/R
	 Zsud16cjN3Ev++LLUi+QULNk5zYO9xZI2ZcnGiNBva0gZOmvUF0DH+E9x5H0w9DXJ7XfZ
	 phaN3/enZ44ba65KMgAcAvKG/NAL4+POol0855w/BHvpqsWQB1bfADe48YuWUe6mt5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgcpyCva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C60606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgcpyCva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A751F0092B;
	Thu, 10 Dec 2026 13:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907713;
	bh=cR3LW7UJmKOkNiMVTV/0czywIFOaGYmZ3Vev0a1ghzY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GgcpyCvaT53UnNdkloDF/T4Co1w42WkQhTSv7G46GyDbcjZUsdQqz5+84Ry8BcOTa
	 XEmdBZwkFiCUoMlhi1p9nEw9J8iW8JgVT3tLKaIn0q7b2roqjaVbfK4FMayw4YHlZA
	 Yh4/LTpUcX/4Ovaafqxw9a3IHiZVU5szL8LGYjqnJzZdCfUR2JJHJOLzDPWBs8Vm8d
	 Sthm+pFfOT3AK+4pfUf7Abt3GkAv9/qVFUl9YF1r9AIf1lz0KIMfW5rMLl4LbINoWN
	 up85ojE8LN+zxhlNotVCqTAw+LYS2y+JdICFB7FKt7qeGHQRUWBQ2wryW2GVdh4ya4
	 W5CcO1VH3t3sg==
Message-ID: <sashiko-outbox-261111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: mstar: add the M7642 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210125000.7-4-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
 <20261210125000.7-4-emfox@debian.org>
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
Date: Thu, 10 Dec 2026 13:01:52 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] arm64: dts: mstar: undocumented compatibles in m7642.dtsi
- [Low] arm64: dts: mstar: unsupported clocks property on
  arm,armv8-timer node
- [Low] arm64: dts: mstar: non-generic node name emmc-pll@1f247e00 in
  m7642.dtsi
- [Low] arm64: dts: mstar: deprecated fixed-clock node name oscillator
  in m7642.dtsi
- [Low] arm64: dts: mstar: emmc_pll reg carves a 4-byte register from
  CLKGEN0
--

commit 2a05e4f943596978196fb8801d07b37a33ccd2e0
Author: Emfox Zhou <emfox@debian.org>

arm64: dts: mstar: add the M7642 SoC

This commit adds arm64 platform configuration, a MAINTAINERS entry, and the
base device tree include (m7642.dtsi) for the MStar M7642 (MediaTek MT9652)
SoC.

> diff --git a/arch/arm64/boot/dts/mstar/m7642.dtsi b/arch/arm64/boot/dts/m=
star/m7642.dtsi
> new file mode 100644
> index 0000000000000..8901e5712cb85
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mstar/m7642.dtsi
> @@ -0,0 +1,109 @@

[ ... ]

> +	timer {
> +		compatible =3D "arm,armv8-timer";
> +		clocks =3D <&xtal>;

[Severity: Low]
Should the clocks property be removed from the arm,armv8-timer node?
arm,arch_timer.yaml sets additionalProperties: false and does not allow
clocks, so make dtbs_check fails on any board DTB including m7642.dtsi.
The arch timer driver ignores clocks and uses CNTFRQ_EL0 or clock-frequency.

[ ... ]

> +	/* The 12 MHz crystal the PLL and the watchdog count. */
> +	xtal: oscillator {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <12000000>;
> +		clock-output-names =3D "xtal";
> +	};

[Severity: Low]
Should this fixed-clock node use the clock-<freq> naming pattern (for
example, clock-12m or clock-12000000)?  fixed-clock.yaml prefers
clock-<freq> and marks other node names such as oscillator as deprecated.

> +
> +	watchdog: watchdog@1f006000 {
> +		compatible =3D "mstar,m7642-wdt";
> +		reg =3D <0x0 0x1f006000 0x0 0x40>;
> +		clocks =3D <&xtal>;
> +	};

[Severity: Medium]
Are the mstar,m7642-wdt and mstar,m7642-emmc-pll (below) compatibles
documented in Documentation/devicetree/bindings/?  Neither string has a
binding schema in the tree yet, which breaks make dtbs_check with unmatched
compatible errors and risks freezing an unreviewed DT ABI.

Per Documentation/devicetree/bindings/submitting-patches.rst, compatible
strings must be documented before use in a DTS file, so the binding schemas
should precede this patch or these two nodes should be deferred until their
bindings are merged.

> +
> +	/*
> +	 * Programmed from a table of 16 enumerated settings, so only those rat=
es
> +	 * are available; the gate lives in CLKGEN0, hence the second range.
> +	 */
> +	emmc_pll: emmc-pll@1f247e00 {

[Severity: Low]
Should this clock provider use a generic node name such as
clock-controller@1f247e00 instead of the block-specific emmc-pll@1f247e00?
Devicetree conventions require generic device-class node names while
keeping the emmc_pll label.

> +		compatible =3D "mstar,m7642-emmc-pll";
> +		reg =3D <0x0 0x1f247e00 0x0 0x100>,
> +		      <0x0 0x1f201790 0x0 0x4>;
> +		reg-names =3D "pll", "gate";
> +		clocks =3D <&xtal>;
> +		clock-names =3D "ref";
> +		#clock-cells =3D <0>;
> +	};

[Severity: Low]
Can claiming the 4-byte CLKGEN0 register slice (0x1f201790, size 0x4)
directly in emmc_pll's reg property cause resource conflicts once a CLKGEN0
node is added?  Drivers using devm_platform_ioremap_resource() request
exclusive iomem regions and will fail probe with -EBUSY on the overlap.

Since reg and reg-names become part of the DT ABI once merged, modeling the
gate through a CLKGEN0 clock provider or syscon phandle would avoid locking
in overlapping MMIO ranges.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210125000.7-1-=
emfox@debian.org?part=3D3
