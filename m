Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976488;
	b=DdXGPHGTBZR+2qhDg8qGIuL9JvnOQhGimGA+kXTY3GpAMBsw8i94Z3HncMjfpreo2Jjo
	 Y4j1gIaZZ5dLRi4BqTpFRnHarh/i1eAzfNGIYdqLmU1hhSIB/XR1C5foXae7RvivKHC3s
	 3JvF2Pd8gLYUA0a7k/hbwPR/P/xdS+bOu68zEVhazHcSRHkZURUmEcAWTt1mbjnrdG/oJ
	 4PNLDzliD3qgabJW0OxUKTd8wjgYIQHvfWAnlS4wFLo0HjeBy/w4pPIT1GUojRkCsxdzi
	 PWxUzOYf0FfXc4b66OfKrEDP8V5Mh0nb0lar/cQB8Fu+5cNzYqWHVfMEAWvoC6w5MgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=msVIgJ6UwMtAIW+DdOeXRt5idciBdHAKOaozd+AYatY=;
	b=LaKLaLWq/G4XQ3/ACCEbnHpSJ5VcmIDJcZgmC9MmPNW2fcyvF+zhknbJpI1GEhxzCGzs
	 pFQyQUNuePyC7uruY6Nz4zxdeO0nm/Ironikw5Da0Wa15ZdwueiVED+EPkzLkz2oMMmZ6
	 hWjMtD1eEHRlxLrmiitzOswrXl4RE7wbIJp6tAH+v++D0rxJ+Vs3TBWOfYTMibuNWC843
	 p9krtxni77Kphw2D2XCxmKz88pWNXE9FXDma63zIRgSR4J2YdHgZHQRdwVV+MyYKD9x/r
	 6FNxmEzCJYdUlor9iE+JZQXZTt0TLgFwydHirXbK5abWvuywDsb2t/CiOZxKqdBBBTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsgU9nFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BCE606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsgU9nFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCC8E1F0093B;
	Fri, 11 Dec 2026 08:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976488;
	bh=msVIgJ6UwMtAIW+DdOeXRt5idciBdHAKOaozd+AYatY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gsgU9nFrtrcSTLGqqFkqLeo/yFAjrttqLEQYECOkG9MJ/N/gbwyLzvuXbz1di1Wbv
	 AZ6yM1a5cRfQyTrjQRfYzvIXuSMJecXkJBXtwNtg3HVK1Vwq88LNawqQaRR/CjXgey
	 7FvIjYfFXEMaR04Vg9ShstWVkIykPFzPeAJEzY55U8RG2Wn76G1EHrQelHli8Js2jZ
	 RSNkUdgtGX0VE/gzMGRkO5OLGkdmGWRPXh/exefVVjsA2U9R7wdvxliqBkoST+aNKy
	 eGodFXKGLXKh1n1NGxNr+PWpID4QyrFlw0dhvYVAiShSUSndHqcyv8ImQ8AouuRv1I
	 9mb36LvlzYDkg==
Message-ID: <sashiko-outbox-262846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] arm64: dts: amlogic: s7: add the SCMI firmware
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-1-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-1-3ec9796b557b@baylibre.com>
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
Date: Fri, 11 Dec 2026 08:08:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: amlogic: s7: sram@50f6000 omits no-memory-wc in
  secmon region
--

commit 9960d12f4ce95e72d61f604122daa248914db165
Author: Carlo Caione <ccaione@baylibre.com>

arm64: dts: amlogic: s7: add the SCMI firmware node

This commit adds the SCMI firmware node, its shared memory SRAM node, and
the SCMI clock ID header for the Amlogic S7 SoC family.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-s7.dtsi
> index 64440df4f5426..69dec312e7d6e 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi

[ ... ]

> @@ -109,6 +110,34 @@ xtal: xtal-clk {
>  		#clock-cells =3D <0>;
>  	};
> =20
> +	sram@50f6000 {
> +		compatible =3D "mmio-sram";
> +		reg =3D <0x0 0x050f6000 0x0 0x100>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		ranges =3D <0 0x0 0x050f6000 0x100>;
> +
> +		scmi_shmem: sram@0 {
> +			compatible =3D "arm,scmi-shmem";
> +			reg =3D <0x0 0x100>;
> +		};
> +	};

[Severity: Low]
Should sram@50f6000 set no-memory-wc?  This rests on firmware and arm64
details not confirmed from the kernel source: does S7 ATF restrict
adjacent memory in the enclosing 4 KiB, 16 KiB, or 64 KiB page of
secmon@5000000 to Secure World, or is a live PROT_NORMAL_NC alias unsafe?

Without no-memory-wc, sram_probe() maps 0x050f6000 using
devm_ioremap_resource_wc() (PROT_NORMAL_NC on arm64), rounded up to
PAGE_SIZE inside the no-map secmon@5000000 region.  That PTE stays live
while shmem_setup_iomap() maps the same page as PROT_DEVICE_nGnRE.

If the enclosing page contains Secure-World-restricted memory, speculative
accesses through the Normal-NC mapping can trigger SErrors, as in
61192a9d8a63 ("arm64: tegra: Mark BPMP channels as no-memory-wc").  Adding
no-memory-wc switches sram_probe() to PROT_DEVICE_nGnRE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-upstream-s=
7-clk-dt-v3-0-3ec9796b557b@baylibre.com?part=3D1
