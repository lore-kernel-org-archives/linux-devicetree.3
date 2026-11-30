Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049064;
	b=iU/HO4ys4zMJUypRLgNJpTx2Snuq/Tq6rs2hOWA1jThmcAxZpzkMGvJ992pficuWFQYR
	 hVLsjm1ctA6/MK2NM+VHV07ifz8lNpFZqz9RaN+PEmjTzOOfbsoLiR47EW7cCM0SeUl3j
	 Q2iCLYzkGC+6/mdJ1HBgTV3Puz5Nb8enkMlVTRXu2E+UCbMLOwwSYumyfIw8xLRWMw6C/
	 pyZHsUn0hZuQN6uc5c/KPmJOqoMQZIXf9i6dPWesP0zxtcZnWRec+z8EmaXkTvjWCUWed
	 wLRiZEQIDhXHlnHN20XAj2Ksl46dByJhkcJiZofvmGF+uVFT9bZ8AXTHEPjpu2mPqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dqrj/ZuXdRlIG+PchFHOqxqEzEyFrp46rnJRkpkVLVU=;
	b=MC6n9UnTIFjfBNDO0nXqM+HNNdWG3eG/QXeRmEnGs0LYTEDIYxfiQt1/nyZvbjyZdgkl
	 Y1gSZ6Sya9V9ylyJJ6DSakvgPo20r6A30EA9Tm6PamfS5aeKbWQv9b1fMrfYXXPOfoy5l
	 EtHcqvMLNYXcCPCeJdcbfoifP3LBkgFJJ3jbRyJk4zPLZcM0p9w3RNddkcRmcBWspX4z1
	 woj6dfvsd69LmmMjouFyGOdfENo2gIWFlq/kV5YVI2CYxE2FIDyODZCQmMPM/qbuVU+Nz
	 k2TMCHdWwz93J5emL6urJUJqKG+PJT9io/N1yXrRwi20w2q7lydqnt0rlLMkntzbMtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gid8/Djn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E87D606A333
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gid8/Djn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD8411F00932;
	Mon, 30 Nov 2026 14:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049064;
	bh=dqrj/ZuXdRlIG+PchFHOqxqEzEyFrp46rnJRkpkVLVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gid8/Djnmw8oTgnwOAhbsXyriD4rK0kaRGOpoVplsOPUHefvNVNEvg/j3cv6T4oYl
	 6PApRV2pxqCFpcuChT7JjPXs1Kz4jcjyB4e0VstxPtz7ettjiuK6QQd7aLAHax+a2Z
	 HZGPQvYt+VbiL/mZeCzFbtQPAYIH52RLyCOsbVpf1cM0hzaP59L48xHFHrJ44hCnN1
	 jjwHzp/IvLMfOTER/ez2z+0B0ZZRsaIGSyQ+sA74QpHHdnUkTzlQzCPYhj84R+Pf17
	 S2DjjRJP/MBdVhHj5bouIVf0V9XHmnjvyR26Ozrt/f3Hx161s00nIBx+NaUA3pj5Wn
	 9Ir+8RnGFVkRw==
Message-ID: <sashiko-outbox-241389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 2/2] arm64: dts: qcom: nord: add CoreSight debug
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130141919.105669-3-shengchao.guo@oss.qualcomm.com>
References: <20261130141919.105669-1-shengchao.guo@oss.qualcomm.com>
 <20261130141919.105669-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:31:03 +0000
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
- [High] arm64: dts: qcom: nord: undefined aoss_qmp phandle in CoreSight
  nodes
- [Low] arm64: dts: qcom: nord: undocumented arm,primecell-periphid on
  tn@115bc000
--

commit b986f9cc9395d50c56f7427e0d8bd67ea257338c
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: nord: add CoreSight debug nodes

This commit adds the CoreSight trace topology nodes for the Qualcomm Nord
SoC in nord.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index fdbe290350ddd..46bb9e3160205 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> @@ -1654,239 +1680,3174 @@ tlmm: pinctrl@f100000 {
>  			wakeup-parent =3D <&pdc>;
>  		};
> =20
> -		apps_smmu_0: iommu@15a00000 {
> -			compatible =3D "qcom,nord-smmu-500",
> -				     "qcom,smmu-500",
> -				     "arm,mmu-500";
> -			reg =3D <0x0 0x15a00000 0x0 0x100000>;
> -			#iommu-cells =3D <2>;
> -			#global-interrupts =3D <1>;
> -			dma-coherent;
> -			interrupts =3D <GIC_SPI 886 IRQ_TYPE_LEVEL_HIGH>,
> -				     <GIC_ESPI 32 IRQ_TYPE_LEVEL_HIGH>,

[ ... ]

> +		ctcu@10001000 {
> +			compatible =3D "qcom,nord-ctcu", "qcom,sa8775p-ctcu";
> +			reg =3D <0x0 0x10001000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb";

[Severity: High]
Where is the aoss_qmp phandle defined?  Neither nord.dtsi nor any file in
the Nord DTS hierarchy defines an aoss_qmp label, so dtc fails to build
nord-ride.dtb and nord-rrd.dtb because all 104 clocked CoreSight nodes
reference <&aoss_qmp>.

[ ... ]

> +		tn@115bc000 {
> +			compatible =3D "qcom,coresight-tnoc", "arm,primecell";
> +			reg =3D <0x0 0x115bc000 0x0 0x3c00>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +
> +			arm,primecell-periphid =3D <0x000f0c00>;

[Severity: Low]
Does arm,primecell-periphid on tn@115bc000 pass dtbs_check?
Documentation/devicetree/bindings/arm/qcom,coresight-tnoc.yaml sets
additionalProperties: false without referencing primecell.yaml or defining
arm,primecell-periphid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130141919.1056=
69-1-shengchao.guo@oss.qualcomm.com?part=3D2
