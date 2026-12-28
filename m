Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435382;
	b=fBOLhWCBbS4m1Tjkg1i7nekBslC3jUCQhYFn0NBWTPNQm6Rw3OcTQvIYFdYin3FTYhrC
	 KcddbGgKonpQWrBx5UJsFewpKDnmd7irUBrsL2t2iG6sFRvYvObCM0DzvcTxLAYCtDJvv
	 AX1gNtU6mjOXJTG+agV1i/YpyX9/qqYqIi3dCfFPWDvYM5JMz7Ffl+SBpg6/9LElMO1ku
	 LiDL4SiKphwOuP8T6nkw5QHlLqPeCvJUA8uVoUMwklnxEdq9FwXofQBdT9FXL7Ker0p1Q
	 OE1ULkai9552acz/HGtce3SuVaBjq9Bvge6DCdJAs8KYlL+WpfFJ5aQpB69HpVYszfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bhy71ANaT8kU02slDfZzqpDhc+qgkQo9OLwvag7w4U4=;
	b=ydcsFCfR/dov8zFah3+uOdHx5XMGVXr4O4F/X/eMf6w0Gbo+EV5OUE7IkGX+1nhwgCHL
	 Of9EXnKY0tfyAEUmUNdlmFhsJjrY3C1NcqvCa4cZZHgUgx/d5+E5UezaUk+UgSQ0UeePR
	 o9noP6F+PkPh+VrDrIv8ytL1mzCQ+eaLfXRgqXaDfcGQ/WWMcgstzoyvrSkZL5triPE1I
	 BE7JKsdC9FHlWanAjG4jfW66p7nJigp0ziDA58A0xjqGLWfDM6U+hKSjD6Tw5I9zT9jS7
	 0p52+eA7GI8//rrAd36ZRB7H7XfFhLXW1Dv3UzI4eCop22NiJKv5mgZYkb75Y6VZk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXAJFMxm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93CB606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXAJFMxm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC09A1F000D9;
	Mon, 28 Dec 2026 05:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798435382;
	bh=bhy71ANaT8kU02slDfZzqpDhc+qgkQo9OLwvag7w4U4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hXAJFMxmGD7RWa2NRVkudX529JtiEV7cBFsemqJKPRFb0sTbrmfSy1DbwSsziUAfa
	 hz0a71jaeVanwRv7ry81kuKC6URWqEWaad8nKcvuh1bR9afmsS0motc4UGcABVGDti
	 dnu+aNKRHSL17h6Dj/CvvOSuU5lT9aLqFbRq4No8Hd3LL7JIkNsAEdLsmxPM3LH67P
	 Ei09b3+PHUs2Dy4AyF8c64FOjb+Sd5PJQsAscVDyPoW1cqY5os1rc2ib3dh5fAL0wC
	 Zcwqvz4XeAeJilFWIEa0j512JH6JbrFglfm7SONqJIVFC8MaC3ibcH/tlTNC0Bzq5W
	 smwjdjyDWTHSg==
Message-ID: <sashiko-outbox-289995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-cvbs-community-v2-5-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-5-aae2a041b48b@amlogic.com>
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
Date: Mon, 28 Dec 2026 05:22:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: amlogic: vpu phys breaks display when CVBS PHY is
  disabled
- [Low] arm64: dts: amlogic: video-dac@2ec fails meson-gx-hhi-sysctrl
  schema
--

commit 6237b0c462683cfb0663d97821ea927b4c205321
Author: Cheng Li <cheng.li@amlogic.com>

arm64: dts: amlogic: g12a: add CVBS DAC PHY support

This commit adds the CVBS DAC PHY node under the G12 HHI system
controller and references it from the VPU node.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm=
64/boot/dts/amlogic/meson-g12-common.dtsi
> index 434df25f6247e..83ebce1688169 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> @@ -1623,6 +1623,8 @@ hhi: system-controller@0 {
>  					compatible =3D "amlogic,meson-gx-hhi-sysctrl",
>  						     "simple-mfd", "syscon";
>  					reg =3D <0 0 0 0x400>;
> +					#address-cells =3D <1>;
> +					#size-cells =3D <1>;
> =20
>  					clkc: clock-controller {
>  						compatible =3D "amlogic,g12a-clkc";
> @@ -1683,6 +1685,13 @@ mipi_analog_dphy: phy {
>  						#phy-cells =3D <0>;
>  						status =3D "disabled";
>  					};
> +
> +					cvbs_dac: video-dac@2ec {
> +						compatible =3D "amlogic,meson-g12a-cvbs-dac",
> +							     "amlogic,meson-cvbs-dac";
> +						reg =3D <0x2ec 0x8>;
> +						#phy-cells =3D <0>;
> +					};
>  				};
>  			};

[Severity: Low]
Does adding video-dac@2ec here fail dtbs_check against the HHI syscon
binding?

amlogic,meson-gx-hhi-sysctrl.yaml defines video-dac as a literal key
under properties with additionalProperties: false, instead of matching
^video-dac@[0-9a-f]+$ under patternProperties.

Since amlogic,meson-cvbs-dac.yaml requires the unit address, dtbs_check
rejects video-dac@2ec on all G12A, G12B, and SM1 DTBs.

> @@ -2176,6 +2185,8 @@ vpu: vpu@ff900000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <0>;
>  			amlogic,canvas =3D <&canvas>;
> +			phys =3D <&cvbs_dac>;
> +			phy-names =3D "cvbs-dac";
> =20
>  			/* CVBS VDAC output port */
>  			cvbs_vdac_port: port@0 {

[Severity: High]
Can adding phys =3D <&cvbs_dac> unconditionally to vpu break all display
outputs when CONFIG_PHY_MESON_CVBS_DAC is disabled?

CONFIG_DRM_MESON uses imply PHY_MESON_CVBS_DAC rather than select, so
builds with CONFIG_GENERIC_PHY=3Dy and CONFIG_PHY_MESON_CVBS_DAC=3Dn are
valid (and older kernels booting this DTB also lack the PHY driver).

On boards with a connected cvbs_vdac_port, meson_drv_bind_master() first
tears down simplefb via aperture_remove_all_conflicting_devices() and
then calls meson_encoder_cvbs_probe() -> meson_encoder_cvbs_get_phy() ->
devm_phy_optional_get().

Because phys is present in DT without a provider, _of_phy_get_with_args()
permanently returns -EPROBE_DEFER instead of -ENODEV, so
devm_phy_optional_get() propagates the error.  meson_drv_bind_master()
then aborts before HDMI and DSI probe, leaving no display or simplefb.

In addition, parse_phys in drivers/of/property.c creates a mandatory
fw_devlink supplier link from video-dac@2ec to vpu, stalling VPU probe
until deferred_probe_timeout expires (or indefinitely with
deferred_probe_timeout=3D-1) even on HDMI-only and DSI-only boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-cvbs-commu=
nity-v2-0-aae2a041b48b@amlogic.com?part=3D5
