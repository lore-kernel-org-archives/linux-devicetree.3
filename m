Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361259;
	b=FHzmtYeRgdvsKFjakPAldmlR9iV1SKujz/5ShnruWVJ2jxVV06r7PgOna/3bA2cl71m5
	 0rMfqS3AOA3DLAn9D9KepZ4wTuJ8tpi87fbmBDa3rH5cJOcrvqv1xZabOeI5sIB3OAZfJ
	 woOlhOCvaXqUa8PWrKZn5CLNg2GZlnL8KYXuuLPYljMKoB/JsVi1UihooTVolkKUSUlvs
	 63xePrjgFtF1uMi2Jo2l2K2PfpkNE4WKtKxIRYD8dtirL4MGxspXMGGg3qf9yXKjC57sS
	 B1dWs3INJWOBS4R0oQhHYjhFtrFiOinhadjeHL7T7cyZbM09/keUHHkj9UAomia0ukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6eAQtTLNf78JIVym1fwqqlmIFfUfRI2mYnibOMOhDkg=;
	b=rsPk8NqDa3nlDxGeCAPnEwjd+AmCqL+LhSSORXfyAgT5ww/gOoRsjEsaAR+DQsB8pWH5
	 OUTlDlID2RYGeqBwF2Fg4m9GOpXq3qfgzxB4tIIU/yfToHJw9El1Xsfm8NZfjKrDIW8Eq
	 4LvJ2Qa1LuCOKMfdD8M2sFuchL2aOJ3zz/58s1Kx5alc6ruFmUsh7IVmRaT8e+3BvZ2ww
	 A8XEYgwm3+PA6rq/ftkfnnQP8eG3TmauGZlH6TFlwr8IyIt/l7ys0GodvPsFGgIPeP6R4
	 ILFdrd5K9q3uhefB88B+5AWIR6OACpoGYIjs3Q8PlWhIKeRcys8vqCMJfxJ1t+glDWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gR9iPtrJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9401E606A31A;
	Sun, 27 Dec 2026 08:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gR9iPtrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C191F000DA;
	Sun, 27 Dec 2026 08:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798361259;
	bh=6eAQtTLNf78JIVym1fwqqlmIFfUfRI2mYnibOMOhDkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gR9iPtrJK8xZE36AHTBawxdSTkFi8uD8xN3UIndfXVRdPf6j0h73dz4Ns62d/zn6D
	 cnFx+/WD1GXOagcQkgI6GmVDSkQnQi9S4gF1ccgSn81cD0w3lp+Sfe5pmj+ifpBlq4
	 32b1pzyAlYqMBjAn8OjrZOI9ZZDVODGWNJ6u5JoYSG8uaisUsx0kjfi3th5S2roBYf
	 6Ew6XP0JDsF3mpIq7Nmqv30v5ubgDqcgotp0m9qYSzZeWMdXL1cGo38ef2yfi/Cp8Z
	 AFVxjw3B2/lPuRqHBiW3LefnvWMxbuq0K0vzwurxtAZZjU4pYTO7OFwYt7yLo3mltC
	 +YbIgqak8GEyA==
Message-ID: <sashiko-outbox-289495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm632: Add device tree for
 Xiaomi Redmi 7
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-xiaomi-onclite-v1-2-be74722d614f@mainlining.org>
References: <20261227-xiaomi-onclite-v1-0-be74722d614f@mainlining.org>
 <20261227-xiaomi-onclite-v1-2-be74722d614f@mainlining.org>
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
Date: Sun, 27 Dec 2026 08:47:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: sdm632-xiaomi-onclite tlmm omits
  gpio-reserved-ranges
- [Medium] arm64: dts: qcom: pm8953_l6 lacks always-on or
  simple-framebuffer supply
- [Low] arm64: dts: qcom: manual empty __symbols__ node triggers W=3D2
  warning and bogus DTB metadata
--

commit 4c7f8e5f7225be16a01b7255c688a835e3779d0d
Author: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining.org>

arm64: dts: qcom: sdm632: Add device tree for Xiaomi Redmi 7

This commit adds the devicetree source for the SDM632-based Xiaomi Redmi
7 (onclite) and hooks it up in the Qualcomm arm64 DTB Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sdm632-xiaomi-onclite.dts b/arch/ar=
m64/boot/dts/qcom/sdm632-xiaomi-onclite.dts
> new file mode 100644
> index 0000000000000..5e31abb475562
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sdm632-xiaomi-onclite.dts

[ ... ]

> +	__symbols__ {};
> +};

[Severity: Low]
Should this manual __symbols__ node be removed?

dtc runs process_checks() before generating __symbols__, so a source
node triggers a -Wnode_name_chars_strict warning on W=3D2 builds.  Without
-@, it also leaves an empty /__symbols__ node that misleads fdtoverlay
and of_resolve_phandles() into skipping their missing-symbols check.

[ ... ]

> +		pm8953_l6: l6 {
> +			regulator-min-microvolt =3D <1800000>;
> +			regulator-max-microvolt =3D <1800000>;
> +		};

[Severity: Medium]
Does pm8953_l6 need regulator-always-on, or a supply reference from
simple-framebuffer?

The only consumers of pm8953_l6 here are the disabled touchscreen nodes,
and simple-framebuffer does not claim any regulator supply.  Once
touchscreen@38 is enabled, edt_ft5x06_ts_suspend() disables iovcc-supply
and rpm_reg_disable() powers pm8953_l6 off.

On other PM8953 and SDM632 boards, pm8953_l6 feeds the 1.8V display/DSI
I/O rail and is kept always-on when using simple-framebuffer.  If the
Redmi 7 shares that wiring, disabling pm8953_l6 will blank or corrupt the
bootloader-initialized display until reboot.

[ ... ]

> +&tlmm {
> +	tsp_int_rst_default: tsp-int-rst-default-state {
> +		pins =3D "gpio64", "gpio65";
> +		function =3D "gpio";
> +		drive-strength =3D <8>;
> +		bias-pull-up;
> +	};
> +};

[Severity: Medium]
Is gpio-reserved-ranges missing from &tlmm?

msm8953_pinctrl defines no static reserved_gpios, so without
gpio-reserved-ranges, gpiochip_add_data_with_key() reads the direction
register of all 142 pins at probe time and exposes them to userspace.

Every other msm8953, sdm450, and sdm632 board DTS reserves TrustZone
pins here.  If the Redmi 7 firmware XPU-protects any TLMM GPIOs, probing
or accessing them from the non-secure world will trigger an XPU violation,
SError, or board reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-xiaomi-onc=
lite-v1-0-be74722d614f@mainlining.org?part=3D2
