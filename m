Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419349;
	b=CkEHFnZUwsXSK4tobBW8vn9/f/YgHiyZOL7ZwaFVJAlPZTGBuyC3SnyNNwcIAfSXNfyU
	 tBQpLYKajvEkrr87leMbBSC/q3es168A3lQkdmGJ0adL7dqUrZ3LyyJlegtfwNvXiosMK
	 ZrdBXQK4rm7aGE+Cw7kd9OSIxZqgYzz3VX1zdE+n8zANvUKEHIiTyPPt5EdnIUAzl6KlP
	 ep1UiSfd9BqxS21n8sj+pTx5UjClgWZP5JlgOhg2L5tmh+svdkiqCKUIxxwvflYsPZsAA
	 G6o484cBFt+0cHpEoD6qZawhfS3U04b+2/sxRpeFB/jjs/5V41kkshncAot+26nYrTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Upi4Z9/HB3i5bwm/vWEDLE5BwCN0LnQT+ToLchO5IW0=;
	b=PRw3rctQmnFdc7/cVa3cl9OqM86hOBTMCDbzwCZnpXk//VqSlXmGHY/2E7D5sEdJrEr0
	 FmswJOa2OuPzUeKLNRGibQwV+Fa4UrU/2rQaSPoFQSTRINxs5gajjJ+WILVmI43WitWDl
	 e1/tJQkWgXe6c4vNMk5LIm8p5TdN33CK7AwYnVGIBawLi8qeuyiBEy4TYjsnGJR6r5J+L
	 qX8PaGRnu/OWpv4PPDekltOhTADqPZP30/JOw7fJPPyhtsblRBmt/EWSZB90zY/ptqV2K
	 cr8CEKMaGfpU8VQrlGdOM1EPDkh0e7a0ezvmYsJ4EDX8QFQq0vS8VLJERE31T3iUuPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4xMDgHa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4BD606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4xMDgHa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3B6D1F00936;
	Wed, 16 Dec 2026 11:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419349;
	bh=Upi4Z9/HB3i5bwm/vWEDLE5BwCN0LnQT+ToLchO5IW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H4xMDgHa/xoIhp20AeaYTg/+z21rWHE94yYoBGqtsx6q7FE64EH3bOh6Yoch/VDni
	 0TVpTtn1bLy4IwQ88fUVp22ebGcIXRt9WoG54WHIqvlTAty5PL+UIERTpiBKYsOZm/
	 f4ZNSrp2YSjadLvDilBJpjpVncikV+ROFdL11tj411Ge/LR9XoQUVvItDhZlpmRBLs
	 bazBcByr6G3aY+64rxMwbOzpGtSWeo+A0m3IarDHvpwKVgaXPlkHWX+OXdrM7k8Wf5
	 546qdN+mAX/NDbVjS8Tv9upJNScJReWgwIjvDi2QkYSCarH+gsR0tMMc9CWcHPTP38
	 U+xPP/fF1Lzag==
Message-ID: <sashiko-outbox-272853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 5/5] media: docs: Document the MediaTek AIE driver
 and its metadata format
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261216103924.1202381-6-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
 <20261216103924.1202381-6-justin.yeh@mediatek.com>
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
Date: Wed, 16 Dec 2026 11:09:08 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Low] media: docs: missing v4l2-meta-fmt-mtfd-result Sphinx label
- [Low] media: docs: wrong 4096x4096 max image size in mtk-aie.rst
- [Low] media: docs: wrong v4l2_ext_control.string field for U32
  controls
- [Low] media: docs: false claim that source image fields are absent
  from controls
- [Low] media: docs: mtk-aie.rst queues metadata capture buffer in a
  request
- [Low] media: docs: V4L2_CID_MTK_AIE_INIT misdescribed as per-frame
  request control
- [Low] media: docs: ROI, rotation, and padding narrowed to FD mode in
  metafmt doc
--

commit 6cf48a4e7397aa216de594b1aba2c1fe43686c84
Author: Justin Yeh <justin.yeh@mediatek.com>

media: docs: Document the MediaTek AIE driver and its metadata format

This commit adds userspace documentation for the MediaTek AIE driver and
its V4L2_META_FMT_MTFD_RESULT metadata format, and adds both pages to the
media documentation index.

> diff --git a/Documentation/userspace-api/media/drivers/mtk-aie.rst b/Docu=
mentation/userspace-api/media/drivers/mtk-aie.rst
> new file mode 100644
> index 0000000000000..efb12b2f11b51
> --- /dev/null
> +++ b/Documentation/userspace-api/media/drivers/mtk-aie.rst
> @@ -0,0 +1,58 @@

[ ... ]

> +Output queue
> +	Accepts raw images up to 4096x4096 pixels in ``V4L2_PIX_FMT_NV12``,

[Severity: Low]
Should this say 2047x2047 instead of 4096x4096?  MTK_FD_OUTPUT_MAX_WIDTH
and MTK_FD_OUTPUT_MAX_HEIGHT in mtk_aie.h are 2047U, and aie_check_cfg()
rejects larger dimensions with -EINVAL.

[ ... ]

> +The driver can be exercised with a small userspace program that sets
> +``V4L2_CID_MTK_AIE_INIT``, queues a raw image and a metadata buffer in a
> +request and prints the faces that come back. No such program is shipped

[Severity: Low]
Can the metadata capture buffer be queued in a request?
mtk_aie_queue_init() only sets supports_requests on src_vq, so passing
V4L2_BUF_FLAG_REQUEST_FD for the metadata buffer fails with -EBADR in
vb2_queue_or_prepare_buf().  metafmt-mtk-aie.rst also notes that the
capture buffer is queued normally.

> diff --git a/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst b/=
Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
> new file mode 100644
> index 0000000000000..5a12a31d38342
> --- /dev/null
> +++ b/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
> @@ -0,0 +1,88 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. c:namespace:: V4L
> +
> +.. _v4l2-meta-fmt-mtk-aie:

[Severity: Low]
Should this label be v4l2-meta-fmt-mtfd-result (or have an alias or an
exception in videodev2.h.rst.exceptions)?  videodev.rst generates
cross-references for videodev2.h with :warn-broken:, so
V4L2_META_FMT_MTFD_RESULT expects a v4l2-meta-fmt-mtfd-result target and
emits a Sphinx warning without it, breaking SPHINXOPTS=3D-W builds.

[ ... ]

> +The driver uses the media request API. The per-frame parameters are carr=
ied
> +by two request controls, defined in ``linux/mtk_aie_v4l2_controls.h``:
> +
> +``V4L2_CID_MTK_AIE_INIT``
> +	One-time engine setup, a ``struct v4l2_mtk_aie_init``. It bounds the
> +	pyramid size and sets the face detection threshold. It is a compound
> +	U32 control, so it is set with :c:func:`VIDIOC_S_EXT_CTRLS` and takes
> +	effect when streaming starts, not per request.

[Severity: Low]
Should this avoid calling V4L2_CID_MTK_AIE_INIT a per-frame request
control?  As the next paragraph notes, mtk_aie_vb2_start_streaming()
consumes it once when streaming starts on the output queue.  Because its
default value is all zeros and aie_init() rejects zero pyramid dimensions
with -EINVAL, the userspace sequence below also needs to mention setting
V4L2_CID_MTK_AIE_INIT before VIDIOC_STREAMON.

> +``V4L2_CID_MTK_AIE_PARAM``
> +	Per-frame parameters, a ``struct v4l2_mtk_aie_param``. It selects the
> +	operation mode and, for face detection, the region of interest,
> +	rotation, padding and pyramid layout.

[Severity: Low]
Are region of interest, rotation and padding really limited to face
detection?  aie_update_cfg() applies them in ATTRIBUTEMODE as well, and
mtk-aie.rst notes that only the pyramid layout is specific to face
detection.

> +Both are ``V4L2_CTRL_TYPE_U32`` compound controls, so the payload is pas=
sed
> +in ``v4l2_ext_control.string``.

[Severity: Low]
Should this say v4l2_ext_control.p_u32 (or ptr) instead of
v4l2_ext_control.string?  Per videodev2.h and vidioc-g-ext-ctrls.rst,
string is for V4L2_CTRL_TYPE_STRING controls, whereas V4L2_CTRL_TYPE_U32
controls use p_u32.

[ ... ]

> +The source image format, width, height and stride are not part of the
> +controls; they are taken from the format negotiated on the output queue =
with
> +:c:func:`VIDIOC_S_FMT`.

[Severity: Low]
Is this accurate?  struct v4l2_mtk_aie_param includes src_img_fmt,
src_img_width, src_img_height and src_img_stride, and mtk_aie_prepare_job()
overrides the VIDIOC_S_FMT output format with any non-zero values in those
fields, falling back to VIDIOC_S_FMT only when userspace leaves them zero.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103924.1202=
381-1-justin.yeh@mediatek.com?part=3D5
