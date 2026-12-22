Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928325;
	b=uVGRGxGKBLHWC+qyQcyc45QQuRVyxFGivG5FDcP1K2PmN2lqSJiT3/NcN7HlDvTjim8t
	 ZK7DYEilME7GogVflZg+5yH6LEY0N8n4UKhk1/fjTESJNkeSmkjk6CSbqKGOg2lbUsMaR
	 93aK6RC8D7U1QIx5OdYdod7w4WZMl6TsqilLSG6tqDj7g1BWoZ6BXYTKMIuKqweVkZwJE
	 dMiR419pc8qUACCYJ9o2E38siuuPbvhFyfs1w2lRAS5eIKqPvtiPsdv4Dbe9q2gZcWNq1
	 ruy9xpT7Fvh0u8ZIf9FiT62Y1rGFQHy5khYxqKGRD5O6JyZBGIuL9p4eGNdRJE5ktig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H1FJ8R4jua+mx8W3EvsJBO8+wCLfdvXEP2Lu8LluU78=;
	b=HYIqxhNZIyn7DfZIVZO/THLuLRDBqhjU9aIU3bd1otsxChtK18F1BeaahcDBwSznzuLZ
	 lLigyWVan4MeRe7bQ7WHJ1lKFLQAT0s/lzQeDJ3pFiAdakjRyoVL1dAYs5praS1mFzVeD
	 uSsufCP667a0P6jUBwmjEBWj44YvmXrY1ZeIBez9BGyuzzu+ao5HuH6f0zyxcjFbqnij0
	 icZLPFdeZoOhRNsGG53/udPquGunuKCRD5+ES2Lys2xDXUHr08TgbDg4K2WXXy5AqcPlU
	 j4fnsSjZShmYFG+/8J4P88cFcdzzC7dT3CSRTYLHPCpuUPKLp4qcLDhhJsfhDRKDShA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSuDpQCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072CE606A336;
	Tue, 22 Dec 2026 08:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSuDpQCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1591F000DA;
	Tue, 22 Dec 2026 08:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928324;
	bh=H1FJ8R4jua+mx8W3EvsJBO8+wCLfdvXEP2Lu8LluU78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GSuDpQCOdxo6CYpWJY0kKE7kUHBmkbBy2yOOMlPn59JYHNRjVRE7xefih9NtjLqeE
	 ESgQz7LK7g4UAJ0n0XsNikDx4kf2k3QmGCx+1wSOljo8CC1+nKHOGOnQEN4lN1gChk
	 PUWw5HvN+vPUPfxCN6nbUaiTH71GaMuBq5A51tMu8c70wYdgEE3M20yCXi5Zq4dRko
	 VJ0cz2OblW6y97I2K/u/l1KFbY5H9DVngimUbwuFbIROrU4L9G2OqNVZ2HVg8dUvEy
	 l82qD/z4rJg2+SewAzIsczIptxlCFu/rpml7DJvQOUj1GByGG1ak3/vYUphlkfO6MR
	 rY86FTRXx1STQ==
Message-ID: <sashiko-outbox-283996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] arm64: dts: qcom: msm8952: Add camss and CCI
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muzaffer Kadir" <muzafferkadir@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-msm8952-camss-support-v1-8-a709c141d393@mainlining.org>
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-8-a709c141d393@mainlining.org>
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
Date: Tue, 22 Dec 2026 08:32:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: nested cci opp-table causes dev_err() in
  cci_probe()
--

commit 25fe6345cbb1a76687d3caa27c52875d0a3c3f3a
Author: Muzaffer Kadir <muzafferkadir@mainlining.org>

arm64: dts: qcom: msm8952: Add camss and CCI support

This commit adds the camss and CCI device tree nodes, along with their
pinctrl states, to the MSM8952 SoC dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/msm8952.dtsi b/arch/arm64/boot/dts/=
qcom/msm8952.dtsi
> index c94abdd244150..77608beb42e7c 100644
> --- a/arch/arm64/boot/dts/qcom/msm8952.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8952.dtsi

[ ... ]

> @@ -1551,6 +1586,179 @@ mdss_dsi0_phy: phy@1a98300 {

[ ... ]

> +		cci: cci@1b0c000 {
> +			compatible =3D "qcom,msm8952-cci",
> +				     "qcom,msm8996-cci";

[ ... ]

> +			operating-points-v2 =3D <&cci_opp_table>;
> +
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			status =3D "disabled";
> +
> +			cci_i2c0: i2c-bus@0 {
> +				reg =3D <0>;
> +				clock-frequency =3D <400000>;
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;
> +			};
> +
> +			cci_i2c1: i2c-bus@1 {
> +				reg =3D <1>;
> +				clock-frequency =3D <400000>;
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;
> +			};
> +
> +			cci_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				opp-19200000 {
> +					opp-hz =3D /bits/ 64 <19200000>;
> +					required-opps =3D <&rpmpd_opp_svs>;
> +				};
> +
> +				opp-37500000 {
> +					opp-hz =3D /bits/ 64 <37500000>;
> +					required-opps =3D <&rpmpd_opp_svs_plus>;
> +				};
> +			};
> +		};

[Severity: Low]
Does nesting cci_opp_table inside cci@1b0c000 trigger a spurious dev_err()
in cci_probe()?

In drivers/i2c/busses/i2c-qcom-cci.c, cci_probe() iterates over every
available child node with for_each_available_child_of_node_scoped() and
calls of_property_read_u32(child, "reg", &idx) without filtering out
non-bus nodes.  Because opp-table has no reg property, probe logs an
invalid 'reg' property error every time CCI probes on an enabled board.

Moving cci_opp_table outside the cci node avoids the error, since
devm_pm_opp_of_add_table() looks it up via the operating-points-v2 phandle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-msm8952-ca=
mss-support-v1-0-a709c141d393@mainlining.org?part=3D8
