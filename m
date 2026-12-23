Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005517;
	b=CX6jqEKO9UHLP9SLY16ILWMyeaIM6mQGj7QGQ8Xs56SqiuZ5NA4GLBF5EqYAYcgjUhOA
	 LVDTLG0H4epKJrJwEmNPTHB8xGMihjEEa3fdkUi+2mL/K545oWBGg8+v6oTZpnUVb9D84
	 y4kI88WcIuWfR5rAm4YlQGEHhwjVWMBss+HKuznpIDzUYliWJk1xyxRcWw3UXJQHa5C16
	 h8/e4fAd3gRIMG6auqZq8OrWCJWEkf3g+/xm5NvJhD3f+QCwVtEiOL3z5/z+c9NyCR36E
	 SAO1EZKGKb1X1AKB9q5R2V3YIshjvV4BRDi2Fi99f/9u+LIZUzQ+nIAPuhbf4ARrC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QL5hZYVmwn5X+VqkwNUtzaEx59TQndiAdWDcax0uu/Q=;
	b=IiHkDiiJnTRu7OdmCA2tpvWRVp5ivSEXKm7Vj75TtvlDdPurz0jydCJEtenQrQLv3cyN
	 +os7MwVtJS6/giwUILBv6sg+WOTv63BzOUilXpTrARE/CfCTSPIKMZNJC9VpoRe61Rh2s
	 jcgFijs0TJcPfkORPt6BXd1k1faZE6xubAnx7N7LwsCrwKsqf8i1SCjTNatY9eBdp+72z
	 B0wSMbnn2jHHveW0klGrGFnXebFjQBPSCUnx7srcscNUKqhSLrUN9ww6Lu7mTBggOXf7y
	 XiHOITt6UmVE3wMainCTsQy3ILWXsMD7mcVNTTrDXt6lArKZ6CZ1JNK9fiJgAW79iuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXRkY9Ha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10DA606A31A;
	Wed, 23 Dec 2026 05:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXRkY9Ha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47BCA1F000D9;
	Wed, 23 Dec 2026 05:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005517;
	bh=QL5hZYVmwn5X+VqkwNUtzaEx59TQndiAdWDcax0uu/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXRkY9HaXx2lYKPtQ+H4+YT+NNYZOe9pmaDEx3uMR2J44VlIoZwxvfRlU4mQzGzif
	 2KkmaXX3MSBG0MPpQ/kZbbwxqKtwpeBnRcCjLR9Y0qFyGSuslHDj0T/oow0JdnPOey
	 HxDN2U6sz3gysMVU/NTOSbcGx8TRC/+6q1qJL6BKz+J6hOhWhN/iT49Bu6Ncgq68Y9
	 PknejcOZGNd7ug6aklSrjj9JdCmtvV7TKHTeqDD6yltYJ6eXWOw5Wx4ZbhMIdSrCBd
	 1f8zupczgRgdF4r491I90uhIQZAkEYbatKAKdYKu7jjPDKnWIbphMRijjD3BK/Nh0N
	 e9KtdfxuLZ0Cg==
Message-ID: <sashiko-outbox-285613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/22] arm64: dts: qcom: hamoa: Add OPP tables for
 remaining PCIe controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-8-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-8-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:58:33 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: qcom: opp-level 1..4 clobbers RPMHPD_CX performance
  state
- [Medium] arm64: dts: qcom: flat rpmhpd_opp_low_svs for Hamoa PCIe
  Gen3/Gen4 OPPs
- [Medium] arm64: dts: qcom: stale required-opps left on Hamoa pcie4,
  pcie5, pcie6a
- [Medium] arm64: dts: qcom: OPP tables pin pcie-mem bandwidth in S2RAM
  on Hamoa
- [Medium] arm64: dts: qcom: OPP tables pin unlinked Hamoa PCIe slots at
  max BW
--

commit 78c459678ff232e45caf61a0975b6cad98035f6b
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: hamoa: Add OPP tables for remaining PCIe controllers

This commit adds operating-points-v2 tables and references for the pcie6a,
pcie5, and pcie4 controllers in hamoa.dtsi, defining per-speed/width
interconnect bandwidth, power domain required-opps, and opp-level entries.

> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 48f47aa6ba3c7..423635d62fd70 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -3457,6 +3457,8 @@ pcie6a: pcie@1bf8000 {
>  			linux,pci-domain =3D <6>;
>  			num-lanes =3D <4>;
> =20
> +			operating-points-v2 =3D <&pcie6a_opp_table>;
> +

[Severity: Medium]
Should the legacy controller-level required-opps =3D <&rpmhpd_opp_nom> prop=
erty
be removed from pcie6a, pcie5, and pcie4 now that operating-points-v2 is
present?

In __genpd_dev_pm_attach(), genpd binds the OPP table's required-opps device
and then still runs genpd_set_required_opp(), which parses the controller
node's required-opps, votes RPMH_REGULATOR_LEVEL_NOM (256) on RPMHPD_CX, and
records default_pstate =3D 256.  That causes an unnecessary voltage spike to
NOM on attach and leaves a NOM vote active if probe defers, fails before
qcom_pcie_set_max_opp(), or the controller stays unbound.  Sibling pcie3 in
this file omits controller-level required-opps.

[Severity: Medium]
Does enabling operating-points-v2 on pcie6a, pcie5, and pcie4 cause a
regression that leaves full pcie-mem interconnect bandwidth pinned during
PM_SUSPEND_MEM when an endpoint cannot enter D3cold?

With operating-points-v2 present, qcom_pcie_probe() sets pcie->use_pm_opp
and skips qcom_pcie_icc_init(), leaving pcie->icc_mem NULL.  When an endpoi=
nt
stays out of D3cold, dw_pcie_suspend_noirq() leaves pcie->pci->suspended
false, so qcom_pcie_suspend_noirq() skips both bandwidth-lowering paths:

drivers/pci/controller/dwc/pcie-qcom.c:qcom_pcie_suspend_noirq() {
	...
	if (pcie->icc_mem) {
		ret =3D icc_set_bw(pcie->icc_mem, 0, kBps_to_icc(1));
	...
	if (pm_suspend_target_state !=3D PM_SUSPEND_MEM) {
		...
		if (pcie->use_pm_opp)
			dev_pm_opp_set_opp(pcie->pci->dev, NULL);
	}
}

Because the pcie-mem path uses QCOM_ICC_TAG_ALWAYS, the active OPP peak vote
(up to 7,876,000 kB/s on pcie6a and 1,969,000 kB/s on pcie4 and pcie5) stays
pinned across S2RAM instead of dropping to 1 kB/s as before this patch.

[ ... ]

> @@ -3523,6 +3525,106 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> =20
>  			status =3D "disabled";
> =20
> +			pcie6a_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";

[ ... ]

> +				/* 8.0 GT/s x1 */
> +				opp-8000000-3 {
> +					opp-hz =3D /bits/ 64 <8000000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <984500 1>;
> +					opp-level =3D <3>;
> +				};

[Severity: Medium]
Should the Gen3 (8.0 GT/s) and Gen4 (16.0 GT/s) entries in pcie6a_opp_table,
pcie5_opp_table, and pcie4_opp_table request a higher CX corner than
rpmhpd_opp_low_svs?

Every entry in all three tables stays flat at rpmhpd_opp_low_svs, so no pow=
er
domain scaling occurs with link speed despite the commit message.  Sibling
pcie3_opp_table in this file steps up to rpmhpd_opp_svs for all Gen3 and Ge=
n4
entries, and commit 98abf2fbd179 ("arm64: dts: qcom: x1e80100: add missing
PCIe minimum OPP") previously added rpmhpd_opp_nom on pcie6a and pcie4 to
keep CX high enough for Gen3 speeds without relying on other consumers;
dropping Gen3 and Gen4 to LOW_SVS risks link instability when nothing else
holds CX higher.

[ ... ]

> +				/* 16.0 GT/s x4 */
> +				opp-64000000-4 {
> +					opp-hz =3D /bits/ 64 <64000000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <7876000 1>;
> +					opp-level =3D <4>;
> +				};

[Severity: High]
Does combining opp-level =3D <1..4> with required-opps in pcie6a_opp_table,
pcie5_opp_table, and pcie4_opp_table clobber the controller's RPMHPD_CX
performance state down to MIN_SVS?

Each controller attaches to a single GDSC subdomain of RPMHPD_CX with 1:1
performance-state translation, so opp_table->required_devs[0] is the
controller device itself.  On scale-up (including qcom_pcie_set_max_opp() in
qcom_pcie_probe() and qcom_pcie_resume_noirq()), _set_opp() applies
opp->level right after _set_required_opps():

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

_set_opp_level() passes opp->level (3 or 4) to
dev_pm_domain_set_performance_state() on the same device, overwriting the
LOW_SVS (64) vote and causing rpmhpd_set_performance_state() to clamp CX do=
wn
to MIN_SVS (48) before link training.  If the link trains at maximum speed
and width (such as Gen4 x4 on pcie6a), qcom_pcie_icc_opp_update() hits the
unchanged-OPP early return and leaves CX stuck at MIN_SVS.

[Severity: Medium]
Does adding operating-points-v2 leave enabled but unpopulated PCIe slots
permanently pinned at maximum OPP interconnect bandwidth?

Before this patch, qcom_pcie_icc_init() voted Gen1 x1 (250,000 kB/s) on
pcie-mem.  Now qcom_pcie_probe() and qcom_pcie_resume_noirq() call
qcom_pcie_set_max_opp() before link training, voting 7,876,000 kB/s on pcie=
6a
and 1,969,000 kB/s on pcie4 and pcie5.  When no endpoint is attached (for
example an empty WWAN M.2 slot on pcie5), qcom_pcie_icc_opp_update() returns
early because PCI_EXP_LNKSTA_DLLLA is clear, leaving the QCOM_ICC_TAG_ALWAYS
pcie-mem path pinned at maximum bandwidth during runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D8
