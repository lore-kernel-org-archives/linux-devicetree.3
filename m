Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572943;
	b=0ek7YQGQSDqMLYPhn80wgD6z3FBZucpIWBroTQuO4sRYcC6zKMUsqJIZhHkWUCbvh0Fi
	 hdkHBRdcD0sxM6JKBnsIcC4isIBtOI0vN8GvTLk/aJl1a5A9xrJo9c5xOh0ZY0yVrEN2W
	 8NvUArs6FO+2HHfvfCEq/ALaQGblZiyDOA3to03AMu9W8p3JMkRx/+7XTdf/WASRjMVXb
	 dEh7tz9RaHIhrxNDGPjrbiBCsrwlAIOoyjCsbGEauseRtIs6+h0r3M2fkxj8oP3d1uVw5
	 MEf/olE3JKABxPuelpLoZg1ySyqjboAGNdpmsBXcs2203Jcp/kn/UZkwoCKyD0edATA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gpfyELLinaUIh8e0ZkUZZVhk9quoIWkAKR6ayAKuB8M=;
	b=fZnlMGBlpvaGDlRPHw9jiKZzsAQcAm/CxExKGRwCopQNDEv9ClLd6HCzbRrkzqLampbM
	 XcWvB2j/7zQRN66sZh3WdAnFVZzSNZQ49DaNcw7xHp4K3ofavI9Z6Lixz0Z96TN/72UYR
	 x/SvYItUCrprL6BKGntBHmVQpMmsIyJf4SgEAdfnDHbE3VO7atwqXMDPBEw2Mb4usdSOT
	 sX7wa4C0sQqlLb4UGIq+i8iYUWpdDm+paJHm5FNRLzakFO/IdA1RnoZ8wFjUfwZ0StrJl
	 e51KRWAZVWQEQlPrl8vCuCNRZ2sUk6zkshykGnh4dMrIoQSmPwxfM2qW/DA4Tjb8z8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JU7ekn5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF11C606A31F;
	Tue, 29 Dec 2026 19:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JU7ekn5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A3CA1F000DA;
	Tue, 29 Dec 2026 19:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572943;
	bh=gpfyELLinaUIh8e0ZkUZZVhk9quoIWkAKR6ayAKuB8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JU7ekn5GfVkMvxhuID16+EhGVkA5KkBlT6Rk2Jhjehm5FTch9TFTPi+gGRbqJUife
	 dQ+hZqMwjk8FLJMkk4Accpq0YGA2WB3dKmWwZDqe2iNAwPEPVUyHJdYAPAQge7mOvM
	 hdSQcwejzOFmMsFkN6aLHdvqt3Qb29vp9NEZ82WOJrPluZAiGDL7A7o8gDVRo1qurO
	 ULsuU3U+v6fQXEFT5uQIi7fAXcDg80MTTVuw7ga6gNPvNbh/MXx0N8qm0Mhd6dJ+GH
	 NGVxfu2F/9ngwzZpb1qeKOu1R7ese6d7QxXlGcBOE+CwDG8oAUQoY78Y7n+rtFDEn3
	 FEpD2Vc5/7QdA==
Message-ID: <sashiko-outbox-292016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Require nominal level
 for CAMSS
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Reilly" <jreilly1821@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229192320.30-3-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
 <20261229192320.30-3-jreilly1821@gmail.com>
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
Date: Tue, 29 Dec 2026 19:35:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: sc8280xp: static CAMSS required-opps pins
  MMCX at NOMINAL
- [Medium] arm64: dts: qcom: sc8280xp: static NOMINAL OPP undervolts
  higher VFE clocks
--

commit 0e0be2f50ccc3afaed6ec39a0e266dc72599fce9
Author: James Reilly <jreilly1821@gmail.com>

arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS

This commit adds a required-opps property requesting rpmhpd_opp_nom for
each of the five power domains in the sc8280xp camss node.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts=
/qcom/sc8280xp.dtsi
> index 6b5d4a065c5f5..83f0cf0c90527 100644
> --- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
> @@ -4583,6 +4583,11 @@ camss: camss@ac5a000 {
>  					     "ife2",
>  					     "ife3",
>  					     "top";
> +			required-opps =3D <&rpmhpd_opp_nom>,
> +					<&rpmhpd_opp_nom>,
> +					<&rpmhpd_opp_nom>,
> +					<&rpmhpd_opp_nom>,
> +					<&rpmhpd_opp_nom>;

[Severity: High]
Does adding static required-opps on all five camss power domains pin the
shared SC8280XP_MMCX rail at nominal whenever it is enabled, even when
the camera is idle or never opened?

During camss_probe(), msm_vfe_subdev_init() attaches ife0 through ife3 via
genpd_dev_pm_attach_by_id().  Because __genpd_dev_pm_attach() applies
required-opps before pm_runtime_enable(), pm_runtime_suspended() is false
and the nominal vote is propagated immediately to SC8280XP_MMCX.

Those virtual devices are never runtime-cycled during probe, and
_genpd_reeval_performance_state() retains votes from powered-off child
domains.  On a single-camera system like the ThinkPad X13s, unused vfe
domains hold that nominal vote for the entire uptime of the machine.

Because mdss0_mdp shares SC8280XP_MMCX and normally scales down to lower
corners while the display is active, this prevents SC8280XP_MMCX from
scaling below nominal during all screen-on time.

[Severity: Medium]
Can a flat rpmhpd_opp_nom also undervolt SC8280XP_MMCX when camss runs at
its higher vfe clock tiers?

vfe_res_sc8280xp defines vfe clocks at 558, 637, and 760 MHz and vfe_lite
clocks at 600 MHz.  vfe_set_clock_rates() selects higher tiers for
higher-bandwidth sensors, or jumps to the highest tier when a sensor does
not report V4L2_CID_PIXEL_RATE.

Even the 400 MHz floor already requires nominal, and sibling SC8280XP_MMCX
tables (mdss0_mdp_opp_table and iris_opp_table) require rpmhpd_opp_turbo
or rpmhpd_opp_turbo_l1 above 444-500 MHz.  Running higher vfe rates at
nominal risks the same pipeline power-up failures or hard resets.

Should this use frequency-based opp scaling instead of a static nominal
vote?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229192320.30-1=
-jreilly1821@gmail.com?part=3D2
