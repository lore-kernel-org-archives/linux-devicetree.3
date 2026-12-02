Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206477;
	b=Lrf6OtIOUnJMY0mGsr8Rtn5NuaxrHiHOMFKSIUDIkC8d8Y/att32E3VUugwQtIvIJ5Yn
	 9XU+dInRNaPGTJB3634bg9HKD1zpRwcN2WX40XgKGkoy2gjgQyh3qUDIG82mASRg8nc0u
	 R3o1YXt0QDWkplLAkOC0TO4qRuX4FyQNMa9ley7VqbTUoi+hkc76Ya7WhCDjHbTj4E0ZS
	 PDjA8hUdLHJe/AyuNJHmv2fr5xfTSwXJ59qIHJ4dKFpCD4E9JdfWgENNB8pUP4Qav+FER
	 FUe9EpHwKw3qhGr3l+ywNEzVgAjlLDJtg5WUtk1jhrdjZ183KRe4XNmrKm3FyUN4Fjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=caF+LzFyhBeWUiE36cmLEJrGbQS/did+lxFG6LMivbg=;
	b=goc90Cn/Jn8O5sIe/RNyLjgOFEKvpcd/vS5tOvkvZqbiu077KtDvGwHSxyQfL3Mq2z6R
	 IRreq1pLR1vaLLMngCJH+dU9m2TYJj2sE4PmxPGEtPmgNj0k/04uID9dYm2gt9u/j6Km7
	 MgpNJlRGpOpFbZ5T/hSAIeu3XXugJRxmE3Or+/LNHaFMfJJbDZtTErZ9SZwHMKtzGgJr/
	 VQT5hUnkrkXsI8RZJ3PhrNYmKJxxRAq/m1kFeBDYWJvVOGzmuUPGQtEwhLaJf0f9vc1cQ
	 j6fJUGcX2Y+1WtqufdHEwbNkv0dWGLcs5GSvo7NCNfawufTnXTQPhX5vBh3mtmjbjeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyrkUaij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C325606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyrkUaij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF4071F0089B;
	Wed,  2 Dec 2026 10:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206477;
	bh=caF+LzFyhBeWUiE36cmLEJrGbQS/did+lxFG6LMivbg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kyrkUaijIgm/XVwWj1mzvPmaQYVy80p2FnD9Mj/Um8FcuYfZQ4eF2JFKHRQWu6YJu
	 Xgr7nLIguYpzfc7FmP5VwhtVxMwAxQWruBaJxev5gFe/Lbwcmazti3q906S3ShOn2z
	 TQr4hcBva7JdideFkk6IZnkZhLqqqa/S5D0jTahnKFA0ytb2lcUK0WYmSDjvGthB0k
	 wdk7cH83T6j4MJK3MpQXPHhbMU7K3oLnyc8c4PydrJY2y7pJVC5rc3Nnvhd9ur23Hg
	 WNM/JggL9ZkCJNA4nQl/cJJ4u5EWOAGg7tSkTrmXMk4UQ9dlSTZNgzEXh8VnRTtYBZ
	 GDGbapi5OJnZw==
Message-ID: <sashiko-outbox-245405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/23] media: qcom: camss: vfe: Add support for VFE
 980
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-10-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-10-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:14:36 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: qcom: camss: camss-vfe-980.c duplicates camss-vfe-1080.c
--

commit e20213dde33031da1100287d82f158904f28c1da
Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

media: qcom: camss: vfe: Add support for VFE 980

This commit adds VFE 980 hardware operations and attaches the VFE
resources for the SM8750 SoC.

> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-980.c b/drivers/=
media/platform/qcom/camss/camss-vfe-980.c
> new file mode 100644
> index 0000000000000..47f6c18190acf
> --- /dev/null
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-980.c
> @@ -0,0 +1,213 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * camss-vfe-980.c
> + *
> + * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module 980
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/iopoll.h>
> +
> +#include "camss.h"
> +#include "camss-vfe.h"
> +
> +/* VFE-980 Bus Register Base Addresses */
> +#define BUS_REG_BASE				(vfe_is_lite(vfe) ? 0x200 : 0x800)

[Severity: Low]
Could VFE 980 share drivers/media/platform/qcom/camss/camss-vfe-1080.c
instead of duplicating it into a new file?

Every register offset, client index macro, and callback in camss-vfe-980.c
is identical to camss-vfe-1080.c except for the BUS_REG_BASE addresses
(0x200 / 0x800 here vs 0x800 / 0x1000 in camss-vfe-1080.c).  Parameterizing
BUS_REG_BASE on vfe->camss->res->version, the same way camss-vfe-gen3.c
shares a single implementation across VFE generations, would avoid
maintaining two copies of the same code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-add-suppor=
t-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com?part=3D10
