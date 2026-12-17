Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537379;
	b=hJ5zxAHF8AVcz6S0ixClol2T2Eq5T/pwoPMvqiOMWQX8EDKqK4dNy2E2cdJjKqKCTbpR
	 hyQnN0VuMUNwEdGfsNY8Kfy+AexgU0Z2iwQOhlk2KoMkVdxvVG8QcvaqxG/m+E8pcxYs3
	 Ii1WGsydGFMokiN3yPxbnTxsEmq4ROpIKVD1/eYdtB0HXkmHgh9i/UEUWUOqAXP5EPNLw
	 G9LQnHLVaFhDW5UGhfXQYbsALNwu+wZOyqpER5erj95L7Gpa8FzuozVtx/vbXh5E3iq3D
	 +bsz/sYy93Ttwk1n+GHq04u+8A/gQOVKfA78q/VQqexEWENll9EWKJkuWVy+IaUl6JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uxHTFwP/yti78wYn0sfV0wExce2ccZVi0yyUCFFBk+s=;
	b=lWBy0PUm4qMpTMu9Kq/vO+Kg6voImo+fWzBD6sLUwJtWT+wpWpK5fsHHOuTqprKMEkzy
	 a+ffkJSEzQGF9JO28hrd8iqfsJtWo0pI2qyaYC5LchyW/v95I0SFIB+bZIisoFZ6w5Pxo
	 vrHzJVP2WLnRLxTHwFIZmhxufr+Ng7mw2S9GctQF6fsFCqwPs9rfSpChYkK6L8r3rzgxb
	 F8ZfRP1Ue22dALQvLEgTtQJDkDuExq0B+Z47l/A4MAneYaZS2E7dJ8rJlENexlcUKooPV
	 sMsQimAFAbfM67793iTBKru0+4szBuCLqjprzDa4KGnNaTqafKqPFmww87E3DXuYBvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW6yRoAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE4A606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW6yRoAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A61F21F008B4;
	Thu, 17 Dec 2026 19:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537378;
	bh=uxHTFwP/yti78wYn0sfV0wExce2ccZVi0yyUCFFBk+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cW6yRoAqgkvk1z96Gvm/NB8O+2okqHvP46K4O21fGQPZ4H3ETljIwYrtKss/UNxU8
	 +pDAXDh+DagNnaKNksvpehNs/LEagtw2hFUYDbNN3tDLdAei3SZ1IT83SSpFuX+kOX
	 DfzVcQsr8oSgyLU+d9yqLLYO8OoAKL+OJniLs74+b1Wmzl14NXYb/UVPkFC8SJ/NdE
	 XqZ0+kBMCA/bJeD4MpIt5f28wQya4+B0UdJITIvSwNhF3Rz1bUuPH/b0legMZUpPPE
	 o8Q7q97jdPJkGkO6T//YiZ6kb03oUBlrE/9AA9pSspe09EtVCWEXMwbuqVVKSY2Ptx
	 9kHCA1ZW0LvGA==
Message-ID: <sashiko-outbox-276094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 27/36] media: qcom: av1e: Add crop and frame rate
 setting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-28-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-28-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:56:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: qcom: av1e: missing release-acquire on core->state in
  av1e_core_init()
- [Medium] media: qcom: av1e: crop height in av1e_s_selection() can
  exceed max_h
- [Low] media: qcom: av1e: av1e_s_parm() leaves outputmode and
  writebuffers uncleared
- [Low] media: qcom: av1e: av1e_s_parm() misses Q16 saturation clamp in
  timeperframe
--

commit 6e1abe651df0c6229b5596544e3b0fa79b4abc43
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Add crop and frame rate setting

This commit adds VIDIOC_G/S_SELECTION support on the output queue for the
encoder crop rectangle and VIDIOC_G/S_PARM support for configuring and
updating the frame rate.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> index 551cd35a989fb..c52ed57742922 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
> @@ -1466,6 +1466,126 @@ static int av1e_s_fmt_vid_cap(struct file *filp, =
void *fh, struct v4l2_format *f

[ ... ]

> +static int av1e_s_selection(struct file *filp, void *fh, struct v4l2_sel=
ection *s)
> +{
> +	struct av1e_inst *inst =3D av1e_file_to_inst(filp);
> +	u32 min_w, max_w, min_h, max_h;
> +	int ret =3D 0;
> +
> +	if (s->type !=3D V4L2_BUF_TYPE_VIDEO_OUTPUT || s->target !=3D V4L2_SEL_=
TGT_CROP)
> +		return -EINVAL;
> +
> +	av1e_dim_limits(inst->core, &min_w, &max_w, &min_h, &max_h);

[ ... ]

> +	/* Clamp first, ALIGN() of a huge size wraps. The input size is even */
> +	s->r.width =3D ALIGN(clamp(s->r.width, min(min_w, inst->in_width), inst=
->in_width), 2);
> +	s->r.height =3D ALIGN(clamp(s->r.height, min(min_h, inst->in_height), i=
nst->in_height), 2);
> +	inst->crop =3D s->r;
> +	inst->fmt_dst.width =3D s->r.width;
> +	inst->fmt_dst.height =3D s->r.height;

[Severity: Medium]
Can s->r.height exceed max_h here?

av1e_calc_buffer_reqs() aligns the Y scanline height up to 64 and
av1e_calc_fmt() stores that value in src->height (copied to inst->in_height=
),
so for a non-64-aligned firmware max_height such as 2160, inst->in_height
becomes 2176.  Passing that height (for example from V4L2_SEL_TGT_CROP_BOUN=
DS)
to VIDIOC_S_SELECTION lets inst->crop.height exceed max_h, which is sent to
the firmware in HFI_PROP_BITSTREAM_RESOLUTION at VIDIOC_STREAMON and can
cause session start failure.

Clamping the upper bounds to min(inst->in_width, max_w) and
min(inst->in_height, max_h) keeps the crop within firmware capability limit=
s.

[ ... ]

> +static int av1e_s_parm(struct file *filp, void *fh, struct v4l2_streampa=
rm *a)
> +{
> +	struct av1e_inst *inst =3D av1e_file_to_inst(filp);
> +	struct v4l2_fract *tpf =3D &a->parm.output.timeperframe;
> +	u32 max_q16 =3D inst->core->caps.max_frame_rate;

[Severity: Medium]
Can this lockless read of inst->core->caps observe stale zeroed capabilities
on arm64?

av1e_core_init() publishes core->state with a plain store and checks it on
the fast path with READ_ONCE() rather than an smp_store_release() /
smp_load_acquire() pair:

CPU0                              CPU1
av1e_open()
  av1e_core_init()
    av1e_core_hwl_start()
      /* writes core->caps */
    core->state =3D AV1E_CORE_INIT;
                                  av1e_open()
                                    av1e_core_init()
                                      READ_ONCE(core->state) =3D=3D AV1E_CO=
RE_INIT
                                  av1e_s_parm()
                                    inst->core->caps.max_frame_rate
                                      <-- may read 0 before caps are visible

Without release-acquire ordering, CPU1 can observe AV1E_CORE_INIT before the
writes to core->caps and core->boot_id become visible, leaving the racing
instance with zeroed capability limits.  At this commit, the plain stores to
core->state in av1e_core_init() and av1e_core_deinit() also race with
READ_ONCE(core->state); commit "media: qcom: av1e: Recover from firmware
exceptions" later in the series switches those stores to
WRITE_ONCE()/cmpxchg(), but still leaves out the release-acquire ordering.

[ ... ]

> +	/* Report back the rate the FW gets, 1 fps up to the FW limit */
> +	q16 =3D av1e_fps_q16(tpf);
> +	if (q16 < 1 << 16) {
> +		tpf->numerator =3D 1;
> +		tpf->denominator =3D 1;
> +		q16 =3D 1 << 16;
> +	} else if (max_q16 && q16 > max_q16) {
> +		tpf->numerator =3D 1 << 16;
> +		tpf->denominator =3D max_q16;
> +		q16 =3D max_q16;
> +	}

[Severity: Low]
Does av1e_s_parm() report back an unclamped timeperframe when max_q16 is 0
and the requested rate saturates Q16.16?

If the firmware reports caps->max_frame_rate as 0 and userspace requests a
rate of 65536 fps or higher (for example 1/100000), av1e_fps_q16() saturates
q16 to U32_MAX, but neither branch updates tpf.  inst->timeperframe and the
returned struct then keep the unclamped fraction even though the firmware
receives U32_MAX in HFI_PROP_FRAME_RATE.

> +
> +	mutex_lock(&inst->lock);
> +	inst->timeperframe =3D *tpf;
> +	a->parm.output.capability =3D V4L2_CAP_TIMEPERFRAME;

[Severity: Low]
Should av1e_s_parm() zero a->parm (or clear outputmode and writebuffers)
before populating capability and timeperframe?

Unlike VIDIOC_G_PARM, v4l_s_parm() preserves V4L2_MODE_HIGHQUALITY in
a->parm.output.outputmode and leaves a->parm.output.writebuffers untouched.
Because this driver does not support V4L2_MODE_HIGHQUALITY or
V4L2_CAP_READWRITE, those values are echoed back as accepted, contradicting
av1e_g_parm() and failing v4l2-compliance.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D27
