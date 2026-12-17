Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537058;
	b=Ucwtv2dVps7jfThy9Hl04xsGQmJe8hf8f07PoUxn8fgMZ86BXJ8lJBmTTk4H+tSOg31v
	 DXH1GP0HAy9tDB9ArJUh0CuShkcKWew2vDDFRph9FU3rFbl1pe0wSdt1unQWPa6aiaLJU
	 KhaayaZJJ4Fc+Op9IuV0eXLBZyCmuzK5CnTqS44b8EczEMZgpWlnhfegZRf6phGC9v3fp
	 pjhh6LO0klreqafpikDX/Fbn1VHHEJSKU7tzD3h7y3L3NBAVr4K+7DXY/1MiOZ5Ix65Dv
	 SH3eeIEDFx1EyQ9xde5+G6IK8hZDZvLnR55z4FnF5b5UC8tsLpJRUK1UBC9uJfzYwlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+M/r41zOqeyHQ5PdgAxWYy9EPJINi7nVBnskg0sz+VA=;
	b=JqpFJxEPe3PIVhe5kRdwlSrlzY4HU/b9yZ6dmmqYLQeJ5iOUaxGY/l/ZQMQ6deOsn7o/
	 NuGsMp+uSK57BkwkwDFurzYRmH63KpldLq5enGQ2EUtkf9AavzbGXBZ06lUPoZLTm9Q3/
	 Qpo/tRTOG5S5d86WPXWK3PoV02kG8Hwo1trtt/zMWvc5cRE0IAloUf9Tt7mh6vD3bvMxl
	 uYVI5fjAi0gkYtWaX12aYUQjDb1dbydYCqFB/kWIHhrEM6XfKmfMSwzvRRVIOPbxGPAVC
	 +tmufNFtJkZFYFHp3VTW1IsWE1WK/7N0hXgim5GzgdZpc7/4f8ZWo0/1gsOJvdmF8pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG01omIE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A43606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG01omIE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8505B1F000D9;
	Thu, 17 Dec 2026 19:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537057;
	bh=+M/r41zOqeyHQ5PdgAxWYy9EPJINi7nVBnskg0sz+VA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HG01omIE4IDtiZB1qjEB2M/UYTmR8LTLNIOknkt2zHBEMJxecSwxpgl5VYsjJOoLo
	 84LGRL7yTAhkgTQFNWt9m6uFUg5wULKkhS/Ul1OKB68R+SdhzWRkq65aIpMuek8Yk8
	 /d7sPN0Z5//FDD380KCXiJz9XL5r/eVNgoYp1A/ivMXOHgfhdjVZmszi1vMPOPelNr
	 VNtIKYvzQcSiID7V7rjpvflR8qeQGXuY7C3lObqMtsk6M1CZkxK5qPOhpGACCE/xJ8
	 ykGPQb1Ne9UX6docPEF7semEYqJA4P9fYPKa88umhJ4XCpb/tOzquw8zHKu13LDiSz
	 4dGdVyLMktfQA==
Message-ID: <sashiko-outbox-276083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 26/36] media: qcom: av1e: Copy the timestamp flags to
 the encoded frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-27-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-27-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:50:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: qcom: av1e: av1e_device_run() leaks ts_meta slot on
  submit failure
- [Low] media: qcom: av1e: av1e_copy_ts_meta() copies stale timecode
  without flag
- [Low] media: qcom: av1e: inst->tag wraparound to 0 collides with
  ts_meta sentinel
--

commit a0811b878d47bcae2f8c29d400769c92bd333a67
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Copy the timestamp flags to the encoded frames

This patch records the timestamp flags and timecode of each submitted
OUTPUT buffer in a per-instance ring buffer and copies them onto the
matching CAPTURE buffer on completion.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> index e7258c4ce05fb..551cd35a989fb 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c

[ ... ]

> @@ -450,6 +468,39 @@ static u32 av1e_finish_bitstream(struct av1e_inst *i=
nst, struct vb2_v4l2_buffer
>  	return len;
>  }
> =20
> +/*
> + * The FW may reorder frames, so look the OUTPUT buffer up by its timest=
amp.
> + * Timestamps need not be unique: the slot with the frame tag as well wi=
ns,
> + * else the oldest unused one with the timestamp. Called with buf_lock h=
eld.
> + */
> +static void av1e_copy_ts_meta(struct av1e_inst *inst, struct vb2_v4l2_bu=
ffer *vbuf, u64 ts,
> +			      u32 tag)
> +{
> +	struct av1e_ts_meta *meta, *best =3D NULL;
> +	u32 i;
> +
> +	vbuf->flags &=3D ~AV1E_TS_META_FLAGS;
> +	memset(&vbuf->timecode, 0, sizeof(vbuf->timecode));
> +
> +	for (i =3D 0; i < ARRAY_SIZE(inst->ts_meta); i++) {
> +		meta =3D &inst->ts_meta[i];
> +		if (!meta->tag || meta->ts !=3D ts)
> +			continue;

[Severity: Low]
Can inst->tag wrap around to 0 and collide with the unused-slot sentinel?

av1e_device_run() increments u32 inst->tag unconditionally, so after 2^32
frames in one streaming session meta->tag is stored as 0.
av1e_copy_ts_meta() then skips that slot as empty and drops the frame's
timestamp flags and timecode.  Skipping 0 on increment avoids this.

> +		if (meta->tag =3D=3D tag) {
> +			best =3D meta;
> +			break;
> +		}
> +		if (!best || (s32)(meta->tag - best->tag) < 0)
> +			best =3D meta;
> +	}
> +
> +	if (best) {
> +		vbuf->flags |=3D best->flags;
> +		vbuf->timecode =3D best->tc;
> +		best->tag =3D 0;
> +	}
> +}

[Severity: Low]
Should vbuf->timecode only be copied when V4L2_BUF_FLAG_TIMECODE is set?

When userspace re-queues an OUTPUT buffer without V4L2_BUF_FLAG_TIMECODE,
videobuf2's __copy_timestamp() leaves the previous frame's timecode in
src_vb->timecode.  av1e_device_run() saves it unconditionally, and this
assignment overwrites the zeroed vbuf->timecode before VIDIOC_DQBUF.

[ ... ]

> @@ -701,6 +755,11 @@ static void av1e_device_run(void *priv)
>  		inst->drain_left--;
>  	dyn =3D inst->dyn;
>  	memset(&inst->dyn, 0, sizeof(inst->dyn));
> +	meta =3D &inst->ts_meta[inst->ts_meta_idx++ % ARRAY_SIZE(inst->ts_meta)=
];
> +	meta->ts =3D src_vb->vb2_buf.timestamp;
> +	meta->tag =3D src->tag;
> +	meta->flags =3D src_vb->flags & AV1E_TS_META_FLAGS;
> +	meta->tc =3D src_vb->timecode;
>  	spin_unlock_irqrestore(&inst->buf_lock, flags);

[Severity: Medium]
Does the error path after av1e_session_process_frame() leak this ts_meta
slot?

If submission fails transiently (for example -ENOSPC when the command
queue is full), av1e_device_run() unwinds the in-flight buffers and
inst->dyn, but leaves meta->tag non-zero.

Because no completion arrives for the failed frame, its slot stays active
with an older tag.  If a later frame with the same timestamp completes and
av1e_copy_ts_meta() falls back to the oldest unused slot, it will attach
the failed frame's flags and timecode to the wrong CAPTURE buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D26
