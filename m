Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536422;
	b=lEOjjpehxuUo3+sSYd18CeJr53RnB8+vacIQYtHgpoJtMWB1Z6+BnXHZQH8W4refSh8z
	 xfUS3sM8NYm1Qs+v1U1dPl+nDsBr4PxHbQzNOmfP8FagzGEUTGhicIjNvTjgVV6y4TQG+
	 U6weK1fqvp/MQfiuNATAH0hXqHsEIUglOaUe9ctTiLtZ7LRk5BZiImgKfuge1DspmaHL3
	 XxAz0qWf2cafQGq4XeLWwOutpE4pp9XhLMFbUvQFKNFzD4ZF1TbP+zfOGzcewuQrTy3wJ
	 cqLhhi1/Kbv+kRESSGtNQICTILymDzzc96QCQLrMkjYVAP4KWLBI7EdKWbZWcqxoo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jdFh8UCWZabQHHHZ3dNTmHrmQt4csa6F4jVUBGgpA1A=;
	b=pNfBamfLzCOe4EHUPJs/z+HIx7uXH5LOfFwH12r56tXOVgBOO7Lvd6drfXCH1kX2DlZT
	 mn7NLkHN++Ym6/rmJ3FvB2zfSQYqT7uW9tY0UGX+ande0UDMgCvOVXLvlZvsdnCUQ2f8f
	 mgxF0NbRo6gaifsa1BsYiFjn5051nwG++/BVslghhWroCC7xAjHw7XtPsYjOHoJavQayF
	 e+7mZQM2laTXz7nqOj4ao/aE/QGSUGRFF/7wvnPJZhStxbSUBwan7QCIfe4xxfWly1Xil
	 p22jC/CrhvgIZiD0BJOAzUzth9sI/q1umcyFa5WvlXMZ2fMKzqF3TOwsjgGvHeMdyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlWsx0qa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5BF606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlWsx0qa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1A61F000D9;
	Thu, 17 Dec 2026 19:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536422;
	bh=jdFh8UCWZabQHHHZ3dNTmHrmQt4csa6F4jVUBGgpA1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AlWsx0qays3dT8TmaZ3yqFifF7VswM4bnGB1PwEiRE1EiumS6J3osm2z056tswOPc
	 uNHi5tExVMKkloyfTaywvEd3rNx/xIGPnTgOyKZtHnozQtYklZDKwzOawEnZHEOaD7
	 YiQUDMksv12rPeRDP3wTFuwFpNgJiO0kAFvfNkGsW6KtL2cC7V55/+0cmRSyAHlpEz
	 pM4Y/g0iCYuXWfU6vvyt0XksruRWJQ5uK2ySVA7q9ET60FzrEyaRtiyPUwxJqsvYLG
	 WXFUZyJjTiKjFQ5yAunDu2ZAAKrRemU0yIWTiidWIAygPUG4oHFAq0/S0/AWnJVlio
	 ece7hC96hERpQ==
Message-ID: <sashiko-outbox-276060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/36] media: qcom: av1e: Encode frames and drain the
 session
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-22-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-22-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:40:21 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] media: qcom: av1e: ENC_FRAME packet omits
  HFI_HOST_FLAGS_INTR_REQUIRED
- [Medium] media: qcom: av1e: CBR dynamic bitrate drop leaves peak
  bitrate stale
- [Medium] media: qcom: av1e: drain_done() called on failed DRAINING
  transition
- [Medium] media: qcom: av1e: av1e_session_submit() updates fence before
  state check
- [Low] media: qcom: av1e: missing payload length check for
  HFI_MSG_EVENT_NOTIFY_2
- [Low] media: qcom: av1e: av1e_session_pkt_has() omits pkt->packet.size
  check
--

commit 4979583ab3d8444b0e15740eeba3bd03213273f9
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Encode frames and drain the session

This patch adds HFI_CMD_SESSION_ENC_FRAME packet support, dynamic
property updates, and session frame/drain submission and MsgQ response
handling for the Qualcomm AV1 encoder driver.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers=
/media/platform/qcom/av1e/av1e_hfi_packet.c
> index 8c3ecdb9db228..01827b97ec066 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c

[ ... ]

> @@ -293,6 +295,27 @@ int av1e_hfi_build_multi_payload(struct av1e_hfi_dat=
a *hfi, u8 *scratch, u32 scr
>  		pkt->seq_header.seq_header_done =3D seq_hdr->done_buff;
>  		pkt->seq_header.seq_header_done_size =3D seq_hdr->done_buff_size;
>  		break;
> +	case HFI_CMD_SESSION_ENC_FRAME:
> +		frame =3D payload;
> +		pkt_size +=3D sizeof(pkt->enc_frame);
> +		payload_info =3D HFI_PAYLOAD_STRUCTURE;
> +		host_flags =3D HFI_HOST_FLAGS_RESPONSE_REQUIRED;

[Severity: Medium]
Should HFI_CMD_SESSION_ENC_FRAME also set HFI_HOST_FLAGS_INTR_REQUIRED?

In av1e_hfi_build_cmd_prop(), the other fenced session commands that
wait for asynchronous MsgQ replies (HFI_CMD_OPEN, HFI_CMD_CLOSE, and
HFI_CMD_DRAIN) all set HFI_HOST_FLAGS_RESPONSE_REQUIRED |
HFI_HOST_FLAGS_INTR_REQUIRED.  Since the CLOSE_ACTIVE_FENCE interrupt
only signals that the firmware consumed the DMA submission, if the
firmware gates the MsgQ completion interrupt on
HFI_HOST_FLAGS_INTR_REQUIRED, a frame-done reply arriving after the
fence IRQ drains the MsgQ will not raise an interrupt until another
command triggers one, stalling userspace DQBUF.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/me=
dia/platform/qcom/av1e/av1e_session.c
> index 8962ea74a46ea..2fcd626aabbc9 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_session.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_session.c

[ ... ]

> @@ -417,6 +419,87 @@ static int av1e_session_cmd_stop(struct av1e_session=
 *sess, const void *arg)
>  	return av1e_sess_send(sess, HFI_CMD_CLOSE, 0);
>  }
> =20
> +static int av1e_session_cmd_drain(struct av1e_session *sess, const void =
*arg)
> +{
> +	/* Under core->lock: a STOP submitted before this one wins */
> +	if (av1e_session_get_state(sess) !=3D AV1E_SESS_DRAINING)
> +		return -EINVAL;
> +
> +	return av1e_sess_send(sess, HFI_CMD_DRAIN, 0);
> +}

[Severity: Medium]
Can rejecting a command here (and in av1e_session_cmd_frame()) race on
sess->last_fence_id and emit an empty fence pair?

av1e_session_submit() queues START_ACTIVE_FENCE, increments
core->last_fence_id, and writes sess->last_fence_id before calling fn().
If av1e_session_stop() wins core->lock ahead of a concurrent drain:

CPU0 (VIDIOC_STREAMOFF)           CPU1 (av1e_work)
av1e_session_stop()               av1e_session_drain()
  av1e_session_set_state(STOPPING)
  av1e_session_submit(cmd_stop)
    lock(&core->lock)
    sess->last_fence_id =3D N
    av1e_session_cmd_stop()
    unlock(&core->lock)
                                    av1e_session_submit(cmd_drain)
                                      lock(&core->lock)
                                      send START_ACTIVE_FENCE (N+1)
                                      sess->last_fence_id =3D N+1
  av1e_session_wait_fence(
    sess->last_fence_id)  <-- data race on sess->last_fence_id
                                      av1e_session_cmd_drain() -> -EINVAL
                                      send CLOSE_ACTIVE_FENCE (N+1)
                                      unlock(&core->lock)

Because fn() runs after START_ACTIVE_FENCE is queued, returning -EINVAL
still sends CLOSE_ACTIVE_FENCE and rings the doorbell for an empty fence
pair, while concurrently overwriting sess->last_fence_id as
av1e_session_stop() reads it without core->lock or READ_ONCE().
Checking the session state under core->lock before sending
START_ACTIVE_FENCE and updating sess->last_fence_id would avoid both
issues.

[ ... ]

> +	if (dyn->bitrate_chng && p->rc_mode !=3D AV1E_RC_QUALITY) {
> +		/* Raised first, the FW never has a bitrate above the peak */
> +		if (dyn->bitrate > p->peak_bitrate) {
> +			ret =3D av1e_sess_send(sess, HFI_PROP_TOTAL_PEAK_BITRATE, dyn->bitrat=
e);
> +			if (ret)
> +				return ret;
> +			p->peak_bitrate =3D dyn->bitrate;
> +		}
> +
> +		ret =3D av1e_sess_send(sess, HFI_PROP_TOTAL_BITRATE, dyn->bitrate);
> +		if (ret)
> +			return ret;
> +		p->bitrate =3D dyn->bitrate;
> +	}

[Severity: Medium]
When dyn->bitrate is lowered in AV1E_RC_CBR mode, does this leave
HFI_PROP_TOTAL_PEAK_BITRATE and p->peak_bitrate stuck at the previous
higher bitrate?

At session start, av1e_session_send_rc_prop() sets peak =3D p->bitrate for
AV1E_RC_CBR so the peak matches the target bitrate.  Because this path
only updates HFI_PROP_TOTAL_PEAK_BITRATE when raising bitrate, lowering
V4L2_CID_MPEG_VIDEO_BITRATE while streaming leaves the firmware peak
bitrate at the old higher rate, and userspace cannot lower it while
streaming without restarting the session.  In AV1E_RC_CBR mode, sending
HFI_PROP_TOTAL_PEAK_BITRATE and updating p->peak_bitrate after lowering
HFI_PROP_TOTAL_BITRATE would preserve the CBR invariant.

[ ... ]

> @@ -862,6 +995,24 @@ void av1e_session_process_msg_pkt(struct av1e_core *=
core, struct av1e_hfi_pkt *p
>  	dev_dbg(core->dev, "MsgQ: session %u type 0x%08x flags 0x%x\n", sess_id=
, type, flags);
> =20
>  	switch (type) {
> +	case HFI_CMD_SESSION_ENC_FRAME:
> +		if (!av1e_session_pkt_has(pkt, offsetof(struct av1e_hfi_cmd_encode_fra=
me_done,
> +							reserved))) {
> +			dev_err(core->dev, "session %u: short ENC_FRAME done %u\n", sess_id,
> +				pkt->header.size);
> +			av1e_session_error(sess);
> +			break;
> +		}
> +		if (!ok)
> +			dev_err(core->dev, "session %u: encode error 0x%x flags 0x%x tag %u\n=
",
> +				sess_id, pkt->enc_frame_done.error_type, flags,
> +				pkt->enc_frame_done.tag);
> +		if (sess->ops && sess->ops->frame_done)
> +			sess->ops->frame_done(sess, &pkt->enc_frame_done, !ok);
> +		/* The buffer is returned first, then a broken session fails */
> +		if (flags & (HFI_FW_FLAGS_SESSION_ERROR | HFI_FW_FLAGS_SYSTEM_ERROR))
> +			av1e_session_error(sess);
> +		break;

[Severity: Low]
Does av1e_session_pkt_has() miss checking pkt->packet.size?

av1e_session_pkt_has() only checks pkt->header.size, and
av1e_hfi_process_msg_queue() still dispatches messages when
pkt->header.num_packets !=3D 1.  If the firmware sends a multi-packet
message whose first HFI_CMD_SESSION_ENC_FRAME packet has no payload but
whose total header.size covers the payload offset, the check passes and
frame_done() parses bytes from the following packet as enc_frame_done
fields.  Checking pkt->packet.size >=3D sizeof(pkt->packet) + payload_size
in av1e_session_pkt_has() would prevent that.

[ ... ]

> @@ -878,6 +1029,21 @@ void av1e_session_process_msg_pkt(struct av1e_core =
*core, struct av1e_hfi_pkt *p
>  		dev_dbg(core->dev, "session %u: seq header %u bytes\n", sess_id,
>  			sess->seq_hdr.len);
>  		break;
> +	case HFI_CMD_DRAIN:
> +		if (!ok) {
> +			av1e_session_error(sess);
> +			break;
> +		}
> +		if (!av1e_session_transition(sess, AV1E_SESS_DRAINING, AV1E_SESS_DRAIN=
ED)) {
> +			/* A stop ends the drain, the FW still answers it */
> +			enum av1e_session_state state =3D av1e_session_get_state(sess);
> +
> +			if (state !=3D AV1E_SESS_STOPPING && state !=3D AV1E_SESS_STOPPED)
> +				dev_warn(core->dev, "session %u: unexpected drain done\n", sess_id);
> +		}
> +		if (sess->ops && sess->ops->drain_done)
> +			sess->ops->drain_done(sess);
> +		break;

[Severity: Medium]
Should the failed av1e_session_transition() branch break before calling
sess->ops->drain_done(sess)?

If an in-flight frame error moves a draining session to AV1E_SESS_ERROR
before the firmware answers the queued HFI_CMD_DRAIN, execution falls
through to drain_done() on an errored session, which can queue a
spurious V4L2_EVENT_EOS and complete a CAPTURE buffer with
V4L2_BUF_FLAG_LAST after the queues already failed.  The warning check
above also omits AV1E_SESS_ERROR, unlike HFI_CMD_CLOSE, so that case
logs a spurious unexpected drain done warning.

[Severity: Low]
In the same switch statement, does HFI_MSG_EVENT_NOTIFY_2 miss an
av1e_session_pkt_has() check before reading pkt->event_notify?

drivers/media/platform/qcom/av1e/av1e_session.c:av1e_session_process_msg_pk=
t() {
	...
	case HFI_MSG_EVENT_NOTIFY_2:
		dev_info(core->dev, "session %u: event 0x%x data 0x%x 0x%x\n", sess_id,
			 pkt->event_notify.event_id, pkt->event_notify.data1,
			 pkt->event_notify.data2);
		break;
	...
}

av1e_hfi_process_msg_queue() only enforces header plus packet size and
reuses msg_scratch without clearing trailing bytes, so a truncated
HFI_MSG_EVENT_NOTIFY_2 message logs stale bytes from a previous packet.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D21
