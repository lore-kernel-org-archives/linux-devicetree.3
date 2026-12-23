Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005620;
	b=4MtIWTqXliaC61bVGBUjgXHDuXNWvxBheT3yCIIW80ukz0MISDIZd6I/ihZ+tNxMH1x5
	 0DaTPGqaASBEcXPumoPWpoIsRDXGOxAaDj4TDmozG9F5qA1cwG0QxRxSQBV23fMolPv5N
	 84kG8BOpaHo1S4vH8glXwF8LjsYhzQbvUp17jUAAwlrDM7n2iXfMUy0OXtv6pVPa1jdMY
	 kWvydNa3O/Q9HGVdoOPBMFzjWXHVVbXedEATgAh0UN8FOVoolwGeJHfSykmAa7yvpa7Uq
	 fXMFDQQw9EAnJ3c3layy1fmavhe+ULAqqovDofZ2AqWTMtzKfN7Weu/HKY2jdkQUbRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TdofhjWKBYKB9Ee0sCVFBkaCl000n3Werz+R3Y05Mgs=;
	b=VY/vONuS7dzH038Q3Fki/8AIrEbbmF1c0WcTRYUuc0Xct2IsNQ8RG98L0KTER1rU246L
	 U4a/X9aj2W9B62zQ/vDsCBlrHaieoPRguObzJMvMuQ+rPox5A6HLw4AGIVibZ5tZomD+u
	 Pj36pADOT3qQz4QNCL6w/65aw+n5dIDY1XfeHP1QkTAsq3EUxazPePbBIkox1x5cJQQRP
	 PlqROP9j/DXb5XPyFl+6e6gy1xNZAJ1CfVXEaqT1z6/WWax2sSp5ANHbJcGay6a30jxXe
	 zUKr8SZbYGvhvcQ0r9hWyo55LH5zQqCzVmLrZbrGQF6jjFKBRQhZeBAFXI2U+277zSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aym7X46d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854B3606A339;
	Wed, 23 Dec 2026 06:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aym7X46d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4B1F1F000D9;
	Wed, 23 Dec 2026 06:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005620;
	bh=TdofhjWKBYKB9Ee0sCVFBkaCl000n3Werz+R3Y05Mgs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aym7X46dZANb4/VcsT8biogCy42PzpRcnefcE6cVtDD75EAIKi0dmnKiF9GvQ+WL1
	 4/k8QxEg7NqBWBy9420q1YhfmDR8cYLJj1pH5oeyhlQhhw9TiRgKNR7ik/CswQynuT
	 WSFnhRW3/qtMqXBs0bxsnuHfMPETFH95X/IDpW/16elXu0zN/gSvJ1crzXy9TSbyYg
	 zVJmSSK0rsfeJqlJjuc+9Y1xc9PjbW//USsp+47kODy+CpYJJGrfw1sKQy8H/U7i2D
	 QDnZWfEn+O70EXQN+zMd0v8+yyj4/8apkn6UI1WjYlEuWWijTxE9yVGqVdfGVGU/od
	 2CKhZjaBKbrSQ==
Message-ID: <sashiko-outbox-285616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/22] arm64: dts: qcom: kaanapali: Use per-data-rate
 PCIe OPP entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-14-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-14-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:00:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: kaanapali pcie0 opp-level clobbers RPMHPD_CX
  vote
--

commit 537ba38090960a952ba8f40b19d011e4ce8ba764
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: kaanapali: Use per-data-rate PCIe OPP entries

This commit splits the shared PCIe0 OPP entries on Kaanapali into
per-link-speed, per-width nodes and adds an opp-level encoding the PCIe
generation to each entry.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dt=
s/qcom/kaanapali.dtsi
> index e48a179d07220..a7ca43ee73465 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> @@ -2414,39 +2414,52 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
>  			pcie0_opp_table: opp-table {
>  				compatible =3D "operating-points-v2";
> =20
> -				/* GEN 1 x1 */
> -				opp-2500000 {
> +				/* 2.5 GT/s x1 */
> +				opp-2500000-1 {
>  					opp-hz =3D /bits/ 64 <2500000>;
>  					required-opps =3D <&rpmhpd_opp_low_svs>;
>  					opp-peak-kBps =3D <250000 1>;
> +					opp-level =3D <1>;
>  				};

[ ... ]

> -				/* GEN 3 x2 */
> -				opp-16000000 {
> +				/* 8.0 GT/s x2 */
> +				opp-16000000-3 {
>  					opp-hz =3D /bits/ 64 <16000000>;
>  					required-opps =3D <&rpmhpd_opp_nom>;
>  					opp-peak-kBps =3D <1969000 1>;
> +					opp-level =3D <3>;
>  				};
>  			};

[Severity: High]
Does adding opp-level to these entries overwrite pcie0's RPMHPD_CX
performance-state vote?

Because pcie0 attaches to a single power domain (GCC_PCIE_0_GDSC, a
subdomain of RPMHPD_CX), __genpd_dev_pm_attach() assigns pcie0 itself as
opp_table->required_devs[0].  Previously, opp-level was unset so
_set_opp_level() returned early without modifying the vote.

With opp-level set to 1, 2, or 3, upward and equal-OPP transitions in
_set_opp() call _set_required_opps() and then immediately call
_set_opp_level() on the same device, overwriting the 64 or 256 vote.

Because gcc_pcie_0_gdsc has no OPP table, the 1, 2, or 3 value propagates
1:1 to RPMHPD_CX, where rpmhpd_set_performance_state() clamps it to
pd->enable_corner.

During probe and resume, qcom_pcie_set_max_opp() selects opp-16000000-3
before link training, so training runs with CX voted at enable_corner
instead of rpmhpd_opp_nom (256); if the link trains at 8.0 GT/s x2,
qcom_pcie_icc_opp_update() hits old_opp =3D=3D opp and leaves it stuck ther=
e.

On scaling-down transitions, _set_opp_level() runs before
_set_required_opps(), transiently dropping CX to enable_corner as well.
This can cause PCIe link training failures or link instability whenever no
other consumer holds RPMHPD_CX high, and contradicts the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D14
