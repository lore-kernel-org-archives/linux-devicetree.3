Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955284;
	b=zmtPH7rgBQVKYSYFxAnl6QGaHXwIN7VV7GbYiTpqB72SB/HIt/iHTFpBPLk16ymff2mh
	 dGE/ZqOgomEWUZP2FSJnMhuCHYqaB7ERYfUokTXgt1tf7Q4M+paYQi9ITZcpItVjpEScO
	 kauDzomuVcuPJ9PPn5nRXJsgfxVNzxPTw98RSmomr4L2cHdI/w0D9zlGO6vckcelymoLL
	 wT/v56KueRaHuT+SCb5bpxUd7DQCR3ECszEAUBxme1Ru+9+0z0C/4NDYq8DRVqeEqiW2H
	 BDJ8mhG0EsADFJpWcs6+B122tXzkO1mmtmK9PTUESEoJVo1ITSkycLTcd/R4S1Y/lvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9IfAj2WF/cefWSI/R2f21PaThqvIFZ8Y3yUM0ga4iF0=;
	b=HtEntOdse1HqyWw/Kzcj3Zi+EvmPgD15QH/az/r1m/9LM3ftqgSbCAilfdlpgZXv5klW
	 bHy+TTWetKVC6lNKa7ZUlJV0zDvemiKdT5vCuZWUWPRaQBXqOc18xGIez/XLtWtiJq/k9
	 6Qp8C2jcLXSfhxJV5KlyOzw5yvdzp6pvnoKByQl3RG+FoXgarTUtnlY2imE2LSutVtsj8
	 hE6TT0yGopvUAWbH4/RIfPU5+c+L578CIskaVZr92N/NS+IyLktyAmvp/ncuicVwjyEDg
	 Zhg3EnhiBR4DkQVkW14pPf+PMxfPP7ZTDjOuUdSMLNJEdor7wLcnhgz5QFZIoUHBVGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksu53odc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE86606A31A;
	Tue, 22 Dec 2026 16:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksu53odc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937D41F000D9;
	Tue, 22 Dec 2026 16:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955283;
	bh=9IfAj2WF/cefWSI/R2f21PaThqvIFZ8Y3yUM0ga4iF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ksu53odcT2spDnKXs9VQoiwlXymKQHD8FbV/z33fMWgAIl+Bynp1lBwresWx+TZcZ
	 AB9blWlf8lMSuw8jDyjqcVTo3AggXyPIlf9MkxXwvx9zNfpa7aKUxDTpxPJs1KjrlL
	 vBwa38SMkxv7xvpaLIdi0ubQgj9c5A6jQWxp05TeVBscJVtGqGWcRoJ/Lzt90uFUi/
	 IL3iC8cG2cHuTu45GxGtohbEVSjlqj2ZsYIm/qr1C2KxaRiqYtNHE254bB4RhJ8Ejo
	 MfD1R6U2s+M26jlt67V2cLWP+YuFJl2s2qzx07P7A8DxV8Dw27/WN7u4j9rRdyaUxo
	 8JzIiI5g90e4g==
Message-ID: <sashiko-outbox-284569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 4/8] media: Documentation: uapi: Add qcom-camss ISP
 params documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-camss-isp-ope-v15-4-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
 <20261222-camss-isp-ope-v15-4-ad8c9aa52cef@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 16:01:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: V4L2_META_FMT_QCOM_ISP_PARAMS documented without uAPI
  definition
- [Low] media: doc: commit message references nonexistent
  qcom-camss-config.h
- [Low] media: doc: block ENABLE/DISABLE flag semantics contradict
  v4l2-isp and OPE
- [Low] media: doc: normalised scaling claim contradicts GLUT and CC
  uAPI blocks
--

commit 282232260acbb049c7ade9b895ed3400a9de955b
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

media: Documentation: uapi: Add qcom-camss ISP params documentation

This commit adds userspace API documentation for the Qualcomm CAMSS ISP
parameters metadata format (V4L2_META_FMT_QCOM_ISP_PARAMS) and registers
the new page in the V4L2 metadata formats index and MAINTAINERS.

> extensible ISP parameters system, with per-block structs defined in the
> qcom-camss-config.h uAPI header, and is designed to be shared by any

[Severity: Low]
Should this reference include/uapi/linux/media/qcom/camss-config.h
instead of qcom-camss-config.h?  No qcom-camss-config.h header exists,
and metafmt-qcom-isp.rst includes kernel-doc from
include/uapi/linux/media/qcom/camss-config.h.

> diff --git a/Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst b=
/Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst
> new file mode 100644
> index 0000000000000..3f893617fdbc6
> --- /dev/null
> +++ b/Documentation/userspace-api/media/v4l/metafmt-qcom-isp.rst
> @@ -0,0 +1,154 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. c:namespace:: V4L
> +
> +.. _v4l2-meta-fmt-qcom-isp-params:
> +
> +**************************************
> +V4L2_META_FMT_QCOM_ISP_PARAMS ('QCIP')
> +**************************************

[Severity: Medium]
Where is V4L2_META_FMT_QCOM_ISP_PARAMS ('QCIP') defined?

Neither this commit nor any other patch in the series defines
V4L2_META_FMT_QCOM_ISP_PARAMS in include/uapi/linux/videodev2.h or adds
a description entry to v4l_fill_fmtdesc() in
drivers/media/v4l2-core/v4l2-ioctl.c.

As a result, userspace cannot compile against the documented macro, and
the follow-up OPE driver patch fails to build when ope_g_fmt_meta() and
ope_enum_fmt_meta_out() reference it.

[ ... ]

> +module revision accepts the same block. Step revisions of a module are n=
ot
> +named, as they only change how many bits a field consumes; blocks expres=
s such
> +fields as a normalised value that the driver scales to the module it dri=
ves. A

[Severity: Low]
Does the claim that width-varying fields are normalised and scaled by
the driver hold for all blocks documented on this page?

In include/uapi/linux/media/qcom/camss-config.h, embedded via kernel-doc
below, struct camss_params_glut_v1_5 documents its LUT entries in raw
hardware output width (0x00 to 0xFF, with upper bits ignored) rather
than normalised values.

struct camss_params_color_correct_v1_3 similarly documents its k offsets
in raw hardware bit-width ("typically 9s effective") without driver
scaling.

[ ... ]

> +A block carrying ``V4L2_ISP_PARAMS_FL_BLOCK_DISABLE`` bypasses the
> +corresponding hardware module. Any other block updates the module's
> +configuration and leaves it enabled. Blocks omitted from a buffer keep t=
heir
> +previously programmed configuration and enable state; until userspace su=
bmits
> +a block for a given module, the driver's default configuration applies.

[Severity: Low]
Does this match the V4L2 ISP flag contract and the OPE driver?

v4l2_isp_params_validate_buffer() in drivers/media/v4l2-core/v4l2-isp.c
rejects a block carrying both V4L2_ISP_PARAMS_FL_BLOCK_ENABLE and
V4L2_ISP_PARAMS_FL_BLOCK_DISABLE with -EINVAL rather than bypassing the
module.

Also, v4l2-isp.rst specifies that omitting both flags only updates an
active block, and the OPE driver's camss_isp_params_copy_block() keeps
the prior enable state when neither flag is set, so a zero-flag block
does not re-enable a disabled module.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-camss-isp-=
ope-v15-0-ad8c9aa52cef@oss.qualcomm.com?part=3D4
