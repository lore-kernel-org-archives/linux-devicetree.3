Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655944;
	b=oZWTPXziZcmhdb7jxDSJMihvKNBd8q2Pl6OhcaO7DeqJbUnbo8Y0eekY7zh5RNreB5LJ
	 O5KAMKUO7MDwcHvyv86RpjzoYO9ks2qJXAywYj8B3q64B/V46/T7hnozAbr2T1OP27buy
	 u3WAb1yLYKmfPv2oJO5mYfYsW7duZj0NuJH3WatbZC+8ozfBgKf792fPfFztUOLnY5eTk
	 QQ+Lc/47P++mXqVuzZjGFrp4FzdAPoB9O+9miN8LnWS2Y6bsoC4P6hIiFMvmP6QOqL5nL
	 26FJ4nilzwLXz3HQY3Z8bfz8AoDNSPeKURUhIMnBM2PGI/PEY+AOn5czTi9obTXfdOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SnOhQdjbSjxBFjubeP/apE4oGwCdECtIvfXstyIAFnE=;
	b=YSehQEb1Udm1a9+C7JwJwEQY8OUTRkCcc1ED9M0muqFQGdmbJRKszuLtYWXVuA+c56VF
	 olpR8FEM6EM6zGRjJYBcKc7fIRtoO0QpQNb3s9XHznnlLlB4Y3ZnJFvRJ7O9q/CX66erX
	 VN4EhSvSfM6RbET3xrsZyZv0wtCzkWKA48yYLoub4Y+gAAXjBYlXBUU2DLUudcVClLAYZ
	 I6ywPoFWA1s0Xgt27K+gWFDGgvTDM0f/5jaHeFi8ykuoqIKYg3btK1FnO37syPjyuC9NL
	 Z3xViZrg0X71Jt8T9aWs7bCaADyintKwac3xbHYKzdpRsmjebiBEGyWepERHIPaA3+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiCaOmpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EF0606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiCaOmpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033A21F000D9;
	Sat, 19 Dec 2026 04:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655944;
	bh=SnOhQdjbSjxBFjubeP/apE4oGwCdECtIvfXstyIAFnE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LiCaOmpg4ltlGViUSyIauvH4BXQThDil15DAvKjCKcpgth/n7SE5NexTq0sWnf19N
	 +y0iVYyT9iXEeRMWWjazTknZpId8+lrmJjKVipxu+chqw3YhnYValElBIBcMdu7ByJ
	 PMWIq3jXp0EkW1MljuJ5+2huSQYX+8lv1cbNoHtJpHqgYDLjI/2A4MWk0t+uReiOyh
	 QhM9atiHtRfxvZoRDND/4gsDdy4VaY+D7YfHTNrfymjah3CdK7uYBRK31uwCFb+38u
	 3KhwBIYuebH9rrWGUYDSZm6TFFoRc52hUQtQn0qcDmvq+ONJqjhDFulTUaYozhWPub
	 kD0HbQMXQHegA==
Message-ID: <sashiko-outbox-279013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/12] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varadarajan Narayanan" <varadarajan.narayanan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-08-dts-v10-7-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
 <20261219-08-dts-v10-7-bb55f6058f9b@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 04:52:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: ipq5210: sdhc_ice 0x2000 reg too small for
  ICE driver
- [Medium] arm64: dts: qcom: ipq5210: sdhc_ice OPP table ignored by
  qcom_ice_create()
--

commit 0062f3a1580671c7fa0f5299c767f861436e16b2
Author: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

arm64: dts: qcom: ipq5210: Add ICE support to SDHCI

This commit adds the SDHCI inline crypto engine (ICE) node to ipq5210.dtsi
and enables CQE and ICE support on the SDHCI controller.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/=
qcom/ipq5210.dtsi
> index 034c51929d174..307f4a9f9b07d 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> @@ -456,11 +456,35 @@ sdhc: mmc@7804000 {

[ ... ]

> +		sdhc_ice: crypto@7808000 {
> +			compatible =3D "qcom,ipq5210-inline-crypto-engine",
> +				     "qcom,inline-crypto-engine";
> +			reg =3D <0x0 0x07808000 0x0 0x2000>;

[Severity: Medium]
Is the 0x2000 reg size large enough for the ICE driver?

qcom_ice_probe() maps resource 0 without checking its size.  If IPQ5210
supports HWKM wrapped keys and qcom_ice.use_wrapped_keys=3D1 is set,
qcom_ice_program_wrapped_key() and qcom_ice_hwkm_init() access offsets
0x4040+ and 0x9000..0xd010.

Those accesses go past the 0x2000 ioremap window and its guard page, risking
a kernel Data Abort or corruption of adjacent vmalloc memory.  Should the
size cover the full ICE register window (0x18000 with HWKM, or 0x8000
without)?

> +
> +			clocks =3D <&gcc GCC_SDCC1_ICE_CORE_CLK>,
> +				 <&gcc GCC_SDCC1_AHB_CLK>;
> +			clock-names =3D "core",
> +				      "iface";
> +
> +			operating-points-v2 =3D <&sdhc_ice_opp_table>;
> +
> +			sdhc_ice_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				opp-300000000 {
> +					opp-hz =3D /bits/ 64 <300000000>;
> +				};
> +			};
> +		};

[Severity: Medium]
Does anything actually program GCC_SDCC1_ICE_CORE_CLK to 300 MHz from
sdhc_ice_opp_table?

qcom_ice_create() only enables the core and iface clocks and does not parse
operating-points-v2 or set a clock rate.  In gcc-ipq5210.c, the reset parent
of gcc_sdcc1_ice_core_clk_src is XO (24 MHz), so unless boot firmware
already configured it, the ICE will run at 24 MHz instead of 300 MHz.

That severely bottlenecks inline-encrypted eMMC throughput.  Since this is a
single fixed rate with no power-domain scaling, should this use
assigned-clocks and assigned-clock-rates instead so the clock core sets 300
MHz before probe?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-08-dts-v10=
-0-bb55f6058f9b@oss.qualcomm.com?part=3D7
