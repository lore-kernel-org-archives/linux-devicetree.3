Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875457;
	b=owz5ZgP2JuyT9jOQJQyVrgaxebtIyLrz8TGt+WyGMJXLfGBUWNZPEZsrBNHmrQJr8Lym
	 oVUQ6wIvNrRMsiFKdDqe5SlkQWrP1jZfURGhYqgSvFsKv4xgKArlg5PPgMh37JWuHCx+8
	 A1K9aU2m/ZM3rhyLBdkc8lhn0OAkamdAvLfCq0yRppv/J9HUweHYdC1K1/eeiv/HCmHMK
	 dSB6vLWdnOd4AzycPK/tNWdvZ+p6LXRbm5lvTPN2QxF25rUn6CXAaMzlW92irowbGdOsA
	 dTa1LRnvtMaHTZpXoyOkx/DeoJHAFTF2BG4G2et4BozCl7Ksgb3zv9HbmiTYD3WdVFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DszvCpo8AJtoFHWGpyznnexndwLjD5RPemWUR0JntTQ=;
	b=D+Kx/7RlVX5xYT+7Nu4pBiLdZrVXwIRpXrl1tMCPFHR9CxCf2ZdNf694kNcpxGE1FYw+
	 8EdZ55AIBP/ivWkrkgWaVv59INnjzd2y7eG3Cq7xvFyQvnfUTLPqayvvlt0F63Ldjj+vP
	 WqXpkQXTpPPniP/2IzGEWpEeR/YGmjuvCAQCDr/rHM8/SW3LSr5U7y0saIRQLyrf6zuIi
	 B2WAWqevdVGYGSfSO1diJa0ixpT67/cJzUUHmhI0ilobXKpgizPHZHFawjRLQPU4jwIyq
	 fE60CDF4i4gCJ9hIyXzZcLqAzLkGECb7me5bA5qRqNLnr+PmspzRmkLsIJ7/cEj/HMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NefvdWyo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0134E606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NefvdWyo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 688E51F00936;
	Thu, 10 Dec 2026 04:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875456;
	bh=DszvCpo8AJtoFHWGpyznnexndwLjD5RPemWUR0JntTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NefvdWyoz+qA1HspCOoEFrCAU7FGVkw+C6LkZUVnojIhqGm34mjsWVkCgcb6EOtnJ
	 r7yFbja1OBnkECWwShhE95wVa3eQBr3TNOkpfqK+utDZ/qy3MZ+jGEoVBk4TcIkrqR
	 uuk4RLApfHBAvpc3RJ7fh7WlpCMaQrOq9zYo3XZ2mVMlD+0UtaJcA/bySGKz/SH7Te
	 VmowpRW0CME0ygRIAEpoCFU9Ns7WYeyOOOxxA8qB0GEiq+vg86hOzF9Y4D3AEEfO5v
	 8+7552Em3YSakgwETauYQsVAFpVC6NIb2QcQZ4a6sliWL9LMolIAC5MsCLPxPUBVqJ
	 MY+uPt62ms9hw==
Message-ID: <sashiko-outbox-260128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] arm64: dts: qcom: nord: add CoreSight debug
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210035442.762233-3-shengchao.guo@oss.qualcomm.com>
References: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
 <20261210035442.762233-3-shengchao.guo@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 04:04:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: nord: undefined aoss_qmp phandle breaks DTB
  build
- [Low] arm64: dts: qcom: nord: arm,primecell-periphid on tn@115bc000
  fails schema
--

commit f177db27289086c53676272303ab9223e7154db7
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: nord: add CoreSight debug nodes

This commit adds the CoreSight trace topology (CTCU, STM, TPDM/TPDA,
funnels, replicators, TMC sinks, TNoC/ITNoC, and CTIs) to
arch/arm64/boot/dts/qcom/nord.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index fdbe290350ddd..573ba63404a24 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> @@ -1654,239 +1680,3170 @@ tlmm: pinctrl@f100000 {
>  			wakeup-parent =3D <&pdc>;
>  		};
> =20

[ ... ]

> +		ctcu@10001000 {
> +			compatible =3D "qcom,nord-ctcu", "qcom,sa8775p-ctcu";
> +			reg =3D <0x0 0x10001000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb";

[Severity: High]
Is aoss_qmp defined anywhere in the Nord device tree?

All 104 clocked CoreSight nodes added in nord.dtsi (from ctcu@10001000
through tpdm@12611000) reference clocks =3D <&aoss_qmp>, which does not
exist in nord.dtsi or any of the Nord board or variant files, so dtc
fails to build both nord-ride.dtb and nord-rrd.dtb.

Since nord.dtsi is shared between nord-embedded.dtsi and
nord-gearvm.dtsi, either aoss_qmp needs to be added where appropriate or
these nodes/clocks need to be scoped so both Embedded and GearVM DTBs
resolve the phandle.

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
Does arm,primecell-periphid here fail dtbs_check?

Documentation/devicetree/bindings/arm/qcom,coresight-tnoc.yaml sets
additionalProperties: false without referencing
/schemas/arm/primecell.yaml# or listing arm,primecell-periphid, so schema
validation rejects this property on tn@115bc000.

If the hardware needs the ID override, qcom,coresight-tnoc.yaml should
reference /schemas/arm/primecell.yaml# with unevaluatedProperties: false;
otherwise arm,primecell-periphid can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210035442.7622=
33-1-shengchao.guo@oss.qualcomm.com?part=3D2
