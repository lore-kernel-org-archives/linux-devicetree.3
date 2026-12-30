Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647626;
	b=cElb0n8X+4OWKaP4sp/Vw14rv9C45uXMPIkw8cCcKw+3p5h/EUC379a5kc292OPkhyxl
	 iuz97iTv4bTGqAbItTbK7VDb+glYhfJzC7ILs0T1hXb0E68JyxbE+z4KLWUzuPhkTn+tx
	 jnD9gIA1nKVywAFbyiht8d0vqmpgwa+unjC0gw3iK1Ee1sdcpH7ix4zAEV/Cj/dXTEyL/
	 u44KAmnoQQiZ7Yc5PpIso0QXQvv9GlkRQSYXpX6p5BrjeWo+PoRmzFcKWvpJT2hrFx3QV
	 KswPq+NYqpUq4k/fTX3RKZTE3wbMN5lYF/1kmHBBC0QJmpSSYqlVf2DVjgH+oeewdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ouSbnpJWhiHMEkVyFHFP973zbg0Orxbv5FxvIvpcbO4=;
	b=vhVnB6a9zJNTmqIITphEvW7XPEgyHowb4dnktZkYtalrZbMERLaVxQqwr/7PimRfNpCz
	 t/ozr+2iDagWx5IJERizpf/Wta07l0bGmxpDtjD/w3jvWEqBRIExcdx4tG27Rt9DgsmDr
	 Eci3a3l0Sw7TeBbN6hWPg3hG+klsz46wjHdl1K3S95Gyw/EtNOfttQDn5tyvfNf1QJhhh
	 zuz6VaEb1Y4FeulluMOCwM4CiX0te8sM2m/Lf7Mnigi+EH1Klo/2hkh8hMEfUfRQdikOI
	 fESdneHmkbJlyCAuBuUOS/tsVElhVnlrgzsrgCqbZcy8ITFsQJQ8vO+edAoOywwaInA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WASmjr3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F37606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WASmjr3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1A7F1F000D9;
	Wed, 30 Dec 2026 16:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647626;
	bh=ouSbnpJWhiHMEkVyFHFP973zbg0Orxbv5FxvIvpcbO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WASmjr3tRCHnc6wG7Ww2S5e0D4bqtdDLWMA3Pl2uAdDq7dDFfqcQX+xcX1AAxQweh
	 YKGvSaf2AICsxu3/fM7FFCSwBvyWi3pUY7BR7M3PwS/2whCQwtCMML+Mf9DiA0ep1I
	 PIkKUODjroXZBqtxAR/Eyo/wRkMRhXVInFNespSawn4yolrwpPLRXmOn5OJVE8khUg
	 ZUGu0HyQ27K9kt/96VarTtkaCbRGsHOfMXFjlZPdVfOWLqFFvvz0zNlUefccfBlW7L
	 gUzNNRSKMmL9aCOaPy8Ct9tjF85+Uq2jlxHZ541WFqoTIM3oSaWF8vpZSYFaYRMwUt
	 97a9GFfnMSpAg==
Message-ID: <sashiko-outbox-293059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] media: i2c: Add OmniVision OV12A10 image sensor
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Franco Biasin" <franconbiasin@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230160959.4030891-3-franconbiasin@gmail.com>
References: <20261230160959.4030891-1-franconbiasin@gmail.com>
 <20261230160959.4030891-3-franconbiasin@gmail.com>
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
Date: Wed, 30 Dec 2026 16:20:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: ov12a10: transient exposure clamp in ov12a10_set_fmt()
--

commit 3fd5fcd7964b488603b70b124a6477862583dc5e
Author: Franco Biasin <franconbiasin@gmail.com>

media: i2c: Add OmniVision OV12A10 image sensor driver

This commit adds a V4L2 subdevice driver for the OmniVision OV12A10
12-megapixel CSI-2 image sensor, supporting five modes with CCI register
helpers, active subdev state, and runtime PM.

> diff --git a/drivers/media/i2c/ov12a10.c b/drivers/media/i2c/ov12a10.c
> new file mode 100644
> index 0000000000000..11213825f25d4
> --- /dev/null
> +++ b/drivers/media/i2c/ov12a10.c

[ ... ]

> +static int ov12a10_set_ctrl_limits(struct ov12a10 *ov, const struct ov12=
a10_mode *mode)
> +{
> +	u32 hblank =3D OV12A10_HTS - mode->width;
> +	u32 exp_max;
> +	int ret;
> +
> +	ret =3D __v4l2_ctrl_modify_range(ov->hblank, hblank, hblank, 1, hblank);
> +	if (ret)
> +		return ret;
> +	ret =3D __v4l2_ctrl_modify_range(ov->vblank, mode->vts_min - mode->heig=
ht,
> +				       OV12A10_VTS_MAX - mode->height, 1,
> +				       mode->vts - mode->height);
> +	if (ret)
> +		return ret;
> +
> +	exp_max =3D mode->height + ov->vblank->cur.val - OV12A10_EXPOSURE_MARGI=
N;
> +	return __v4l2_ctrl_modify_range(ov->exposure, OV12A10_EXPOSURE_MIN,
> +					exp_max, 1, exp_max);
> +}
> +
> +static int ov12a10_set_fmt(struct v4l2_subdev *sd, const struct v4l2_sub=
dev_client_info *ci,
> +			   struct v4l2_subdev_state *state,
> +			   struct v4l2_subdev_format *fmt)
> +{

[ ... ]

> +	/*
> +	 * The limits are set even if vblank keeps its value, as s_ctrl() does
> +	 * not run then and the exposure range must follow the new height.
> +	 */
> +	ret =3D ov12a10_set_ctrl_limits(ov, mode);
> +	if (!ret)
> +		ret =3D __v4l2_ctrl_s_ctrl(ov->vblank, mode->vts - mode->height);
> +	if (ret) {
> +		/*
> +		 * A register write failed. The control it was for kept its
> +		 * value, which fits the old mode, so put the old format and
> +		 * limits back.
> +		 */
> +		*format =3D old_format;
> +		*crop =3D old_crop;
> +		ov12a10_set_ctrl_limits(ov, ov12a10_find_mode(old_format.width,
> +							      old_format.height));
> +	}

[Severity: Medium]
Can calling ov12a10_set_ctrl_limits() before __v4l2_ctrl_s_ctrl() on
ov->vblank transiently clamp and clobber ov->exposure?

Switching from 4096x3072 (vblank 274, exposure 3338) to 2048x1536 (vblank
range 154..31223, default 1810) leaves ov->vblank->cur.val at 274 during
__v4l2_ctrl_modify_range().  ov12a10_set_ctrl_limits() then computes
exp_max =3D 1536 + 274 - 8 =3D 1802 and clamps ov->exposure down to 1802.

__v4l2_ctrl_s_ctrl(ov->vblank, 1810) then widens the exposure range back
to 4..3338, but ov->exposure remains clobbered at 1802 even though 3338 is
valid in both modes.  If that vblank write fails, the rollback also leaves
ov->exposure at the clamped value.

Updating the vblank range, setting vblank via __v4l2_ctrl_s_ctrl(), and
then updating the exposure range would avoid evaluating exposure against a
mismatched height and vblank.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230160959.4030=
891-1-franconbiasin@gmail.com?part=3D2
