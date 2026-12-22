Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927792;
	b=EWYQucqnbstM2uY3/BuToGXUWrzClrFr7pOEmtRPdUPZsGGXQYZ1JP5QUa8Fnll9yl84
	 ZhSI2vDjKS5VQo9gpvmqSd285/GIuh8oR4i1oXw+4r6TbdvdgRJWZpugT/A4uRcay19/J
	 DPw312jiUqQXZiDcv73gsMaKjw5Eo8Dg+oM1qab23L7LDP8HP9oomV0hhe9c5bhWPhLYP
	 smQZebYH+RllVM4YwRTsmRF0PlbECiT3gM6T/OMJn3kpCq4AaWCCYAxSZ0xD9xfGVTjwA
	 apthN4WEWBheTryhbvLObWQIstlHA1cYF5QDRL4qZ33aSd+4GkVv0xXjvMjIV5gTlrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g+eEekkfGnFFGDIGBw3y8dElXNypVWiiJUzhq23jPIU=;
	b=PKdTn3orIsBVeQOms/CHhiUEskPQIu0jEHYbYbh8zbEcppM9Ep4mP3b3MOYR0sP6RC7k
	 uxHYppw/nWpURgO8IHXqmprkvKVrO8UOE25HDEHOGS5Zreoe/55g0i/AMkQxV5Jn04txH
	 ThOXZM2j8m5FFxaZVySKVHuKeb4esYlMLEhBBi43he4/SQl2O0iCXJF6QY10NssEp+R34
	 L28AsGPQS4c5nycR96roR1IB1X7fReEDKNQ8Qn4iCCQ4FPB1CulmujbcJ7DPe7hA0LsTr
	 fpvsvhnRjD6dhsv5hzrXCUH9pmkzuu86g2I+0Jcg4TrePO7c6LqaLLfQEFwGdl0bLsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky+aqWj8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5E1606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky+aqWj8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C234F1F000D9;
	Tue, 22 Dec 2026 08:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927792;
	bh=g+eEekkfGnFFGDIGBw3y8dElXNypVWiiJUzhq23jPIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ky+aqWj8/HF5dbblJK7GcSRH5GcVSD4XcwATDva2fsm2Toq8tfWRIN2aQHT/Dnq+T
	 w+jzsWgC7gtmS27yHr5OoxykqGd7ne7FdMNdRSoL5cB1qy5uDFT2de8WdcywMrP+Y2
	 IS+wTCuZKc/DC18bHNafUFybm+KXQzyV7u9AKq71bkLppKao8syFc2VXT64ylwUCVe
	 rJHsg4bqgAStPPTGMX65pVQjpdPlEw/YoN7S8beSTPfjXaAV0+CGE+Jm/ITCp6qMkd
	 /aMpXdcIS0/c61g3N+MLL9uKki5cB2FV4Yaa2ByCTHtaiM6W42B83NQsXnDm2VWIGH
	 v2l1ijDLU+0Yg==
Message-ID: <sashiko-outbox-283974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/11] drm/tidss: Remove the global
 dispc_common_regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-beagley-ai-display-v8-8-fabb678aefee@ideasonboard.com>
References: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
 <20261222-beagley-ai-display-v8-8-fabb678aefee@ideasonboard.com>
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
Date: Tue, 22 Dec 2026 08:23:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/tidss: REG() macro depends on implicit magic-named local
  variable dispc
--

commit 3dfa0320fb8c324c8649e5d181b22c52218bd351
Author: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

drm/tidss: Remove the global dispc_common_regmap

This commit removes the global dispc_common_regmap pointer and looks up
common register offsets via dispc->feat->common_regs instead.

> diff --git a/drivers/gpu/drm/tidss/tidss_dispc_regs.h b/drivers/gpu/drm/t=
idss/tidss_dispc_regs.h
> index 13ff00696c2e7..d0dfc3ad326cc 100644
> --- a/drivers/gpu/drm/tidss/tidss_dispc_regs.h
> +++ b/drivers/gpu/drm/tidss/tidss_dispc_regs.h
> @@ -47,12 +47,12 @@ enum dispc_common_regs {
>  };
> =20
>  /*
> - * dispc_common_regmap should be defined as const u16 * and pointing
> - * to a valid dss common register map for the platform, before the
> - * macros below can be used.
> + * The offsets of the common registers differ between the DSS versions. =
The
> + * macros below look up the offset from the common register map, and the=
y can
> + * only be used where 'struct dispc_device *dispc' is in scope.
>   */
> =20
> -#define REG(r) (dispc_common_regmap[r ## _OFF])
> +#define REG(r) (dispc->feat->common_regs[r ## _OFF])

[Severity: Low]
Should REG() avoid depending on a magic-named local variable dispc?
Documentation/process/coding-style.rst warns against macros that rely on
a local variable name in scope, and tidss_configure_oldi() already had to
add a local dispc just to use DSS_SYSSTATUS.

All common-register accessors (dispc_read(), dispc_write(), REG_GET(),
REG_FLD_MOD()) already take a struct dispc_device * explicitly, so REG()
ignores that argument and dereferences whatever dispc is in scope.  It
also couples tidss_dispc_regs.h to struct dispc_device in tidss_dispc.c.

Doing the common_regs lookup inside dispc_read() and dispc_write() and
switching the readl_poll_timeout() user in tidss_dispc.c to
read_poll_timeout() with dispc_read() would avoid this hidden dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-beagley-ai=
-display-v8-0-fabb678aefee@ideasonboard.com?part=3D8
