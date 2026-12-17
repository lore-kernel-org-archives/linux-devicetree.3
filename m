Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510426;
	b=J1TZEuE2n5XGwKVpmY1xo1GPFtU3GzYMiJIVhXQMVJXpOTPTnu/Dsmz4iJOZ1Nb5Zcwv
	 MyCSWGIyWKNkW/YE/bh/u6CQTQfk+O0pthpoRzv2jdLlX/667huGCfvlzSUeX16u9Vsbu
	 Y/AWFXg/8UUUO79ebw0pmaoN0J185tI1M75Y6Y2ma9U7TFdWHOy16OjDvWFz1yeHDONi5
	 VZWF65FRipBupePy5wYfH0O1JdctQ3Gur4SQfv78V9IHIQdsn76x5s6AyzfgrcFcBM6X7
	 o7Ms2EVQ1nguDd6qXoEOK0fsm2cfx8iMwsaO6XrbdOtca7ZZs3ByUILQxVN9zBAFXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y/txUUQrmvdD2eUj6W9BIcSrMmvCmTIni7q1FgiXJhs=;
	b=ScjlMwDr+fM45YlCp1XuxmbdpcOMqqiwXoERmnsHavEQSEMVqU4YbSsfFlXiaqPw7s64
	 SQnlJAeBhd6ZtOLGet5JrNd7JAqnQfGrhmAiNSKYs4IE5iKtY0mLrF254TmEeXLm5hlOA
	 4aEjF8aFiLGOMAnbG2I9SQ+X2O4qM6TZftKfD7WOmnjv3E9l3h/Q1kqY05GUPEQJVgpGs
	 4AdgTaO/K0hzgP8ipWfbpden+lkeayDzttQ2maUQRndme1NTL39OHUydUbANtHLRmrBBd
	 VaOenhONaxn7wjm14wWYGEB4dqYfjbNcY7N1FSzpRT/ihYEo9exCklK9UdGAoLWn/kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU9YW7Ms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D94606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU9YW7Ms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8501F01566;
	Thu, 17 Dec 2026 12:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510426;
	bh=y/txUUQrmvdD2eUj6W9BIcSrMmvCmTIni7q1FgiXJhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nU9YW7Ms31EpWJjM7GAO1kBzknpD0PgX6feGjYB/rTV4SHyKdDfpQrgXG9pwL0g13
	 a/y+1e4eK/jgskuXMzO3OiCNxaHpLVVLYaEW7fUEuvHx3gVwIBpg89mlUWqEtS7/b0
	 Yp3NYhP0ESZ1K9S/KeP2Z3FHpalZa47LdBZucePWhb8lCICobvttK2w/Cx45AaRuJD
	 hUD0Pi7kA/OAdBXIdBVcpUwKxxGIucAkmGxL1A0Eb6oqb4s3qeAcRIK/zitB/tZ03o
	 ZmWyQIO9BwJwlheQ3Q/0JQsAGMeCVTxkzMvo7BdmjzzdwoQN93VVOqDHKnIbfy5cWP
	 10A+E9DBtce3A==
Message-ID: <sashiko-outbox-275216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] arm64: dts: qcom: nord: Add support for TSCSS
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-tscss-v3-10-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-10-28cc093b4321@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 12:27:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: nord tscss node disabled in all DTBs
- [Low] arm64: dts: qcom: nord-embedded &tscss override placed out of
  order
- [Low] arm64: dts: qcom: nord: tscss node omits fixed SoC etu_summary
  interrupt
--

commit 029f41a3a5b1873b686fc4571798b9f694610869
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

arm64: dts: qcom: nord: Add support for TSCSS node

This commit adds the Timestamp Counter Subsystem (TSCSS) node to nord.dtsi
and configures its clocks in nord-embedded.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boo=
t/dts/qcom/nord-embedded.dtsi
> index bedbdac1dbde6..e22332cbc29e0 100644
> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> @@ -2674,6 +2674,15 @@ &clk_virt SLAVE_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS>,
>  	pinctrl-names =3D "default";
>  };
> =20
> +&tscss {
> +	clocks =3D <&segcc SE_GCC_TSCSS_AHB_CLK>,
> +		 <&segcc SE_GCC_TSCSS_CNTR_CLK>,
> +		 <&segcc SE_GCC_TSCSS_ETU_CLK>;
> +	clock-names =3D "ahb", "cntr", "etu";
> +	assigned-clocks =3D <&segcc SE_GCC_TSCSS_CNTR_CLK>;
> +	assigned-clock-rates =3D <250000000>;
> +};

[Severity: Medium]
Should &tscss set status =3D "okay" here?

tscss is marked status =3D "disabled" in nord.dtsi, and no Nord board DTS
enables it.  Without status =3D "okay" in nord-embedded.dtsi (as done for
&crypto), the device stays disabled in all compiled Nord DTBs and
ptp_qcom_tsc never probes.

> +
>  &uart3 {
>  	clocks =3D <&segcc SE_GCC_QUPV3_WRAP0_S3_CLK>;
>  	clock-names =3D "se";

[Severity: Low]
Should &tscss be placed alphabetically between &tlmm and &uart0?  Right now
it splits the &uart0..&uart20 block between &uart2 and &uart3, which
breaks the alphabetical phandle-override ordering used in
nord-embedded.dtsi and recommended by dts-coding-style.rst.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index ed6ef7bdc4961..5068ab031620a 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -2161,6 +2161,16 @@ pcie3_port0: pcie@0 {
>  			};
>  		};
> =20
> +		tscss: ptp@1c80000 {
> +			compatible =3D "qcom,nord-tscss";
> +			reg =3D <0x0 0x01c80000 0x0 0x2000>,
> +			      <0x0 0x01ca0000 0x0 0x20000>,
> +			      <0x0 0x01c87000 0x0 0x1000>;
> +			reg-names =3D "tsc", "etu", "timer";
> +
> +			status =3D "disabled";
> +		};

[Severity: Low]
As reported by Krzysztof Kozlowski on v2 [1], should this node also
include the SoC-level etu_summary interrupt via interrupts and
interrupt-names?

Nord TSCSS has a single fixed etu_summary GIC SPI in qcom,nord-tscss.yaml,
and this patch already adds the other SoC-level ETU resources.  Omitting
it forces any board DTS enabling qcom,etu-slice to duplicate SoC-level GIC
interrupt wiring.

[1] https://lore.kernel.org/r/20261109-formidable-outgoing-warthog-e6ab6c@q=
uoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tscss-v3-0=
-28cc093b4321@oss.qualcomm.com?part=3D10
