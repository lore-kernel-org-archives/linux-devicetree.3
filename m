Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903730;
	b=w+p/V6XtulNsSMIkdboToHCrEo83sR+Q/4RhZ8uW1beUBglJt77OuCCocJ/O1YI3gufl
	 64nRnOQfYtBBUk0QqJBMPbIKdKboKtkJIpWtWTq+gUDFOik7wM/vI0zM4Z6qqqKW1B2bg
	 gDr9adye/h95xDEqkxuJixOpI5/IkrQKBrpy/3sea5g/9Ey+HbGVqKf/lkYdzSAwz4RFN
	 /9pejS8wQsL8Mota4hIXexZRuQHVIOdKL9iqhecpk8jcUV2MJvpUOYWhH3F8E68rTG3e+
	 E5/hJqO4jkF78nIcR279h+1YQv2HO9xN41GoaxoGMagOJ7vS0MG7G/5WxgfxFwCIm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BYWN3VYfPgHa2n42SNivtyf8kmgx3SKMo7Vu/etLQ8M=;
	b=lRdV8VG1x5gHABgN9xNPbymVyk/TgjA003+NVGJFopO4ALIktVv0NGHl5cV4wAlaK61H
	 ksEsbTzuB5qwPB+7N3g4g2Lziw//vtZlP63MHVhEYOyXDd0a6ZZ+fm0LShVuwrWxipVKP
	 EowE4u/+MMe8NWitXzYwdNoyaZq9NGUoXF4xLtbjko7I9GiqkSIJGnxJ84laxAqWd/zwa
	 hFE2M98xgWKuwgM7MCtd+/39BDzHYldHJ70U9SttuN0yH9szBA3tq7OotKMAwfhDEFzak
	 TF8scxwCLs/6yKOSTdVjI+9IaPN/odtnCAv93+y9tNX0CgoD+BejFWj9lEdRmiIIDFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSi5foie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8170E606A31C
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSi5foie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC74E1F000C1;
	Sat, 28 Nov 2026 22:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903730;
	bh=BYWN3VYfPgHa2n42SNivtyf8kmgx3SKMo7Vu/etLQ8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSi5foiehqo6IWAiSSgHb4ixnM47R3ad8aXlIoR6d16AR3jZBig1wczmxwmi62+RN
	 tH+wTzDTWvR3uTnvIQv2w7VJACTighdAAl8pmeVrWT7xMZQr2bImgpaxVLwBsidyNi
	 21bfbjH+hMxL9pYmwmGylfaf8Spn2R5Vr/aBP0qBM11GFDlomd2nsYxhGLLsChzG+U
	 k8yxeqOCRWSMMu+ys49ZKRv9aMSLouefLen4aIwlMrS6FXk6dSxGif9Ctm8fN8RsWO
	 EOLyZe6gnhWWTwcOhBsxvETErzVIJuU5GnizY29ySXIm2T0edAvpYs3uqYpfhGku+T
	 wezbqTLtdqIwg==
Message-ID: <sashiko-outbox-239075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/17] media: v4l2-ctrls: validate vp9 tile_rows_log2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofus Forstreuter" <sofus.c@icloud.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261128-avd-v4-5-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
 <20261128-avd-v4-5-35ad7d52c842@icloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:08:49 +0000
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
- [Low] media: v4l2-ctrls: missing Fixes trailer for
  validate_vp9_frame()
--

commit 1ada1444fbd597671a6e73085c4ffdc493411791
Author: Sofus Forstreuter <sofus.c@icloud.com>

> media: v4l2-ctrls: validate vp9 tile_rows_log2
>
> tile_rows_log2 does not have a maximum specified in the spec, but it can
> be derived from 6.2.13 Tile info syntax:
>
> tile_rows_log2 =3D f(1)
> if (tile_rows_log2 =3D=3D 1)
>   tile_rows_log2 +=3D f(1)
>
> Reviewed-by: Neal Gompa <neal@gompa.dev>
> Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>

[Severity: Low]
Since validate_vp9_frame() omitted the upper-bound check on
frame->tile_rows_log2 when VP9 stateless decoder controls were added,
should this include a Fixes tag for stable backporting?

  Fixes: b88dbe38dca8 ("media: uapi: Add VP9 stateless decoder controls")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-avd-v4-0-3=
5ad7d52c842@icloud.com?part=3D5
