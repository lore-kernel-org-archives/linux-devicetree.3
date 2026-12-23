Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013223;
	b=pVNv0MiMjrpR5b3Rl5g6JmygHd/sh6BTGE3h0bm1MYHJ0Gy32khh/43fWSFye+95tT7h
	 cbaQed7mfigD4cw6M2uYKOy84nm+nD9DhH90RKrJsIzw8jr5He+ImEnoOAPbMiH1pB18z
	 RKAzpKNi+4fqYxIVR2/Yc+QDl1K+5ObSrSya40kHp53e7FB0w5nAHEZ3g3Y7OZPD5AfaO
	 V7ArAChRSRlhTfxkO6H/kG1XZncTUMkxQtPRnVXZWLflo+8sqrJQnQrAkBGEZh6ey1Thz
	 yVdzL5BXpkfcj1NhPtud5X0z66tW8wLx9K6YZqFPJxj5N/Z27bV9sNTATlHZH+MxVuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UPPfBxcdIPHvSDN6frxRdIuZj6h4BBasKWXdUT+TXk8=;
	b=agpcV8SMJSMCQfYl4DWh1Sij1WCq7dVmwezPrrbinbNSFRmdpWeutzn0CHSneZaXvToa
	 9EHFNtThUQlMfbZr/a3pR4i49WariewCgZ63EJUi7D9dz60GdE50IPfwz22ErDXEopdju
	 1/nDaTh7NYazV6QAmnPT3+uxcTHnn8NGVsXkreEs9m17+lweSa2kRpDe7Oym79w2flL4+
	 tkGy9m6/LGnOHArb04YzgfcD7YefxziW18KGi89ZOE93LnBD03HI8v5Z007GnEP9Yx3PK
	 B1tYDi8c34j0nCwmdv+125yP28kfz+mCRqlWb1VJns1aGZRV8LwLViEwkgjjx+G1MqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KULn8AGk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5D5606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KULn8AGk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6621B1F000D9;
	Wed, 23 Dec 2026 08:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013222;
	bh=UPPfBxcdIPHvSDN6frxRdIuZj6h4BBasKWXdUT+TXk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KULn8AGkwqzfNEizI92R4CkaRwyWOCDPHAoBDhjuuQ4EiNGPUYlu9aKsmOmHmzqCJ
	 MYbe3/ZLkjZWDFZ4zKfLSf7sJuoE29xgS3niRA1yWR6mrpl5TqQijPVP2owjamjK/h
	 pGFdWbif5ZmlDGCoZ2SOBS4SJ96jdXfxhp1cMKRgyeY+TpfjUFO8UudH9eDQudkbZg
	 5ju1ObPzS82J03MY/1R1AmnaRF2oKQ1ZUlhBZZqT+aF9AAwuLsUq4r44XWFuDrfQOU
	 o2cnR6JU9GVD+YVP2PLvhnG/l1ODPEHLnHVEq0L5qHozfXeOx+TY/sLZ9+IHOgfUUz
	 Sf8kZjUq1w57Q==
Message-ID: <sashiko-outbox-285764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: amlogic: add IVCS HDMI TX nodes on A9
 [2/3]
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjie Qiao" <wenjie.qiao@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261223-ivcs-bridge-v1-2-fafd18e39de8@amlogic.com>
References: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
 <20261223-ivcs-bridge-v1-2-fafd18e39de8@amlogic.com>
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
Date: Wed, 23 Dec 2026 08:07:01 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] arm64: dts: amlogic: hdmi_tx pinctrl-names mismatches driver
  lookup
- [High] arm64: dts: amlogic: hdmi_tx omits mandatory hdmi PHY
  properties
- [Medium] arm64: dts: amlogic: hdmi_tx omits PWRC_A9_VPU_HDMI_ID
  power-domains
- [Low] arm64: dts: amlogic: hdmi_tx overlaps apb bus range and breaks
  ordering
- [Low] arm64: dts: amlogic: hdmi_tx uses undocumented compatible before
  binding
- [Low] arm64: dts: amlogic: non-generic hdmi-tx node name instead of
  hdmi
- [Low] arm64: dts: amlogic: a9 hdmi_tx omits OF-graph ports and
  sound-dai-cells
--

commit 311ef9a3b66f2bf277adde65d92b918c0f0b4e35
Author: Wenjie Qiao <wenjie.qiao@amlogic.com>

arm64: dts: amlogic: add IVCS HDMI TX nodes on A9 [2/3]

This commit adds the HDMI TX HPD and DDC pin groups and the Amlogic A9 HDMI
TX controller node to amlogic-a9.dtsi.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-a9.dtsi
> index 78ecf139b5c24..7d7f433f29ef9 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi

[ ... ]

> @@ -279,5 +293,19 @@ uart_b: serial@1e000 {
>  				status =3D "disabled";
>  			};
>  		};
> +
> +		hdmi_tx: hdmi-tx@fe300000 {

[Severity: Low]
Should this use the generic Devicetree node name hdmi instead of hdmi-tx?

> +			compatible =3D "amlogic,a9-hdmi-tx";

[Severity: Low]
Does this commit use compatible =3D "amlogic,a9-hdmi-tx" before its binding=
 is
added in commit "dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]"?

Documentation/devicetree/bindings/submitting-patches.rst requires binding
documentation to precede DTS patches that use a new compatible string so
every commit passes dtbs_check and checkpatch.

> +			reg =3D <0x0 0xfe300000 0x0 0x10000>,
> +			      <0x0 0xfe310000 0x0 0x10000>;

[Severity: Low]
Should hdmi_tx live under apb: bus@fe000000 rather than directly under /soc?

apb: bus@fe000000 already covers 0xfe000000..0xfe47ffff, so placing hdmi_tx
at 0xfe300000..0xfe31ffff as a sibling overlaps apb's MMIO window and breaks
ascending unit-address order after aobus@ffa00000.  Moving it inside apb
with offsets 0x300000 and 0x310000 would match the bus hierarchy.

> +			reg-names =3D "top",
> +				    "core";
> +			status =3D "disabled";
> +			interrupts =3D <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;

[Severity: Low]
Should hdmi_tx also define #sound-dai-cells =3D <0> and its OF-graph port
nodes (port@0 for VPU input, port@1 for TMDS output, and port@2 for HDMI
audio)?

meson_ivcs_hdmi_bind() in drivers/gpu/drm/meson/meson_ivcs_hdmi.c queries
port@1 via devm_drm_of_get_bridge() and sets hdmi_audio_dai_port =3D 2, and
commit "dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]" describes
port@2 as the audio DAI port.  Omitting the ports and #sound-dai-cells
leaves the node incomplete for wiring display and audio graph endpoints.

> +			pinctrl-names =3D "default";
> +			pinctrl-0 =3D <&hdmitx_hpd_pins>, <&hdmitx_ddc_pins>;

[Severity: High]
Will meson_ivcs_hdmi_bind() fail unconditionally with -ENODEV because
pinctrl-names only defines "default"?

drivers/gpu/drm/meson/meson_ivcs_hdmi.c:meson_ivcs_hdmi_bind() {
    ...
	priv->pinctrl_default =3D pinctrl_lookup_state(priv->pinctrl, "hdmitx-pinc=
trl");
	if (IS_ERR(priv->pinctrl_default))
		return dev_err_probe(dev, PTR_ERR(priv->pinctrl_default),
				     "Failed to lookup hdmitx-pinctrl state\n");
    ...
}

Because no "hdmitx-pinctrl" state exists in pinctrl-names,
pinctrl_lookup_state() returns -ENODEV and breaks HDMI TX bringup whenever
the node is enabled.  The driver and DTS/binding should agree on the state
name, preferably using the standard "default" pinctrl state.

> +		};

[Severity: High]
Will enabling hdmi_tx fail unconditionally in meson_ivcs_hdmi_bind() because
phys and phy-names =3D "hdmi" are missing?

meson_ivcs_hdmi_bind() calls non-optional devm_phy_get(dev, "hdmi") and
aborts bind on error, and neither amlogic-a9.dtsi nor the A9 board DTS files
provide an HDMI PHY reference.

[Severity: Medium]
Should hdmi_tx also specify power-domains =3D <&pwrc PWRC_A9_VPU_HDMI_ID>?

amlogic-a9.dtsi already defines pwrc and includes amlogic,a9-pwrc.h, while
drivers/pmdomain/amlogic/meson-secure-pwrc.c registers A9_VPU_HDMI without
GENPD_FLAG_ALWAYS_ON.  Without a power-domains reference, genpd will not
power the domain on before HDMI MMIO accesses and genpd_power_off_unused()
can power it off during late_initcall, risking bus hangs or SErrors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-ivcs-bridg=
e-v1-0-fafd18e39de8@amlogic.com?part=3D2
