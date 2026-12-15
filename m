Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337292;
	b=Kt/mUiLDxPHeEvU0uh99pU9ORdbIBuyDGssMZFxMotU++ZCvFouFneO0pXpHsIAc9etq
	 LJQJNdbeSY4DYosLU6KHbR1cH+0J4s/QsldJCeIN0/dfXjCeppgAib6eTop2P3P0o+tEw
	 v8ObrZ67wkHpMPgcjXp/wkLs7dTeQk307eeV5H9nSvw6jU9G3z0g2z1yp6thKdEDXnbyQ
	 erBlKHYKlJFpXYZffMSvlqy8JS7RFk0lAhNthhz1HmVP4IStRJvazCb578irdrd7YNenS
	 qom7wPFH+iKnwvHo5BvlqVEB64RidiP45Tl9YSDS+hjrhDNYBoXe/Y4CL/TUeiLvXNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CIj6PPUqEKWiHainBQtjgDXNrgFx3vPLhBMVqrLVUd4=;
	b=U2rhC65wezuY2Z6yolqG/IhY7pJjGwTdWXuCTFZNecLDy09PyZPJ+vVmlhrzwZyVUMHB
	 IBll7hkqVYAVMm7kTX/mgxKbnFvYSZa1OiGbzZHxYHn9X8/qwjMrpzt+QdvLCHb0r0ltb
	 7U1aIQZ5U2PzZ1M3O12LBFiuK4/WAjzyoGHNDqO/I3tMwUzXfeePvzKiFdTK9qlFw3Y2g
	 K95nepkpZiMQ+3re28ynkWdFuvG5UNiXBriI8RI92ZGK4HcrFrREDf4QFLVJaPuryO4TE
	 o0VXdnhVGc2Pp7a0QZGze9ZDNsdALCvSEpq3lgpNyHmEWYXY0XFDVTLHPb4W/XK7E2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMQdcD9W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB89606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMQdcD9W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612511F00936;
	Tue, 15 Dec 2026 12:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337292;
	bh=CIj6PPUqEKWiHainBQtjgDXNrgFx3vPLhBMVqrLVUd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PMQdcD9W/BrJcj7DgQyZonBgh2nibN/IWDK5SYCRicfQRHoWTx4FmOooqQnSqPspa
	 GKV8b+wUCoz8B85Nnf7KAxSrYND7a1HgMh0BqJsTxMz8NxAgXqpM0WjvwzUKlUQrkH
	 KfWtCjkFP6jMM6cmxCB8FJGvYpJEOmx0fJzJd+wOCGQXf7KcYAArZkBTVpTTkSA+j8
	 BH/6JXlEaWw9ys6Sr742ky6NPCRDId9cuV7Tbmuh0y7QIYv+ssYSjDHpc6gKbcgeWY
	 jbWQHrF16rRp0xSYed5PpWzA/d/FKvG4AWb/a6jT9jCc/0W9PgbHonQRPBTzpuaosc
	 QmDnE3WNZ5Rbg==
Message-ID: <sashiko-outbox-270577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/9] arm64: dts: qcom: maili: Add CAMSS and CSIPHY nodes
 for Maili
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-6-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-6-7ab989575adb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 12:21:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: maili: undocumented CAMSS/CSIPHY
  compatibles lack drivers
- [Medium] arm64: dts: qcom: maili: camss references unregistered
  camnoc_dcd_xo clock
--

commit 5aad507cd746b39e5bde7fb80d382852505aaf20
Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

arm64: dts: qcom: maili: Add CAMSS and CSIPHY nodes for Maili

This commit adds the CAMSS node, five CSIPHY nodes, and the shared CSIPHY
OPP table to maili.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qc=
om/maili.dtsi
> index 242e6336496f8..e8c2871fc2a4b 100644
> --- a/arch/arm64/boot/dts/qcom/maili.dtsi
> +++ b/arch/arm64/boot/dts/qcom/maili.dtsi

[ ... ]

> @@ -4038,6 +4060,343 @@ lpass_ag_noc: interconnect@8f40000 {
>  			qcom,bcm-voters =3D <&apps_bcm_voter>;
>  		};
> =20
> +		camss: isp@900b000 {
> +			compatible =3D "qcom,maili-camss", "qcom,hawi-camss";

[Severity: Medium]
Are "qcom,maili-camss", "qcom,hawi-camss", and the "qcom,maili-csi2-phy" /
"qcom,hawi-csi2-phy" compatibles on csiphy0..csiphy4 missing their DT
bindings and driver support?

None of these four strings appear in Documentation/devicetree/bindings/,
camss_dt_match[] in drivers/media/platform/qcom/camss/camss.c, or
phy_qcom_mipi_csi2_of_match_table[] in
drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c.

This breaks dtbs_check validation and leaves all of the new camera and
CSI2 PHY nodes unable to bind to any in-tree driver.

[ ... ]

> +			clocks =3D <&camcc CAM_CC_CAMNOC_NRT_AXI_CLK>,
> +				 <&camcc CAM_CC_CAMNOC_RT_AXI_CLK>,
> +				 <&camcc CAM_CC_CAMNOC_DCD_XO_CLK>,

[ ... ]

> +			clock-names =3D "camnoc_nrt_axi",
> +				      "camnoc_rt_axi",
> +				      "camnoc_dcd_xo",

[Severity: Medium]
Should camss reference CAM_CC_CAMNOC_DCD_XO_CLK when qcom,maili-camcc does
not register it?

cam_cc_hawi_clocks[] in drivers/clk/qcom/camcc-hawi.c leaves the
CAM_CC_CAMNOC_DCD_XO_CLK slot NULL and only enables register 0x21308 once
via cam_cc_hawi_critical_cbcrs[].

When a consumer looks up camnoc_dcd_xo, qcom_cc_clk_hw_get() returns NULL
and clk_hw_create_clk() hands back a NULL struct clk, turning all clock
operations on it into silent no-ops.  Either register
CAM_CC_CAMNOC_DCD_XO_CLK in cam_cc_hawi_clocks[] or omit camnoc_dcd_xo.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-maili=
-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com?part=3D6
