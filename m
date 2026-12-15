Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342710;
	b=f2zWsKRQzhDXvYxAhKNckQ3+8UB7syZEQqNb8mvYoRi+zo3RKKHXvHfiCyPEl4IcNL+3
	 c64rwIiWv51DnR5w+AjnXJkhzgOkC/FjQOXa0aVHR2bNUW9Uz+fcTb4wiVBFK7r8Hw7rI
	 01Y+wBJrZxAu5LibBgGU1Vc3uCFkfUuphi+fbGZFNSoSb0DPBFr6TPWjsZDsZKQGaGBXU
	 89kdshV1I0kXcYGYCGWODaDcpYZCb5u6CyCFzNdR0+Y+VcWLZMpuJlVS0Tn8BGU2e70Rl
	 JotBaKjnahXJ3rzQ7238UpRLisrRsh/yzz/SutAWSlOVoMYY1PS4BI2GrD0HS45TFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6JhZi+sEMaHl8tcq+Qp+FFcqSor0fXDJfCj+vss9Ddc=;
	b=lXx1rzHulfOw4VW4wENTjeoe4XiVGWjghDeJjIt8JYQ9/VJqfITYSNARtCu5IhbOkO8Z
	 b5mb9N/AMdQEWDFzPhNfJlouMnDBt5kczUzv3XEOCLhVmRG/AJUC6CrBTWeeLbDPM8bBf
	 +8JG4x4RrcamclTxVMKCKuFLSm9qePsCXu9/XDtuU9faOORjb3Qg2SNAOgd3tkLg0sBnK
	 xWzhEk09TBURvQBW4bFhDIevVvYQ6mqbasSWAG6szsemgr9y8utiBB2Sd5tXiTkd+PsbR
	 3WIhMq4wg/08QKYN3AwrsWQ0cM2T/d+5MPquBMKg9x0BeI2nuKxaxqUgt1rXeHF92lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4rLkiNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1892D606A32F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4rLkiNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D611F00936;
	Tue, 15 Dec 2026 13:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342710;
	bh=6JhZi+sEMaHl8tcq+Qp+FFcqSor0fXDJfCj+vss9Ddc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4rLkiNUDl8/pAuPzZoScq9Hdk00S5X1ivLrnd9kdUCfjgVrfeo7mNPvCCcc8s4vK
	 Hw/yoL7E5JH9QjuwEqGUmS8GJsc5OkbXcRpaATuLDmzCwgxSVfrUtX2YePgmO7mLan
	 69+0vEfuyeoSRGF9Cw1sivWO+GX2EqCWocFvno95xKTZ/lrwDd++rwgmMNGfBHsWqg
	 RPZte2Vyl5HgUVo2l40rUrY+M2wMb+80a3jagcYHrCqjoQhLD/P52bVw9igAClEY9u
	 oSGOjq3StWR0XWm2jPsVhpAIcIhivQSsCYIA8s2LTxkF7zQdj1Bmr9Ea0OhQPgL0Lh
	 UrV3GBu8gN1pA==
Message-ID: <sashiko-outbox-270726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/23] media: mali-c720: Add ISP and human vision
 subdevices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-9-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-9-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:51:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: mali-c720: unlocked media_entity_is_streaming() race
  in set_fmt()
- [Low] media: mali-c720: alignment mismatch in
  mali_c720_vision_pipe_set_fmt()
--

commit 52c6d03f34ae58218e1dc8f7d14b686321842662
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add ISP and human vision subdevices

This commit adds the ISP and human vision (HV) pipeline V4L2 subdevices
for the Mali-C720 driver and queues frame-start (SOF) events from the
input frame-start interrupt handler.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-isp.c b/drive=
rs/media/platform/arm/mali-c720/mali-c720-isp.c
> new file mode 100644
> index 0000000000000..b84a747ec261e
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-isp.c

[ ... ]

> +static int mali_c720_isp_set_fmt(struct v4l2_subdev *sd,
> +				 const struct v4l2_subdev_client_info *ci,
> +				 struct v4l2_subdev_state *state,
> +				 struct v4l2_subdev_format *format)
> +{
> +	struct v4l2_mbus_framefmt *fmt =3D &format->format;
> +	struct v4l2_mbus_framefmt *src_fmt, *sink_fmt;
> +	const struct mali_c720_mbus_format_info *cfg;
> +	struct mali_c720_mbus_format_match match;
> +
> +	if (format->which =3D=3D V4L2_SUBDEV_FORMAT_ACTIVE &&
> +	    media_entity_is_streaming(&sd->entity))
> +		return -EBUSY;

[Severity: Medium]
Can media_entity_is_streaming() race with __media_pipeline_start() here,
allowing active formats to change after link validation?

VIDIOC_SUBDEV_S_FMT only holds sd->active_state->lock and does not take
mdev->graph_mutex, so reading pad->pipe in media_entity_is_streaming() is
an unlocked data race.  Because __media_pipeline_start() runs
v4l2_subdev_link_validate() (which releases the subdev state locks) before
assigning pad->pipe, a concurrent set_fmt() can slip in between:

CPU0                              CPU1
__media_pipeline_start()
  /* holds graph_mutex */
  v4l2_subdev_link_validate()
    /* locks & unlocks state */
                                  subdev_do_ioctl_lock()
                                    v4l2_subdev_lock_state()
                                    mali_c720_isp_set_fmt()
                                      media_entity_is_streaming()
                                      /* pad->pipe still NULL */
                                      /* mutates active fmt */ <-- race
  pad->pipe =3D pipe
  ...
  mali_c720_isp_start()
    /* programs mutated fmt */

mali_c720_isp_start() then programs the mutated width, height, and
rggb_start into hardware via mali_c720_ctx_mgr_configure_context() without
re-validating against the input or capture buffers.
mali_c720_vision_pipe_set_fmt() has the same unlocked
media_entity_is_streaming() check.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-vision-pipe.c=
 b/drivers/media/platform/arm/mali-c720/mali-c720-vision-pipe.c
> new file mode 100644
> index 0000000000000..1a0ff0486dca1
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-vision-pipe.c

[ ... ]

> +static int mali_c720_vision_pipe_set_fmt(struct v4l2_subdev *sd,
> +					 const struct v4l2_subdev_client_info *ci,
> +					 struct v4l2_subdev_state *state,
> +					 struct v4l2_subdev_format *format)
> +{

[ ... ]

> +	sink_fmt->width =3D fmt->width;
> +	sink_fmt->height =3D fmt->height;
> +	v4l_bound_align_image(&sink_fmt->width, MALI_C720_MIN_INPUT_WIDTH,
> +			      MALI_C720_MAX_WIDTH, 1,
> +			      &sink_fmt->height, MALI_C720_MIN_INPUT_HEIGHT,
> +			      MALI_C720_MAX_HEIGHT, 1, 0);

[Severity: Low]
Should walign and halign here be 2 (4-pixel alignment) instead of 1
(2-pixel alignment) to match the upstream ISP subdevice?

Both mali_c720_input_set_fmt() and mali_c720_isp_set_fmt() pass 2 to
v4l_bound_align_image(), and mali_c720_isp_set_fmt() propagates those
4-aligned dimensions directly to MALI_C720_ISP_PAD_SOURCE_HV.  With
alignment 1 here, setting a 2-aligned non-4-aligned size (such as
1922x1082) on the HV pipe sink pad succeeds in set_fmt() but then fails
link validation with -EPIPE at stream-on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D9
