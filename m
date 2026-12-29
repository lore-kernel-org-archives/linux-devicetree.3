Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554874;
	b=oalusIU31xpeSnPvzQ9hGdthDGJDJzjCHa/VQKRpHtCptkBX9MB666DyXb3D+TF0zrYX
	 88Y0zSKIrC5e/CRjQRwL/vTsEYeCcnOB4vxe5YUXSe/DJroCw+IjcLZmhxs+XkxKfRoXT
	 mr/dZ6Do8GMLYIV4bVHdBV+HfDkcgcTgV1hMxA6KMxBAcbmBkkv5eXm0mqUitqsDHOcrs
	 wJ3iZ8UaoI87f0XaGtZBwkFtcn/FgNmRx1hNzsv9Kjbnj11yyZm4N23u+CHJYWdhp2RQK
	 qBX0uHRlXf/6lekYAuNUeVHZGKQWGlKNRRR0H2132vuv0LgwnMdcEZG+bQKw0mbhWwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cxmowIB79TAF2G3aCCb4CV0V0RZFCU9YacfRKyfUVk8=;
	b=rUKNhRaMBjItvZvwROfY/U33dLCdUskiZB7pe2zjPLBpra+Z/k85iO4wZvRyoPBDuZFh
	 LU8PUlSZoDgmWNEbcYT68i/FbUUaqMryt9hzMVHD7dM0EIcGwtZjVFYPtg9ZbnXzDZKsm
	 /Xu7N6aCW16RekQ3H2PguUeWZBNzsF5rv2DdUI/7m3kYsrA1rbnQ+lJ1BlRse3ZtZrQTG
	 chyXf7EeCh99kLDVRZ1l/emQdsnth6NoKPjN0GRseF/0TIKt9noLJOmx0Fd2cjoRa2WRG
	 IEFaYe/K2fXrp8ueqmdQTWz4Pkekb+tEw79qq+jfmCATZeDlOoHV5pvJryvXEGf6Z1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Md+Okep7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676BD606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 14:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Md+Okep7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFDB21F000DA;
	Tue, 29 Dec 2026 14:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554874;
	bh=cxmowIB79TAF2G3aCCb4CV0V0RZFCU9YacfRKyfUVk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Md+Okep7eLyxjGcX5imUrEyAiTTAu7NhEFRtHQtJtjgP1kdDQaJN4+/dMIf6e8bDd
	 fVcDLmmDrD2pUJWuanvZ8v+XiUfFpQxCHfkpbG7bM9dwhFZfEXoWoDINckNZupQQIg
	 f9dfzmnMZn4a51QUHf4R+9v85huXPXFyRgtbpySV+vJHs4ZZweMgJGbcIkEdq+yvMM
	 3f5pK64sY6XYvD+PDb1sqivRTzHHv9COB0KM+/gX3Ke9CMkmeJ+uwUAMnP54ycZYHK
	 cOL1KIohzCkncv37Dys9DLuk0mBfDUF66jFkm65wAq0xU0fX/Z5RNxUyQxC2VM/tC2
	 3dDbnsn5LM8/w==
Message-ID: <sashiko-outbox-291653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathesh Velayudan" <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229142530.553993-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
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
Date: Tue, 29 Dec 2026 14:34:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: media: dongwoon,dw9719: conflicting
  dongwoon,sac-mode defaults
--

commit bd0b20999cad867f6cc16f6bb4529bc1c37fdcef
Author: Mathesh Velayudan <123v.mathesh@gmail.com>

dt-bindings: media: dongwoon,dw9719: Add DW9800W

This commit adds the dongwoon,dw9800w compatible string and restricts
dongwoon,sac-mode to 0..3 with default 1 for dongwoon,dw9800k and
dongwoon,dw9800w.

> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.=
yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
> index 8e8d62436e0d0..0b1f51e5603bd 100644
> --- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml

[ ... ]

> @@ -69,6 +72,23 @@ allOf:
>            maximum: 15
>            default: 0
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - dongwoon,dw9800k
> +              - dongwoon,dw9800w
> +    then:
> +      properties:
> +        dongwoon,sac-mode:
> +          enum:
> +            - 0   # Direct mode
> +            - 1   # LSC mode
> +            - 2   # SAC1 mode
> +            - 3   # SAC2 mode
> +          default: 1

[Severity: Low]
Does this conflict with the top-level default: 4 on dongwoon,sac-mode?

Because allOf branches apply in conjunction with top-level properties rather
than overriding them, dongwoon,dw9800k and dongwoon,dw9800w inherit both
default: 4 and default: 1, with 4 falling outside their allowed 0..3 enum.

Dropping the top-level default and setting per-compatible defaults in allOf
branches, as done for dongwoon,vcm-prescale, would avoid the contradiction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229142530.5539=
93-1-123v.mathesh@gmail.com?part=3D1
