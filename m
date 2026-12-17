Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537669;
	b=zOr2v8tH/TD8p2GKwWEl1OHQ5ooZQPeRPcE9WvfQdDEcgXdVrqFeOKGCIIGn/7MSHv69
	 L1gHaRSai9nII4e1b+2m9MnsqqM0Vo927wvc2kM57+WskFCKKRyBg1EdoXo3ccjcZJn0O
	 /5wPFu+qBJ2i5kFLgKIiKwiQOzrLlrKGKoE3ivJXcZ4AWfsCOUk8iZaGqnYxJnk20UugU
	 aFJE+R5fax6GiyW3awVW5jWCgV1sj6/9n6M/4pdcABYdMajdY+iHBeOnG5Jvmr70zq2Yj
	 GGaWUy/3q7wZkPs2CNFvSl/DsPm9rCvi9ZuQ8g/PcSMLiAk+e4I+Js9sLab7xfMILwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5SvhG/uRuHUpn9zfgUvtAaIrfd1f9afy5QkUUe6K47o=;
	b=wAqyPEOItCHdBF+PtmtOxtoEwRYsrVDxXuPgC14+9N5LuvElGHbWxvdfk96yy80S7yza
	 mF1ogeCjjdmb3gqB9x0Ia7rgFPbL4shk5iUIc2RMJ94/g2buxJ3b/2Cwxatv9olxc9ZyJ
	 fRYR2tfXlyRXTtDn8IJdPJ43ewlGmmUoRagF0LSwY/O3PuPWE632JUkQ2mhfqRC54pQER
	 lGtQQSX9XVmTm63grnF+W5SMpeJteU38GSUrDQOmr0bNPCP3l4VxFsYDErl0+RvowWce9
	 qpSe+ZLqG4gKu4zQZEe9m3hACFShp+PQeDcIUO+PifQAP3dCyKEG9rNpyxs7X9FKS/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb5Ycq7v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2D9606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb5Ycq7v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B419E1F000DA;
	Thu, 17 Dec 2026 20:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537668;
	bh=5SvhG/uRuHUpn9zfgUvtAaIrfd1f9afy5QkUUe6K47o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jb5Ycq7vdgxd7nH6VhjnyxkLNHqdXMJw6l4C85P9sUFZ+Gqs81AZfebOkEB4t9cgF
	 QSpTW+4HfS9S4WaiaQ30xW/zVF+Ifqma++MYegTui/uMTxmI0sa9dJE3Mx0rqYAFM7
	 B/nviTGvxIMPdQ3enV+Hpd3cN7BDiFQmEGTdmRnTpO3wUllI+hZS2JDltBSoJxPcc6
	 rA41QW9EoBTIOgiH5VqlwFK9dy7llbC+KtqeQQgAjy9jS89Dy7561amUt3agLKSIcM
	 7GDyU+va9iFeRuzqlv5d9MWS23rTVRsfK9l3bNHtKcG//qKAFw1WVOOrR7qzU0xTHq
	 Xckt+NmVcDDgA==
Message-ID: <sashiko-outbox-276106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 20:01:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: qcom: sc8180x: undocumented dma-coherent on SLPI
  FastRPC CBs
- [Low] arm64: dts: qcom: sc8180x: SLPI reg 0x5c00000/0x4000 mismatches
  SM8150
- [Low] dt-bindings: remoteproc: qcom,sm8150-pas: SLPI power-domain
  check bypassed
- [Low] arm64: dts: qcom: sc8180x: commit message wrongly claims patch
  adds SMP2P
--

commit 59189b6fddf1074409cc74e81c4998da285eabc9
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sc8180x: Add the SLPI

This commit adds the SLPI remoteproc node to the SC8180X devicetree,
along with its GLINK edge and FastRPC compute context banks.

> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.

[Severity: Low]
Is the mention of adding SMP2P accurate?  The smp2p-slpi node is already
present in arch/arm64/boot/dts/qcom/sc8180x.dtsi, and this patch only
references its existing slpi_smp2p_in and slpi_smp2p_out phandles.

> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a7485b62fe3df..fad99cc0bd8e9 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2525,6 +2525,70 @@ glink-edge {
>  			};
>  		};
> =20
> +		remoteproc_slpi: remoteproc@5c00000 {
> +			compatible =3D "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";

[Severity: Low]
Does this two-element compatible list bypass the LCX/LMX power-domain
schema check in qcom,sm8150-pas.yaml?

In Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml, the
allOf rule for the lcx and lmx power domains uses a bare enum under
compatible without contains, unlike the interrupts and CX rules above it.

With the two-element compatible added in commit "dt-bindings: remoteproc:
qcom,sm8150-pas: Add SM8150 fallback for SC8180X SLPI", dtbs_check fails
that if-condition and skips validating power-domains and
power-domain-names here.  Wrapping that enum in contains restores it.

> +			reg =3D <0x0 0x05c00000 0x0 0x4000>;

[Severity: Low]
Should the SLPI base address and size here be 0x02400000 and 0x4040
instead of 0x05c00000 and 0x4000?

The other remoteproc nodes in sc8180x.dtsi (MPSS, CDSP, ADSP) match
sm8150.dtsi in base address and 0x4040 size, and this node shares the
SM8150 IRQs, mailboxes and stream IDs.  sm8150.dtsi puts remoteproc_slpi
at 0x02400000 (size 0x4040), while 0x05c00000 / 0x4000 matches sm8250.

Although qcom_q6v5_pas does not currently map this region, the unit
address and reg property are DT ABI and would cause invalid MMIO accesses
if the driver maps the QDSP6SS registers later.

[ ... ]

> +					compute-cb@1 {
> +						compatible =3D "qcom,fastrpc-compute-cb";
> +						reg =3D <1>;
> +						iommus =3D <&apps_smmu 0x5a1 0x0>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@2 {
> +						compatible =3D "qcom,fastrpc-compute-cb";
> +						reg =3D <2>;
> +						iommus =3D <&apps_smmu 0x5a2 0x0>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@3 {
> +						compatible =3D "qcom,fastrpc-compute-cb";
> +						reg =3D <3>;
> +						iommus =3D <&apps_smmu 0x5a3 0x0>;
> +						dma-coherent;
> +					};

[Severity: Medium]
Are the SLPI FastRPC context banks actually hardware cache-coherent on
SC8180X?

fastrpc_cb_devices_create() calls of_dma_configure() on each compute-cb
node, so setting dma-coherent omits CPU cache maintenance on FastRPC
buffer mappings.  In sm8150.dtsi, the same SLPI streams (0x5a1-0x5a3) omit
dma-coherent, as do sdm845.dtsi and sm8250.dtsi.

If SC8180X SLPI DMA is non-coherent, setting dma-coherent here will cause
silent data corruption on FastRPC transfers between the CPU and SLPI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sdm845-slp=
i-v2-0-f1c3ef227739@oss.qualcomm.com?part=3D4
