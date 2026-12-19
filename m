Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706867;
	b=ue9mUIzG6qWFkk9gfiZGYyO9tuZT8pVX+E5YTT1VcDOuw7ASC/DtMQgqkcZNd6hMexxG
	 OHBq+kMPdffhirf7DtQVt0TCedm7xuMyuWAPNFoBEPRMCTk2zJncn7KOA87gQh8kVCpD5
	 6OF9pcQGTYpsu52F2lFmwkVXl784Lqik3jz9Ql1fe3IH8Y78Y8QdQxAoFC+PoYFSBSH8B
	 SCsV1RQpz1/lPlQCWxcYRNPZukAfmK2nx/jdHefyS0iKYg1nAYAsuqfGHEYlsR/ofmoXf
	 Fm8GitdB+6Hblfzx0ILc98XunZRurDjYSBMu7l+3Olc1UAmUzZosX1n6embXS9bp9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bVxlpGjsgWX5TY4XTTqx/WQJflz5FrJA/K5MHAtnre4=;
	b=r4p8tFdQy6X7eBTbLMJNdRDHQc/ukWjosJ8FiRKbuj5Mk9i8BFEgx8RlUVejPo0/xk8p
	 ySbRH+B7QpcCui+uEdPQF4duk7t7fnreMXiRJnp4wK2vq2SbpD9MYq52XK/9HJL/7QeOR
	 c5jW/2q/W83xE+Fgq6vK1pZrF/ya8EHbP9yLh/jp78DTUPKAUtQvwPZ6FYpeiQm2ISSxm
	 VxL15ShR8E/gUQYY/cSKT+zEWb0jGxiCH1tNg2j93rDGxPwTqowy+uPrbjBrvX+6bl9eD
	 A55TqfpZW4sZc5/zSacoI8CjyB3avczsH6vbc66TOIPnyxImC1eIWx2v2TqDmHOB9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/DMM7SW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F68606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 19:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/DMM7SW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AEDA1F000D9;
	Sat, 19 Dec 2026 19:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797706867;
	bh=bVxlpGjsgWX5TY4XTTqx/WQJflz5FrJA/K5MHAtnre4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f/DMM7SWhGNiM+6GnXeWjRJJUfvDdbsFktOkkWdnW88Eim6F3JTTk9ZIxcLwv9+sT
	 HqsGPJulNqha8wwQkFBiibv1rgCxUd72tKAiTfobclbP4KeX9bGFUdsNLEHP6M9a/N
	 uQVpnPKpF4t18c3/635pAg5DNllaLYCCImRm37a1N+/c6awvJyM2ng1VRM3oZ5+w2U
	 /AeKX3dbJe8vCLiwG4jTUHI8Kv/OjrE5yGd+sopqsO/d+4DcycBA/Bqn2GXvf3c0yM
	 JGNhzxpXgp96aQzgyPFeT+O5m5jUzPHtqJlt8opwNMqTzWAB65DxKLEIp2KATLGTSe
	 KjoMUbNrG16xA==
Message-ID: <sashiko-outbox-279776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8350: Add OPP table for the UFS
 host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Demeter Barna" <me@fromdisposition.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-sm8350-ufs-opp-v1-1-e8de36cd6d95@fromdisposition.org>
References: <20261219-sm8350-ufs-opp-v1-1-e8de36cd6d95@fromdisposition.org>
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
Date: Sat, 19 Dec 2026 19:01:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sm8350: missing ufs_mem_hc required-opps
  leaks CX vote
--

commit eccc828670386c518b6bd0d030abaa1dec5d64b0
Author: Demeter Barna <me@fromdisposition.org>

arm64: dts: qcom: sm8350: Add OPP table for the UFS host

This commit replaces freq-table-hz on ufs_mem_hc with an
operating-points-v2 table that maps the 75, 150, and 300 MHz clock rates
to CX performance levels.

> diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/q=
com/sm8350.dtsi
> index a4ef0cd7f6641..0ad586b45623c 100644
> --- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
> @@ -2126,18 +2126,50 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
>  					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
>  					 &config_noc SLAVE_UFS_MEM_CFG QCOM_ICC_TAG_ALWAYS>;
>  			interconnect-names =3D "ufs-ddr", "cpu-ufs";
> -			freq-table-hz =3D
> -				<75000000 300000000>,
> -				<0 0>,
> -				<0 0>,
> -				<75000000 300000000>,
> -				<0 0>,
> -				<0 0>,
> -				<0 0>,
> -				<0 0>;
> +			operating-points-v2 =3D <&ufs_opp_table>;

[Severity: Medium]
Does omitting a node-level required-opps property on ufs_mem_hc leak the
nominal CX performance-state vote on probe failure or driver unbind?

Without a node-level required-opps, __genpd_dev_pm_attach() leaves
dev_gpd_data(dev)->default_pstate at 0.  ufshcd_init_clocks() then votes
RPMH_REGULATOR_LEVEL_NOM on ufs_phy_gdsc and parent RPMHPD_CX, and neither
probe error unwind nor ufshcd_pltfrm_remove() drops that vote.

Because default_pstate is 0, genpd_dev_pm_detach() skips dropping the
performance state:

drivers/pmdomain/core.c:genpd_dev_pm_detach() {
    ...
	if (dev_gpd_data(dev)->default_pstate) {
		dev_pm_genpd_set_performance_state(dev, 0);
		dev_gpd_data(dev)->default_pstate =3D 0;
	}
    ...
}

genpd_remove_device() then unlinks the device without re-evaluating
genpd->performance_state, leaving the nominal vote stuck on ufs_phy_gdsc
and RPMHPD_CX so CX cannot scale below nominal.  Adding a node-level
required-opps =3D <&rpmhpd_opp_nom> on ufs_mem_hc lets detach clear it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-sm8350-ufs=
-opp-v1-1-e8de36cd6d95@fromdisposition.org?part=3D1
