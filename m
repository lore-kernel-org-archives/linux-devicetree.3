Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025232;
	b=Mq6dzNDBa6PUlLbXbXYXsjezb2LH7zevkebAAG6u3AxONwJrdSpFTBaX0C1IaD/C2hb5
	 LgbUiIeNZ7QEujDu0g6KocGTgIDbsRxTaXRXS2qbfXsH/lNTz+vHYSrdzKzH6v4heLWKW
	 7NQvKTAtx305y1v3QhlNUv25cmypuSFgEL8WM6GElX4bSRpc07jRlxVGz0H2bLrf3SS/M
	 /bySWUhZ9xnUkF6vtKzb+bgsMvJdDRtiRSvku2R4UsJjUbcvkgZ/YiIZ3/V4bL6JhYLM4
	 jdZZ5elSq6GNqsQUBaHn97u8/KCorIC2EZtnCRm+bPj4lBuCescqIYuwpm0GWgBo8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rDKQSzcd0l7XmQv1x2lba+csX3uX+PQhDwXfKIkqDrA=;
	b=WLgFrRKxDW5lkNtDjeKExALzdWRWnKhZiIad21VGa3xh8zV2KDW4vDbjydlpvESv+cYb
	 cL1sAVO8eSyoK4uSj+mzuy6Vpv59e8e0LG3KXOoegsARxmbxkOWEidFHQsMF7keykfGvg
	 8TPjhLq7GWqBGroJeTnHmeqyzjq2vyMZ2JfA6cM1bY8yzEduOwTlfqkzBt7GzZkidXRjQ
	 neRN5NJwXFQ5hqprr2+FK8oEaT0TDTSEsZgRwbugKCukn9S/7XL/qTDbWMoj8FQgqJqH8
	 Ho54aebOoi4xv9jKyl4Lk4BCG75VyuZgfQgW7HNmaUUJxvVSX1J7cOc30NAsGU9xkbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBOZfNar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F721606A31A;
	Wed, 23 Dec 2026 11:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBOZfNar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7381F000D9;
	Wed, 23 Dec 2026 11:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025232;
	bh=rDKQSzcd0l7XmQv1x2lba+csX3uX+PQhDwXfKIkqDrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZBOZfNarPPvoERAD8EQdPwMtnHmoZMvV5eEbLOPSX7lPYnFlQiiD9ThZBmcFxsODp
	 7+F9FSOT1t3eHihnT3LJfeXCvubmQbcff+Snm4yi9z+5Q+1fuipYU6U3yMSFyTkh0d
	 GWWYjRAoaHqONwVTqAFo/DiWb+Qwf6X3Hv9h76g0ySUHu1CMh78xO500eJOvCzTQ6x
	 3nd77VFhmHHsjmhVQZt+A7sbikvtCx/9WqnzsSaUryjEvMYpr6VFMexUjzzAZytBZc
	 CpGNzWMtNndUWShWp4qncEPnRLfZuW3Vg7cqvRr4xac5uXw3Uu9MNK7nIwGSu6urMh
	 PQs3PxzWjQcNA==
Message-ID: <sashiko-outbox-285981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] media: venus: add MSM8937 resources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
 <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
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
Date: Wed, 23 Dec 2026 11:27:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: venus: core_power_v1() conflicts with MSM8937 HW_CTRL
  venus_core0_gdsc
- [Medium] media: venus: inverted cx OPP vote and clock ordering in
  core_power_v1()
--

commit 0f75f5c6a9dbbced1c2dd8d6d19232fa39ae0092
Author: Devon Openheim <devopenm@proton.me>

media: venus: add MSM8937 resources

This commit adds the frequency, bandwidth, and resource tables for the
MSM8937 Venus video codec and registers the qcom,msm8937-venus
compatible string in venus_dt_match[].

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

[Severity: High]
Does routing vcodec0_core and the vcodec0 power domain through
core_power_v1() fail during venus_probe() on MSM8937?

In drivers/clk/qcom/gcc-msm8917.c, venus_core0_gdsc has HW_CTRL rather
than HW_CTRL_TRIGGER, so gdsc_enable() puts it into hardware collapse
immediately during vcodec_domains_enable().  gdsc_init() also skips
set_hwmode_dev, so vcodec_domains_set_hw() ignores -EOPNOTSUPP.

When core_power_v1() then enables gcc_venus0_core0_vcodec0_clk (which
uses BRANCH_HALT), clk_branch_wait() times out, triggering a kernel
warning and returning -EBUSY.  Either venus_core0_gdsc needs
HW_CTRL_TRIGGER, or msm8937_res should use the v3 vcodec0_clks path.

> +	.opp_pmdomain =3D (const char *[]) { "cx" },
> +	.opp_pmdomain_num =3D 1,
> +	.max_load =3D 352800, /* 1080p@30 + 720p@30 */
> +	.hfi_version =3D HFI_VERSION_3XX,

[Severity: Medium]
Can enabling the cx opp_pmdomain with core_power_v1() run Venus clocks
without a voltage vote on MSM8937?

On power-off, core_power_v1() calls dev_pm_opp_set_rate(core->dev, 0)
before disabling vcodec_clks and core_clks, dropping the cx performance
state vote while the clocks are still running at up to 360 MHz.

On power-on, core_power_v1() never restores an OPP vote and
core_clks_enable() does not lower the rate for HFI_VERSION_3XX, leaving
Venus running at up to 360 MHz with a zero cx vote until load_scale_v1()
runs, which can hang the hardware if no other consumer holds cx up.

core_power_v1() should drop the OPP vote after disabling the clocks on
power-off and restore an OPP rate before enabling them on power-on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-msm8937=
-venus-v2-0-f29e4eb6e7ec@proton.me?part=3D3
