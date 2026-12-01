Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107989;
	b=GenNG6vIGQFfAamrYvBomFVvmwXvvFtY/RNpbSKqoGMJZ7ZvK3HF+o/w2L59/PUNHSmO
	 GMLS3pfzM0alpFtjuIXQymPmF+FHD6IIpJADjtbo7TyPxqsu78rJkrZFZEKQ39gvvtcAj
	 RRRL9bZTooCZvnMCLh5XIxM1OCI+nu2dJWPR24IGm77H49lTFRQDpKjH4yuasGx1JuWRk
	 ElpKH8dwURzOyOicVuuHFn/TsRmACVAfzmXgc6cY539BN73SV5Lpk+TerKn72JZY25yPC
	 3CsUfi2azDuMTO8bw9XEWlMcNbVF4AEVy7KMo2DEgirHdF0l4OS/DazbXK2KEHjlTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hJJ78fbX9khe3tY3QLweMYnQ+rCl7wx7EB7IcqLiZrQ=;
	b=tzLCM5LU3qx8J/VTG4VyUMTWv6KnWJfQb3k7GS1fNLZxwY3jwIDttzD1s5oYfOnYYmAQ
	 9JEj3ZwaurdfdrvU3rWwvy/gjbDRti593IVGjrD1Ce5I/ff3DmxP2LbbFwtpcbEYnlJaA
	 yuTzzvxHS42YgvRt63Cr7BK64LFrk6XGMIY4WZ4+tRKIoCBeaacyL3XALiuGYVATYmTjj
	 bRW54LJzvDbWjf0IgtlxokqtKoaulcitMmFHWYKYooygYTMz1v0v5TJFdnXMNLaa7Ave9
	 Coewiu8AWQlKRxehBfNwBwJGva5vGQldGcpKodEyf1CB9ezupu1Bjp04yE5beJGpMsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jrE81q/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A96606A68A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrE81q/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155A11F000C1;
	Tue,  1 Dec 2026 06:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796107989;
	bh=hJJ78fbX9khe3tY3QLweMYnQ+rCl7wx7EB7IcqLiZrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jrE81q/FMuN/81RlAm551NaztgeFdbhuJDLQwDhqUeiB6hwsSOa9aJAVhHsRyiHKK
	 nVnNgFHJnx7hFx6iJC8RvNHG7/DOkDeD/wLW3xpFzGaEXBEL2Tvlpg768OimtqQF7N
	 9F6lbJZ5DfY3x0TlSK/zqQqCg+kyG3g6xxrVXp8eQSeKBRzRhsWy7nR2rI33Dwqvit
	 K2SaAnB1ViwFXDymOGrIfXXi6v4jaO6TKMGIukN6EDCiDZCdf/qQrbarkZe/DxRzS7
	 CUr6VhzDlWGQlEB5F9D21HJRHhoAbDaofyIxA8/+5YzsjVGWnlVw1RpuoY2kARvatq
	 75wLzQ8cKS7SA==
Message-ID: <sashiko-outbox-242726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add HP OmniBook X Laptop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <mani@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
 <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 06:53:08 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: vreg_l8b0 min microvolt set to 1.504V on 3.3V
  PTN3222 rail
- [High] arm64: dts: qcom: usb_2 missing qcom,select-utmi-as-pipe-clk
  and maximum-speed
--

commit 07bdf051a17d311984556a8e341883b05a76c374
Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

arm64: dts: qcom: Add HP OmniBook X Laptop

This commit adds the device tree for the HP OmniBook X Laptop 14-kr1xxx,
based on the Snapdragon X2 Plus (Kalambo) SoC.

> diff --git a/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts=
 b/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts
> new file mode 100644
> index 0000000000000..7ed0c42c5ea34
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts
[ ... ]
> +&rpmh_vregs_b_e0 {
> +	vreg_l8b0: ldo8 {
> +		regulator-name =3D "vreg_l8b0";
> +		regulator-min-microvolt =3D <1504000>;
> +		regulator-max-microvolt =3D <3304000>;
> +		regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +	};
> +};

[Severity: High]
Should regulator-min-microvolt on vreg_l8b0 be <3304000> instead of
<1504000>?

vreg_l8b0 supplies vdd3v3-supply on the two NXP PTN3222 eUSB2 repeaters
(eusb2_rpt_cam and eusb2_rpt_typea).  Because phy-nxp-ptn3222 only calls
regulator_bulk_enable() and never calls regulator_set_voltage(), a minimum
constraint of 1.504 V allows the regulator core to leave or program LDO8
at 1.504 V instead of 3.3 V, under-volting both repeaters, as fixed for
glymur-crd in 663f5e10dd2f ("arm64: dts: qcom: glymur-crd: Fix L8B0
voltage").

[ ... ]

> +&usb_2 {
> +	dr_mode =3D "host";
> +
> +	phys =3D <&usb_2_hsphy>;
> +	phy-names =3D "usb2-phy";
> +
> +	status =3D "okay";
> +};

[Severity: High]
Does usb_2 need qcom,select-utmi-as-pipe-clk and maximum-speed =3D
"high-speed" when operated without usb_2_qmpphy?

usb_2 is wired to a High-Speed-only Type-A port and drops the SuperSpeed
QMP PHY.  Without qcom,select-utmi-as-pipe-clk, dwc3_qcom_probe() resets
the controller via GCC_USB30_TERT_BCR and does not call
dwc3_qcom_select_utmi_clk() to switch the controller clock from the
disabled SSPHY pipe clock to the UTMI clock.  Omitting maximum-speed =3D
"high-speed" also leaves the DWC3 core configured for SuperSpeed and causes
dwc3_qcom_interconnect_init() to vote for SuperSpeed DDR bandwidth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-omnibook-v=
1-0-48e94b2e4414@kernel.org?part=3D2
