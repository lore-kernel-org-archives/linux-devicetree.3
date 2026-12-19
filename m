Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655723;
	b=nCtyr259zLjKCiYkAGG3G69r5iKBgqH6bn5ETw9iwckPaVEvmw3V6HABDtj6o+7PfeOW
	 hGpssGF4HOUddkWRoRZOsjoXycoG5+8o7/uxhZc5h0Y4cAZ9GwUm+sxKIuEgvuY8fq+iM
	 osxpeMvA3N0hIdM4jJzMWvFhiBm3bU5695N8KvoQWt7Z0LkWdh6BrvsK+nQZb54Uy7RGF
	 scAG1A/7XCWvo09lv/wVMdidegajTDni9s/CxEMC6lDWWEZjqYip4ZAEHDG4Y3sO0CsvH
	 TLlzpLXr0NYZIYYVMBOmVKTKgMe1HfOcpcvjAyYuSsBVSqo6qloGnwko6p0JKii6k6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q9mqDc8S37HrkETaR87UOX53/37FHkwi5swatNTjNuo=;
	b=1XO9w7CEUXBfQqJfcULuVsDkBBVA2ehi5NAx3BxBaJXHHr51RTN/+JWGoxG/2TVL3w2G
	 XKuByAHE5KQOIH7J2VNHWF086EDHmp0SZOKQBNoOEqW/Ic8kt7WzR1yjKcXHkPwE4ugaF
	 X/q8LQ1po64lGOeCoOtUeHyzLUFf6MQNyUWy4ZVmmyEVNf54O7gYr2pD4aPLP159kVXZN
	 Ik0uVP5duD0jf5GPRPc7KKKFKXSjH5wy+uqLBgbRD6NbS/PEnbbYeTZcgz/WjdjTM/xYw
	 Aj6SfHpIt7ukzk4ePjx3a9190TiHojTwFSrVwVGFKpoOiZg8s4K+mO7pvBo8/OJo+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4SY8LHS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E14606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4SY8LHS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45C61F000D9;
	Sat, 19 Dec 2026 04:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655723;
	bh=Q9mqDc8S37HrkETaR87UOX53/37FHkwi5swatNTjNuo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e4SY8LHSkUbw0VDCvhuIJOfKS40KpRqwDmjhzy7uNzq6AxOWmT3uXuE7bg8EWpA4q
	 KQB/DPG6jsgFhphHGw8mssKu20SPRxje1b3lwSOWRjFcUNsrGd6pOFKBo/VI64n30Z
	 JflLc8RzTf9V9NlCoA0/+tqSK64SUeEL0BjaKRV9c6rSKgxt3ksearZlrVaq8jgYsz
	 1yaEGYeqJ7MJiYFX9AKMs3xcWPRT4RmU7du0LEYDff35kZhnt44RJH86rCJzYPfyVL
	 DRzAvlGdgzDsAUfJfrefRMZCBL5oM6cLMvyBknpKLuBddYCcpcRiBTwpS6eTobQ979
	 T0lpL+eJ+eqvQ==
Message-ID: <sashiko-outbox-279008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 11/12] arm64: dts: qcom: ipq5210: Add SPI node
 definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varadarajan Narayanan" <varadarajan.narayanan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-08-dts-v10-11-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
 <20261219-08-dts-v10-11-bb55f6058f9b@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 04:48:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: ipq5210: 50 MHz SPI OPP cap breaks
  get_spi_clk_cfg()
--

commit 7cbbf0dc72d5e7fecf4bf9ae264d736341838207
Author: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

arm64: dts: qcom: ipq5210: Add SPI node definitions

This commit adds a 50 MHz OPP table and the spi0 and spi1 nodes under the
QUPv3 wrapper in the IPQ5210 device tree.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/=
qcom/ipq5210.dtsi
> index e58b7854e8754..4561a790ff848 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> @@ -173,6 +173,14 @@ opp-32000000 {
>  		};
>  	};
> =20
> +	spi_opp_table_50mhz: opp-table-spi50mhz {
> +		compatible =3D "operating-points-v2";
> +
> +		opp-50000000 {
> +			opp-hz =3D /bits/ 64 <50000000>;
> +		};
> +	};

[Severity: Medium]
Will capping spi_opp_table_50mhz at 50 MHz cause SPI transfers on spi0 and
spi1 to fail with -ERANGE?

In drivers/clk/qcom/gcc-ipq5210.c, ftbl_gcc_qupv3_wrap_se0_clk_src (shared
by SE0 and SE4) exposes source rates up to 64 MHz.  geni_se_clk_tbl_get()
captures all of them without checking the OPP table, so for a valid bus
speed such as 30 MHz (60 MHz / 2), geni_se_clk_freq_match() picks 60 MHz.

get_spi_clk_cfg() passes that rate to dev_pm_opp_set_rate(), where
_find_freq_ceil() returns -ERANGE because the highest OPP entry is 50 MHz,
aborting the transfer.  Either omit operating-points-v2 when no voltage,
level, or bandwidth scaling is present, or raise the OPP table to 64 MHz.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-08-dts-v10=
-0-bb55f6058f9b@oss.qualcomm.com?part=3D11
