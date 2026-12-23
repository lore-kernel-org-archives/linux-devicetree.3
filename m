Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005359;
	b=wRaiH20REZlt4s6u9GDhL0WcaPR6yge7f00H/i0Ypr1FO/aa1GMUrqAey3xzCro2yEfq
	 UWZil0io0GBaBCirvprF56MB2H6iPXXaFlBKKMrQlfKJlydTVWoS+DsmhnTgpM1XTrDri
	 OgpGL75LTCwblkwcumqCArGQ/Z1Vu6VHZ43LGlKUcinPxwhNqKnYLacC7u4q65J8GLKFW
	 cNauXVOVSoyY+NnTBJ6M560I6XgNOspncvDbzJ9fjQ+Iziv8UmGAPx+3CEHSr5VoxEQ6D
	 eFypuz9+CdPosJceuI/Vg+wr4pezeRSnYVRQXWjKcsqKydfM4+NahihmeoI6ozEBruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uRN1TXUvpvadumK5SFIihSSQkKTPcP0+rOu53d1tUeM=;
	b=wQifkHSSMwI2Pr3DWMPjZ2R3vAu1SDjd7gRAaUMhqKsM1RBcKkqlLcnwuoMYyXeXTNEv
	 laeucNU+T7dsFpVurSxtgdzCt1t2X3HqQH7CeDIITIYdJkm1hIY4hGSck9/27rj4JdX+M
	 72lTfyjnGA2PiyRUahcohwYDG6aIRYAOorZLYn9plFME+s+j0EuXuatf0VggTA8oDcvA1
	 SKZjtQHOIOLYSOlGeUlV1W0Ziss1dDuO24jAXpaq3g32JQE6YtqCMDJEZwAMjFe/ALFPa
	 sflFhQUQbtmaFGCjkYf/R4F+EheshiejLsY1G3vMUKG0qcTz2FVM230/boDEa2UtAdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTdls94s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2644606A31A;
	Wed, 23 Dec 2026 05:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTdls94s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 358E81F000D9;
	Wed, 23 Dec 2026 05:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005359;
	bh=uRN1TXUvpvadumK5SFIihSSQkKTPcP0+rOu53d1tUeM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GTdls94sKJb3Whlff/PaqxTXF23A8EOXu8NwCH+gcEW8NamzqNWpsCl6K9eSC71O4
	 jZqZDmpNJxFUx2fQe1QUbNFplstHwrK6XT/Czmr+EfVxu+OEtSjdPVkgEPNwDbTP4s
	 7tboJi2DJkdKdNYLHSyVyT3Ok20Uc41opJJjqcBXJoszUaRjS/p3iiFQYY1v+caKxu
	 KZ7RY50mtk6Zdco6MjFQlx47X8cKXP+4+gN5228D0I6K3RfLG4x8nJKPtBWdnRR58E
	 l7A9Ri/erafh/OW4ryuwO8gHlXzWjMDTxP6VzlMbmvvAgmam+cohJjQukxEHE0Be1p
	 IOKMyS13JMF1w==
Message-ID: <sashiko-outbox-285605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/22] arm64: dts: qcom: monaco: Use per-data-rate PCIe
 OPP entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-11-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-11-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:55:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: monaco: opp-level clobbers PCIe RPMHPD_CX
  voltage votes
--

commit c2d34d716fc15f74ce7cc5ec9b8bacdb3ae0625d
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: monaco: Use per-data-rate PCIe OPP entries

This commit splits the shared PCIe0 and PCIe1 OPP entries in monaco.dtsi
into separate entries per link speed and width, and adds an opp-level
property to each entry set to the PCIe generation (1 through 4).

> diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/q=
com/monaco.dtsi
> index 35fbee63d4c65..917de20a5793f 100644
> --- a/arch/arm64/boot/dts/qcom/monaco.dtsi
> +++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
> @@ -2350,46 +2350,68 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
>  			pcie0_opp_table: opp-table {
>  				compatible =3D "operating-points-v2";
> =20
> -				/* GEN 1 x1 */
> -				opp-2500000 {
> +				/* 2.5 GT/s x1 */
> +				opp-2500000-1 {
>  					opp-hz =3D /bits/ 64 <2500000>;
>  					required-opps =3D <&rpmhpd_opp_svs_l1>;
>  					opp-peak-kBps =3D <250000 1>;
> +					opp-level =3D <1>;
>  				};

[Severity: High]
Does adding opp-level to pcie0_opp_table and pcie1_opp_table overwrite the
required-opps RPMHPD_CX performance state vote with the raw PCIe generation
value (1..4)?

pcie0 and pcie1 each attach to a single power domain (GCC_PCIE_0_GDSC and
GCC_PCIE_1_GDSC, subdomains of RPMHPD_CX), so __genpd_dev_pm_attach()
assigns opp_table->required_devs[0] to the PCIe device itself.  With
opp-level populated, _set_opp() calls _set_opp_level() right after
_set_required_opps() on the same device:

drivers/opp/core.c:_set_opp() {
	...
	if (!scaling_down) {
		ret =3D _set_required_opps(dev, opp_table, opp, true);
		if (ret) {
			dev_err(dev, "Failed to set required opps: %d\n", ret);
			return ret;
		}

		ret =3D _set_opp_level(dev, opp);
	...
}

Because the GDSCs have no OPP table of their own,
dev_pm_opp_xlate_performance_state() passes 1..4 unchanged to
rpmhpd_set_performance_state(), which clamps values below
RPMH_REGULATOR_LEVEL_MIN_SVS (48) to MIN_SVS.

During qcom_pcie_probe() and qcom_pcie_resume_noirq(),
qcom_pcie_set_max_opp() votes rpmhpd_opp_nom via required-opps and
immediately overwrites it with level 4 (MIN_SVS), so link training runs
undervolted.

If the link trains at max speed and width (opp-32000000-4 on pcie0 or
opp-64000000-4 on pcie1), qcom_pcie_icc_opp_update() hits the
old_opp =3D=3D opp fast path in _set_opp(), leaving RPMHPD_CX stuck at MIN_=
SVS.
On scale-down, _set_opp_level() transiently droops CX to MIN_SVS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D11
