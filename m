Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922725;
	b=z38BwIIxtBmTDRPm+Eq7x+zS2jetaqHCoQRzrzcQ86uuZ/wl9qVpICkc2IWIJzSWo/Ja
	 mUxaRqvK7s9oFOyMTWfQgjb4mANZjeHPEIh3HV/kHbtk8xz4kXuT09ns+PMQt8fZvkP3D
	 XgXe07eKfRGVrGR6thJEX4OgcLDlpBqXAgwmHVUfhn8PB0zlXIkHlgMLa+fZIKC+8PnnW
	 rFNit2YpNEfU/s6r7crctxBIXpTH79qdVtyntAFFmp1UkTCoUnuEdtxycqfhvZ712UWiU
	 WA6xG3e/ropxbGTINF1rbt3ZmeYU8VahvwliWWXLw9dFp/3O4xoG3+wB5KXjAVuIQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VLgYomzNk3XzoLXdVHS7vcub+S8WfN1al+l27ossEHs=;
	b=RFkjk75zzIG8DdIQxyNRsijlpek8VLRGjFPgQ3zGy0Tl60MoXwmNt1avTwVmWGzZr1OY
	 8wSWPnorbLh/4/3zFI6FqKczh5OaZi7FVK7C4KRWuoArolB5kS3QvBXejw2CvjFO+Va2L
	 ccKBQIf8gomlXDTKkK8PHwlAd7R4WSPfNyjMX/yG5os5dWNQ5P40xzunpjx7iUngnIjBB
	 R1gcREGEOstMg28VD896IZ+453OVGZHbndYAMMG91UcmSlJnBHqgjr3DLdswiYEsPwON8
	 DJ7YqTIdRT7P6CWQyy5nsMDjc8OJRQjAehInZ1Oh7PfGTEnjz/MGQ/z04lFZ5fTsXBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvOZGJM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF176606A688;
	Tue, 22 Dec 2026 06:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvOZGJM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12D1C1F000D9;
	Tue, 22 Dec 2026 06:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922725;
	bh=VLgYomzNk3XzoLXdVHS7vcub+S8WfN1al+l27ossEHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jvOZGJM0MYJ1e1joGmwm3iN6hvB1aW9oPj0YINMd3035lQ1CwuPQ2S0ODD0EeJn9U
	 F8msCDl4GZpKs7nyisf4U62powXlQbzwzS9o60aJRYt7Ei7i87RnevoRnkyrAYyIqB
	 SXg643IkjHxNWZr+mUrFqZg9O9zntD35iePdCGuDqWqEqmksMvxtJCfFRblR1bMnMv
	 ngfxImvjJo+AxM2OefA/p1DBOIXDgayUsFQmxkTVCCK8V0ry3O17rsXvBnkLGVzDRe
	 jmubn0q9f++oGAIjlz/+/WcyhCxDEKi5tT8KH1G/F6Dhvi8dygMG/JzOnvexKVNP5o
	 gSiYuonVblIgg==
Message-ID: <sashiko-outbox-283903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] media: venus: add MSM8937 resources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-b4-msm8937-venus-v1-2-269c86b48b28@proton.me>
References: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
 <20261222-b4-msm8937-venus-v1-2-269c86b48b28@proton.me>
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
Date: Tue, 22 Dec 2026 06:58:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] media: venus: msm8937_res ignores DT OPP table and RPMPD
  voltage scaling
- [High] media: venus: core_power_v1() conflicts with MSM8937 HW_CTRL
  venus_core0_gdsc
- [Medium] media: venus: pm_ops_v3 pulses wrapper power control with
  empty vcodec clks
--

commit a05c9eb306bf3752fd94f4e814eb90a41f726ac6
Author: Devon Openheim <devopenm@proton.me>

media: venus: add MSM8937 resources

This commit adds the MSM8937 frequency table, encoder and decoder
bandwidth tables, and venus_resources definition, and registers the
qcom,msm8937-venus compatible in venus_dt_match[].

> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/pla=
tform/qcom/venus/core.c
> index ad10d9746d1da..6d877d1482b48 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -753,6 +753,54 @@ static const struct venus_resources msm8916_res =3D {

[ ... ]

> +static const struct venus_resources msm8937_res =3D {

[ ... ]

> +	.clks =3D { "core", "iface", "bus", },
> +	.clks_num =3D 3,
> +	.vcodec_clks =3D { "vcodec0_core" },
> +	.vcodec_clks_num =3D 1,
> +	.vcodec_pmdomains =3D (const char *[]) { "venus", "vcodec0" },
> +	.vcodec_pmdomains_num =3D 2,
> +	.max_load =3D 352800, /* 1080p@30 + 720p@30 */
> +	.hfi_version =3D HFI_VERSION_3XX,

[Severity: High]
Does msm8937_res leave the MSM8937 operating-points-v2 table and
required-opps VDDCX voltage scaling unused?

HFI_VERSION_3XX selects pm_ops_v3, whose core_get_v1() registers the OPP
clock name with devm_pm_opp_set_clkname() but never calls
devm_pm_opp_of_add_table() or attaches an opp_pmdomain.

With an empty OPP table, dev_pm_opp_set_rate() falls back to clock-only
scaling in drivers/opp/core.c and skips RPMPD performance-state voting.
Scaling vcodec0_clk_src up to 360 MHz without raising VDDCX to the
required corner risks undervolting and hardware lockups during video
workloads.

[Severity: High]
Will enabling vcodec0_core fail during core_power_v1() because
venus_core0_gdsc uses HW_CTRL on MSM8937?

In drivers/clk/qcom/gcc-msm8917.c, venus_core0_gdsc is configured with
HW_CTRL rather than HW_CTRL_TRIGGER.  When vcodec_domains_enable() runs,
gdsc_enable() immediately switches the GDSC into hardware collapse mode,
and dev_pm_genpd_set_hwmode() returns -EOPNOTSUPP.

core_power_v1() then enables the BRANCH_HALT clock
gcc_venus0_core0_vcodec0_clk before Venus is booted.  With the GDSC
collapsed under HW_CTRL, clk_branch_wait() times out polling CBCR_CLK_OFF
with a WARN and -EBUSY, failing probe and runtime resume.

[ ... ]

> +	.dec_nodename =3D "video-decoder",
> +	.enc_nodename =3D "video-encoder",
> +};

[Severity: Medium]
Can vdec_power_v3() and venc_power_v3() pulse wrapper power-control
registers around empty clock lists here?

With HFI_VERSION_3XX, pm_ops_v3 expects subcore clocks in vcodec0_clks and
vcodec1_clks, both of which are empty here.  Every decoder and encoder
runtime PM transition therefore writes 0 then 1 to the vdec and venc
wrapper power-control registers around NULL clock calls.

This leaves vcodec0_core unbracketed in core_power_v1() and writes
WRAPPER_VENC_VCODEC_POWER_CONTROL even though MSM8937 only has a single
vcodec0 core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-msm8937=
-venus-v1-0-269c86b48b28@proton.me?part=3D2
