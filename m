Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339980;
	b=WBvyHMyVFFzJbuLPt0/uUraxGvdeGvVeVOoLWEW9UGA+0HpxWzCfLij4WnSOw+QVNiFg
	 /aoxLZCG9Lbxjq2DofJSofqOwCLiYSqOD5FtyxML5mR4X3o0bTrw+vZ0obRlnqSu3VrZY
	 5IzRw6TsAkrLc7GT1dbQK+FWdH+nIjeCyGe4/bYtdWPwRCoaAAu9uQbkja4ebO7Sb/rUj
	 MLKKgx3iFdp08HKoubrkWva+9fQZpDfZvaoPfR4IO1TaTD1sMKGLAi1Bs121kIVw/QMjl
	 lBr1oWD7uWUIG0IGg/ibeZXVxJm9gePKi4eGBOAOEI3vN1v17H/tOhPWfaC+4tQPqQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k6aE7F3NgFG34PGfkvP/NXnNT21nXPrxBwTEWOWPEmM=;
	b=25Con5KDIiPTv/eLcONbim9vQ+UbM/pPCRQHa4FVhd9uQbw4so6b3VsZXGyA+U5e7i9a
	 WSFsXbST6zXxFZAF9oKttLXmHrHJA3ttc3iU9k4k1tWrAl42zzIR6vKS6goVf6TlP9Jzw
	 6USM4AIi84o21/7/sYNO8aBnEbMcpxUN3CSCXzx+XMGFAB0ctTKIWMoucicKWbqMxLbnT
	 PO6AzVD1cNXyLrutoR906HGuMEN4ODQMOOgk1ADTQvJzZAuEFRDeB4d/vt2eoFDy3vENd
	 lDmGcAPPumDPwvWH7SkeiyAnSilp6oWe0Aidt/Y6M6Ip6zPHPj1moVZ9t7nzhQeKV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6Mg8l42;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAAB606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6Mg8l42
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E526A1F01564;
	Tue, 15 Dec 2026 13:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339980;
	bh=k6aE7F3NgFG34PGfkvP/NXnNT21nXPrxBwTEWOWPEmM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A6Mg8l42mEfpNMGv4vRHcDeMF4iVMrEfdWGlhNy+VKNxmT/0X/zxeFQ1nIskWLH5f
	 wZq/PMQ8QG0MhPX1uGFUfr3mZkPvFlrDSuWkCzEdOGL9K/VUl+XjXdbNaCwQyW9Jdo
	 Ozweq1sLt5vNH8WyWr6jfEPee9Is+iGnyWYw1H0kBNaymBNT/aU132/Fnkb/v68iDX
	 zUUCfUJgSS7Ss1V+OBKn7nxrTGXhmkUnltXLzPNBu7hkOsfsmxHry31TTz6itmZbmj
	 JovVaRrehH1/Aph5VkG38TiUBYC9GaJ4jt/JM5sEEMSUlshUcydwnlCWhV0CeVd2mS
	 XHZd2s7fY/gIg==
Message-ID: <sashiko-outbox-270637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add CDSP FastRPC extended
 context bank
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anandu Krishnan E" <anandu.e@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com>
References: <20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 13:06:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: 4-cell compute-cb reg makes fastrpc_cb_init()
  parse sid 0
- [Medium] arm64: dts: qcom: iommu-ranges violates schema and 34-bit
  CDSP DMA mask
--

commit 563696916020f55c3e18d5c9ea5f50318d9ac09b
Author: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

arm64: dts: qcom: nord: add CDSP FastRPC extended context bank

This commit adds iommu-ranges to compute-cb@13 on each of the four Nord
CDSP FastRPC nodes and updates #address-cells, #size-cells, and every
compute-cb reg property to 64-bit cells.

Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-1-fa9e14=
900313@oss.qualcomm.com/ [1]
Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-2-fa9e14=
900313@oss.qualcomm.com/ [2]

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index ed6ef7bdc4961..444ad54f9b2c9 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -3071,12 +3071,12 @@ fastrpc {
>  						     "qcom,kaanapali-fastrpc";
>  					qcom,glink-channels =3D "fastrpcglink-apps-dsp";
>  					label =3D "cdsp";
> -					#address-cells =3D <1>;
> -					#size-cells =3D <0>;
> +					#address-cells =3D <2>;
> +					#size-cells =3D <2>;
> =20
>  					compute-cb@1 {
>  						compatible =3D "qcom,fastrpc-compute-cb";
> -						reg =3D <1>;
> +						reg =3D <0x0 0x1 0x0 0x0>;

[Severity: High]
Does rewriting reg to four cells with a leading 0x0 cell cause
fastrpc_cb_init() to parse sid =3D 0 for every compute-cb on cdsp0 through
cdsp3?

In drivers/misc/fastrpc.c, fastrpc_cb_init() reads the session ID with
of_property_read_u32(dev->of_node, "reg", &sid), which only reads the
first 32-bit cell and ignores #address-cells.  With sctx->sid set to 0,
fastrpc_get_args() falls back to fastrpc_remote_heap_alloc() on the
parent rpmsg device instead of the SMMU-attached compute-cb device, and
consolidated IOVAs sent to CDSP firmware lose their SID bits [63:56],
breaking per-session SMMU separation.

Changing #address-cells and #size-cells here also breaks DT ABI
backwards compatibility for qcom,nord-fastrpc / qcom,kaanapali-fastrpc
and diverges from the ADSP fastrpc node in nord.dtsi, which uses the
same compatibles with #address-cells =3D <1> and #size-cells =3D <0>.

[ ... ]

> @@ -3184,10 +3184,11 @@ compute-cb@12 {
> =20
>  					compute-cb@13 {
>  						compatible =3D "qcom,fastrpc-compute-cb";
> -						reg =3D <13>;
> +						reg =3D <0x0 0xd 0x0 0x0>;
>  						iommus =3D <&apps_smmu_2 0x030d 0x0000>,
>  							 <&apps_smmu_2 0x034d 0x0020>,
>  							 <&apps_smmu_2 0x036d 0x0020>;
> +						iommu-ranges =3D <0x4 0x0 0xfc 0x0>;
>  						dma-coherent;
>  					};
>  				};

[Severity: Medium]
Does adding iommu-ranges here fail make dtbs_check and conflict with the
current FastRPC driver?

Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml fixes
#address-cells to 1, #size-cells to 0, reg to maxItems 1, and sets
additionalProperties: false on compute-cb nodes without defining
iommu-ranges.

Nothing in the kernel currently parses iommu-ranges.  In
drivers/misc/fastrpc.c, qcom,kaanapali-fastrpc sets
dma_addr_bits_cdsp =3D 34, so fastrpc_cb_init() caps compute-cb@13 to
below 16 GiB, which has no overlap with the [16 GiB, 1 TiB) window
declared by iommu-ranges =3D <0x4 0x0 0xfc 0x0>.

fastrpc_session_alloc() also hands out compute-cb@13 as a normal session
rather than a dedicated extended bank, so this DTS change needs to wait
for the prerequisite binding, IOMMU, and FastRPC driver support to land.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nord-exten=
ded-mapping-v1-1-48ce24037036@oss.qualcomm.com?part=3D1
