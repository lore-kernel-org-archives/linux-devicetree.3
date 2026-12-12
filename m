Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071864;
	b=0BpzaJXpWRClt5m8nK0rRh4/e26MAXjr0iRzTX14VssaSBLcoCKw852RTW1YxLpcOX7K
	 gB6z/A5d9+tMtKSdHuc1XRJnmoPwT1Ylzr4luilPYLkYnHFVelIfdnm7ItlwEZ24O9iT9
	 eGiXM47df00o3p75R1qVwOlXHs/Jhn7soOf+/VOq08AfFbhqi7T+cp3kT/TORcWdcJr53
	 7L0Fpm0Ie2Xr4VIq5GdOa51sn0Wp8c8pDcWCW/wwx9RpOeoMQ635+e3cU/9Yu3cEXmUv4
	 k1xQpHPJfWlMBJExnIaAvUmTNZgRiKXvfUaDaS/sKT21lZg5W+inius/PmBGDtuOLmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nqKlxiBeRSrOqsG9TkPaIp4oDLEVJXjsVqeZV3VzTIQ=;
	b=1M1+pa877QgIfNnaBJhZPH29RzeVbIcjG7mm6HMa3RaUMRTQ6UsF2ZQ3ctc3aENSXROa
	 f9YptRh0FrgREdE6wkKcveCDe6gH56EDJ9GHp0VzNaRpjYzcqY2wdX+e3N9SMFC8lIRbq
	 OpLCUabpiVgP78FgbLpOwGwNcyijwGJl8ptnNszK3UtK5Ow5kLEvt/gK7mxlb2FIaybiw
	 pEYMZL6hVcrG9KgVzhAlgiIexxCwF1GoCQYM96u1VYdFS4iLHBd5oQ7v/7OxxRWGjXCzL
	 BiMBDDNDr1sKbJIBrVRbeadbo/cTGASobPd9OJVk+lyFRIOr7WbrrX628zg0SdyPPaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+57alIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BC8606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+57alIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E32E1F00936;
	Sat, 12 Dec 2026 10:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071863;
	bh=nqKlxiBeRSrOqsG9TkPaIp4oDLEVJXjsVqeZV3VzTIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D+57alIPng/sPozwPlwV/Ap/B47LJRWJV5wEFf1T9uwCByYw6lI9TzqUgLoLuILnD
	 17cLgQQ17YF83jJHQ56+4FsTslqGqtFqcZS22K+DKELJhSDo9XXEonOb+FIabh8qy/
	 Bzf0gCqOSVrOp6fh7QLS/4rJ8t6EzkWgMJ1h9ZCnGq09obtA4ybtw0jigjt2OBdzFa
	 YaDkV7iNdqNgW20X5WbuvV1DOnUNGAySuUyy9b/xvY3cVXK5f6Bf1Y+VcWXJI71Rzt
	 X6ClMSFffG06vU/wQflAgLtdy0gXCxVdDxUZa1riX/kuBldFjJ7CJJbHTP/kOVyfxK
	 7VlImybsglYkQ==
Message-ID: <sashiko-outbox-265407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] arm64: dts: qcom: shikra: Add soundwire and
 macro nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-shikra_audio_dts-v5-1-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
 <20261212-shikra_audio_dts-v5-1-169069ec1cd7@oss.qualcomm.com>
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
Date: Sat, 12 Dec 2026 10:37:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: shikra: swr1 port 1 uses nonexistent Data
  Lane 1
- [Low] arm64: dts: qcom: shikra: swr0/swr1 use deprecated
  din/dout-ports
--

commit 1b51e48181f8508dd81699492c54d2b4cd825676
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: shikra: Add soundwire and macro nodes

This commit adds the LPASS RX and VA codec macro nodes, the swr0 and
swr1 SoundWire master nodes, and the DMIC and SoundWire pinctrl states
to shikra.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/q=
com/shikra.dtsi
> index 80357fe494da5..f6b99dfd049d9 100644
> --- a/arch/arm64/boot/dts/qcom/shikra.dtsi
> +++ b/arch/arm64/boot/dts/qcom/shikra.dtsi

[ ... ]

> @@ -4172,6 +4236,114 @@ qaif_cpu: audio@a000000 {

[ ... ]

> +		swr0: soundwire@a060000 {
> +			compatible =3D "qcom,shikra-soundwire";

[ ... ]

> +			qcom,din-ports =3D <0>;
> +			qcom,dout-ports =3D <5>;

[Severity: Low]
Can qcom,din-ports and qcom,dout-ports be dropped from swr0 (and swr1
below)?

Both properties are marked deprecated in
Documentation/devicetree/bindings/soundwire/qcom,soundwire.yaml.
qcom_swrm_get_port_config() reads the port counts from SWRM_COMP_PARAMS
directly and only inspects these properties as a legacy override.

[ ... ]

> +		swr1: soundwire@a080000 {
> +			compatible =3D "qcom,shikra-soundwire";

[ ... ]

> +			pinctrl-0 =3D <&tx_swr_active>;
> +			pinctrl-names =3D "default";

[ ... ]

> +			qcom,ports-lane-control =3D	/bits/ 8 <0x01 0x00 0x00 0x00>;

[Severity: Medium]
Should the first entry of qcom,ports-lane-control on swr1 be 0x00 (or
0xff if port 1 is unused) instead of 0x01?

tx_swr_active only configures one data pin (gpio106, Data Lane 0), and
swr0_tx_groups in drivers/pinctrl/qcom/pinctrl-shikra.c only has
gpio105 and gpio106, so swr1 has no physical Data Lane 1.

Setting 0x01 programs both master and slave (SWRM_DPn_PORT_CTRL_2_BANK
and SDW_DPN_LANECTRL) to use that nonexistent lane, breaking audio
capture for any codec mapped to swr1 port 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-shikra_aud=
io_dts-v5-0-169069ec1cd7@oss.qualcomm.com?part=3D1
