Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885731;
	b=dIMfV5W4/3c5vZXwUI3nM6ofGee5/1PFGUfrFdsMljS0PyHgVtWalp2NTLs7aLxay3dz
	 2yBvCyk2e/e/wjEGchiYThAkvItXL0Mc8bXsFshdLwG71iSTaHD/i0WwlogR+WNUnHegs
	 NHGqCmIcOnMnqjiF3+TTzTaoMZfxGdJBnZhx5RxLJvaJRB70inDDzzFDFOfvBm/GZOpAC
	 LE/nUXZiKO6CV3H7wazbV+nv/7jqCNMluEf84/KDZiI8yQZHrDxtCl/zzYX1epeBYkuTf
	 xtOlJ8YGX35YhCIT+N/j01Gn3l/BHa54IAFd0yWzo0+b0GRvwfZENSjpNTXRGnZcu2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W9qAOWwjnBZQNDHdA9bWm8IPH1HoDVAYuAItqXrvK9k=;
	b=5rM247IIcmSzcVomd7NIFaZwOa+R8C4oTRusnhDCsoxXmUzfueodPmLIh7xTDb6kPMEs
	 uM3C2bgoPkoitjd+f8AF2rMhIhgRPLuSb211Z7UOrV+gtFigLU9iQ1bKTtrzti7BLrXVc
	 r7N/4ZKBvhFnj6UUdaOD8dc+cuTrjhEsRuBQRMCW6gjYA5qJ0U8BbPux93T4wgchgTqXh
	 Qp3cMXn8BwakYP8vVc5X6AoiUHIs+zUneTMcyr4hlT9S/gskGY/1FHbIPAnzRFfz4NfMF
	 MywB431jdr/HdFE6Ai/beod1qBbKqPKqxJPzBgF3y9i0H9YAMw1CHNSfdK9jMfRb2fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqP93Ekz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD95606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 20:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqP93Ekz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50FEE1F000DA;
	Mon, 21 Dec 2026 20:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885731;
	bh=W9qAOWwjnBZQNDHdA9bWm8IPH1HoDVAYuAItqXrvK9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jqP93Ekz/8cqIjXse++80ddU9BeHw2C+RD1ffrlEliFQ11vgV0fIzz75SJ+Shyml+
	 +dDUYNRZJSF+hTTNhox50FqNi8UkK+gaaKur4UFv0EvlR8kywLr5EPFynUgj17ny2w
	 tF1RITnTH9ATto0pXlkLRli4WK2m8Be+kUf4kh3yJF/Dd2lHH7Q/HTbpdDQuhcWX2q
	 zdA0OsoSVYrCYR5cXYmZVAkBoZWXVQ5zob5nVu7NyPoA5eaIc1GXMvJsiwFTl3gm7t
	 ewWKFRZRfaQ1kcpbD27OX4A+JrRhHogZ0ZRvqSb8xHWgQa+u1UA3a4Ogr5ZD0NwJos
	 DIgkZX3x/VKFQ==
Message-ID: <sashiko-outbox-283284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/5] arm64: dts: exynos: Add initial support for
 Exynos5515 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aiden Isik" <aidenisik@member.fsf.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-for-next-lucky7-v4-4-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-4-53db140646c2@member.fsf.org>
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
Date: Mon, 21 Dec 2026 20:42:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] clk: samsung: exynos5515: CMU_PERI muxes bypass CMU_TOP
  dout/gout clocks
- [Low] arm64: dts: exynos: use generic clock-* node name for exynos5515
  oscclk
- [Low] arm64: dts: exynos: use GIC_CPU_MASK_SIMPLE(2) for dual-core
  timer PPIs
--

commit dde442dc4c491fa3ba6ef01546b5d1688f3e7a1e
Author: Aiden Isik <aidenisik@member.fsf.org>

arm64: dts: exynos: Add initial support for Exynos5515 SoC

This commit adds the initial device tree source for the Samsung Exynos5515
SoC, describing its two Cortex-A55 CPUs, GIC, generic timer, ChipID, and
CMU_TOP, CMU_PERI, and CMU_FSYS clock controllers.

> diff --git a/arch/arm64/boot/dts/exynos/exynos5515.dtsi b/arch/arm64/boot=
/dts/exynos/exynos5515.dtsi
> new file mode 100644
> index 0000000000000..ea70a45bfa50b
> --- /dev/null
> +++ b/arch/arm64/boot/dts/exynos/exynos5515.dtsi
> @@ -0,0 +1,178 @@

[ ... ]

> +	oscclk: osc-clock {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-output-names =3D "oscclk";
> +	};

[Severity: Low]
Should this node use a generic clock-* name such as clock-oscclk or
clock-osc?

fixed-clock.yaml marks node names that do not match
^clock-([0-9]+|[a-z0-9-]+)$ as deprecated, and generic node names are
required for new device tree sources.

[ ... ]

> +		cmu_peri: clock-controller@10030000 {
> +			compatible =3D "samsung,exynos5515-cmu-peri";
> +			reg =3D <0x10030000 0x10000>;
> +			#clock-cells =3D <1>;
> +			clocks =3D <&oscclk>,
> +				 <&cmu_top CLK_DOUT_CMU_PERI_BUS>,
> +				 <&cmu_top CLK_DOUT_CMU_PERI_IP>,
> +				 <&cmu_top CLK_DOUT_CMU_PERI_UART>;
> +			clock-names =3D "oscclk",
> +				      "bus",
> +				      "ip",
> +				      "uart";
> +			samsung,sysreg =3D <&sysreg_peri>;
> +		};

[Severity: Medium]
Do the CMU_PERI user muxes in clk-exynos5515.c match the CMU_TOP divider
clocks wired here?

drivers/clk/samsung/clk-exynos5515.c:
PNAME(mout_pll_peri_bus_user_p)		=3D { "oscclk",
					    "mout_cmu_peri_bus" };
PNAME(mout_pll_peri_ip_user_p)		=3D { "oscclk",
					    "mout_cmu_peri_ip" };
PNAME(mout_pll_peri_uart_user_p)	=3D { "oscclk",
					    "mout_cmu_peri_uart" };

Because CCF resolves these mux parents by name rather than by the DT
phandles, CMU_PERI clocks bypass the CMU_TOP gates (gout_cmu_peri_*) and
dividers (dout_cmu_peri_*).  That produces wrong clock rates for CMU_PERI
consumers and leaves gout_cmu_peri_ip and gout_cmu_peri_uart with no
children, so clk_disable_unused() can gate them off at late boot.

Either clk-exynos5515.c should parent those muxes to
dout_cmu_peri_{bus,ip,uart}, or if the hardware bypasses them, cmu_peri
should reference the corresponding mout clocks instead.

[ ... ]

> +	timer {
> +		compatible =3D "arm,armv8-timer";
> +		/*
> +		 * Non-updatable, broken stock Samsung bootloader does not
> +		 * configure CNTFRQ_EL0
> +		 */
> +		clock-frequency =3D <26000000>;
> +		interrupts =3D <GIC_PPI 13
> +			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
> +			     <GIC_PPI 14
> +			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
> +			     <GIC_PPI 11
> +			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
> +			     <GIC_PPI 10
> +			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>,
> +			     <GIC_PPI 12
> +			     (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_LOW)>;
> +	};

[Severity: Low]
Should these timer PPIs use GIC_CPU_MASK_SIMPLE(2) instead of
GIC_CPU_MASK_SIMPLE(8)?

Exynos5515 only has two CPUs (cpu0 and cpu1), and arm,gic.yaml defines
bits [15:8] of the third interrupt cell as the mask of CPUs to which each
PPI is wired.  Linux masks these bits out in irq-gic.c, but
GIC_CPU_MASK_SIMPLE(8) misdescribes the hardware as having 8 CPUs in the
device tree ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-for-next-l=
ucky7-v4-0-53db140646c2@member.fsf.org?part=3D4
