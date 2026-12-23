Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006021;
	b=sPeeJqc68wr6dZk+WxW7auD4ipLJgrPJXRPfbwtq0ysjLaQs2MfT4ESxvwaFWw8fj47R
	 +6IpFdfTI4J128cad2WJKnxocAmzS4ZeiV0Dhq4WawtM2/Uj6aj1RHwr3IaVsRuDzGK1u
	 XVHi5XG1wlMbdOFZTnUedmKxPo8uRIxgMEvct2DFoxifX3L/I2P5SRCE/F2GHWBOu4ims
	 15SWQERUzbe1dJP8CCxygpStYs7WwLhGFotZIs25SeNIO65pZHVM/BuwivMTBIIzSFmwu
	 kiNaAyb2EKPxumcfw1yX0Xh2qq20nMZdIHEw4+dvc4SqiPHm0fc+gXHOPS1wLmDbynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jwlGiHvUrz1KotUUXBcUT5cbPKD5aLJFfjlkt53TTsw=;
	b=qqpbWokeh4CMuIFCAWu2VdwOUUdKLOlAywyY0AWrLmf4H6rZEtBtUwa/cshk2wLTwj/+
	 o+I+KxtHqeb4VdWdnV7dWpuEuXP7TFDwIe7Zyzl7U3b7TBHKp+py+FKHyPPn2kZ38qlPB
	 6r95XQpcTJIM+lZJYhnC7Vpm3sfrvZyW3gyX0UlY4sxSejxkDHVcfdmkW/vekVvrXJVd8
	 Dk8evSBdCzZ7LECl8Ep+dQSzPPnEd7ZWrMgGoloGUcL0OB3Fb7uFMpM/4/WtTEUMrE5Cj
	 7Dha/v4EoUeZogcZIHXTeLA6FkOH8l3oQKIFjxrrMfIHL21V5E51Iha5JF7B/Bp9bbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuCgBNKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8771C606A31A;
	Wed, 23 Dec 2026 06:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuCgBNKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31471F000D9;
	Wed, 23 Dec 2026 06:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006021;
	bh=jwlGiHvUrz1KotUUXBcUT5cbPKD5aLJFfjlkt53TTsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UuCgBNKDHURKiD3+QR67LnTXjrP402c4MN90VLgnn3utebPsoJ0gdu71nCRXAkIU5
	 zi6upawIggrsX3HK7WZqi7pJZFmyB8Ha4S03DIEUsNmnRR2OfbZEUyY8f9h+6nHb1M
	 HKzr4nSstq4zlYP8eqjfb41KWNeqjgK7wD6wOvxSpYuWIyHMv337+cSgSc2GHyOW2v
	 FZIgFtOAn0JCU66mmS9qdt1vlrMgV/4exEGYz9Sq4+1lEatsRhbsGKlg5PEJosIP/E
	 fjVG0U5Q3NBNNtt2PVvtMvf6PufksxxG9PHqenmapbfHMmoSkbWLzhiZbK+7qEUwOg
	 i64manekL+ECg==
Message-ID: <sashiko-outbox-285625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/22] arm64: dts: qcom: purwa: Use x4 PCIe3 OPP table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-22-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-22-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:07:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: purwa pcie3 OPP silently lowers Gen3/Gen4
  corner
- [Low] arm64: dts: qcom: missing Fixes trailer for purwa pcie3 x4
  override
--

commit 71447c7ab9cf147bc2ad995c1a535234363e9d4a
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

> arm64: dts: qcom: purwa: Use x4 PCIe3 OPP table
>
> PCIe3 has four lanes on Purwa, so replace the OPP table inherited from
> Hamoa with an x4 one.
>
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.co=
m>

[Severity: Low]
This fixes a pre-existing DT bug where qcom_pcie_set_max_opp() selects
Hamoa's 16 GT/s x8 OPP on Purwa's 4-lane PCIe3 controller.  Should this
include:

  Fixes: f08edb529916 ("arm64: dts: qcom: Add X1P42100 SoC and CRD")

> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qc=
om/purwa.dtsi
> index 4348dd3d1dc59..4e76383fab581 100644
> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi

[ ... ]

> @@ -218,6 +219,106 @@ opp-500000000 {
>  /* PCIe3 has half the lanes compared to X1E80100 */
>  &pcie3 {
>  	num-lanes =3D <4>;
> +
> +	pcie3_opp_table: opp-table {
> +		compatible =3D "operating-points-v2";

[ ... ]

> +		/* 8.0 GT/s x1 */
> +		opp-8000000-3 {
> +			opp-hz =3D /bits/ 64 <8000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs>;
> +			opp-peak-kBps =3D <984500 1>;
> +			opp-level =3D <3>;
> +		};

[ ... ]

> +		/* 16.0 GT/s x4 */
> +		opp-64000000-4 {
> +			opp-hz =3D /bits/ 64 <64000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs>;
> +			opp-peak-kBps =3D <7876000 1>;
> +			opp-level =3D <4>;
> +		};
> +	};
>  };

[Severity: Medium]
Should the six 8.0 GT/s and 16.0 GT/s OPP entries keep rpmhpd_opp_svs
instead of lowering required-opps to rpmhpd_opp_low_svs?

The inherited pcie3_opp_table in hamoa.dtsi requires rpmhpd_opp_svs for
all 8 GT/s and 16 GT/s entries.  Unlike pcie6a, which carries a
node-level required-opps =3D <&rpmhpd_opp_nom>, pcie3 has no node-level
required-opps, so these table entries are its only voltage-corner vote.

Because qcom_pcie_probe() calls qcom_pcie_set_max_opp() during link
bringup, voting rpmhpd_opp_low_svs on opp-64000000-4 and the other
Gen3/Gen4 entries risks link training failures or instability whenever no
other consumer holds the parent rail at rpmhpd_opp_svs or higher.

Deleting the four x8 OPPs (opp-20000000-1, opp-40000000-2,
opp-64000000-3, and opp-128000000-4) under &pcie3_opp_table avoids both
the duplication and the corner downgrade.  If rpmhpd_opp_low_svs is
intentional on Purwa, the commit message should explain why.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D22
