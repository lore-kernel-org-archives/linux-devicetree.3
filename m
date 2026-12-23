Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005892;
	b=grwkK/d4F5hzIMVyePkC5H555e99HbhThzKQGpNBJvD12yDuU8ftg5An7aOwFjcLYACm
	 KirTOHPwgJ4CNOsT1t7cqSFiBRd8QE+vf7F51c2Do2p8HeDvuGILaQrtbnouoNJTyGdZe
	 jEbHtpPEOc5JXoiLzyLvG4u09JpSLH5XmuIsoSaZHzYdr2wC72SCpLRd6QAgpfqYho8x5
	 Lmtrjf85Qr+aNwWgWFuP/N2YPKigp3mR1dCaInaCOZ4aAQZeHlmaXJe6qDy2mlEPyA9rV
	 QZ+IwIMuwCmytXGgdov0bQnNS0iMEv9J4TAyc6xdtqnjBR4DqrUnpTjd60/FexJuvVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FEmXctHBqftpVj9AOinfystpOsCo0aCG7m3arNF5B/o=;
	b=JHA+LK8AeQNokEcUq+083j2Kqui89Vi+iAt1d0/dVEIFMpnt5/GeVYlmc75ziAbGZeaW
	 2s2rB0Y4l82Q11O6ICAPXovRxXmpWLHpT1bKJkMEJ7BtbkA7xv0PPk7cA+ENF+w+mwkDb
	 Gdz8hC+bF71q+SiM3Ag93CEj2xtfHeFvfDnQ4R8ZQ+hwRkctjLGduFG6o1f9Ad/ZY6Xrw
	 A3btdC53wuo2RLxGjzWippMrOGVlOPPUIScMr+r7QGiP2AOLYxxlWTydf1CSjVo4AsqNr
	 519H6EQzszv5dESfZvIDZpkQyTYfDk6M0n8ec+PeqxR3QWAcVcIQYIGpDANAlVxoAVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv1AFdmw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3506606A339;
	Wed, 23 Dec 2026 06:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv1AFdmw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80E31F008B4;
	Wed, 23 Dec 2026 06:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005892;
	bh=FEmXctHBqftpVj9AOinfystpOsCo0aCG7m3arNF5B/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tv1AFdmwfR/0S6u/ea6wAmMHeSjj1UowtbAeWEU9E4qSEco2y4fNyVs2/ApJIENw4
	 vcOJDzZ5prHIy6Kom4sMgFbjcxAEXjh0hdn17aGSX/7Y2+EnfPalm3BotQBM9446Nh
	 SequdexS/yZSct/EhNxLUFze5UYGny24PeXZq6+Jres4pFSqm4Ki/h5aR5iKQVh+kS
	 k8Ep10gHmjF0ziEOOpPI2gJkEOg4nEHJ9frOFWLEVu7gDsJwJopYY2sTNudeLEtfae
	 wgjeHxde2eKS7tb96jwwGKfgVynQ28cod1fIgq2QoWk9pOgLuF/c0HDFBRIXxpsZJf
	 4gPZHcnz4tORw==
Message-ID: <sashiko-outbox-285620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/22] arm64: dts: qcom: sc8280xp: Add OPP tables for
 PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-15-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-15-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:04:51 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: sc8280xp: Gen3 PCIe OPPs downgrade CX from
  NOM to LOW_SVS
- [High] arm64: dts: qcom: sc8280xp: pcie4 OPP table halves
  GCC_PCIE_4_AUX_CLK rate
- [High] arm64: dts: qcom: sc8280xp: PCIe opp-level overwrites CX vote
  to MIN_SVS
- [Low] arm64: dts: qcom: sc8280xp: stale device required-opps kept on
  PCIe nodes
--

commit f672b52dd65f993dcdf26aeb1b4387648776ed49
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sc8280xp: Add OPP tables for PCIe controllers

This commit adds OPP tables and operating-points-v2 properties to the
five PCIe controllers (pcie2a, pcie2b, pcie3a, pcie3b, and pcie4) on
SC8280XP/SA8540P.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts=
/qcom/sc8280xp.dtsi
> index d17475c3e66c9..18af376b21e3e 100644
> --- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
> @@ -2175,6 +2175,8 @@ pcie4: pcie@1c00000 {
>  			linux,pci-domain =3D <6>;
>  			num-lanes =3D <1>;
> =20
> +			operating-points-v2 =3D <&pcie4_opp_table>;

[Severity: High]
Does enabling OPP management on pcie4 halve GCC_PCIE_4_AUX_CLK from 19.2 MHz
to 9.6 MHz?

devm_pm_opp_of_add_table() calls _update_opp_table_clk(), which binds
clocks[0] (GCC_PCIE_4_AUX_CLK, assigned to 19.2 MHz and shared with
pcie4_phy) via clk_get_optional(dev, NULL).  Each dev_pm_opp_set_opp() call
then passes opp-hz (2.5, 5.0, or 8.0 MHz) to clk_set_rate() on that clock.

Unlike pcie2a through pcie3b, gcc_pcie_4_aux_clk sets CLK_SET_RATE_PARENT
and its parent gcc_pcie_4_aux_clk_src has both 9.6 MHz and 19.2 MHz entries
in ftbl_gcc_pcie_0_aux_clk_src.  Every OPP in pcie4_opp_table therefore
drops GCC_PCIE_4_AUX_CLK to 9.6 MHz for pcie4 and pcie4_phy on probe.

[ ... ]

> @@ -2224,6 +2226,34 @@ pcie4: pcie@1c00000 {
> =20
>  			status =3D "disabled";
> =20
> +			pcie4_opp_table: opp-table {

[Severity: Low]
Should the static required-opps =3D <&rpmhpd_opp_nom> property be removed f=
rom
pcie4 (and pcie3b, pcie3a, pcie2b, and pcie2a) now that they have OPP
tables?

Leaving it causes __genpd_dev_pm_attach() -> genpd_set_required_opp() to
issue an unconditional synchronous RPMh vote for CX nominal on every attach
and deferred probe retry (even on Gen2-capped boards such as ThinkPad X13s
pcie4) before qcom_pcie_probe() overwrites it via OPP scaling.

[ ... ]

> +				/* 8.0 GT/s x1 */
> +				opp-8000000-3 {
> +					opp-hz =3D /bits/ 64 <8000000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;

[Severity: High]
Does voting rpmhpd_opp_low_svs on the Gen3 (8.0 GT/s) OPPs regress commit
8b8ec83a1d7d ("arm64: dts: qcom: sc8280xp: add missing PCIe minimum OPP")?

That commit set required-opps =3D <&rpmhpd_opp_nom> on all five controllers
because Gen3 requires CX nominal when no other consumer holds it up.  With
operating-points-v2 added, qcom_pcie_probe() calls qcom_pcie_set_max_opp()
before link training, overwriting gpd_data->performance_state to LOW_SVS.

This risks Gen3 link training failures or speed downgrades across all five
controllers.  Voting rpmhpd_opp_low_svs on every entry also means CX never
scales with link speed, contradicting the commit message.

> +					opp-peak-kBps =3D <984500 1>;
> +					opp-level =3D <3>;
> +				};

[Severity: High]
Does combining opp-level with required-opps on these single-domain PCIe
controllers clobber the CX vote down to MIN_SVS across all five tables?

Because each controller has a single power domain (PCIE_*_GDSC, a subdomain
of SC8280XP_CX), __genpd_dev_pm_attach() binds dev itself as
opp_table->required_devs[0].  During scale-up in _set_opp() (including
qcom_pcie_set_max_opp() on probe and resume):

drivers/opp/core.c:_set_opp() {
	...
	if (!scaling_down) {
		ret =3D _set_required_opps(dev, opp_table, opp, true);
		...
		ret =3D _set_opp_level(dev, opp);
	...
}

_set_opp_level() passes opp->level (1, 2, or 3) to
dev_pm_domain_set_performance_state() on the same dev, overwriting the
required-opps CX vote.  PCIE_*_GDSC passes level 3 untranslated to
SC8280XP_CX, where rpmhpd_set_performance_state() clamps it to MIN_SVS.

If the link then trains at max speed and width, qcom_pcie_icc_opp_update()
hits the early return in _set_opp() (opp =3D=3D opp_table->current_opp), le=
aving
SC8280XP_CX stuck at MIN_SVS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D15
