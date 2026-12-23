Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005898;
	b=SEo5TO5ryPAQ+54yDDdgq5ObZe6hnadny/WWNGj+BQa0An8Iq4v/lWEpsmHwIowpgh3W
	 Bg5EDBmTo9YprUh5hWRlWKseVEskSiUjIqWwV1Jbud0TrmJoC/taABZM5wxCYESzfamYX
	 xc2D1ldRMARJYJlZ0JoCVN7B6730fTSHR5OsTRsCxHe0rF2A7IA+DRFdf1vH1p3G439iM
	 j4PRK7JEgFEQJu8UPg/H/oSyv9AnroVBUNOz72OMG6+Xikp5u/Lmk2fEwfunR1ky1bDMe
	 XC+MQI5MDkgzoT6qLOOYBtBiq5ihTwTifndkmFbWuYAG0q78dqbY0M3Ulw4ueyemB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005898;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GkVfAJ4Iky1cf4WMFsclwtCWpf1H14xpBQ/Ru9MhTiA=;
	b=WK7GXxX9+h4dEVJChre5C0IGjKpVcu1rlRacPEfwWAmVb9j/0ytLGVdMmB8XTpOrP2/W
	 lxdnF+8pDz+EGwbrOX7eeCjFR9L0D+Ae/2DqjzSqTbszOmFzaJTyXEGWZSJ9yIScMdaiy
	 1ZUGu9mCZrENOpIb8pb3zabUg0oXFD758JzGlnDVGqqC7CZx7p4nzJP3+yKWHA0I8p87n
	 xb1vVCxhj5MK5vcYEwKrS9fyM/m4uxuOFliX/GK5doHHoT5amuhvVJsmiUKwEAb0zDjgY
	 143nhhPelWvZJ4ieDaIBxE04oDZS8RdXZzU9YnYXVldcuW8UXh6o0boYiy/c7Mub/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HitaSqYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B765606A31A;
	Wed, 23 Dec 2026 06:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HitaSqYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77221F000D9;
	Wed, 23 Dec 2026 06:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005898;
	bh=GkVfAJ4Iky1cf4WMFsclwtCWpf1H14xpBQ/Ru9MhTiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HitaSqYseJuyETR8gyFKsdgZ8C8Zsb4Oo0KTgaIoLv2qOHNa99S1YjJ6NbgjQp4Vf
	 zlM8PG6e7qOeE0elfo+5ZcREnb9N4LgvG1mPc3dA/+SoAKJW2O/Jzbde+i/5acWZtK
	 sK9YoZ5J8JKXejxYr5hdygpL/UoEsUP/vEY98BPL+/szdyTRQVRVJiXQT5IJ6YmPDY
	 pr5uQoePQdNOUOBIams2e3SCoEgnRd0V5gPYty+6zlZGNmCM1hLj53sYeabFbx899G
	 Yr8d5usxlbK4Gj1n//nrbEEgBksqwmDvgz+MF4hYaL0UeNnw8J6Iakt/k0mty3u/05
	 AN2kPFQzHoWNA==
Message-ID: <sashiko-outbox-285621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/22] arm64: dts: qcom: hawi: Use per-data-rate PCIe
 OPP entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-21-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-21-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:04:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: opp-level overwrites required-opps pstate in
  _set_opp()
--

commit b5d019e3b6c1012590fa2d4d7a8f92ef23971565
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: hawi: Use per-data-rate PCIe OPP entries

This patch splits the PCIe0 and PCIe1 OPP tables on Hawi into separate
entries per link speed and lane width, setting opp-level to the PCIe
generation number on each entry.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 6b0a0ff0faa45..9e4c6cb245cad 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
> @@ -2982,39 +2982,52 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
>  			pcie0_opp_table: opp-table {
>  				compatible =3D "operating-points-v2";
> =20
> -				/* 2.5 GT/s */
> -				opp-2500000 {
> +				/* 2.5 GT/s x1 */
> +				opp-2500000-1 {
>  					opp-hz =3D /bits/ 64 <2500000>;
>  					required-opps =3D <&rpmhpd_opp_low_svs_d1>;
>  					opp-peak-kBps =3D <250000 1>;
> +					opp-level =3D <1>;
>  				};

[Severity: High]
Does setting opp-level alongside required-opps in pcie0_opp_table and
pcie1_opp_table overwrite the power domain performance state voted by
required-opps?

Both pcie0 and pcie1 have a single power domain (GCC_PCIE_0_GDSC and
GCC_PCIE_1_GDSC), so __genpd_dev_pm_attach() points
opp_table->required_devs[0] at the PCIe device itself.  During probe and
resume, qcom_pcie_set_max_opp() scales upward through _set_opp():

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

Because opp-level is now populated, _set_opp_level() calls
dev_pm_domain_set_performance_state(dev, opp->level) right after
_set_required_opps() on the same device, replacing the RPMh corner (56,
64, or 128) with the raw opp-level value (1..4).

When the link trains at maximum speed and width,
qcom_pcie_icc_opp_update() returns early on old_opp =3D=3D opp and leaves
that state in place.  On scale-down, _set_opp_level() still transiently
drops the state to 1..3 before _set_required_opps() restores it.

This immediately corrupts the GDSC performance state, contrary to the
commit message claim that voted performance states are unchanged.  Once
gcc is parented to RPMHPD_CX, those 1..4 values will pass through to
rpmhpd_set_performance_state(), under-volting CX during PCIe operation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D21
