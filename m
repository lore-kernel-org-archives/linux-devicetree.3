Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006023;
	b=0LLPrdmHL0ge5gyqC4igXQFGtpmnbyIQUT1Aayv0GKHAWDJBdUtAgfdPc5Vx48FHrQQ0
	 ZZuezQpKNRD5jeSVRaMY7XL8ifXnJMEgBoTaj+gyL17Hhtc7g+xOOVbBf/0gtILh2z8Wi
	 4CC3L4W3dKtbspgOZJDxC/3ZDvKshhv6e9iICI5+/jvNesM7QD6L3MqHu7jA9UPuOaYsb
	 bAjx5Jd8kCkFs+98VmBr3FzJ9adNhcRVG3SHlmTOmRCFYKYY0KL41pX25RzIC2uXeSdo/
	 kPC9IGuhQlqHu2VJsqXMuLKSzd1AL8s+ljZWblC1LxL3jlKp/cJzOtyTRrJFnoS+DYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GXp1xZ+Qn6jbl/DZKvwNJG79JhZhAF60hwuIDN2cePA=;
	b=Cp7D8LoiqebuYy0dPqEwDYq9NjbQDRfSpAXaXy8Hf4QG1p/7TygvOihERFDjGfzfEvB/
	 +IgVsbueHED8DJAm2ImValaL0ovHg74nptDBT7GOsBp2GnW4FvXydTD7dUQl8qUZNqZxE
	 Rqal5cKcYTdMAkrydlBOGxv5+FrjQ5F2cOt9YhQFHdSHgVuWSjq57+D2OQRbW9SPknMTT
	 5VnYIuLCQdQUi4ev68hdYrrGqz/LO7G9dMwmakVO6N0zrTeTm/DwYU8lDVE1O1gEFgo0Q
	 4UVUlqPuOxTRoA3bNXQkoNzTIaZ0OLD41F9K3ORdwq1JjsapddpQL+H7L6fvDrR/AjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEsONp+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F2F606A333;
	Wed, 23 Dec 2026 06:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEsONp+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 004A91F000DA;
	Wed, 23 Dec 2026 06:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006023;
	bh=GXp1xZ+Qn6jbl/DZKvwNJG79JhZhAF60hwuIDN2cePA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AEsONp+QaXGekmlf+9YHAVl0Do4vd0bVInn+rvatmwtun3HSR/VXSqrTCz982txHe
	 qORpO4RJQtfHWSqawOKswcFITKZR8+xzFht3xeVDqUXNN0aQEXUvIeQKV9DHZWc2O3
	 Uw8gWrQQFV8JgBdpzR7Cf6nQlNmWO/8JAhCB2Nw+pzgHbcg8K4WIHHAYackj2OS1a/
	 U8Pu5nZtNO1KVgjbMXN7NDF58Myapk/obpr7YGuB0Vr9uXwPz7JewcOJ7dijc8rgpZ
	 paczquBtD0AswV0kzOPmkT0cHj8UQjaz5UYyW/U4mmF2b0AfHNqjCpFQfB7JGpwzI2
	 Vbq17el99rYDg==
Message-ID: <sashiko-outbox-285626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/22] arm64: dts: qcom: sm8150: Add OPP tables for PCIe
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-20-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-20-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:07:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: sm8150: opp-level clobbers PCIe required-opps
  CX voltage
--

commit 11282ac338d9fc924ef4cb43739ef2746e7d89c3
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sm8150: Add OPP tables for PCIe controllers

This commit adds operating-points-v2 tables to the SM8150 pcie0 and pcie1
nodes to describe supported link speeds, widths, required power domain
OPPs, and interconnect peak bandwidths.

> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/q=
com/sm8150.dtsi
> index aa76d7ac38023..f79ca01fee676 100644
> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi

[ ... ]

> @@ -1916,6 +1918,34 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
> =20
>  			status =3D "disabled";
> =20
> +			pcie0_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				/* 2.5 GT/s x1 */
> +				opp-2500000-1 {
> +					opp-hz =3D /bits/ 64 <2500000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <250000 1>;
> +					opp-level =3D <1>;
> +				};
> +
> +				/* 5.0 GT/s x1 */
> +				opp-5000000-2 {
> +					opp-hz =3D /bits/ 64 <5000000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <500000 1>;
> +					opp-level =3D <2>;
> +				};
> +
> +				/* 8.0 GT/s x1 */
> +				opp-8000000-3 {
> +					opp-hz =3D /bits/ 64 <8000000>;
> +					required-opps =3D <&rpmhpd_opp_nom>;
> +					opp-peak-kBps =3D <984500 1>;
> +					opp-level =3D <3>;
> +				};
> +			};

[Severity: High]
Does combining opp-level with required-opps here overwrite the SM8150_CX
voltage corner vote?

Both pcie0 and pcie1 attach to a single power domain (PCIE_0_GDSC or
PCIE_1_GDSC, subdomains of SM8150_CX with no OPP table of their own).  For a
single-domain device with required-opps, __genpd_dev_pm_attach() binds
required_devs[0] to the PCIe controller device itself.

When qcom_pcie_set_max_opp() scales up during probe or resume to
opp-8000000-3, _set_opp() applies the required OPP and then immediately
applies opp-level on the same device:

drivers/opp/core.c:_set_opp() {
	...
	if (!scaling_down) {
		ret =3D _set_required_opps(dev, opp_table, opp, true);
		if (ret) {
			dev_err(dev, "Failed to set required opps: %d\n", ret);
			return ret;
		}

		ret =3D _set_opp_level(dev, opp);
		if (ret)
			return ret;
	...
}

_set_required_opps() votes rpmhpd_opp_nom (256) on SM8150_CX, and
_set_opp_level() immediately overwrites that performance state with 3.
Because the GDSC has no OPP table, dev_pm_opp_xlate_performance_state()
passes level 3 unchanged to SM8150_CX, and rpmhpd_set_performance_state()
clamps it to enable_corner (48) right before link training.

Once the link trains at 8.0 GT/s, qcom_pcie_icc_opp_update() hits the cached
max OPP and returns early, leaving SM8150_CX under-voted during Gen3
operation and risking link training failures or instability.  The same issue
affects all entries in pcie1_opp_table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D20
