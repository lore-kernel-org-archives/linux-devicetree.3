Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342180;
	b=1iJRCZNFm7NdNs74abTqPQMADfFTktn2O3KwN+c9v1lUV78ScZZ+kF47cB8/WAp/z/7s
	 a05gywfRB1OsU0ngpLrwm7TIrQButgEUoeDvhGwbPSEuhyrdUGAbXAUVFLuB2Tp576xMG
	 K7rq7m2jGqtpb2COjGSEiXTNbz8oLquNOdlgCZ5hdiOh1wzzuA4SRRef5Hysway82C5ko
	 NeXcvq/G9bLurAeCMhbjKWW9X1pNc2mC22horKTOL0Nu3ABoA5q6aisof83Ut4/jA3nyP
	 q6wJHxg5OSjUT+Yp7NZLlnOnY5yUDllOS4xpgQkZnf35iVevBQEPb8kqmHzS390s5Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zF91JdPW0MGDNIsy2bUOSW4mR414VoKpl6/2uKVJQf0=;
	b=YyY3XR5DfCUd2XKE+Z7Jk4Mo36y4FGE/Fx8Zdr+vuWti3jgM6Mwk2wg10oTpXW0RMDoX
	 Myr8xp9IcLCPR0mrud2hkqTpbbA/6//xNIXmqldUK6rV3zeIWDBB5VwRxKbh8VBpoLjQm
	 Pp//o1NlBC9KcuIoVTFGYIhHmCZsB8p2pi2SK7FWT2mc+gbjVehr/LDjQWteLFwboMoqE
	 KFM3w5bXasVYeljqnyKAMGLaXc2YKOuMXwm5y31Cj1wKktwpqzzhNXy8JRIs/CRbVzu++
	 dZpPqsVik47ramgvJ5+6/N79LiALBGsymEGXsHteX9ELolyJDdKgpbCiu8GWuCiJp0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9q4Vyu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB07C606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9q4Vyu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61EAC1F0156B;
	Tue, 15 Dec 2026 13:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342180;
	bh=zF91JdPW0MGDNIsy2bUOSW4mR414VoKpl6/2uKVJQf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g9q4Vyu9ZIE233ubn23Po/AkAD+veBdXq15AdCHBFZvrCBkAa844GY7rJD40ulz6u
	 17Mdu/+k+xPZXO+qYtKgGc816rt6lsAHMkVYhTQbiznaytkSraqvqOEPb1Lu5ECv86
	 YNTykzu22/gs7h7hxyldzI5VTlbCPtjLMkMxFoN4KYBt4hM0B9bE+/qeeTyBrm9nzZ
	 OEv0+WJKXzBBKL+2eKydlMIk4ecD4SkKfEV/E+jVyFvhG4nvCk5ndzAd7ZW+eqtXJb
	 mA7adfx0MvR8co7qJHyl+R74Y0JHbC8VLtVJ+TUb/Q6S0Wt10mLfu4VIa10ndJ3B64
	 035vEH4HSlcGw==
Message-ID: <sashiko-outbox-270702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/23] media: mali-c720: Add test pattern generator
 subdevices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-13-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-13-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:42:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: mali-c720: data race and TOCTOU in
  mali_c720_tpg_set_fmt()
--

commit b49c29564c2cfebc594651a31346d66545ec7745
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: mali-c720: Add test pattern generator subdevices

This commit adds V4L2 subdevice support for the two internal test pattern
generators in the Mali-C720 ISP, linking them to the input frontend when
reported by hardware discovery and exposing test pattern selection and
blanking controls.

> diff --git a/drivers/media/platform/arm/mali-c720/mali-c720-tpg.c b/drive=
rs/media/platform/arm/mali-c720/mali-c720-tpg.c
> new file mode 100644
> index 0000000000000..26fb653ca1aac
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-c720/mali-c720-tpg.c
> @@ -0,0 +1,584 @@

[ ... ]

> +static int mali_c720_tpg_set_fmt(struct v4l2_subdev *sd,
> +				 const struct v4l2_subdev_client_info *ci,
> +				 struct v4l2_subdev_state *state,
> +				 struct v4l2_subdev_format *format)
> +{
> +	struct mali_c720_subdev *mdev =3D v4l2_sd_to_mali_c720_sd(sd);
> +	struct mali_c720_tpg *tpg =3D mali_c720_sd_to_sd(mdev, struct mali_c720=
_tpg);
> +	struct v4l2_mbus_framefmt *fmt;
> +	const struct mali_c720_mbus_format_info *cfg;
> +	struct mali_c720_mbus_format_match match;
> +	unsigned int min_vblank, max_vblank, def_vblank;
> +
> +	if (format->which =3D=3D V4L2_SUBDEV_FORMAT_ACTIVE &&
> +	    media_entity_is_streaming(&sd->entity))
> +		return -EBUSY;

[Severity: Medium]
Can this media_entity_is_streaming() check race with pipeline startup and
allow an active format change to bypass link validation?

VIDIOC_SUBDEV_S_FMT invokes mali_c720_tpg_set_fmt() with only the subdev
active state lock held, without media_dev.graph_mutex.  As a result,
media_entity_is_streaming() does an unlocked plain read of tpg->pad.pipe
while __media_pipeline_start() and __media_pipeline_stop() update
pad->pipe under graph_mutex.

During VIDIOC_STREAMON, __media_pipeline_start() visits the input sink pad
before tpg->pad, validates the tpg -> input link, and releases the TPG
active state lock before setting tpg->pad.pipe:

CPU0 (VIDIOC_STREAMON)          CPU1 (VIDIOC_SUBDEV_S_FMT)
__media_pipeline_start()
  ...
  v4l2_subdev_link_validate()
    lock TPG active state
    validate tpg -> input link
    unlock TPG active state
                                mali_c720_tpg_set_fmt()
                                  media_entity_is_streaming()
                                    reads tpg->pad.pipe =3D=3D NULL
                                      <-- data race
                                  overwrites active fmt & vblank
  tpg->pad.pipe =3D pipe
...
mali_c720_tpg_configure()
  programs mutated format  <-- bypasses link validation

mali_c720_tpg_configure() can then program the TPG hardware with a format,
resolution, and vblank range that no longer match the validated input/ISP
pipeline and allocated raw DMA buffers, leading to pipeline errors, stalls,
or corrupted frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D13
