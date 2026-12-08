Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726315;
	b=WIeCr2etWI/U6c9gZyQhMKBq1XK5+NHqlVGoeq+YJPlHnm7hlILc/Zqe4G9dK0chE633
	 3WASCVHHyBpQOt+UpkJUqD/+/tsem61pFyBkndnZJNb0wUjFSBjlo3pS3CQw8ol0tLtlG
	 WJ4sHE2g4nlytcx3I/dcZKrMtRJ9PhOfP2U1cvL7+ZgXqiddCr24PXe58rClaAWmTkYv0
	 /oNhYh9v04n9FSt3KkLn3wsgdhOULfZH8PirqL6+P2g+IAvYoUUVstlKa6gopd3fw9C7e
	 gnTtyhGtPsX9IGRb9p08+iJEjiCaGUzDTSXpQgcbPkWQu6umuOD8/E3O7p9GJZ79U8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FN/Dp9Zq2NbmcaJmSJn1g+WeHX1akCohqMTH9vaLyn8=;
	b=j+z3PPdGFGa1wxYOSOF+7NKeAhK9NNeDxrmLRpZqTJqOe2PvW75WQcJuL4N0YjQiM1WY
	 2dEKTZdmJeOA5+QyniSjav5KymBjoYylZJPwyjlcJPtSrGa/n1hzUxJrMRCh1XQ7d+xoP
	 q4bOr4mgKUcWEjF3vNiI/B7+3SNdS7SpmpX4tezEg0KFIzIlKtBwHqzGMMzxblXrS1COB
	 kA9cGx7Ui5uRDmsJm56Jpnp/eUU9frsV4WwKhe/65nco5C5ZMojrMPzi/4UlYMmOxQCDq
	 McXmQfoiE7PriVuty+KtHl++Hpv6kjj8lzcLls+pXtqLWhpCCdeyxY5JoCr+wMWr8hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEtIFKM2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589F3606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEtIFKM2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF1D1F00936;
	Tue,  8 Dec 2026 10:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726315;
	bh=FN/Dp9Zq2NbmcaJmSJn1g+WeHX1akCohqMTH9vaLyn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kEtIFKM2J8M8NELfwx7BFhSAUB6BArxmLvWb8TH2SsQZWDpbLfg+ZEJ0KajDEhWmG
	 x0uHnAH4KejBB/B9XEAYfhvU8rx3vSQ8LUkSMxZ+n1/jMxU1P3rC+QMJ+3Z8dR3dBI
	 GB4StrYCI1tX7be7Akp38v/9e7Lf0ERAtDUymUy6NmqK4pUqXjF6Vl6VNtx8vXU91T
	 KsgVcj48+yjSmb9/ZeGQYbq6DM6CSLK2UI5aNl0UpF9G3o2Atx92IshN0v5F5lTM2j
	 rRj9wBYBKN1XmjR736d4ECWXPvq/+B043vbOCGUOU/UOmj1+iX572MPyH1nEnvwdE/
	 c/owTi2ErcqEA==
Message-ID: <sashiko-outbox-256210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:38:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: purwa: inherited 300 MHz CSIPHY OPP
  mismatches camcc
--

commit 86cd75cd705454b52ae95e7530ea83c18b0fa89d
Author: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

arm64: dts: qcom: purwa: Add camss node

This commit configures the camera subsystem node for X1P42100 (Purwa) by
overriding camss from hamoa.dtsi and deleting the unused csiphy1, csiphy2,
and port nodes.

> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qc=
om/purwa.dtsi
> index 4348dd3d1dc59..1f37512cef5ce 100644
> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi

[ ... ]

> @@ -19,6 +22,8 @@
>  /delete-node/ &cpu_pd9;
>  /delete-node/ &cpu_pd10;
>  /delete-node/ &cpu_pd11;
> +/delete-node/ &csiphy1;
> +/delete-node/ &csiphy2;
>  /delete-node/ &gpu_opp_table;
>  /delete-node/ &gpu_speed_bin;
>  /delete-node/ &iris_opp_table;

[Severity: Medium]
Should csiphy0 and csiphy4 drop the inherited 300 MHz OPP from
csiphy_mxc_opp_table and csiphy_mxa_opp_table on X1P42100?

Both tables in hamoa.dtsi include opp-300000000 with
rpmhpd_opp_low_svs_d1, but drivers/clk/qcom/camcc-x1p42100.c has no
300 MHz step in ftbl_cam_cc_cphy_rx_clk_src (only 19.2, 400, and 480 MHz)
or ftbl_cam_cc_csi0phytimer_clk_src (19.2 and 400 MHz).

When a sensor with a link frequency of 1.2 GHz or less streams on csiphy0
or csiphy4, phy_qcom_mipi_csi2_set_clock_rates() picks opp-300000000 and
votes rpmhpd_opp_low_svs_d1 via dev_pm_genpd_set_performance_state().

dev_pm_opp_set_rate() then rounds the clock up to 400 MHz, while the
power-domain votes stay at rpmhpd_opp_low_svs_d1 instead of
rpmhpd_opp_low_svs because the PHY attaches power domains without
PD_FLAG_REQUIRED_OPP.

Deleting opp-300000000 from csiphy_mxc_opp_table and csiphy_mxa_opp_table
(or replacing them with X1P42100-specific tables like gpu_opp_table)
would keep the power-domain votes aligned with the actual clock rates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-hamoa_evk-=
v4-0-dd77cb623734@oss.qualcomm.com?part=3D7
