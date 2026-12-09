Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777030;
	b=IzyNliEPXKaqx7+CHPy9yZEKZQqS93Fxj4ZeebiLEO+aR5VU1wfMOGZCDfhU38y21b3D
	 KJenLJUlv/AWEzv1uH8Bpv/FZzfAvl1cCbR6nbvXn949wLiW+mS30VDpOUKI96+rZcbfA
	 0eP7yJwaf4dcoOrAAbQ9KIBpP9nkviCv1hcD6KQXKH9LCv8O4CFzSis80O9efd7jC0U93
	 jg/aohYjOE2E8J0ikQcwPlTF0Xwq4b7e/Fi6J5s2kR0Za44gnv5lf9AnBbN1lxugdqIN3
	 uHZR2AEuH0ZhB5lbmkPG4heBZZ76W2QWej1Pqpr5kwJrU4OjkRHQYVtfpzmKP2gIW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VfWRF2HsTth6OnyEvFifxncuKAvjw/XIyLXpxl1uO94=;
	b=aQgxrnj+8Y3y1NNZ/Ns019w3s3nk+4PnUYRQKaCYM8LFDyWFQSkwGCi0ifbsdWc+Nkpw
	 2yb748MfK3qBCWT+UU1D2WMSP0OuOVvcPmM1nH5ixTCeSu2bn6xt4pOF+FNdp2sMB0DoE
	 2OFGnovkwtGuwDQ+FtII9S5wv+bUJlfXgG/U6mGVWdDszqVzmld5Hz1v6/iW2PBDqa6Pc
	 uVgZf1j3cgHdnsA1sVMBBjsUgQljPt2tvsz2aG6ZiXQEkp+onnvTCed4MK47tLzsHwHkx
	 rDBy2N0ddPPtRT6Upt8DWZtE+aSjrjaEw3XvxqYou49ASBXxG0H5lsKuN1BakPSJ5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLu28C2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAF5606A333
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 00:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLu28C2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23101F00A10;
	Wed,  9 Dec 2026 00:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777030;
	bh=VfWRF2HsTth6OnyEvFifxncuKAvjw/XIyLXpxl1uO94=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oLu28C2D+3ZjAlT2+G0R3uGr87CbOqIttsFVZYnD+fpXmhZaUZwa4y3dSuthg2OLB
	 DGXIJ7oMI2qTubNASTuOz/N/1qgi/rJLD8KJEOMtowPEMwNVaTxA4dYujPgXT8e8j/
	 Oe8Y+tRFgIrwaFctbEn6DGwOu9hsy8aV+2T2E/AGgbmfjegHdL8WEXqPXr23jZegpc
	 LL6lqfDXTg0T26eMBnKv72KF5o+U9+55mSbYoZTJREFxO396WDpLqACfyo0SSg7Oxh
	 csinpg6KLkbKz1WH/1/r7ESezRUAlAzrcC4QEiPJ/0T6dt+fV46lQsvj5KU/oVWU9q
	 xOtEPasZwRePg==
Message-ID: <sashiko-outbox-257726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 25/27] media: mali-vpu: handle firmware event
 responses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-26-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-26-charvi.mehta@arm.com>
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
Date: Wed, 09 Dec 2026 00:43:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: mali-vpu: missing DRC state entry on SEQUENCE_PARAMS
  flush
--

commit 1b3cc265bbb9641c4aa73ebb4102f85faa4e69a4
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: handle firmware event responses

This commit adds protocol definitions and parsing for firmware event
responses, propagating unsupported-stream errors to the session.  It also
records sequence bit-depth and interlace flags, rejecting unsupported
streams and updating the capture field format.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index a84a197096ff0..86f89e78bcf40 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

[ ... ]

> @@ -574,9 +589,17 @@ static int mali_vpu_session_handle_fw_msg(struct mal=
i_vpu_session *sess,
>  		}
> =20
>  		sess->min_buffers_required =3D buffers_min;
> +		sess->dst_port.curr_fmt.fmt.pix_mp.field =3D
> +			fw_msg->data.seq_params.interlaced ?
> +			V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
> =20
>  		return mali_vpu_session_fw_send_flush(sess, false);
>  	}

[Severity: Medium]
Should MALI_VPU_FW_CODE_SEQUENCE_PARAMS also set sess->drc_pending before
starting the output flush?

When a stream changes interlace mode or num_buffers_planar without
changing frame dimensions, firmware can send sequence parameters without a
preceding MVE_RESPONSE_CODE_FRAME_ALLOC_PARAM.

Because sess->drc_pending is only set in MALI_VPU_FW_CODE_ALLOC_PARAM,
MALI_VPU_FW_CODE_OUTPUT_FLUSH will skip V4L2_EVENT_SOURCE_CHANGE, leaving
userspace unaware of the new field layout or minimum buffer count.

With sess->drc_pending unset, mali_vpu_session_qbuf() also submits
requeued capture buffers to firmware while the output flush is still in
flight, and mali_vpu_session_buffer_done() can emit a spurious
V4L2_EVENT_EOS if a flushed buffer carries MVE_BUFFER_FRAME_FLAG_EOS.

Note that commit "media: mali-vpu: add stateful decoder state machine"
replaces sess->drc_pending with sess->sess_state, but still only enters
the DRC state from MALI_VPU_FW_CODE_ALLOC_PARAM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D25
