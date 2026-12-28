Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435628;
	b=EBSuqk3bikztMRbl9XuJAqGcWnDgKcFj2vk1wFqQoObFcV6/U3cNLdi3Xvw3PFj2WoEb
	 m6ixT7pFg3OmhVT79p0wLqnafscDkMY86MzjMqXscWlFB+7W70UbU5BQnUB/H7Kdu1lKA
	 12ThFFbUpjfT34QfpmRAKTx2tSu31rxhzuGu1OtlLDIsq1Q+A1GUBEOImWPcP7xN8KBK9
	 +Z5Ts7SJ0+lJMPKyKaakvTGpDKUrqelbJ5FI3Kkckq4fYJrFIt5wdXtOFQVEIF0gXXRLn
	 IcDAcUEyFAgOaiVWCv4kyh3ZjpjsB7FGSBn+thPD2pt/k+ZW2XuQBR/yuAt5mWSbrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ShL2QuD/ILBGynb9Z6zUnKi7If4BxAzm7iGK8Oyk6c=;
	b=FADmCJmImhtoYKxEoh+Hgxua9yAUwYs/Tbod7CvJdXg2oblfSpH5FQrHTYZTvMrrvc0Y
	 uE1NEQJBrAUKIroEQpBYyq1P/Kp3vuycFSmkRzdDq0PxX/utblaRpy7G7T+Fzwh/DHEnB
	 RSZQR6ExI6Oj7yBqPszFEXCK4kQ7ORBGlaWV0VgTgWWk/q3Qr/hja56Ii/X9ubE/paJh8
	 n/FULc6TBkUU8UNqDLPrsYvtIjvkA89BXcHOnGvlqc0CdsyPJRlKfFrqeXaeojo9JC8dk
	 IkIxU9ua7MNAVMyAXAbOQTY2OjuTEa3/AJLv/DHBZnLh7RYyz6iIEBZS90BqIhZCOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNKJV9LY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D5E606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNKJV9LY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3011F000D9;
	Mon, 28 Dec 2026 05:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798435628;
	bh=+ShL2QuD/ILBGynb9Z6zUnKi7If4BxAzm7iGK8Oyk6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eNKJV9LYAlWAmUyVsCG7ZKiWgAzamdO9JNCf4UpsC0DFU8qJhpJR5NHA+VWQe0t+7
	 mZ07HWvV9hDw4d0iyjEqoQjXusv5u7Z7fFmIRevIvZBgCP3CRroaPcFW/VMb5WX98I
	 zVJ+U/PyWVlhEtQpTQUEiKocHG1Q/x1B4NdWc+xba5mX6t6Iy7l50XuZ4+u7TsJUjT
	 HC7enpJSNUYCty0hwHTFxNaj8BvZq3/Bn266f4fWei6n7ZBroKsxdTmJnX9EOHKvVR
	 A64Bij1TP/QsbsOnLiH3fBmC2gW/MjRlqRtOjPt+xq1SiKHk2DHfI1V/mdXN+rGpXz
	 xj+YXWoKNeUPA==
Message-ID: <sashiko-outbox-289999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] arm64: dts: amlogic: gx: add CVBS DAC PHY
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-cvbs-community-v2-6-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-6-aae2a041b48b@amlogic.com>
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
Date: Mon, 28 Dec 2026 05:27:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: meson-gx: unconditional vpu phys breaks DRM/HDMI
  without PHY
- [Low] dt-bindings: meson-gx: video-dac@2f4 violates
  amlogic,meson-gx-hhi-sysctrl
--

commit 19e072f0a60dbeb3efa9d72f6861bc11b8099eb6
Author: Cheng Li <cheng.li@amlogic.com>

arm64: dts: amlogic: gx: add CVBS DAC PHY support

This commit adds the cvbs_dac PHY node under sysctrl in meson-gx.dtsi, sets
the SoC-specific compatibles in meson-gxbb.dtsi and meson-gxl.dtsi, and
references the PHY from the vpu node.

> diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/=
dts/amlogic/meson-gx.dtsi
> index c1d8e81d95cb9..fc824fb2fd1ed 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
> @@ -589,12 +589,19 @@ hiubus: bus@c883c000 {
>  			sysctrl: system-controller@0 {
>  				compatible =3D "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon=
";
>  				reg =3D <0 0 0 0x400>;
> +				#address-cells =3D <1>;
> +				#size-cells =3D <1>;
> =20
>  				pwrc: power-controller {
>  					compatible =3D "amlogic,meson-gxbb-pwrc";
>  					#power-domain-cells =3D <1>;
>  					amlogic,ao-sysctrl =3D <&sysctrl_AO>;
>  				};
> +
> +				cvbs_dac: video-dac@2f4 {
> +					reg =3D <0x2f4 0x8>;
> +					#phy-cells =3D <0>;
> +				};

[Severity: Low]
Does video-dac@2f4 fail dtbs_check against amlogic,meson-gx-hhi-sysctrl.yam=
l?

amlogic,meson-gx-hhi-sysctrl.yaml defines video-dac under properties with
additionalProperties: false instead of matching ^video-dac@[0-9a-f]+$ under
patternProperties, so dtbs_check rejects video-dac@2f4 on all GX DTBs.
Moving video-dac to patternProperties in that schema fixes the mismatch.

[ ... ]

> @@ -659,6 +666,8 @@ vpu: vpu@d0100000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <0>;
>  			amlogic,canvas =3D <&canvas>;
> +			phys =3D <&cvbs_dac>;
> +			phy-names =3D "cvbs-dac";

[Severity: High]
Can adding phys =3D <&cvbs_dac> unconditionally to vpu break HDMI and the
entire meson-drm driver when CONFIG_PHY_MESON_CVBS_DAC is disabled?

DRM_MESON uses imply PHY_MESON_CVBS_DAC, so CONFIG_PHY_MESON_CVBS_DAC=3Dn w=
ith
CONFIG_GENERIC_PHY=3Dy is a valid configuration.  On boards with a CVBS
connector, meson_encoder_cvbs_get_phy() calls devm_phy_optional_get(), which
only maps -ENODEV to NULL.

Because the DT phys property is present with no registered PHY provider,
_of_phy_get_with_args() returns -EPROBE_DEFER.  That propagates out of
meson_encoder_cvbs_probe() and aborts meson_drv_bind_master() before HDMI
and DRM registration run.

In addition, parse_phys in of_supplier_bindings creates a mandatory
fw_devlink dependency from cvbs_dac to vpu.  Whenever no driver binds to
cvbs_dac, vpu probe blocks until deferred_probe_timeout expires (or
indefinitely), affecting HDMI-only boards and older kernels with this DTB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-cvbs-commu=
nity-v2-0-aae2a041b48b@amlogic.com?part=3D6
