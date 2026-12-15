Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342349;
	b=w/vRSxNWTckPNRAvlqObdHv7NBBrppk/CTkrlwMoBtrqFTZjXMe6KakdM4vCvW2h7Zl1
	 CYTfK00GS4Up13KSzWFOg0NvQhcvTxLlM3H6Tity9T9tv1PAsP81WmyqieAkOseQ6rHsr
	 DMpl/m+PFo2kuV0W0soBNW3id68kxLuhrpqpuZ0U4vfmQQ7OsW3ocQeJs8NvaQ74bWvrf
	 tDf8ZJcW+xJRyWCIxHPm7XynewHu5Sb+AW4McOBYy4JO2yY9Yewp83m+6Vl89qCmpSaCC
	 YANb8ceHNRP8VLY41sikaolM4jhD/W/fdv7Ld+6D+guo2xuVhXVs3uli6UC9TTUvKOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vcjd8kRgHJMpjkyKLVaAqwJv6MOaA0QcfSTrCLRGA+M=;
	b=i94VCIdMfdWk49segeXxWN3AWgKWSQHoOlMVfpQ/7dYIl9o/xMTnT50fOQEzCmBIvhh0
	 zDcDiVkweMxAfe1aXEjbaXUB9Nxgzj4RM93wE+FcjBaYrmbJP/lWjqhoGv30ghNh+bWI1
	 zOxrRjubrv9vZHHiTC+IoWcI+KWAxcB3zIYlowl7t3cAS3x+pVV8v1x5aqa+Tk1mMVaOJ
	 lDyVq8x/un4w+eHqrytxki3vFCw/D92ZMaGbGG2R5kuE7gujexlkXGZjWBdUfq/DMMRy6
	 hxW51HPy4etx5+OkVW1htrd/8D9BPXeQUjT7yBNBpHWNZVQat6jKQq+ec8+7yGKbrMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOPjRk4g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7EC606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOPjRk4g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3951F00936;
	Tue, 15 Dec 2026 13:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342349;
	bh=Vcjd8kRgHJMpjkyKLVaAqwJv6MOaA0QcfSTrCLRGA+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DOPjRk4g4FDdaP4FclJaLgUHs03/Z99eXCAIr3+/dA+aj2NE5f4qMjaaV+opjqrTh
	 t3ifZ0secKDg6jdvoCxi6Gh0z91c1CDfuq/vlcVIzbaGP5LI1FcmpfJ5FmA6Qw4NMo
	 rF4x/oY/ZaZ+yJD+7bOrURZaFFSuQzrJd60e3FHo/ykE03NXvdc+E7XnzsSWJKB6zn
	 vA9bM6ArpzRvn7S18sUns1+tGd4ucnANrOeWUPfD+zz5wQb7W5AdeV9ZkS5dp23xr6
	 rOm5gTX5QcYqa+ic7iajlgUWWQzBC/+t23V5OYTRMlea2uBEvkNDelR1jer3tccCW0
	 DSDz9Rzu7ZU3w==
Message-ID: <sashiko-outbox-270716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/23] media: Documentation: Document Mali-C720
 statistics capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-18-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-18-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:45:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] media: docs: mali-c720 stats example deadlocks and races on
  S_FMT
- [Low] media: docs: unqualified V4L-namespaced C type refs in mali-c720
  docs
--

commit 4641ede8869afb4d6dff0b97f49175b353b79b5f
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: Documentation: Document Mali-C720 statistics capture

This commit documents the Mali-C720 3A statistics capture device, its
capability control, and the V4L2_META_FMT_MALI_C720_STATS metadata format.

> diff --git a/Documentation/admin-guide/media/mali-c720.rst b/Documentatio=
n/admin-guide/media/mali-c720.rst
> index e8c89e88fe280..952c136afba52 100644
> --- a/Documentation/admin-guide/media/mali-c720.rst
> +++ b/Documentation/admin-guide/media/mali-c720.rst

[ ... ]

> @@ -317,6 +318,39 @@ then configure a capture format like NV12:
>      media-ctl -l "'mali-c720 fr 0 pipe':2->'mali-c720 fr0-yuv':0[1]"
>      yavta -f NV12 -s 1920x1080 -c10 /dev/video1
> =20
> +.. _mali-c720-3a-stats:
> +
> +Capturing ISP Statistics
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The ISP is capable of producing statistics for consumption by image proc=
essing
> +algorithms running in userspace. These statistics can be captured by que=
ueing
> +buffers to the `mali-c720 3a stats` V4L2 device whilst the ISP is stream=
ing.
> +
> +Each successfully captured statistics buffer carries the processed frame=
's
> +sequence number in its :c:type:`v4l2_buffer` ``sequence`` field. This ma=
tches
> +the sequence number of image buffers produced from the same frame.

[Severity: Low]
Will Sphinx resolve v4l2_buffer here without the V4L namespace prefix?

v4l2_buffer is declared inside the V4L C namespace in
Documentation/userspace-api/media/v4l/buffer.rst, so an unqualified lookup
from the global namespace fails to link and triggers unresolved reference
warnings in nitpicky builds.  The same applies to v4l2_meta_format in
Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst (declared
in dev-meta.rst under the V4L namespace).

Qualifying them as V4L.v4l2_buffer and V4L.v4l2_meta_format resolves both
references without moving the mali-c720-config.h kernel-doc symbols out of
the global namespace.

> +Only the :ref:`V4L2_META_FMT_MALI_C720_STATS <v4l2-meta-fmt-mali-c720-st=
ats>`
> +format is supported, so no format-setting need be done:
> +
> +.. code-block:: none
> +
> +    # We assume the media graph has been configured to support RGB24 cap=
ture
> +    # from the mali-c720 fr0-rgb V4L2 Device, which is at /dev/video0. T=
he
> +    # statistics V4L2 device is at /dev/video2. Run the capture processes
> +    # concurrently so that both video devices start streaming:
> +
> +    media-ctl -l "'mali-c720 isp':2->'mali-c720 3a stats':0[1]"
> +    yavta -f RGB24 -s 1920x1080 -c10 /dev/video0
> +    yavta -c10 -F /dev/video2

[Severity: Low]
Won't running these two yavta commands as written hang indefinitely?

With the statistics link enabled, mali_c720_pipeline_ready() keeps the ISP
stream disabled until every linked video device calls VIDIOC_STREAMON.
Running the first yavta in the foreground starts only /dev/video0, so it
waits forever before /dev/video2 is launched.

Simply backgrounding both commands also introduces a race: if /dev/video2
calls video_device_pipeline_start() before /dev/video0 runs VIDIOC_S_FMT,
mali_c720_s_fmt_vid_cap_mplane() rejects the format change with -EBUSY.
Configuring the /dev/video0 format beforehand and then launching both yavta
commands concurrently with & and wait avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D18
