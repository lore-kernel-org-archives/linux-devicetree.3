Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005296;
	b=HD/5pZpYuo5OQCQtYljBG9p3fd9YSFgXIPBAa8rEJmwV7GoXaxmY1yjFaoRItqQBWUdB
	 ybfcGJzkzkSEjW0GBHj4RsslLA1Qm9KaF7Vqp1PnFsHUNrZcjZj2XkeY04aal6paWU+GJ
	 kZctAD1mJMeWxGI4Ejl072IiSyOcUcuOPBNx1ybrOrI/EgyD7LkRpwPvco4COuKipLwf1
	 ORET1/QEodwllkQh9TpP2Kc7vWAhiH9sQbCElpyZbXqzdrN0oJLeaOgdiaBst2dfCLBJ8
	 W2IRVqX3sHrm5ot45feK8EziEneC39WT20wzaDuVIH38RXUzoTtwpFMq1ItXxnFDbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UQTr8nxLglsX4150eS2k7Dh/6WJ/X1SMMXR1ih88dcs=;
	b=rlDDxtJZCaC+7XtFj1xScGpDOl/UJd0/TJo1oJsOTNh6zy3eVuhVHnCpjJBn6GFk7YS2
	 xHypkRtmPjcwgxzYQadVTZ7AfF/omDLoxq09+n7anqvy9AWZO88xeiwyJj/OMrA3aM0tY
	 yDf5HsGlW4AsjESBtsxzuq7od/fcnwywFQRMQ9gNRBKp4Ap4fcO4exVCkPhH44aWp6gRi
	 mMSW0eO20cT7QYRJcoqod7lHFXFow80p9hx1jq4yBcJbSBlZTDvJlAr1XG5p/8HgacJeo
	 bqTjVehL0QoT+l7S3ncLR15eR+7GvZznZ9C717rqAEhsa+RMNtoo73BHbr4Veod6MAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PneD4WHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF9C606A31A;
	Wed, 23 Dec 2026 05:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PneD4WHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52AA91F000D9;
	Wed, 23 Dec 2026 05:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005296;
	bh=UQTr8nxLglsX4150eS2k7Dh/6WJ/X1SMMXR1ih88dcs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PneD4WHUxsWfUtIxY5mJC/jAQRL7h+pnUlVCpkdBCtwtUjqjVHL1N03OQJXSC1d+K
	 qYu3618rJ6Xi8VEXLdizWZQfoRjYpd1i+hF+rx/nHzE2IpI+H2/JdaYL+AUYxSVQ15
	 y9KFU4nvGrdslUWYQwqOX5MA2PYxD9dxErXgg5b3mupVPhhylViW3+bmfMWs4umDzV
	 kp8zF/nmIxHjahHRu7udah/6670U1o+8R7/ztL/KMGlYpvhYYtSioFINA5gHjUVzlX
	 mevc7eH5NXdmsYlxN6eeF2XrBjDr8QenMxALo864p4fDyjuUPKWpreuaKxWPm8GhDn
	 uheQuUHTEUbgw==
Message-ID: <sashiko-outbox-285603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/22] arm64: dts: qcom: monaco: Use the lowest valid
 RPMh votes for PCIe speeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-12-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-12-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:54:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: monaco: opp-level clobbers PCIe required-opps
  RPMh CX votes
--

commit 9f9c445af6ca426d7f92956678bbc58566ff5a81
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: monaco: Use the lowest valid RPMh votes for PCIe speeds

This commit updates required-opps on the Monaco PCIe0 and PCIe1 OPP entries
so speeds up to 8.0 GT/s vote for SVS_L1 instead of NOM or LOW_SVS.

> diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/q=
com/monaco.dtsi
> index 917de20a5793f..f098c41d12ddb 100644
> --- a/arch/arm64/boot/dts/qcom/monaco.dtsi
> +++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
> @@ -2393,7 +2393,7 @@ opp-8000000-3 {
>  				/* 8.0 GT/s x2 */
>  				opp-16000000-3 {
>  					opp-hz =3D /bits/ 64 <16000000>;
> -					required-opps =3D <&rpmhpd_opp_nom>;
> +					required-opps =3D <&rpmhpd_opp_svs_l1>;
>  					opp-peak-kBps =3D <1969000 1>;
>  					opp-level =3D <3>;
>  				};

[Severity: High]
Does opp-level here clobber the required-opps RPMh vote on every scale-up?

Both pcie0 and pcie1 attach to a single PM domain (their GDSC, a subdomain
of RPMHPD_CX with no OPP table of its own).  In __genpd_dev_pm_attach(), a
single-domain device binds opp_table->required_devs[0] to dev itself, so
_set_required_opps() and _set_opp_level() target the same device and domain.

When dev_pm_opp_set_opp() scales up, _set_opp() applies required-opps and
immediately calls _set_opp_level():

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

Because commit "arm64: dts: qcom: monaco: Use per-data-rate PCIe OPP
entries" sets opp-level to 1..4 on every entry, _set_opp_level() passes
1..4 to dev_pm_domain_set_performance_state() right after
_set_required_opps() votes SVS_L1 (192) or NOM (256).

rpmhpd_set_performance_state() clamps values below MIN_SVS (48) to
pd->enable_corner, leaving CX at the minimum operational corner instead of
SVS_L1 or NOM.

During probe or resume, qcom_pcie_set_max_opp() scales up to the max OPP
and has its NOM vote overwritten with 4, which can cause PCIe link training
failures or instability when no other consumer holds CX higher.  The same
applies to the pcie1_opp_table entries updated in this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D12
