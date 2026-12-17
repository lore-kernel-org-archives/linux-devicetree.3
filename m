Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537275;
	b=aWv/PiUFu6n3TYlt0EOM84QMHGsmwTmaXpq5lhMT0RCeBqqcAIas+J9NmWNamOWRieU1
	 8D05uRxbetNQjmxolz0pVzf7xX7IPMLWYFnEFrXolr3gQHi/e0PI/qOC+0c1Yz8sroYns
	 85WHishfAos1A42CwnRBZhhAn+PCPHgTgKnGVF85uHdpC1Y+Xb/VK98LRaHWKwRzYIKHJ
	 tajW15pY73fAO4hOLzR3Shy9xBAjXpc+68PWKxNA4sfKZ1y+EBICcbkaDD2Y4r8xyLph1
	 X9wrdGeqzQfmFmx0Aewxoeb/sIEz2Hw6D5E6DLXe61ANWpxjmdIeMRTXFkVZAgZqNjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fqA1v9mjnPfBm5OJ+V39vwD5kc06goA/rlUSi9bF2lg=;
	b=ei44w8zfSYrylp1KsP3DBjtCNoOgHihrKYS8aEPMlmg4bkRtqKhcFBCEcr9OnW18VZ6y
	 tZHAZhmSmJsAW0JVy1FUBwC6qkk9qAJ1vAcsCeNLTBQbShdg6h1WNNfAMlgahCo/pLe5/
	 cehuPdeZJa2tu+CdJ4Yxx9Wlk+laqAjSJAx7sqcbZ3LqRhGnCsAsUV+98oy6/1wAHN23M
	 7D7i0DRZrJgg9RtzKwgyYUVWtS+pUCAtGXv64AKKAWgDlol5x34+2MvrGdWarlMAYHrge
	 R6xhhiV0CFvbrtmJCUGIGxBBBDyiPdxiPoo/2BRI1o7xJRwlG86ZCykKD+ALJQTJRHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2wRuYn0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C9A606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2wRuYn0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B3B1F000DA;
	Thu, 17 Dec 2026 19:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537274;
	bh=fqA1v9mjnPfBm5OJ+V39vwD5kc06goA/rlUSi9bF2lg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d2wRuYn0aZcYv+ddu74V7W948nZbgRizQaM+6LQZ2VDGmON6fmmcZo0G0K3oheotN
	 p3RJKeHru+6zy9m9ZN7I71ge/pmiIhyLoxEYnxjwg15R6/F/KERA6j+ucTnoHZNGZI
	 1ZAwZSmXKfuhpulTfOQx9fudcRCq/px9DrlCiBGwIwZ2EdH20tJ11V5dr3kr9nlxBj
	 r9JZ6FkobcMB1dknj9xUcwRUppKFJTEmhmXL81kJSjU+Ycw7iTubfLpLdI5JvP23Te
	 2uZGFojBowPi/kolJu43aqwUquJqPnF2LHjJlEyMA+592NgKH/Tp1HZeqNQZANDHI9
	 nbQh2i6Nr72XQ==
Message-ID: <sashiko-outbox-276089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 25/36] media: qcom: av1e: Add the encoder controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-26-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-26-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:54:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: qcom: av1e: missing acquire-release barriers on
  core->state
- [Medium] media: qcom: av1e: stale peak bitrate after lowering CBR
  bitrate
- [Medium] media: qcom: av1e: av1e_try_ctrl() mutates grabbed
  BITRATE_PEAK without sync
- [Low] media: qcom: av1e: unclamped u32 firmware bitrate caps wrap s32
--

commit dc2e9235d9b2072caf9d25d2062a766fca9c5657
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Add the encoder controls

This commit adds V4L2 encoder controls for rate control mode, bitrate,
peak bitrate, GOP size, B-frames, AV1 profile and level, forced key
frames, and minimum output buffers, deriving bitrate and level limits
from HFI_PROP_CODEC_CAPS.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> index 9695e6d0bb38d..e7258c4ce05fb 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c

[ ... ]

> @@ -1089,6 +1135,128 @@ static int av1e_queue_init(void *priv, struct vb2=
_queue *src_vq, struct vb2_queu
>  	return vb2_queue_init(dst_vq);
>  }
> =20
> +/*
> + * Called for the BITRATE cluster whichever of the two was set, with both
> + * new values. A peak raised here is committed with the bitrate.
> + */
> +static int av1e_try_ctrl(struct v4l2_ctrl *ctrl)
> +{
> +	struct av1e_inst *inst =3D container_of(ctrl->handler, struct av1e_inst=
, ctrl_handler);
> +	struct v4l2_ctrl *peak =3D inst->rate_ctrls[1];
> +
> +	if (ctrl->id =3D=3D V4L2_CID_MPEG_VIDEO_BITRATE && peak->val < ctrl->va=
l)
> +		peak->val =3D ctrl->val;
> +
> +	return 0;
> +}

[Severity: Medium]
Can av1e_try_ctrl() mutate V4L2_CID_MPEG_VIDEO_BITRATE_PEAK while it is
grabbed, leaving V4L2 state out of sync with the firmware?

While streaming, av1e_grab_ctrls() marks V4L2_CID_MPEG_VIDEO_BITRATE_PEAK
with V4L2_CTRL_FLAG_GRABBED.  When userspace sets V4L2_CID_MPEG_VIDEO_BITRA=
TE
above the current peak, try_or_set_cluster() skips the grabbed check on the
unchanged cluster sibling (!ctrl->is_new), so av1e_try_ctrl() raises
peak->val, av1e_s_ctrl() stores it in inst->peak_bitrate, and V4L2 emits
V4L2_EVENT_CTRL_CH_VALUE for the grabbed control.

If userspace then lowers V4L2_CID_MPEG_VIDEO_BITRATE back below the original
peak before av1e_device_run() submits the next frame, inst->dyn.bitrate is
overwritten and av1e_session_send_dyn_props() never raises
HFI_PROP_TOTAL_PEAK_BITRATE.  VIDIOC_G_CTRL then reports the raised peak
while the firmware still enforces the old one.

Either av1e_try_ctrl() should avoid modifying a grabbed peak control, or
struct av1e_dyn_props should track the peak update independently.

> +
> +static int av1e_s_ctrl(struct v4l2_ctrl *ctrl)
> +{
> +	struct av1e_inst *inst =3D container_of(ctrl->handler, struct av1e_inst=
, ctrl_handler);
> +	unsigned long flags;
> +
> +	switch (ctrl->id) {
> +	case V4L2_CID_MPEG_VIDEO_BITRATE_MODE:
> +		inst->rc_mode =3D ctrl->val =3D=3D V4L2_MPEG_VIDEO_BITRATE_MODE_CBR ?
> +				AV1E_RC_CBR : AV1E_RC_PEAK_CONSTRAINED_VBR;
> +		break;
> +	case V4L2_CID_MPEG_VIDEO_BITRATE:
> +		/* The cluster master, BITRATE_PEAK is set with it */
> +		inst->bitrate =3D ctrl->val;
> +		inst->peak_bitrate =3D inst->rate_ctrls[1]->val;
> +		spin_lock_irqsave(&inst->buf_lock, flags);
> +		if (inst->started) {
> +			inst->dyn.bitrate =3D ctrl->val;
> +			inst->dyn.bitrate_chng =3D true;
> +		}
> +		spin_unlock_irqrestore(&inst->buf_lock, flags);
> +		break;

[Severity: Medium]
Does lowering V4L2_CID_MPEG_VIDEO_BITRATE while streaming in CBR mode leave
the firmware peak bitrate stuck at the previous higher value?

At session start, av1e_session_send_rc_prop() sets
HFI_PROP_TOTAL_PEAK_BITRATE equal to p->bitrate for AV1E_RC_CBR.  During
streaming, av1e_session_send_dyn_props() only updates
HFI_PROP_TOTAL_PEAK_BITRATE when the bitrate increases:

drivers/media/platform/qcom/av1e/av1e_session.c:av1e_session_send_dyn_props=
() {
    ...
	if (dyn->bitrate_chng && p->rc_mode !=3D AV1E_RC_QUALITY) {
		/* Raised first, the FW never has a bitrate above the peak */
		if (dyn->bitrate > p->peak_bitrate) {
			ret =3D av1e_sess_send(sess, HFI_PROP_TOTAL_PEAK_BITRATE, dyn->bitrate);
			if (ret)
				return ret;
			p->peak_bitrate =3D dyn->bitrate;
		}

		ret =3D av1e_sess_send(sess, HFI_PROP_TOTAL_BITRATE, dyn->bitrate);
    ...
}

When userspace lowers the bitrate in CBR mode, HFI_PROP_TOTAL_BITRATE is
updated while HFI_PROP_TOTAL_PEAK_BITRATE and p->peak_bitrate remain at the
higher value.  In AV1E_RC_CBR mode, HFI_PROP_TOTAL_PEAK_BITRATE should also
be lowered after HFI_PROP_TOTAL_BITRATE.

[ ... ]

> +static int av1e_init_ctrls(struct av1e_inst *inst)
> +{
> +	const struct av1e_codec_caps *caps =3D &inst->core->caps;
> +	struct v4l2_ctrl_handler *hdl =3D &inst->ctrl_handler;
> +	u32 max_bitrate =3D caps->max_bit_rate ?: AV1E_DEF_MAX_BITRATE;
> +	u32 max_peak =3D caps->max_peak_bit_rate ?: max_bitrate;

[Severity: Medium]
Can av1e_init_ctrls() read stale core->caps fields on weakly ordered
architectures like ARM64?

CPU0                                CPU1
av1e_open()
  av1e_core_init()
    mutex_lock(&core->lock)
    av1e_core_hwl_start()
      core->caps.max_bit_rate =3D ...
    WRITE_ONCE(core->boot_id, ...)
    core->state =3D AV1E_CORE_INIT
                                    av1e_open()
                                      av1e_core_init()
                                        READ_ONCE(core->state) =3D=3D INIT
                                      av1e_init_ctrls()
                                        caps->max_bit_rate  <-- stale

In av1e_core.c:av1e_core_init(), the slow path publishes
core->state =3D AV1E_CORE_INIT with a plain store and the lockless fast path
reads it with READ_ONCE().  Without smp_store_release() and
smp_load_acquire(), a concurrent av1e_open() can observe AV1E_CORE_INIT
before the writes to core->caps or core->boot_id become visible, setting up
the instance with wrong control limits or a stale sess->boot_id.

Using smp_store_release(&core->state, AV1E_CORE_INIT) and
smp_load_acquire(&core->state) orders the publication with lockless readers.

[ ... ]

> +	inst->rate_ctrls[0] =3D v4l2_ctrl_new_std(hdl, &av1e_ctrl_ops, V4L2_CID=
_MPEG_VIDEO_BITRATE,
> +						1, max_bitrate, 1,
> +						min_t(u32, AV1E_DEF_BITRATE, max_bitrate));
> +	inst->rate_ctrls[1] =3D v4l2_ctrl_new_std(hdl, &av1e_ctrl_ops,
> +						V4L2_CID_MPEG_VIDEO_BITRATE_PEAK, 1, max_peak, 1,
> +						min_t(u32, 2 * AV1E_DEF_BITRATE, max_peak));

[Severity: Low]
Should max_bitrate and max_peak be clamped to S32_MAX before creating these
V4L2_CTRL_TYPE_INTEGER controls?

av1e_hfi_process_prop_caps_resp() stores the raw u32 firmware values into
caps->max_bit_rate and caps->max_peak_bit_rate.  If the firmware reports a
value above S32_MAX (for example U32_MAX for no limit), ROUND_TO_RANGE() in
v4l2-ctrls-core.c casts ctrl->maximum to a negative s32 and clamps positive
user bitrates to that negative value, and VIDIOC_QUERYCTRL truncates maximum
to a negative __s32.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D25
