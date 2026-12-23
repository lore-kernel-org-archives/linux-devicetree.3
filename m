Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005225;
	b=ALDNQ8J//LbwIzC0z6s6d2krMn3e052JCtSjXI55XbUIPY/ROTFSHph+XWKU7M3j+v5c
	 AjwkrRNl7HB1Be0yl60JOvOeAf89+Ari0SC/NnkR2g4+o48P5kBKC/yTKhChTO7qJywNR
	 GdhCY9EBUAQxjbHHh3tJGy8wWzfbIYk0gSABnmxiITuCLk1gZ4Nk2uUjqMGHIDXuqSr1S
	 u6piAqL8t0Hwt9/oWhfSMrBTU/DhxsjaqosHVQx7Zt2ijTEA3Npx2c7u56lgpIKKL5vL0
	 yog81jkbHnU/ncFCXt5Kg1iWBJL7XhfXvqhIOKXb8+N7cz0DNtWk/3BOXw9FU8LibJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4c9bjiiNC9zh9EZgr+wi7NkUstvx3ikP3hNdVCsNwqM=;
	b=pMKxnlHRZ2GPjHYZvisg/ezfY7iGaaa47Xte46gSlt0/tZ6soiLsuPEMYR8PwJ9WNSpK
	 IoZyB5LAvZzMcJvVfwPjlDyU0qQZUBi6OytPhRKkKHPDBPml6TlX2Et+EADe0FjK366Sy
	 rKMufOTe9Q2mwZuBKsBq+o9piNZvXwgsaYgOgk75hfRI8TdJdcsfGUSmzwrZqnZ8uAx0E
	 4dX5nYjWexjsuIDAlPW+KvOxk2OLbFdAA7wrqcq48TVeQXuLJy7i6qJ0CcnFmHpe9yKdS
	 L3IaqtDbgYUUpJXda3P7VDKNCn6aJ6pn8V/1xz3u9DOn3U2geCzqOB/4vcJmm8dbUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYcy+x1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80F4606A338;
	Wed, 23 Dec 2026 05:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYcy+x1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843C41F000DA;
	Wed, 23 Dec 2026 05:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005225;
	bh=4c9bjiiNC9zh9EZgr+wi7NkUstvx3ikP3hNdVCsNwqM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XYcy+x1dyOGzF7/eZPeBAbEH3QemQv+uNgmNI6A6dDuvtnGskry4QwOEd+8SHGfCc
	 A+TiNDBkUxV16fph65s9BmnTQpdaApFlEonI15IOIoHUcKguWOZC2NAjeb7oBlYUZw
	 8VN8gbzPpTemLOetxEnfsX6k2Veqt+PKkyBAqjF5UhQG4U5+d1sV+0vH250v89B+l+
	 ygH6W6rdAT8WWQGvPO2uFn4h3hJPeXWa+MHNip2N30bzktpqu8Az5qgosr0c8hEODu
	 RvWKOwGy3Uqtx0T8j7m6hLaE68Bo0w1mT3cYwgnXQyYJGRnAdL5XIy+4ehYMDM1BJ5
	 9r3kXY+g8a2AA==
Message-ID: <sashiko-outbox-285600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/22] arm64: dts: qcom: talos: Use per-data-rate PCIe
 OPP entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-13-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-13-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:53:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: talos: opp-level overwrites PCIe RPMHPD_CX
  vote
--

commit a47044df508a59bb6134992b35b2e0457184e5c2
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: talos: Use per-data-rate PCIe OPP entries

This commit adds opp-level properties (1 and 2) to the Talos PCIe OPP
table entries and appends those levels to the OPP node names.

> diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qc=
om/talos.dtsi
> index b14952b57d6a6..b8313c84bf27d 100644
> --- a/arch/arm64/boot/dts/qcom/talos.dtsi
> +++ b/arch/arm64/boot/dts/qcom/talos.dtsi
> @@ -1377,18 +1377,20 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
>  			pcie_opp_table: opp-table {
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
> =20
> -				/* GEN 2 x1 */
> -				opp-5000000 {
> +				/* 5.0 GT/s x1 */
> +				opp-5000000-2 {
>  					opp-hz =3D /bits/ 64 <5000000>;
>  					required-opps =3D <&rpmhpd_opp_low_svs>;
>  					opp-peak-kBps =3D <500000 1>;
> +					opp-level =3D <2>;
>  				};
>  			};

[Severity: High]
Does adding opp-level here overwrite the RPMHPD_CX performance state vote
from rpmhpd_opp_low_svs (64) down to raw level 2?

pcie@1c08000 attaches to a single power domain, PCIE_0_GDSC (a subdomain of
RPMHPD_CX with no OPP table of its own), so __genpd_dev_pm_attach() binds
opp_table->required_devs[0] to the PCIe device itself.  Previously
opp->level was OPP_LEVEL_UNSET and _set_opp_level() returned early.

With opp-level set, qcom_pcie_probe() -> qcom_pcie_set_max_opp() selects
opp-5000000-2 with !scaling_down, where _set_opp() overwrites the required
OPP vote on the same device:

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

Because PCIE_0_GDSC has no OPP table, dev_pm_opp_xlate_performance_state()
forwards level 2 untranslated to RPMHPD_CX, where
rpmhpd_set_performance_state() clamps it to the lowest active corner
(RPMH_REGULATOR_LEVEL_MIN_SVS, 48).

Link training then runs under-voted, and if the link trains at Gen 2 x1,
qcom_pcie_icc_opp_update() hits the old_opp =3D=3D opp early return in
_set_opp(), leaving RPMHPD_CX at MIN_SVS for the session and risking link
instability or training failures.

This also contradicts the commit message statement that the voted power
domain performance state is unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D13
