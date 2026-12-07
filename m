Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636294;
	b=H7xgqyzoIKfOwmQWzl5qhiD7K0r+p+Ez8UiuV1hktFAAiVNVoPlauVgy6TAObiu4LFqi
	 KZAfhC0RVC6SaFTQ68KYs6em8m8DYIM8QeQC0r6Tu6TLQgs/Jn1/z/riNkZKqf6T4eIFk
	 0sTmYoBDq5VX73t0S7mMJUNzeKHa3FYwXqDhM82GWm1bNYog94HRlAyjmYXCIZJQ78gD/
	 FKt4kD7InJo/6phzbqRJYHHyP0ALz69JEDUj6Bq9AG1t6CTDslCdUN1+pGF3vTzR24rML
	 UGcx//bMfMKP7l9yevlOQUiTIxXmUXDnJTq1wHGP7QI6ctZHa/DZRVx5pwCjkNVrYBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=G2dLGWsZiWwSpEgw4c4/Bix+9ZjMWWSySQspJgquan8=;
	b=ThXbOQqoX3aIaAf4IHW/4k8ONCvVctav6Qw0RrOWV1nWgxMRGQlMbFG85D1oYoQqlElg
	 qHfF82xW9X1iH442XC041Lmc25A6yru6rXu1PUwRpDWDz4twTv07estYX14CMlLia1/tj
	 Rd/GNSd2VJTiTGACocz+selkaJkqWgeebtG5s6SIiD2ebtMSMPm7bE66EpX2uTq7kiq9m
	 zpgVBnnHFJlTWZcWF52DN+wSzYJC4W3vF6LwnETEEXsHLZNnyl10C4H+JoNRY9ixlGc90
	 r+m4xJj6UeytF6jMc4w2W3FuY4O8tcH+2BgE6JqrqJ4m6bPlXntzR7JO6o9/Zi0xuMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZM1xmDK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDEC606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZM1xmDK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E713F1F0093B;
	Mon,  7 Dec 2026 09:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636294;
	bh=G2dLGWsZiWwSpEgw4c4/Bix+9ZjMWWSySQspJgquan8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mZM1xmDK1nE4iaUUYmMTMjU+yvw9tS+Cv/hBrUdverB2bfF8lEYYHAvk1ybUzOq6J
	 1Xm1axSI1NbWze0+tYZJTjP+HtM60sgYLolJQHVrpYWSfVkirdxZDzXocU7gYEXcJj
	 nQ63xRjhi2Prk4HQ2eaTpF9V4VsxLycMNC1EBtYZD/8JtDCq27AUrXBLCh87sngQ2L
	 p5oLIYv60T4Viq/b8FCIIDcU9q/KYTvFizfn953Ari04WSXa7rVS+YxWeNKaCUm0Qu
	 /Cpxgfj1wefW1JHeeazgrpd90O6FR/WaZvsUv/oeP31enPIXnNQ7lxLdBo/k8CwiDt
	 gy/kwPkVyhVjQ==
Message-ID: <sashiko-outbox-253707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: reduce cpu-*
 interconnect votes to ACTIVE_ONLY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Val Packett" <val@packett.cool>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207092345.164218-2-val@packett.cool>
References: <20261207092345.164218-1-val@packett.cool>
 <20261207092345.164218-2-val@packett.cool>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:38:13 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sc8180x: tag-0 APSS interconnects still
  cast sleep votes
--

commit bf4a3469cb60297758238810233f3b46409f1cc3
Author: Val Packett <val@packett.cool>

arm64: dts: qcom: sc8180x: reduce cpu-* interconnect votes to ACTIVE_ONLY

This commit updates the cpu-ufs and cpu-cfg interconnect entries in
sc8180x.dtsi from QCOM_ICC_TAG_ALWAYS to QCOM_ICC_TAG_ACTIVE_ONLY.

> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d1..e0ea8eeb2d630 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2225,8 +2225,8 @@ ufs_mem_hc: ufshc@1d84000 {
> =20
>  			interconnects =3D <&aggre1_noc MASTER_UFS_MEM QCOM_ICC_TAG_ALWAYS
>  					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
> -					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
> -					 &config_noc SLAVE_UFS_MEM_0_CFG QCOM_ICC_TAG_ALWAYS>;
> +					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ACTIVE_ONLY
> +					 &config_noc SLAVE_UFS_MEM_0_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
>  			interconnect-names =3D "ufs-ddr", "cpu-ufs";
> =20
>  			status =3D "disabled";
> @@ -2996,8 +2996,8 @@ mdss: display-subsystem@ae00000 {
>  					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
>  					<&mmss_noc MASTER_MDP_PORT1 QCOM_ICC_TAG_ALWAYS
>  					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
> -					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
> -					 &config_noc SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ALWAYS>;
> +					<&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ACTIVE_ONLY
> +					 &config_noc SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
>  			interconnect-names =3D "mdp0-mem",
>  					     "mdp1-mem",
>  					     "cpu-cfg";

[Severity: Medium]
Should this also convert the other MASTER_AMPSS_M0 to config_noc paths in
sc8180x.dtsi that pass literal tag 0?

In qcom_icc_aggregate(), tag 0 defaults to QCOM_ICC_TAG_ALWAYS and votes
in the sleep bucket:

drivers/interconnect/qcom/icc-rpmh.c:qcom_icc_aggregate() {
	...
	if (!tag)
		tag =3D QCOM_ICC_TAG_ALWAYS;
	...
}

sc8180x.dtsi still uses tag 0 on cpu-pcie (pcie0..pcie3), apps-usb
(usb_mp, usb_prim, usb_sec), and qup-config across the QUPv3 serial engine
nodes.  These traverse the same shared BCMs (bcm_sh3, bcm_sh2, bcm_sn15,
bcm_sn3, bcm_cn0) as cpu-ufs and cpu-cfg.

For example, qcom_pcie_suspend_noirq() keeps cpu-pcie enabled across
PM_SUSPEND_MEM, so its tag-0 vote continues to hold sleep-bucket votes on
those BCMs during suspend and defeats the power-saving goal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207092345.1642=
18-1-val@packett.cool?part=3D2
