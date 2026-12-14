Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259465;
	b=XO2BOzcGjy0FPQ2HwJvPYjgdmr3oHpm+sdWdRKqUwGvAEZNHnMzbkZNbeG1iXVQrz3LV
	 9v5C8MLp/lb1vWfh9HSR4oUxN5lR2ey/dIz0mksQ/cvQghIhtuLOcHafgAp5UMGaplGn3
	 bMvaYexOm5nKO7scDffe2jFEqH2DD298St0vdV+tFXPGvEScwcoZ6KaxgJoSHecyH4Tem
	 d73rxPcOAgVjaGDm8ze0nzIkyHcfR0VuSdywsagBLFEMJGARWAahya7JWjMM90RvvprBT
	 CDLJ88lIVzf4JexDUUOfjO/2Tr3ueAi4A4xzpjYIrxDz+DkBQH/4jr6yAmbRdlOIfqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b0RFqx3p+P4FE/gDQX1X8XWkgmBwINP4nnIJ3aK3+I4=;
	b=c1wjQBSTeRgH3qZM1R+N9wCkZEzIPJgixZ9GBP7jMtMA57amoZpyp0KNIWxI/0C0DhMn
	 fzXimOnnLogpc3+gCFJDzcPiqacyJuLwgXqgsCsbWv0JqL9OknJMJs1YhdHMqWSwm6URD
	 eUP2l1lAD4EtJ5eOy9Ka4ZZ6sYeNFUB0PCIPgm6sX6TNil/aBE2mbXtxmpZW+bENuSSwL
	 IJKG6+kugvB5BHS1FxZCSPCHGAQIkTtE0zl0XJO7MGTxkgBK93MZtdDJcnYXnNG9HRUr+
	 bKDmBO396wX978IO+iqNeqYD4NGXCMsbIQ4fbEBK1SdjlCKaisoiwDidP9zMS0hScCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cMktb7z/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CA2606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMktb7z/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 504AF1F01568;
	Mon, 14 Dec 2026 14:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259465;
	bh=b0RFqx3p+P4FE/gDQX1X8XWkgmBwINP4nnIJ3aK3+I4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cMktb7z/BXVP9fJRSu5a1b5OICWk9Skbfj4ZMcj3Cde9jdBSnZK8KTDYbDVNLcUO/
	 eSP/A+hvhV3bffTbVhg9DrE3hP34nEqir9DJX+SMcHVtnnMV1DUjVnTzan2fjkoASN
	 hCFyoULLu6r61ejjqCiX5JYJUCz5S9Pv26rPVxsGEDNZ1lrY2d4lxlb6bP1AZZQR/t
	 8G1x+RpHZA3ULaBxn73Xg7kLAbX0350H0kgf4eg2nr8sSIyqKb5RQ0a1RP/otwUy4n
	 kJHKvFa9AYksabe3fbNguYvIUvOi91EdM5dHurjkqgfr6hravF6wGtQqbDFUE1HBFF
	 B12YRs1NtLqTg==
Message-ID: <sashiko-outbox-268743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/7] arm64: dts: qcom: add devicetree for the Seca
 Embedded variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-seca-base-dts-v3-6-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
 <20261214-seca-base-dts-v3-6-b0409c8f564a@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 14:44:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: seca-embedded overrides qupv3 IOMMU SIDs to
  0x...0
--

commit 2fc3bf78078b0dcc4676ab990e218289378d1ddb
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

arm64: dts: qcom: add devicetree for the Seca Embedded variant

This commit adds seca-embedded.dtsi extending seca.dtsi with OS-controlled
clocks, interconnects, power domains, pinctrl states, and peripheral wiring
for the Seca Embedded variant.

> diff --git a/arch/arm64/boot/dts/qcom/seca-embedded.dtsi b/arch/arm64/boo=
t/dts/qcom/seca-embedded.dtsi
> new file mode 100644
> index 0000000000000..fdb4bee9637ef
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/seca-embedded.dtsi

[ ... ]

> +&qupv3_0 {
> +	clocks =3D <&nwgcc NW_GCC_QUPV3_WRAP0_M_AHB_CLK>,
> +		 <&nwgcc NW_GCC_QUPV3_WRAP0_S_AHB_CLK>;
> +	clock-names =3D "m-ahb",
> +		      "s-ahb";
> +
> +	interconnects =3D <&clk_virt MASTER_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS
> +			 &clk_virt SLAVE_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names =3D "qup-core";
> +
> +	iommus =3D <&apps_smmu_0 0x1400 0x0>;
> +};
> +
> +&qupv3_1 {
> +	clocks =3D <&nwgcc NW_GCC_QUPV3_WRAP1_M_AHB_CLK>,
> +		 <&nwgcc NW_GCC_QUPV3_WRAP1_S_AHB_CLK>;
> +	clock-names =3D "m-ahb",
> +		      "s-ahb";
> +
> +	interconnects =3D <&clk_virt MASTER_QUP_CORE_1 QCOM_ICC_TAG_ALWAYS
> +			 &clk_virt SLAVE_QUP_CORE_1 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names =3D "qup-core";
> +
> +	iommus =3D <&apps_smmu_0 0x1440 0x0>;
> +};
> +
> +&qupv3_2 {
> +	clocks =3D <&negcc NE_GCC_QUPV3_WRAP2_M_AHB_CLK>,
> +		 <&negcc NE_GCC_QUPV3_WRAP2_S_AHB_CLK>;
> +	clock-names =3D "m-ahb",
> +		      "s-ahb";
> +
> +	interconnects =3D <&clk_virt MASTER_QUP_CORE_2 QCOM_ICC_TAG_ALWAYS
> +			 &clk_virt SLAVE_QUP_CORE_2 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names =3D "qup-core";
> +
> +	iommus =3D <&apps_smmu_0 0x12a0 0x0>;
> +};
> +
> +&qupv3_3 {
> +	clocks =3D <&nwgcc NW_GCC_QUPV3_WRAP3_M_CLK>,
> +		 <&nwgcc NW_GCC_QUPV3_WRAP3_S_AHB_CLK>;
> +	clock-names =3D "m-ahb",
> +		      "s-ahb";
> +
> +	interconnects =3D <&clk_virt MASTER_QUP_CORE_3 QCOM_ICC_TAG_ALWAYS
> +			 &clk_virt SLAVE_QUP_CORE_3 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names =3D "qup-core";
> +
> +	iommus =3D <&apps_smmu_0 0x1460 0x0>;
> +};

[Severity: Medium]
Should these qupv3 nodes override the apps_smmu_0 stream IDs from seca.dtsi?

seca.dtsi sets the standard Qualcomm HLOS SE DMA stream IDs ending in 0x3
(0x1403, 0x1443, 0x12a3, and 0x1463) on qupv3_0..3, and sibling embedded
variants such as nord-embedded.dtsi leave them untouched.

Replacing them with 0x...0 and a 0x0 mask causes SMMU translation faults on
QUPv3 I2C/SPI SE DMA (mapped via wrapper->dev in geni_se_rx_dma_prep()) and
risks colliding with secure-firmware SIDs, as seen in 3c61c786d2f0 ("arm64:
dts: qcom: sm8650-hdk: allow more IOMMU SID for the first QUP instance").

Unless Seca Embedded intentionally reassigns these stream IDs, the iommus
overrides can be dropped here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-seca-base-=
dts-v3-0-b0409c8f564a@oss.qualcomm.com?part=3D6
