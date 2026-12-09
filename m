Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807683;
	b=A89LrqLRIG5+CNQp5NtVyVsPqCZH+Y3gr43RWhvP2k9D5mlA90IuhqOtp28lnY5UI9Mf
	 RNwCVWD12SZ0DEJ7hF4oDKCAsn3YZkrzEb+npla6KuB3ottYip67+zmQ7aOrhcgfH+Gry
	 sSsYrDWIKKXcbOuG0Hh7aa2PRLwc7gVdW2kpeyOSZ9V1FHZMS1kLD7BbvyQtCctkhWyW+
	 Yp4pv/PyPbqzFd9sSF+jFah63dGOaHzaKiRRdDx/caGsghvs1C4wwCxWvWJQF0aEk/llB
	 4xFvge23njMvijwl5QG9cEhXYBnEY09C4aDl8tnMCz2Y6/Mh/kmjBlOdwjr5ujycgeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7MjI3VoX8S3nXAj9Gb5p7YaRA4YkM8XnMAby1YkoIjc=;
	b=JUvLV4LpL1x3WLyndw2+kkokYFq8nq6B3b07Yt8dlwvVeS1l5d0qVbCVT2mvjKOThKoC
	 b1YZHsqbeT3V/pgV3jJ/xg4yUUfJZR5bKCIHZ+YSEWOtD17vkS4QUX2dm1KHdG9v+gAUY
	 1Jq7Cpwr4wzcPBX/mWfo1K29N9dyjZtR/mBKv+S0/6gCm4+z2GMZyFOqDeWPTDbfcfOhu
	 +OvtbvZIOT8gAQpt45Q3hKT0aglSKdtpGGRMpDRUBP3H5ogLnSV4rdlZ2F5oxCfYECVHU
	 iCvnYxqHOiDHC0AsdoMvpZl3geHJ8/TLIGnEcxuQng8Ie6W3/Nck2f4NSNVGIOrC5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="POtrGB/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A3B606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POtrGB/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF5C1F00936;
	Wed,  9 Dec 2026 09:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807682;
	bh=7MjI3VoX8S3nXAj9Gb5p7YaRA4YkM8XnMAby1YkoIjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=POtrGB/EXihcU74dEQBin3XD6dRE8Pleubf71UqNdgiM1wpIr1DTtejVVDZtC/lv9
	 mv/1CnwvRqYZWiKRAT+fwwrdeRKcn4aMD+BpwWp/OfI69HEbKpUkXmp0ypXz46LS83
	 3OvGtmFOAGCsSISMJiUAWG4IS5CCdYOjd4x60/FZwZbIm2TB89xtwKvRaHK6aQUuzz
	 JXcMarMi/lzoFF7hIAZ0SRFuf9cSI5kkLv5Cog3QW2JRMA4a1p2R4d8HVXqz7IdVwm
	 YeOxNqYt7X6YZBdQa950GkhvsQqPlmWrmeLZJ+uraY8f8oLa7Y7DWlSMa6qCzJa2Cx
	 ylhqGLHeURy0g==
Message-ID: <sashiko-outbox-258362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] arm64: dts: qcom: nord: add CoreSight debug
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209084023.534529-3-shengchao.guo@oss.qualcomm.com>
References: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
 <20261209084023.534529-3-shengchao.guo@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 09:14:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: nord: undefined aoss_qmp phandle breaks DTB
  compilation
- [Low] arm64: dts: qcom: nord: arm,primecell-periphid on tn@115bc000
  violates schema
--

commit d9d79fe1197beceaeedcc7629a9781599c43e269
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: nord: add CoreSight debug nodes

This commit adds the CoreSight trace topology for the Qualcomm Nord SoC in
nord.dtsi, wiring up CTCU, STM, TPDM/TPDA, funnels, replicators, TMC ETR/ETF
sinks, TNoC/ITNoC nodes, and CTIs.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index fdbe290350ddd..46bb9e3160205 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> @@ -1654,239 +1680,3174 @@ tlmm: pinctrl@f100000 {

[ ... ]

> +		ctcu@10001000 {
> +			compatible =3D "qcom,nord-ctcu", "qcom,sa8775p-ctcu";
> +			reg =3D <0x0 0x10001000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb";

[Severity: High]
Does this break DTB compilation because the aoss_qmp phandle is undefined?

All 104 newly added CoreSight nodes under /soc reference clocks =3D <&aoss_=
qmp>,
but no aoss_qmp node or label exists anywhere in the Nord DTS hierarchy
(nord.dtsi, nord-embedded.dtsi, nord-gearvm.dtsi, nord-ride.dts, or
nord-rrd.dts).

As a result, dtc fails with unresolved phandle errors when building
nord-ride.dtb and nord-rrd.dtb.  Since nord.dtsi is shared between
nord-embedded.dtsi and nord-gearvm.dtsi, any clock provider or
variant-specific clock wiring needs to keep both targets buildable.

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
Does arm,primecell-periphid on tn@115bc000 fail dtbs_check validation?

Documentation/devicetree/bindings/arm/qcom,coresight-tnoc.yaml sets
additionalProperties: false without referencing /schemas/arm/primecell.yaml#
or declaring arm,primecell-periphid, so make dtbs_check rejects this
property.

Either update the binding to reference primecell.yaml with
unevaluatedProperties: false, or drop arm,primecell-periphid if the hardware
exposes the PrimeCell ID directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209084023.5345=
29-1-shengchao.guo@oss.qualcomm.com?part=3D2
