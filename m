Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976312;
	b=vY/gke1rZQzEHpJI5/EZzrjO3/z4577I6oT/zYyntlWYORFfbFz8J2MDSgtZtnZpT7Ax
	 1EWhLtK7UINlqBVfFUazIAMuzRe8eQ9XwVtBdXk+A0zkm5YgoX5H/ApFx3ubmaxJVx6bb
	 1PD4WJoqxfUDMy6bBGM1qpWDpt+e9k7YfQXmQaaiLeHir9bwPhKoQ2rHkmDyIsgzveB2a
	 iDtIb7lapXssLN/Bh35g2smMh2DI8hle/Qotb7j2NOA4GHvQ2FjF7DDakc4LsxAWo1j6b
	 EgS+RAW/DX5iMQMlORBKGjPNDJtul863rShMa7KoFkiZSWlu3UeE+kcmhGBX/ZLK45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zscoVBxLjKDpW9pKxitqPglo7VWAmm7w/3z1VoOSb0k=;
	b=P+NNtyY+J/YXbzWKVzGZ21+rD2oqGvI6mvJKkTjFVX0+y+nVOSkxSRzWKx0cT12FAuPA
	 9SOj8FcsW3lrtPtah8OFNOmLRGySycUr8daFIqUd3GlK7dU3RUSskyoevSjMwg9TYealn
	 NIEkuNX0WzgiAjtKOOAfMchBdnTri0pB8gtxu9KHesCjJ2S9BiA5ruJmkW9rjP3GX0pic
	 N3bt+ayxsCgHcgT72yB3beXB2dVwBFwcol+Vm+n+9Bsft0gjzrm4eBotvKgG7w7WbTcLc
	 Mur6RxuYkXgwMs58AK9+dHk3QZPiky7PMc/aGitVnT5TwsD6SseRvveROKUytWjRd5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRg4rHyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4448A606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRg4rHyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6301F00A10;
	Fri, 11 Dec 2026 08:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976311;
	bh=zscoVBxLjKDpW9pKxitqPglo7VWAmm7w/3z1VoOSb0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SRg4rHynRiAyQJv5f6hnDml5T20OrefgE7UkpkIXjBcn24uxI0yxtCJlDtO8VN+RH
	 EIf/FidpePGFwXXW/th7BV41EtZEs9ZAOfnZWfOtW+etDOY0r8Mx0gcw29XlBwnpVO
	 plWwND8haoI/EAtKBBJdVjazyfmsADUZonelJJEWnzSJVFpRyDsd0ldPgs7njPk56B
	 GoZCEBfCB5sV8tgcyeB4Yx1jAgiBYhaV+eac1X98J/3HR5Q9pPKICKD9pW42MGeP0d
	 E/NDLtmx2Fm3wxzRDLeampXCVPHBDQ/HRcdbdQkO3MWf6VPsGNWpapEhJuFWoufRkB
	 +l1T2bXApjQJw==
Message-ID: <sashiko-outbox-262838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals
 clock controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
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
Date: Fri, 11 Dec 2026 08:05:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: s7: adding clkc_periphs leaves uart_b
  pclk unclaimed
--

commit 6b26a8f7abf64c34323dc327ac104196c960645e
Author: Carlo Caione <ccaione@baylibre.com>

arm64: dts: amlogic: s7: add the peripherals clock controller

This commit adds the clkc_periphs peripherals clock controller node to
the Amlogic S7 base devicetree.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-s7.dtsi
> index 79bfa03ced9d8..d692b77acd325 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> @@ -162,6 +162,40 @@ apb: bus@fe000000 {
>  			#size-cells =3D <2>;
>  			ranges =3D <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
> =20
> +			clkc_periphs: clock-controller@0 {
> +				compatible =3D "amlogic,s7-peripherals-clkc";
> +				reg =3D <0x0 0x0 0x0 0x49c>;
> +				#clock-cells =3D <1>;

[Severity: Medium]
Does adding clkc_periphs without switching uart_b to its real pclk break
boot and git bisect on Amlogic S7 boards?

At this commit, uart_b in amlogic-s7.dtsi still uses <&xtal> for pclk, so
s7_sys_uart_b remains unclaimed.  Because s7_sys_uart_b has no
CLK_IS_CRITICAL or CLK_IGNORE_UNUSED flag, clk_disable_unused() gates off
the serial0 console clock on amlogic-s7-s805x3-bp201 and hangs boot.

Although commit "arm64: dts: amlogic: s7: use the real UART B pclk" later
in this series fixes uart_b, folding that change into this commit would
keep the tree bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-upstream-s=
7-clk-dt-v3-0-3ec9796b557b@baylibre.com?part=3D3
