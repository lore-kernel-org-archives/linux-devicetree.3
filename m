Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342239;
	b=EI6cMUIpU6W6BB5z6X57dQNO9BFA3uryn7yY5GnEnfQPRWqoQaGdNze/suuKS2OWZ8fA
	 dVCn+QSu7PBqhRxYYsMqtHWVt7CDkvp7/mU+ooGp40fifDIxPN0dRtkwAhJO+sXAQ555E
	 G1O69xxkzpo9G3vnc8Tstme3lcZfIYxKf+KjPuTq32m5bSBkuBVU6Rt3vQy8coFv2hsg1
	 efahQvPfH3b/knyU+a+OhC1eOGqxotzHO1nanr6Yq6r6d20pGAq31wV0LFHtzNuewH+XA
	 G2PDqYpp3NuA8P71cGHY76Ou1WLQmqkrifQB2f9se2scbADwmDbk8iStWHQ0o7f01jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AVWyF1fy6zl/b6zEP8qwyIR59KEtUDoV1w4GnhjM5uA=;
	b=IUZ82VFDhzfN4MvIdUbqaOQka1zRlm7ZTTYRyW3MxdqJKImeL9vs7cgNFDD3nYbqJsqU
	 MYI5Xl9chPgOEiwwWMkJPWnFESrCgreppwVwS0t0Dv89YMPdSsTjbMT0gLNY0iVlS9sgn
	 M0m+1RvjUwV2M1zPX7HzZCsqU5YjNliwA75RVaFeS4CUpBOnaGa1qYMU/IjXaG2CX9Aby
	 X8Fokyu4K5o31ZhfbcZgiyaM9yJ+8ecbKs26uw1TRyT7+Jj6uAUNK9k6++oWvArEYjNQx
	 +kvhOmfmzjwizmXKKMrp1jvWKckI2/hkGskwRGGjl7HExFfPaLM//vL1r/eZV/Qw24Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXP5XYaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC013606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXP5XYaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9709C1F00936;
	Tue, 15 Dec 2026 13:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342238;
	bh=AVWyF1fy6zl/b6zEP8qwyIR59KEtUDoV1w4GnhjM5uA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AXP5XYaShAAKmkQoh6CHUgz+Uf6AlmCRBKbl6JC0r3IOdLRvpAlpCtfXkfojjhufo
	 DWUHytnRqVhdAeXSNY15vrMk6Isuuf3QM5ZF5NRUbwcconPyzsEErLLTK+0E9nLF5A
	 S3bcnTnPFEC1R6fXE9DNFEdkjZ2jcledPCOExhQUtMLPQnthzOVmKuefWEqV1iJUrr
	 u0fI0JDchlqSOGZFi8wWDvDBd1qJf6q6z4W9h8nisiT1NWj+FEc/zSjBgjSSg4BPnB
	 a/a7B+dJd/Povfd3vWcFrXXcIIGKAf5RXTjpZjuln2Aj+ipDh31vJHpHIQkNrG2Huc
	 eh2CAOYsG1juA==
Message-ID: <sashiko-outbox-270707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/23] media: mali-c720: Add full-resolution output
 subdevice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-10-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-10-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:43:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: mali-c720: mali_c720_fr_pipe_disable_streams() stops
  active upstream
- [Medium] media: mali-c720: unsynced ctx writes in
  mali_c720_fr_pipe_enable_streams()
- [Medium] media: mali-c720: racy streaming checks in fr_pipe
  set_crop()/set_compose()
--

commit aa165cea607c47974fa387c66a284cad2d48ae5d
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add full-resolution output subdevice

This commit adds the full-resolution output 0 (FR0) subdevice with RGB and
YUV source pads, shared scaling and cropping via selection rectangles, and
default scaler and output formatter settings.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-fr-pipe.c b/d=
rivers/media/platform/arm/mali-c720/mali-c720-fr-pipe.c
> new file mode 100644
> index 0000000000000..50935bf69a9d0
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-fr-pipe.c

[ ... ]

> +static int mali_c720_fr_pipe_set_crop(struct v4l2_subdev *sd,
> +				      struct v4l2_subdev_state *state,
> +				      struct v4l2_subdev_selection *sel)
> +{
[ ... ]
> +	/* Streaming fixes the output size, but crop offsets may still change. =
*/
> +	if (sel->which =3D=3D V4L2_SUBDEV_FORMAT_ACTIVE &&
> +	    media_entity_is_streaming(&sd->entity)) {
> +		v4l2_rect_set_size_to(&adjusted_size, crop);
> +	} else {
[ ... ]
> +	if (sel->which =3D=3D V4L2_SUBDEV_FORMAT_TRY ||
> +	    !media_entity_is_streaming(&sd->entity)) {
> +		src_fmt =3D v4l2_subdev_state_get_format(state, MALI_C720_FR_PIPE_PAD_=
SOURCE_RGB);
> +		src_fmt->width =3D crop->width;
> +		src_fmt->height =3D crop->height;
> +
> +		src_fmt =3D v4l2_subdev_state_get_format(state, MALI_C720_FR_PIPE_PAD_=
SOURCE_YUV);
> +		src_fmt->width =3D crop->width;
> +		src_fmt->height =3D crop->height;
> +	}
> +
> +	if (sel->which =3D=3D V4L2_SUBDEV_FORMAT_ACTIVE &&
> +	    v4l2_subdev_is_streaming(sd))
> +		mali_c720_fr_pipe_update_resizer_config(pipe, state);

[Severity: Medium]
Can concurrent pipeline start or stop race with these repeated
media_entity_is_streaming() checks and leave the crop rectangle and source
pad formats out of sync?

subdev_do_ioctl_lock() holds sd->active_state->lock but not
mdev->graph_mutex, while __media_pipeline_start() and
__media_pipeline_stop() update pad->pipe under mdev->graph_mutex:

CPU0                                 CPU1
mali_c720_fr_pipe_set_crop()         __media_pipeline_start()
  /* holds sd->active_state->lock */   /* holds mdev->graph_mutex */
  media_entity_is_streaming() -> 0
  /* resizes crop */
                                       pad->pipe =3D pipe
  media_entity_is_streaming() -> 1
  /* skips src_fmt update */  <-- crop and src_fmt diverge

mali_c720_fr_pipe_set_compose() has the same issue across its three
media_entity_is_streaming() checks: a concurrent start or stop can leave
src_fmt holding compose dimensions while crop stays at a smaller size, or
resize crop without updating src_fmt.

Using v4l2_subdev_is_streaming(sd) consistently instead of
media_entity_is_streaming(&sd->entity) would keep the streaming state
serialized under sd->active_state->lock.

[ ... ]

> +static int mali_c720_fr_pipe_enable_streams(struct v4l2_subdev *sd,
> +					    struct v4l2_subdev_state *state, u32 pad,
> +					    u64 streams_mask)
> +{
[ ... ]
> +	src_sd =3D media_entity_to_v4l2_subdev(remote_src->entity);
> +	mali_c720_ctx_group_write(ctx, mali_c720->top_base,
> +				  &pipeline->fr0_hv_cv_mux_sel,
> +				  ISP_TOP_FR0_HV_CV_MUX_SEL_HV);
> +
> +	/* Enable the upstream subdevice unless another output already enabled =
it. */
> +	ret =3D v4l2_subdev_enable_streams(src_sd, remote_src->index, BIT(0));
> +	if (ret && ret !=3D -EALREADY)
> +		return ret;
> +
> +	pipe->remote_src =3D remote_src;
> +
> +	mali_c720_fr_pipe_update_resizer_config(pipe, state);
> +	if (pad =3D=3D MALI_C720_FR_PIPE_PAD_SOURCE_YUV)
> +		mali_c720_fr_pipe_program_output_formatter(pipe);

[Severity: Medium]
Do these direct writes to ctx->regs.base race with the hardware CDMA engine
when the YUV output is started while the RGB output is already streaming?

Unlike scaler and crop updates, which are staged under pipe->resizer_lock
and applied before CDMA runs, mali_c720_fr_pipe_enable_streams() writes
fr0_hv_cv_mux_sel and the 16 output formatter registers directly to the
live context buffer via mali_c720_ctx_group_write().  If a frame start
occurs mid-update, CDMA can load a partially applied RGB-to-YUV conversion
matrix and corrupt output frames.

[ ... ]

> +static int mali_c720_fr_pipe_disable_streams(struct v4l2_subdev *sd,
> +					     struct v4l2_subdev_state *state, u32 pad,
> +					     u64 streams_mask)
> +{
> +	struct mali_c720_subdev *mdev =3D v4l2_sd_to_mali_c720_sd(sd);
> +	struct mali_c720_fr_pipe *pipe =3D
> +		mali_c720_sd_to_sd(mdev, struct mali_c720_fr_pipe);
> +	struct v4l2_subdev *src_sd;
> +
> +	if (pipe->remote_src) {
> +		src_sd =3D media_entity_to_v4l2_subdev(pipe->remote_src->entity);
> +		v4l2_subdev_disable_streams(src_sd, pipe->remote_src->index,
> +					    BIT(0));
> +	}
> +	pipe->remote_src =3D NULL;
> +
> +	guard(spinlock)(&pipe->resizer_lock);
> +	pipe->enabled_crops &=3D ~BIT(pad);
> +
> +	return 0;
> +}

[Severity: Medium]
Does this disable the shared upstream stream while the other FR0 source pad
is still active?

Both RGB and YUV source pads share a single upstream stream, and
mali_c720_fr_pipe_enable_streams() ignores -EALREADY when enabling the
second output.  Because v4l2_subdev_disable_streams() is not reference
counted across downstream pads, stopping one output while the other is
running tears down the upstream stream immediately and clears
pipe->remote_src.

Should pipe->enabled_crops be updated first and v4l2_subdev_disable_streams=
()
called only when no source pads remain enabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D10
