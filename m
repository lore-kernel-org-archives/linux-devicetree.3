Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618819;
	b=TyghDYc5mK7Xu8WPs3n1pKDSMekcwVtl7rUsNTJh3STQA8t6JodtACQIITtzRp0JMHCF
	 WFbX6UFWEQk/BF33rw/R0TtAKTBnPraRaFnY2upVJWAjkzACj6v6CTzNHVpUr56/leE2U
	 YDQf9zL2fB35Zv0ScS6roJdMXCbytiEkquEvwTu5WqqN/bms/nORDteO9tzb5cjyMHerw
	 CpbpO9UfYoInXjx0OiZLX1Ik/3n2jrHyT1CSGPPoVd5vMCWf5qBU6ms3jII5XjUulpUEj
	 r2JsPaVJgtf1UXala8/96GQhkfTd1ivuMAwQ/rLviPZ+x2gSp0Mg02D0DqEYRGFMcsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q1YVO5rrHaa59qtgCIF4BUwPan6aBVTqs6ZkPH3GTAU=;
	b=A7AJr8KqRv3lpjMcgDrs7NKkGssA0ZBXfK2dvU1cNTZHR8H3v/EcdAsyUnDpojDR+S79
	 1+vl6XzBPMFEgbcvqLLxxl/8CNWxRgkTP/XgmHLM8EM1IoEG38aAXfaeh3SX9sYA1ZuSE
	 Yy4vTlWlIv0gRpfGnIo/QxAFboyAV7tid0EGp3a/XfHBOGTyDPSP7KStNjQIrRToW85Cs
	 mOEAs1evk7YGqoyibSsKe4xkDmTZr5aLZKRcL0hsYRgN1xkloyprwJG6+glcunzMeGniB
	 R1a8VEIqzihLKiSBtdHBtDniSzsTpK9Q7u+9JMGY/tZeLeixxXHxYr9eym1sPoojWpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWRIxhdz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CBE606A31F;
	Wed, 30 Dec 2026 08:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWRIxhdz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760401F000D9;
	Wed, 30 Dec 2026 08:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618819;
	bh=q1YVO5rrHaa59qtgCIF4BUwPan6aBVTqs6ZkPH3GTAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IWRIxhdzdrA73dI9l3/xpHUkrWhwI458+IyrnaRdrIC3DLaUZJyl8SLfABKVpaHl9
	 KUQTA23w57alaCKjptPBE7F72FUOTAuaARnYEkGBf1d6V3HVqFRpEcVr4U9494gfqJ
	 vJaCNPvll+UHvBo+Db6vFK9OPX40SxUlmxgBQOc+86svIIF8+I4Ao5TXQm/qe2Dlsd
	 wCJRfkuUFJ09o7ZDGCAVShlSPocVP2dx7/1OjxOIBm2B2zTLrwH8n1Z0E4UyPX7WTW
	 sAXyYIOgs32OVee2zaD8b2C9Gm48fTDxhHUPPLyeZlw8+f3IAB0ogrFdblAGYwd9gP
	 fDqKLXnv6G8Ww==
Message-ID: <sashiko-outbox-292470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sc8280xp: Flatten USB controller
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-sc8280xp-flatten-dwc3-v2-1-29f4c98efc14@radxa.com>
References: <20261230-sc8280xp-flatten-dwc3-v2-1-29f4c98efc14@radxa.com>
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
Date: Wed, 30 Dec 2026 08:20:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: sc8280xp: reboot SError from usb_0 disabling
  vreg_l9d
--

commit 2aaf5ef82e2630ed6c4162646ad61a1edd9d8817
Author: Xilin Wu <sophon@radxa.com>

arm64: dts: qcom: sc8280xp: Flatten USB controller nodes

This commit converts the three SC8280XP USB controllers from the
deprecated qcom,dwc3 binding to the combined qcom,snps-dwc3 binding and
updates the board DTS overrides accordingly.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts=
/qcom/sc8280xp.dtsi
> index 6b5d4a065c5f5..77876687fde1e 100644
> --- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
[ ... ]
> -		usb_0: usb@a6f8800 {
> -			compatible =3D "qcom,sc8280xp-dwc3", "qcom,dwc3";
> -			reg =3D <0 0x0a6f8800 0 0x400>;
> -			#address-cells =3D <2>;
> -			#size-cells =3D <2>;
> -			ranges;
> +		usb_0: usb@a600000 {
> +			compatible =3D "qcom,sc8280xp-dwc3", "qcom,snps-dwc3";
> +			reg =3D <0 0x0a600000 0 0xfc100>;

[Severity: High]
As reported by Manivannan Sadhasivam on v1 [1], can switching usb_0 to
qcom,snps-dwc3 still trigger a fatal SError during reboot on this tree?

Unlike dwc3-qcom-legacy, dwc3-qcom sets .shutdown =3D dwc3_qcom_remove,
which runs dwc3_core_exit() -> dwc3_phy_exit() on usb_0_hsphy and
usb_0_qmpphy before qcom_pcie_shutdown() runs on the PCIe controllers.
Both USB PHYs call regulator_bulk_disable() and drop vreg_l9d.

The prerequisite PCIe QREF patches are not present in this tree: the
SC8280XP configs in phy-qcom-qmp-pcie.c still use qmp_phy_vreg_l without
vdda-qref, and the board DTS files omit vdda-qref-supply on the PCIe PHYs
as well as regulator-always-on on vreg_l9d.

Turning off vreg_l9d while a PCIe link is in ASPM L1.2 prevents link exit
and causes a completion timeout and SError on reboot, so this patch cannot
be applied before the PCIe QREF series without breaking bisectability.

[1] https://lore.kernel.org/r/ukhwwxnpukzhoo34z5cgb65a45qn4zed6missgyy5jr5d=
lwpi2@2wzmdk5ep7g4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-sc8280xp-f=
latten-dwc3-v2-1-29f4c98efc14@radxa.com?part=3D1
