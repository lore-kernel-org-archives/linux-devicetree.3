Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005920;
	b=zNVWr8c0BXg6Qsn5PLCxSTUoXR42BJ57OOYLUOpsI0v3ysFAGiqtDg53Lv0EJ1kBhkjq
	 Morjomh3ilzXlM8DOtts+30boeGmR1YJzkGysK9ztb2GoqfWb3aGOx80v1Lx859XT2ZYR
	 hH0qlbWpu0zvjNkXTYv/cNM8SymHBLHB3Fngr+Nqsx6vGCpe94j7HcubxGEQRD1ubb55B
	 4eePRfdcMWZTmjqJfkCacqP/2hqCTEb9onBt9RnZm+Rgovxlx0WrJTKbBZdhgmOZqyddr
	 hUb4Kksu9sZXL82ETdadPyzQ90sxPN5KBlfutTPoEmq5o+bdd4j/SNyURYjpPJMlabA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QB0y0LtHJLU/ynQg5oa74jQBnZu5x6OGHYswK6tEVC0=;
	b=d72FDArtsn0hjuP1Fj2vMG7rD5yE7k6ueshNxALkH3ryfnciChmaAm2f4+AhUsohqnR5
	 b1ja4h82aaBH2iaHo9PT5n33V85Z+9Bum+YPIlZp50xgt4bFInQzpHfpWwWEjqB2xwWOl
	 yE6r40OcTcDVSDuRpDf0Jb3oeWLI536DKk7lp/wa6Dfj6JjGNOYyym/rIXCQBiRnYGFGN
	 nPvkIh7+M/MUBzlmKrkzkSC/1sC9i5Vnt6hGg0VWvvrdwoZorYsgwshHyzuI/rsxN6L5R
	 Vd6FWddwFnsvaBzCfgI+nD1FympRF+NKmnAT9tUwJUy7RWqc4XnO/VCwae1LMFlV08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E/yy5GL8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2B0606A31A;
	Wed, 23 Dec 2026 06:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/yy5GL8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652BE1F000D9;
	Wed, 23 Dec 2026 06:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005919;
	bh=QB0y0LtHJLU/ynQg5oa74jQBnZu5x6OGHYswK6tEVC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E/yy5GL8wF3ndVZqOqeLCUxi4zS03G/NWfAlKM0VsKK3ui5obdlKiZBtuZGkkS1Pi
	 a3R7YSMZl3UFxPmSSqPqYWdkenk0L2FKG14jDFI4EoD2SETek0XNS97fdGFHupLpxh
	 toZ3sCrvDCGPvaB3ig6GUvqj3yfoWDanStcRkzI+2kjAf/aJNkzswAcb+Pa20hql5h
	 FMKPs5znc0zBJzsJD21QDEWXcrBbrUfZepfJwcum9CGWxXqVneMu7BBk09i8ozlDUn
	 GTiL55tS5TiC3ecRia9DeeLyP7AR/AckKVxfsyKlJ3TNVuDh2sC/Y3AVNLv/FD0fKG
	 dN21E6zGq51WA==
Message-ID: <sashiko-outbox-285622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/22] arm64: dts: qcom: sc8180x: Add OPP tables for
 PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-16-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-16-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:05:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: sc8180x: opp-level overwrites SC8180X_CX
  required-opps
--

commit 5a459bd7187ab57aeaf53188bf4ed1d1640785de
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sc8180x: Add OPP tables for PCIe controllers

This commit adds operating-points-v2 tables for the four PCIe controllers
on SC8180X to describe supported link speeds and widths along with their
power domain and interconnect bandwidth requirements.

> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d1..28794c1f9da05 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi

[ ... ]

> @@ -1783,6 +1785,58 @@ pcie0: pcie@1c00000 {
> =20
>  			status =3D "disabled";
> =20
> +			pcie0_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";

[ ... ]

> +				/* 8.0 GT/s x2 */
> +				opp-16000000-3 {
> +					opp-hz =3D /bits/ 64 <16000000>;
> +					required-opps =3D <&rpmhpd_opp_nom>;
> +					opp-peak-kBps =3D <1969000 1>;
> +					opp-level =3D <3>;
> +				};
> +			};

[Severity: High]
Does setting opp-level alongside required-opps here overwrite the
SC8180X_CX performance state vote on scale-up?

Each SC8180X PCIe controller has a single power domain (PCIE_*_GDSC, a
subdomain of SC8180X_CX), so __genpd_dev_pm_attach() assigns the PCIe
device itself as required_devs[0].  When qcom_pcie_probe() calls
qcom_pcie_set_max_opp() before link training, _set_opp() runs:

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

_set_required_opps() votes rpmhpd_opp_nom (256) on the device's genpd,
and _set_opp_level() immediately overwrites it with opp-level (3).
Because PCIE_*_GDSC has no OPP table, level 3 passes untranslated to
SC8180X_CX, where rpmhpd maps it to the lowest active voltage corner.

Link training then runs without the rpmhpd_opp_nom vote, and if the link
negotiates max speed and width, qcom_pcie_icc_opp_update() hits the
old_opp =3D=3D opp early return in _set_opp() and leaves SC8180X_CX
under-voted at level 3.  The same applies to all four PCIe OPP tables.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D16
