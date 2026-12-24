Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099152;
	b=NmF3SGUNs6RuzM5vBzA4PiF6afdxJlfdoCjdrp5+lNCNuZ+iJC76lxHStQ+R4SB3vGi/
	 aMaKBAzl9hwQYP28FK9+IARijpwZNIiEMML2qalpeI5i4BicN+Dot4TK3t/oSXnMPeCG2
	 2ch+nvABPC5gJgZKnz0nAKWpzl8rRwZJhLrGlDBn59nMuQhkLGNnVFWLfnaPAgQpFjY+V
	 AA7x5WIDQJ+IIAYqCC92GOHXoHd39ZDUTvkTgwUC6YDrZv/f/4e4/dTVcP2Y2iYJe2ymO
	 bFnkP3to3EK6e4OijjltzBypvi20X4glyJB7js5aGoYo6uVbdf9bbNFmbHJoHKw3yFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Jq0i4E0ppNdgoutAVp+K79w1Vmb5QM0SdY50wzbt4c=;
	b=BL0jwx6YH1MpoaYnIP5f3G/B4Ja1vPNjiKQRITZIn41TmncC+P6+oB8g07wvG86JMFHz
	 9aORD4tqZ8dA6xT4B4Yr6Fz/0V11/qBvOX0zys2pAcKgwo2h77D8OupoIbGn9zRpBF6pg
	 VRcnYqNcheJu+5dOT3rEbWrUr1F52nTsKtpipDYdejuLPPwozpyTnRn5rEpAShAYU8IvP
	 dAqdIsDbjYqiwGvj9Y51ZYZh3bXsKyRNf1QMyHrmwtXDSf5//UPMF/FtN65amRDqVQZul
	 ShBVMhaExgJ5Y0LfqJGwcWr5Ir6ga5PcaTw/YxUPZdNlcl9kv75iVxLQakHfYulg40A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcRoKaRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D85606A31A;
	Thu, 24 Dec 2026 07:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcRoKaRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F8101F000D9;
	Thu, 24 Dec 2026 07:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099151;
	bh=0Jq0i4E0ppNdgoutAVp+K79w1Vmb5QM0SdY50wzbt4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AcRoKaRhDUuNAR8XygXN28JSaC/KlNb9acM3W/4Q5ZNu/Xd9a9wNWwzMqHR+0462p
	 H2nW4WPAQNfbuf0S9CLIeMhvNcDORTdnC6MYuhvqF1xY/SB7eDDAd9i4wDks9NcaUv
	 7IcKyYYPB+CZYs60JVzVgRQcqmSFXed74vF00xV5fqfAkgcnP0mVDknhfAlIvpHwLG
	 MXOD+EsW3rDI3Aj3KJQeVEcc6Jeyc9L4K4UdSqQu/LpaD+QFkYMZ4xaecDNgD/suz2
	 0ANVDBpYKnHhjlsFi+cy6MFNhRcJ0sovBRkuCxtf/lzLMdX4FWBYvwWKSbZns9tk0n
	 Q12qUrhClYCBw==
Message-ID: <sashiko-outbox-287041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] media: venus: add MSM8937 resources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-b4-msm8937-venus-v3-4-9e01cb0176b4@proton.me>
References: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
 <20261224-b4-msm8937-venus-v3-4-9e01cb0176b4@proton.me>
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
Date: Thu, 24 Dec 2026 07:59:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: venus: core_power_v1() fails on MSM8937 HW_CTRL
  venus_core0_gdsc
--

commit 3ba01e7206df34ebb14b7804c479a3a0af64b7f7
Author: Devon Openheim <devopenm@proton.me>

media: venus: add MSM8937 resources

This commit adds the MSM8937 frequency, bandwidth, and resource tables to
the Venus driver and registers the qcom,msm8937-venus compatible in
venus_dt_match[].

> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/pla=
tform/qcom/venus/core.c
> index ad10d9746d1da..ac27ff209c501 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -753,6 +753,73 @@ static const struct venus_resources msm8916_res =3D {

[ ... ]

> +static const struct venus_resources msm8937_res =3D {

[ ... ]

> +	.vcodec_clks =3D { "vcodec0_core" },
> +	.vcodec_clks_num =3D 1,
> +	.vcodec_pmdomains =3D (const char *[]) { "venus", "vcodec0" },
> +	.vcodec_pmdomains_num =3D 2,
> +	.opp_pmdomain =3D (const char *[]) { "cx" },
> +	.opp_pmdomain_num =3D 1,
> +	.max_load =3D 352800, /* 1080p@30 + 720p@30 */
> +	.hfi_version =3D HFI_VERSION_3XX,

[Severity: High]
Does core_power_v1() fail during probe and runtime resume on MSM8937 with
the current venus_core0_gdsc flags?

With HFI_VERSION_3XX, core_power_v1() enables vcodec_pmdomains first, then
vcodec_clks, and only hands the domain to hardware afterward via
vcodec_domains_set_hw().  However, venus_core0_gdsc in
drivers/clk/qcom/gcc-msm8917.c sets HW_CTRL instead of HW_CTRL_TRIGGER.

Because of HW_CTRL, gdsc_enable() immediately puts venus_core0_gdsc into
hardware-controlled collapse during vcodec_domains_enable(), before the
Venus firmware has booted.  When vcodec_clks_enable() then enables
gcc_venus0_core0_vcodec0_clk, clk_branch_wait() warns and returns -EBUSY.

In addition, gdsc_init() only sets set_hwmode_dev for HW_CTRL_TRIGGER
GDSCs, so vcodec_domains_set_hw() gets -EOPNOTSUPP and silently does
nothing on both power on and power off.  Switching venus_core0_gdsc in
gcc-msm8917.c from HW_CTRL to HW_CTRL_TRIGGER first should fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-msm8937=
-venus-v3-0-9e01cb0176b4@proton.me?part=3D4
