Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176658;
	b=Yqs2q2PDHoDr+dPz+aBH8vrbt5388d2/caR7afDqMA6UnsHwTdjv+PTQPBG0itJ1JEQ9
	 ifASXoYCYPAodCM5MK9DSOUiSKOVXJZMT+Pi2cfXVO/fCpDF3lr3RcIx3jGmzLDzu+GsE
	 woS+P61buQWx+OjeIWf0bZ2FPA2GSp3JYpI240mD+h3KKj7WJAsbQgjJszMcjWegnGvCm
	 Ur+gO8LVSQOrUFgJShbqgIwZ0KorkyziuAKXk8SOmmEexNDsBOASfZGLtyYcNl8NMg5be
	 gUAAhZrVTEbHwhsIq0HVMcbkP87hf10rdp8/rgw6zmo74Sfkl6Uatz5UL2uh89Yrewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6LeqzFTRJJ4rJvkYXVptj0Zz40m0YRTt+PDj4M7KKGQ=;
	b=a8jB7qbCchCs0oZs+ke4jPuqkIm6mlG3k87irF1ecRtPbE71eDnsKPfpl+jlYd/TvQPA
	 VfIAZTEsCNgpqDml3SkXUtnNssAHkfCjD0lQ7Btn/A+LqTXk/mFpJm1JPPrkAokUYrvYV
	 RLO2h0xTpQrsPNAuy8JQWA6TEKAOZDiRc4akO4wNSak8DMjXDEd35JIVIrHx96KVO62e0
	 r7CRcHfIpgxD6V3/QwxavxedAn72ObulITVam7hK327k1ye7kqZUuIlkENJhgh89lr6YS
	 qNv3CWNSN7A30X3PJWxAGolWExH5GidFRvAgXO1dkvBMIVwkqlhaJNV/RGOt8CbIDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/hN1XZX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFAE606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/hN1XZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0ED1F000D9;
	Fri, 25 Dec 2026 05:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798176658;
	bh=6LeqzFTRJJ4rJvkYXVptj0Zz40m0YRTt+PDj4M7KKGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f/hN1XZXb7DYG6Lux/a7M1rP4aId8ZHd/gireBnSrVl8Ye577F3KbedoQF45S5ZhP
	 Ps/W9ouwc71jVKZrGUoYoAf6tLFgehBFYleu8zkFKDdJzg07WZYcCN1mYcjF9UbO8T
	 tabKxsGOXZvmjzEGXXuWJq7i3JaQTHVcT3lkBW89sum/5Sg0Mt2seEAkUCe5mFwvV3
	 ZXKkgjC2RJpZiHauZi7g4Jt/7gRDsCHJJxBQ7oslXenKmyJ3HUV7b2Chi3Dks22/E5
	 nAC2360+LFkATZ5kb5LSan8EY8iDcvojhmvfDNoKEbcnNImu2kax16NGaAd1YE2Q+N
	 UK3CaNHWdNHyw==
Message-ID: <sashiko-outbox-287928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261225044953.2099654-1-cheng.li@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
 <20261225044953.2099654-1-cheng.li@amlogic.com>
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
Date: Fri, 25 Dec 2026 05:30:57 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] arm64: dts: amlogic: unconditional vpu phys breaks display
  without CVBS PHY
- [High] drm/meson: undeclared priv in
  meson_encoder_cvbs_atomic_disable()
- [High] drm/meson: UAF of ctx->phy in meson_encoder_cvbs_phy_release()
- [Medium] arm64: dts: amlogic: cvbs_dac 4-cell reg under hhi triggers
  DTC and boot WARNs
- [Medium] phy: amlogic: PHY_MESON_CVBS_DAC missing select GENERIC_PHY
- [Low] arm64: dts: amlogic: video-dac@2ec violates
  meson-gx-hhi-sysctrl.yaml schema
- [Low] arm64: dts: amlogic: redundant u200 cvbs_dac status and commit
  scope mismatch
--

commit 406d52628ff1ccef6dee6aa93e872e49dcad7810
Author: Cheng Li <cheng.li@amlogic.com>

arm64: dts: amlogic: g12a: add CVBS DAC PHY support

This commit adds the cvbs_dac node under the HHI syscon and wires it to
the VPU node in meson-g12-common.dtsi, and enables it in
meson-g12a-u200.dts.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm=
64/boot/dts/amlogic/meson-g12-common.dtsi
> index 434df25f6247e..87b8e7427e267 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
> @@ -1683,6 +1683,13 @@ mipi_analog_dphy: phy {
>  						#phy-cells =3D <0>;
>  						status =3D "disabled";
>  					};
> +
> +					cvbs_dac: video-dac@2ec {
> +						compatible =3D "amlogic,meson-g12a-cvbs-dac",
> +							     "amlogic,meson-cvbs-dac";
> +						reg =3D <0x0 0x2ec 0x0 0x8>;
> +						#phy-cells =3D <0>;
> +					};
>  				};
>  			};

[Severity: Medium]
Can the 4-cell reg property under hhi be translated when hhi defines no
#address-cells, #size-cells, or ranges?

Under default make dtbs, dtc falls back to #address-cells =3D 2 and
#size-cells =3D 1 (12 bytes per entry), so the 16-byte reg triggers
reg_format and avoid_default_addr_size warnings on every G12A, G12B, and
SM1 DTB.

At boot on arm64, of_device_alloc() -> of_address_count() hits two
WARN_ONCE stack traces in drivers/of/base.c for the missing
#address-cells and #size-cells, and of_translate_one() fails without
ranges, leaving cvbs_dac with zero IO resources.

[Severity: Low]
Does video-dac@2ec pass dtbs_check against amlogic,meson-gx-hhi-sysctrl.yam=
l?

That binding sets additionalProperties: false and does not allow a
video-dac@... child node (or #address-cells, #size-cells, and ranges on
hhi), so schema validation fails on all G12A, G12B, and SM1 DTBs.

[Severity: Medium]
In the earlier commit "phy: amlogic: Add a new driver for the CVBS DAC
(CVBS PHY)", is config PHY_MESON_CVBS_DAC in drivers/phy/amlogic/Kconfig
missing select GENERIC_PHY?

Because drivers/phy/amlogic/Kconfig is sourced outside any GENERIC_PHY
guard, building with CONFIG_PHY_MESON_CVBS_DAC enabled and
CONFIG_GENERIC_PHY=3Dn compiles devm_phy_create() to a stub returning
-ENOSYS, causing phy_meson_cvbs_dac_probe() to fail unconditionally.

> @@ -2176,6 +2183,8 @@ vpu: vpu@ff900000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <0>;
>  			amlogic,canvas =3D <&canvas>;
> +			phys =3D <&cvbs_dac>;
> +			phy-names =3D "cvbs-dac";
> =20
>  			/* CVBS VDAC output port */
>  			cvbs_vdac_port: port@0 {

[Severity: High]
Does adding phys =3D <&cvbs_dac> unconditionally to vpu break all display
outputs when CONFIG_PHY_MESON_CVBS_DAC is disabled?

CONFIG_DRM_MESON only implies PHY_MESON_CVBS_DAC, and PHY_MESON_CVBS_DAC
has no default ARCH_MESON and is absent from arm64 defconfig, so builds
with CONFIG_DRM_MESON enabled and CONFIG_PHY_MESON_CVBS_DAC=3Dn are valid
(as are older kernels booting this DTB).

Without a driver bound to cvbs_dac, parse_phys in drivers/of/property.c
creates a mandatory fw_devlink dependency that stalls vpu probing across
all G12A, G12B, and SM1 boards.

On boards with a CVBS connector, meson_encoder_cvbs_get_phy() ->
devm_phy_optional_get() -> _of_phy_get_with_args() then returns
-EPROBE_DEFER permanently instead of -ENODEV, causing
meson_drv_bind_master() to abort and breaking HDMI and DSI as well.

[Severity: High]
In the earlier commit "drm/meson: cvbs: switch to PHY consumer API",
does meson_encoder_cvbs_atomic_disable() fail to compile because priv is
undeclared?

That commit removed the local struct meson_drm *priv declaration in
drivers/gpu/drm/meson/meson_encoder_cvbs.c while leaving priv->io_base
and priv->venc.current_mode in use, breaking builds with
CONFIG_DRM_MESON enabled.

[Severity: High]
In the earlier commit "drm/meson: cvbs: switch to PHY consumer API",
does meson_encoder_cvbs_phy_release() use ctx->phy after free?

drivers/gpu/drm/meson/meson_encoder_cvbs.c:meson_encoder_cvbs_phy_release()=
 {
	if (ctx->pdev)
		platform_device_unregister(ctx->pdev);

	if (ctx->phy)
		module_put(ctx->phy->ops->owner);
}

meson_encoder_cvbs_get_pdev_phy() takes no device reference on ctx->phy.
During unbind or bind error unwind, platform_device_unregister(ctx->pdev)
synchronously frees ctx->phy via devm_phy_consume() -> phy_release(), so
dereferencing ctx->phy->ops->owner is a use-after-free.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts b/arch/arm64=
/boot/dts/amlogic/meson-g12a-u200.dts
> index 91df4793dd6e9..ab829970f998a 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12a-u200.dts
> @@ -428,6 +428,10 @@ cvbs_vdac_out: endpoint {
>  	};
>  };
> =20
> +&cvbs_dac {
> +	status =3D "okay";
> +};
> +
>  &ethmac {
>  	status =3D "okay";
>  	phy-handle =3D <&internal_ephy>;

[Severity: Low]
Is this &cvbs_dac override redundant with meson-g12-common.dtsi?

cvbs_dac has no status =3D "disabled" in meson-g12-common.dtsi, so it is
already enabled on every G12A, G12B, and SM1 board, contradicting the
commit message which scopes the VPU reference to G12A and the U200 board.

Note that adding status =3D "disabled" to cvbs_dac while keeping phys =3D
<&cvbs_dac> in meson-g12-common.dtsi would cause permanent -EPROBE_DEFER
on the other CVBS-equipped boards, because _of_phy_get_with_args() looks
up the provider before checking of_device_is_available().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cvbs-commu=
nity-v1-0-d672929ce26f@amlogic.com?part=3D5
