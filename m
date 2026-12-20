Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742939;
	b=ugcDJvTbdFOwsY2BEbklOckUxoNGw4gVVKtDJPN0sghHfn5CTJ9Y9ZGSZbE3EVQDhR/Q
	 EgKb9RVvTigmlyQ1Rea3O4Nwj9Uno1bPKFD/c8r5juAjGa8Fsu4gamjIBL5qeFNhmuJGP
	 JJmVNv+T1CIYfN4885mclRO8epZBkLFG7CBzKaEAPhU4M9L4UOoBdhNVOZeMmWZE3TG5F
	 abzChR3FJEbpTPjz7ZfiIJRUIfZlNH7TM1P8WL6Yy574NzUIOqgg8VmTLa/DwU0nj6CXX
	 iaeKpKPnZJqQCyeXWD1naCeT9x6vA368r5izUPyS/8Y2XtfCM0TizMcbiewSyYgaAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=giyleTa/I3YOEI1vM7PZxHRBSqeVoZ8oxVDkK8/XWkI=;
	b=OzLf0hijVMf39WN1/N26kja7fqNGHCgbrG0QbzSgduZ/hGuk+KJzUEjYh4O8qLz+B2er
	 rpxOtpcRZDj0kao5x/AnZkfz+LiInd/g6m6tRu2fkq1LIqRR7I2DnKtdFP9UMN7GpTqPa
	 JANdOmen3pakMmbFNTjVxkLfiE5e8YTOc6Qrtfjto3t2lLhVtAOfyU9v84eWiqQ2cvKLu
	 6EBHOM1lkp8gybZvJ8FRSiMF1X6yhXD/N4LgmY4NLeK0uxjTyp8fbTKgQ1KRYejD1fDtD
	 zcIeCifimycB8qvnWObOGTCd5HRf9/2HxH3HhEmkpDEq+mz97PNyCvyoa/c3Elx23Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oM6BRIr3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D1C606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oM6BRIr3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841ED1F000DA;
	Sun, 20 Dec 2026 05:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797742938;
	bh=giyleTa/I3YOEI1vM7PZxHRBSqeVoZ8oxVDkK8/XWkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oM6BRIr3JUgsOTvgZ8aEDZ0KsdrgME81a7YAQ3AohAEIebTEEkS3t4b/gybl+PyXQ
	 2uNnc/+pcXb8nMY8//zoXqsi1fCIQ1/u3sZA+iBj31zO2yF+kJlPVt+JKoexq0eC+I
	 5YBQk2zWEYkf/TYrTRvZ+9USwbHroJNnAgl2Y1lNxwpAw3KFheJfJT4kiZ5vnE4c+D
	 9Yg2ME1IxCXHQY9lU4wg2OggJFyrwM93/kSh8M6EfCDWFAJm72vuoB0RP3yCwK2h3U
	 gKaOjzgPwFO1Lq+643QI9BSOQL8inEljw1hevPu4/gzVG9nFVujP7jvLaiZHTjfeNk
	 z/2IGyL7ultnw==
Message-ID: <sashiko-outbox-280110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-1-e4a5719727f0@gmail.com>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
 <20261220-lg-lh500wx1-panel-v1-1-e4a5719727f0@gmail.com>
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
Date: Sun, 20 Dec 2026 05:02:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: panel: missing reg in required for
  lg,lh500wx1-sd03
--

commit f2a855618a34169cd9bef4a8277c604201e84ed4
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

dt-bindings: display: panel: Document LG LH500WX1-SD03 properly

This commit moves the LG LH500WX1-SD03 panel binding out of
panel-simple-dsi.yaml into its own schema with separate vdd-supply and
vcc-supply regulators and a reset GPIO.

> diff --git a/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-=
sd03.yaml b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd0=
3.yaml
> new file mode 100644
> index 0000000000000..ab56fbab63665
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.ya=
ml

[ ... ]

> +required:
> +  - compatible
> +  - vdd-supply
> +  - vcc-supply

[Severity: Low]
Should reg be listed under required?

panel-simple-dsi.yaml previously required reg for this panel, and
mipi_dsi_host_register() skips DSI child nodes that omit reg.  Without
reg in required (right after compatible), dtbs_check will no longer
reject a panel node missing its virtual channel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-lg-lh500wx=
1-panel-v1-0-e4a5719727f0@gmail.com?part=3D1
