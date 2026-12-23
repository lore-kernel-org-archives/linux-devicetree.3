Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005415;
	b=F5e4e1RTCXUzm/7IjOGc2bKEQUPHJcial5srhoE8PYs7WrrNdD/ypvZ3p8oaeCXqjIkj
	 1fn06TRwdGrBqAgiCqcptStJsvmiDcJiTQ7rMUWta4FgXTQUtdlZnu+UeSuJ6RLJOmekN
	 PQWMTZNzRWbcf/lxvwDhZVyQdERMJjra2KYp32dRSCtrC8fj/dMIzqEERag4GQlvm5fMx
	 3ZsFpjR8rAGTembNB/lKKEBAfu/9+Duuh10oKFGIpZfetMNfPeNMU4aA6OfTA2sCIMJ6Q
	 ZM29emqaHgSCq1Az2uiNFrDfaFAWL9GET4mkYEZ/cocvoacV2560aVcJLw7da8+du9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2pPli4YxX0RHmBpUe4u4nqBvXKGL8M4Iq303jCODAAA=;
	b=L5jZa2HmljMx/m9GC9cAQWQWBUWwTie0FEK1f48my4/sg6rzybCm1XIIv+/uVrtFPOBG
	 O0heQbkrE5RpcOM722oPwdsFDWAxZ8pmfpCOgppvc22RI0hcQ/BiEUBv4QwPr4OtJJN6J
	 zra4wpzVK9DYc9+DhTZPTjx8kxEWwnxWtYJAx+3PX92f46SPqYPNOkcOZxQw0C/Ggr1Lk
	 vZSGR5jI6HJj0DeY2d06QNRz1E63FTheghVpbLFDwbCQFflm/yOlQsA+942L1cuHNRAOp
	 Wsfj//4kqOL5o20xN5wQpLA16P/nPbaCFq5M4oJFzN1udtv61ThFkogrfCH4qx6jiUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0i1AbaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964FA606A31A;
	Wed, 23 Dec 2026 05:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0i1AbaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4342C1F000D9;
	Wed, 23 Dec 2026 05:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005415;
	bh=2pPli4YxX0RHmBpUe4u4nqBvXKGL8M4Iq303jCODAAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0i1AbaUVTTRmac1f4H7SJdawnjAE+K4cL/H7dIpalfqMzqjMR2MtGSVLgLG8//J2
	 PaNDbXsGF50uQaBaLMtKbgb9EXTdAOn8EIjke05dNIGQvGFzpTPZ+zcCb/EhBCFTHA
	 NxIpX5G5OpiHBSRxv66kDXhyvg8VW0GLSRQJDpsWR0I8Uy/E5hXzQqCqXlrOLodiPf
	 Fijw3xCYDTja+4/eWpZIin9UhRkdb7SNuIh2mPOpEGeERkTCi8MO09UAzovnRLfrYw
	 X5nxaY9KxLsMTSUAiKBoJ5uV94FvnlyhFB8Lw+vhCH22BAcUIZslJnqEG2Ea9eu3sV
	 70O1dQtbNpDDg==
Message-ID: <sashiko-outbox-285610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/22] arm64: dts: qcom: lemans: Add OPP tables for PCIe
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-3-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-3-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:56:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: opp-level overwrites CX performance state in
  _set_opp()
--

commit 59f9a895393dbeba2953e90c1aaa5bc1c87fe1a9
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: lemans: Add OPP tables for PCIe controllers

This commit adds OPP tables for pcie0 and pcie1 on Lemans describing the
supported link speeds and widths along with their required power domain
performance states and interconnect bandwidths.

> diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/q=
com/lemans.dtsi
> index 1fdb72fa55184..4cd5497d332ca 100644
> --- a/arch/arm64/boot/dts/qcom/lemans.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans.dtsi

[ ... ]

> @@ -2758,6 +2760,74 @@ pcie0: pcie@1c00000 {
> =20
>  			status =3D "disabled";
> =20
> +			pcie0_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";

[ ... ]

> +				/* 16.0 GT/s x2 */
> +				opp-32000000-4 {
> +					opp-hz =3D /bits/ 64 <32000000>;
> +					required-opps =3D <&rpmhpd_opp_nom>;
> +					opp-peak-kBps =3D <3938000 1>;
> +					opp-level =3D <4>;
> +				};
> +			};

[Severity: High]
Does combining required-opps with opp-level here cause _set_opp() to
overwrite the SA8775P_CX performance state with the raw opp-level value?

Because pcie0 attaches to a single power domain (PCIE_0_GDSC, a subdomain of
SA8775P_CX), __genpd_dev_pm_attach() sets opp_table->required_devs[0] to the
PCIe device itself.  On probe, resume, or scale-up, _set_opp() updates both
on that same device:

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

_set_opp_level() immediately overwrites the required-opps vote (192 or 256)
with opp->level (1..4).  Since PCIE_0_GDSC has no OPP table,
dev_pm_opp_xlate_performance_state() passes that raw value unchanged to
SA8775P_CX, where rpmhpd_set_performance_state() clamps it to enable_corner.

When the link trains at max speed (opp-32000000-4 on pcie0 or opp-64000000-4
on pcie1), qcom_pcie_icc_opp_update() picks the same OPP already set by
qcom_pcie_set_max_opp(), so _set_opp() returns early and leaves SA8775P_CX
under-voted, risking Gen4 link instability once boot votes are released.

On downward transitions, _set_opp_level() runs right before
_set_required_opps(), causing a transient drop to level 1..3 before
restoring the required OPP.  The same issue affects pcie1_opp_table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D3
