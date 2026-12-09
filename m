Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822053;
	b=x5T3Q9bPbzlA7puxXkKyl/u5W4NGFYW0eU7uoIfG8muRY6kQk4KwvErHoL/AD8scdIU7
	 AIdpvdHFe0NFJBahpgrF2iddTuA6SrcnHLpUszOcGQ/4k4kGmV2tvn93COwKQLeZAMc/T
	 0KFE+T2Mpm7zV4L5fF33B3gv9eATQFJCRZQXgVKpVELmnFc2sWn4uKGJLd3NtDzoU2I0H
	 v9k/cn/uCfcmfi5bM1nbqvGf7hMp4dVmeuOqriSWu1v2lFItXvgAEi0w4HMhADsQbuKcp
	 jqb7U5h7YVvlWqFibRw7Il5H9PV1/6hlKYvvb2g+UMT96DM8b5y9ZbMFGqVd1SUFJSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2H03/m5QhcLoDtfb9W6lNyHoSnoEw16mab99iBwrSDo=;
	b=dUqa4m0o6kSrZRcmyA5+wC7+jzYn+zMGbr7S+p4ElHqZQGTNmEAKc+RirjBa3gVGCoib
	 j88la+M9lOtFJScqefgM8Trr5yR2tikl5EuRJ1xS6p7kt3O2WNIKtJrBHHHF3YnA7xSgm
	 ae6Kv/icbQrp7iXBKRJ90k/xf+9TZ6gl7n6zn68jufJQPJgGRB5SKGzW7tOtTzqiOTVzg
	 Y8NV/mze7YOs+qbKvVcJGsimf0EjeIf95DcNy/F8oZYr+oDVKYtV993kQKZRiobRmPqhH
	 7Bc5XCIQX8bjIlHYzTxyhpjPUWdPZevdNz/qOxm8nrApISNzE/UgB/JU1hAzj05t0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2XHvYcF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE8C606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2XHvYcF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9901F00A06;
	Wed,  9 Dec 2026 13:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822052;
	bh=2H03/m5QhcLoDtfb9W6lNyHoSnoEw16mab99iBwrSDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a2XHvYcFibOYrWNPXjjE+lbPMVB+V022wgWlcLLDSBOuasTgE1N5uJQw8zdeKSHdz
	 72Okh5IMbZLXX+K/WgaRjW6YjSer9sR4oDycv2jI3ELdrpjQO4WD76bXTtCxm0N2QE
	 JN2+5NjlGBhLX0rMOKq+sO7tihTDgUG4FI/IOqmxfQmTRvlQmcJAQ7g92tTPt9vK57
	 WCnXc7EXJmK4I9yNVcvzy0cNXCa5X1MRZlWSqwCPM3QhrJJsOi6Ucb1v8wyrupfsNl
	 hDMY0wYqgx5StkoRgMX6UOUER+YpGmpVJRdBA5UsXI5PfR9tmoDbraiHBOk1UqCs5t
	 Z52T76SRFEZVg==
Message-ID: <sashiko-outbox-258781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/5] media: docs: Document the MediaTek AIE driver
 and its metadata format
Reply-To: sashiko-reviews@lists.linux.dev
To: "Justin Yeh" <justin.yeh@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261209130227.1089985-6-justin.yeh@mediatek.com>
References: <20261209130227.1089985-1-justin.yeh@mediatek.com>
 <20261209130227.1089985-6-justin.yeh@mediatek.com>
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
Date: Wed, 09 Dec 2026 13:14:12 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Low] media: docs: new mtk-aie reST documents missing from Sphinx
  toctrees
- [Low] media: docs: non-existent V4L2_PIX_FMT_VUYV listed instead of
  UYVY
- [Low] media: docs: ROI, padding, and rotation inaccurately restricted
  to FD mode
- [Low] media: docs: wrong ioctl and timing documented for
  V4L2_CID_MTK_AIE_INIT
- [Low] media: docs: wrong v4l2_ext_control field documented for U32
  controls
- [Low] media: docs: mtk-aie docs tell userspace to queue capture buffer
  in request
- [Low] media: docs: wrong ioctl name MEDIA_IOC_REQUEST_QUEUE in
  metafmt-mtk-aie.rst
- [Low] media: docs: metafmt-mtk-aie.rst contradicts v4l2_mtk_aie_param
  fields
--

commit 5ad5908f132e7fca6121db7ac6aec3b213b949d9
Author: Justin Yeh <justin.yeh@mediatek.com>

media: docs: Document the MediaTek AIE driver and its metadata format

This commit adds userspace documentation for the MT8188 MediaTek AIE
driver and the V4L2_META_FMT_MTFD_RESULT metadata format, including the
request and control sequence.

> diff --git a/Documentation/userspace-api/media/drivers/mtk-aie.rst b/Docu=
mentation/userspace-api/media/drivers/mtk-aie.rst
> new file mode 100644
> index 0000000000000..aaf85ffbf4eab
> --- /dev/null
> +++ b/Documentation/userspace-api/media/drivers/mtk-aie.rst
> @@ -0,0 +1,57 @@
> +.. SPDX-License-Identifier: GPL-2.0

[Severity: Low]
Should both new documents be added to their respective Sphinx toctrees?
Neither mtk-aie nor metafmt-mtk-aie is listed in
Documentation/userspace-api/media/drivers/index.rst or
Documentation/userspace-api/media/v4l/meta-formats.rst, so make htmldocs
emits a warning for each file and fails under strict doc builds.

[ ... ]

> +Output queue
> +	Accepts raw images up to 4096x4096 pixels in ``V4L2_PIX_FMT_NV12``,
> +	``V4L2_PIX_FMT_NV12M``, ``V4L2_PIX_FMT_NV16M``, ``V4L2_PIX_FMT_NV61M``,
> +	``V4L2_PIX_FMT_YUYV``, ``V4L2_PIX_FMT_YVYU``, ``V4L2_PIX_FMT_VUYV``,
> +	``V4L2_PIX_FMT_VYUY`` or ``V4L2_PIX_FMT_GREY``.

[Severity: Low]
Should V4L2_PIX_FMT_VUYV be V4L2_PIX_FMT_UYVY?  V4L2_PIX_FMT_VUYV does
not exist in videodev2.h, and mtk_aie_img_fmts[] in mtk_aie_v4l2.c
registers V4L2_PIX_FMT_UYVY.

[ ... ]

> +Face attribute analysis (``V4L2_MTK_AIE_MODE_ATTR``)
> +	Classifies a face and reports age, gender, race and an "is indian"
> +	result. The attribute engine takes a whole image and reports one
> +	value per output channel.

[Severity: Low]
Does the attribute engine really take only a whole image?  In
mtk_aie_drv.c, aie_check_cfg(), aie_update_cfg(), aie_config_y2r() and
aie_config_attr_network() validate and apply en_roi/src_roi,
en_padding/src_padding and rotate_degree in ATTRIBUTEMODE as well as
FDMODE; only the pyramid layout is specific to face detection.

The same restriction is stated for V4L2_CID_MTK_AIE_PARAM in
Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst.

> diff --git a/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst b/=
Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
> new file mode 100644
> index 0000000000000..90d287d8c87ce
> --- /dev/null
> +++ b/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst

[ ... ]

> +The driver uses the media request API. The per-frame parameters are carr=
ied
> +by two request controls, defined in ``linux/mtk_aie_v4l2_controls.h``:
> +
> +``V4L2_CID_MTK_AIE_INIT``
> +	One-time engine setup, a ``struct v4l2_mtk_aie_init``. It bounds the
> +	pyramid size and sets the face detection threshold. It is set once
> +	before the first request, with :c:func:`VIDIOC_S_CTRL`.

[Severity: Low]
Can userspace set V4L2_CID_MTK_AIE_INIT with VIDIOC_S_CTRL, or only
before the first request?

V4L2_CID_MTK_AIE_INIT is registered as a V4L2_CTRL_TYPE_U32 array
control, so v4l2_s_ctrl() rejects VIDIOC_S_CTRL with -EINVAL; userspace
has to use VIDIOC_S_EXT_CTRLS instead.

It is also not a per-frame request control: mtk_aie_vb2_start_streaming()
consumes it via mtk_aie_hw_connect() -> mtk_aie_hw_enable() -> aie_init()
when VIDIOC_STREAMON runs on the output queue, and aie_init() returns
-EINVAL if pyramid_width or pyramid_height is 0.  It therefore has to be
set before VIDIOC_STREAMON on the output queue.

[ ... ]

> +Both are ``V4L2_CTRL_TYPE_U32`` compound controls, so the payload is pas=
sed
> +in ``v4l2_ext_control.string``.

[Severity: Low]
Should this say v4l2_ext_control.p_u32 (or ptr) instead of
v4l2_ext_control.string?  The string member is for V4L2_CTRL_TYPE_STRING
controls, whereas V4L2_CTRL_TYPE_U32 controls use p_u32 with size set to
the byte size of the structure.

[ ... ]

> +2. Queue the image buffer and the result buffer with ``VIDIOC_QBUF``, us=
ing
> +   the request file descriptor as the buffer's request.

[Severity: Low]
Can the result buffer be queued with a request file descriptor?
mtk_aie_queue_init() sets supports_requests =3D true only on the output
queue (src_vq) and leaves it false on the metadata capture queue
(dst_vq), so queueing the capture buffer with V4L2_BUF_FLAG_REQUEST_FD
fails with -EBADR in vb2_queue_or_prepare_buf().

The same claim appears under "Test tools" in
Documentation/userspace-api/media/drivers/mtk-aie.rst.

[ ... ]

> +4. Queue the request with ``MEDIA_IOC_REQUEST_QUEUE``.

[Severity: Low]
MEDIA_IOC_REQUEST_QUEUE does not exist in include/uapi/linux/media.h;
the ioctl name is MEDIA_REQUEST_IOC_QUEUE.

[ ... ]

> +The source image format, width, height and stride are not part of the
> +controls; they are taken from the format negotiated on the output queue =
with
> +:c:func:`VIDIOC_S_FMT`.

[Severity: Low]
Is this accurate?  struct v4l2_mtk_aie_param includes src_img_fmt,
src_img_width, src_img_height and src_img_stride, and
mtk_aie_prepare_job() uses any non-zero values from those fields in
preference to the output queue format, falling back to VIDIOC_S_FMT only
when userspace leaves them set to 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209130227.1089=
985-1-justin.yeh@mediatek.com?part=3D5
