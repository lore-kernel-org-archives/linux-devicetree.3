Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886270;
	b=AeehWxZjz79nwwNMazqUWUXmYG1ia1hb7KLdZQo7pYur/rBHLgifFzKG+bOR4xzEe3Ne
	 zLSmjvDnRWe65FhHuz62LnrXtSdpCOHYWjVoj4y73mJ8W8bLqt1ncI1EF7DRwE1VCC6vv
	 AdtZiUacTCS4NtsQ7w9ehK4HMjfS+Zpc0VEz/P01Pai3nf1mcVKOiJk3Rdv7YfKcX1cFl
	 nI4/wQeOdZNcqsNW1pZylIcixjAmmlD3vVmznwP3lgz42tlQlWsaq1HjaSzTPbYDkmn4B
	 fDT8/MaokOMNQBTcB4VIppOQzNFDxdvXu/xQC/fbGURB0GBKev8uExZP7jGzM4CmNCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9MuwzN+mcBpoeLREf9Ls4e24SDtT1O/66guRM6v/G9A=;
	b=k3WDGNZABNauip55vIA03xTKEWWBpWnK+PNHYFWyMirT+tClaeuAHQu2FirUvZF4K4xn
	 AWEFTVfpNSrw6MRsAqXesF8SF+n83t4XvMm5omY+L9aUYHjrTachfyS7rcvxS0hM/X/M0
	 p1CYidd3+YhssHKWEks1zBt8pcWPT5WM01TvUnZHNld7ez5ZkGTAePDEE7jpCtxS3H9sn
	 cosutG09klxTMZG+HMGLvRIYcZugKWNZyU2JUDS1KNCtDZxtDa92UWWsgxjNT/32maHeN
	 f/yFcjYTH9n5xYjswjNh3bnAaeajHObqbuDW7o9FZg3TwMgF889rkcbot1Pb1f0sdiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJO5k6x9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9B4606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 20:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJO5k6x9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51971F000D9;
	Mon, 21 Dec 2026 20:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886270;
	bh=9MuwzN+mcBpoeLREf9Ls4e24SDtT1O/66guRM6v/G9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JJO5k6x9+NqkHXAjMiQuVSDVQ2TP655vbRp4zLSH/fDnNxUoauKpdfa7W9rqK+bA0
	 trNZX1EAQ3AN3IXn7P+nk92+e2hYSCONWbCzw/uSAXJbUgl6CSH+O7gechihXQoBQw
	 ywR9mvh5UwtkGq7NnosCTT5sz4O6BsRmVT5Pc4zXogtWa+5SabBsmAJaDd0LpW9r72
	 7y8AbvUdk5jbPy/gmv0olwiA6OO4kFKy+JxM1SopaJlCQE/zUS3kqRPSmosx3Fr2mt
	 2CCjewYDa9yModGKILLVB/Bj8nG9d/KkObbYom3XlzadoaR4g/lvH4SW/a1cs2AIDm
	 xHTKrjCV9f0mw==
Message-ID: <sashiko-outbox-283304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] arm64: dts: exynos: Add initial support for
 Samsung Galaxy Watch FE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aiden Isik" <aidenisik@member.fsf.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-for-next-lucky7-v4-5-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-5-53db140646c2@member.fsf.org>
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
Date: Mon, 21 Dec 2026 20:51:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: exynos: 4K-aligned framebuffer no-map breaks
  16K/64K ioremap
- [Low] arm64: dts: exynos: non-generic misc-rmem node names in
  reserved-memory
--

commit df0d6a756847ffc38290d51cb0ca71ef4a67fb3f
Author: Aiden Isik <aidenisik@member.fsf.org>

arm64: dts: exynos: Add initial support for Samsung Galaxy Watch FE

This commit adds initial device tree support for the Samsung Galaxy
Watch FE (Exynos5515), describing its memory layout, reserved-memory
regions, and bootloader simple-framebuffer.

> diff --git a/arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts b/arch/arm6=
4/boot/dts/exynos/exynos5515-lucky7.dts
> new file mode 100644
> index 0000000000000..0193a5d99f5c2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts
> @@ -0,0 +1,215 @@

[ ... ]

> +	reserved-memory {
> +		ranges;
> +		#address-cells =3D <2>;
> +		#size-cells =3D <1>;
> +
> +		/*
> +		 * Some of these misc-rmem regions belong to memory-mapped
> +		 * devices, and will be assigned to drivers as support
> +		 * is added.
> +		 *
> +		 * Other regions belong to the TrustZone firmware and should
> +		 * never be touched.
> +		 */
> +		misc-rmem@87000000 {
> +			reg =3D <0x0 0x87000000 0x200000>;
> +			no-map;
> +		};

[Severity: Low]
Should the 30 misc-rmem@<addr> child nodes under reserved-memory use the
generic memory@<addr> node name instead?  Devicetree guidelines expect
generic node names, and other Exynos DTS files (such as
exynos850-e850-96.dts) use memory@<addr> for reserved-memory regions.

[ ... ]

> +		framebuffer@9e0cf000 {
> +			/*
> +			 * Reserve up to the end of the final page of the
> +			 * framebuffer region, to prevent memory aliasing.
> +			 *
> +			 * size: align((396 * 396 * 4), 0x1000)
> +			 */
> +			reg =3D <0x0 0x9e0cf000 0x9a000>;
> +			no-map;
> +		};

[Severity: Medium]
Does this 4 KiB-aligned no-map reservation break the bootloader
framebuffer on 16 KiB and 64 KiB page kernels?

early_init_dt_reserve_memory() marks only [0x9e0cf000, 0x9e169000) as
no-map, leaving the preceding RAM up to 0x9e0cf000 mapped.  When
simpledrm_device_create() calls devm_ioremap_wc() on 0x9e0cf000, arm64's
__ioremap_prot() checks pfn_is_map_memory(__phys_to_pfn(0x9e0cf000)).

On CONFIG_ARM64_16K_PAGES or CONFIG_ARM64_64K_PAGES, that pfn rounds
down to 0x9e0cc000 or 0x9e0c0000 inside mappable RAM.  __ioremap_prot()
then triggers WARN_ONCE("ioremap attempted on RAM pfn") and returns
NULL, causing simpledrm probe to fail with -ENOMEM.

Aligning the reserved-memory no-map region to 64 KiB (for example,
0x9e0c0000 with size 0xb0000) while keeping chosen/framebuffer@9e0cf000
at 0x9e0cf000 avoids this across all arm64 page sizes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-for-next-l=
ucky7-v4-0-53db140646c2@member.fsf.org?part=3D5
