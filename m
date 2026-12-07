Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636197;
	b=p14tHLzX+vZ/yeMv0gVxg0wNKfBXMbpywk1gd6064fg9D/qEy1t62QdOaD9CywUt1JB5
	 NMZVGBhsLuDMP203LeuF+NZjMDwq9DZKiTO6pPbPaKqZ+F0JWkk8/W61PSyPDmEbiXtJY
	 p09ZSngZs5JD4AdB2rPcyUCezfEFAWTnu6XsYQc+RheU3ZweSumMw/aFROIAVO/zDh5dO
	 dLrSgxWhbnU9xQYNa8VjYY+K0i9E+5q+5UWVi5otfwPrz5IgQIjy5eJ2qdpEFh/aTebqA
	 7OdzQPpg0xAlkQNqPhswsenpa3upntSxjnCgw1jYWVuOB9RnQsExMNQr7Tr2Ls/LMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dSWUxHUxQ4ryIAo+z8GGlTgSfMlZ8jGlSyJQJTHyIg4=;
	b=cZMFg2xmeaYxNnumWFcywp2cRTzchciCc/KX51cyniF7D3tpQBTwAfKzAOZBzqo9RlT9
	 jOcLkx74dHfK7FYtVneo7XwqIcghe03NfFEl1uay17L+NcZmxehtglQagYEbdDdfjYjVI
	 ij1O8QsoxtaWwrtx66JFhVteIQVxDclOuNqtYGmBH2nbT9L3rSNItHjHvFNYQSahP54PT
	 bhxPpalxXqml4299P+ajO0uHdN/x1wH8ksACgMiTBSOyMT3GCGfvE0KKGU4ECVmSPC9Lh
	 O4+MUUx16qmrnxnarf9xrheTBC2E4CByPatpP5kE3PF8KLvVfqKVSUUt0T/8YjDjZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnWfiVuF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005A5606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnWfiVuF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1411F00936;
	Mon,  7 Dec 2026 09:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636196;
	bh=dSWUxHUxQ4ryIAo+z8GGlTgSfMlZ8jGlSyJQJTHyIg4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jnWfiVuFQCZaMpVT/irejWxVYn/gSHATr8/hVNCTY8LmEpEPsCTPn5aq65JzkQFxG
	 nue3skYnfIHEF+eBD/ELe9Q0YV0T8z+e7hjuJesoiYYQpm2EIYmpePHFuT5s0xuVjH
	 18ztx+Ok/YaASUF3wpBJo1zbQ4Sd6AaJ7sYniOh0RqUcj3kkFqXI77aEntTLHRWZOr
	 pPqOKDXiSnh0Bpo56SSwiD4VyuOvoFnb2tVcFN00FscUmH4vFGzzQz6OYP78B4dvQy
	 czxTdupcsKI3+b2nIPIwnzkLftmH+iAKaBDFMBAeSXGvyQlrnymncXWoYiIUZUNS38
	 VpWWg8hd1w7Cw==
Message-ID: <sashiko-outbox-253703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: kodiak: reduce cpu-* interconnect
 votes to ACTIVE_ONLY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Val Packett" <val@packett.cool>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207092345.164218-1-val@packett.cool>
References: <20261207092345.164218-1-val@packett.cool>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:36:35 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: kodiak: remaining cpu-* and APSS paths
  still use tag 0
--

commit 721115b3ed03083d3f88c85718fb693ac4431df9
Author: Val Packett <val@packett.cool>

arm64: dts: qcom: kodiak: reduce cpu-* interconnect votes to ACTIVE_ONLY

This commit changes the cpu-ufs and cpu-cfg interconnect tags for
ufs_mem_hc and mdss in kodiak.dtsi from QCOM_ICC_TAG_ALWAYS to
QCOM_ICC_TAG_ACTIVE_ONLY.

> diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/q=
com/kodiak.dtsi
> index 8c7523602d271..ba88ca0f79539 100644
> --- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
> @@ -2503,8 +2503,8 @@ ufs_mem_hc: ufshc@1d84000 {
> =20
>  			interconnects =3D <&aggre1_noc MASTER_UFS_MEM QCOM_ICC_TAG_ALWAYS
>  					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> -					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
> -					 &cnoc2 SLAVE_UFS_MEM_CFG QCOM_ICC_TAG_ALWAYS>;
> +					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
> +					 &cnoc2 SLAVE_UFS_MEM_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
>  			interconnect-names =3D "ufs-ddr", "cpu-ufs";
> =20
>  			clocks =3D <&gcc GCC_UFS_PHY_AXI_CLK>,
> @@ -5398,8 +5398,8 @@ mdss: display-subsystem@ae00000 {
> =20
>  			interconnects =3D <&mmss_noc MASTER_MDP0 QCOM_ICC_TAG_ALWAYS
>  					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> -					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
> -					 &cnoc2 SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ALWAYS>;
> +					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
> +					 &cnoc2 SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
>  			interconnect-names =3D "mdp0-mem",
>  					     "cpu-cfg";
> =20

[Severity: Medium]
Should the remaining cpu-* and MASTER_APPSS_PROC interconnect entries in
kodiak.dtsi also be switched from tag 0 to QCOM_ICC_TAG_ACTIVE_ONLY?

This patch only updates the two nodes that explicitly specified
QCOM_ICC_TAG_ALWAYS, leaving sdhc_1 (cpu-sdhc), sdhc_2 (cpu-sdhc), venus
(cpu-cfg), ipa (config), usb_1 and usb_2 (apps-usb), and the QUP0/QUP1
nodes (qup-config) with literal tag 0.

In drivers/interconnect/qcom/icc-rpmh.c, qcom_icc_aggregate() promotes tag
0 to QCOM_ICC_TAG_ALWAYS.  Because those paths share bcm_sh4, bcm_cn0, and
bcm_cn1 with ufs_mem_hc and mdss, active votes on them still populate
QCOM_ICC_BUCKET_SLEEP and can block deeper sleep states.

If only ufs_mem_hc and mdss are meant to change here, the commit message
should explain why the tag-0 APSS paths are left as-is.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207092345.1642=
18-1-val@packett.cool?part=3D1
