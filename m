Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429465;
	b=KKhtpw+WNq9FNkOqla26t65YsPUcgM8cP1FDuNa2DvBUVZYWg+dd5I9ewRWFg3Zr834k
	 lyZ5F4BLwoPzI6QxsrZMvZiu268tux40UY+gsrQ4yNCFBk1rv7M7vytdSVroragX0kSaT
	 PYWPHSW+tIkfG5tq9NplonyvgRDF6O8EVyEtsfVTTfiFrXjVv29GzUkMeH1rsp3bJqUC0
	 5PgQxZ+Plgm127+ISmgaDcu1ZaZJJqNnv0Tw2FOE3QOI4O9CImboQ5H59aE5LFAdJ4HH6
	 Mi1U+oZQ0dO7QBmXjxTUjBzyRLbcv6SpRROx/zrctw5GYGKxCXSksGt6LDP/fMLOflA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eceQrw6p8CkBuN5ejSnyJJsaRXMumtYGc9Qs4g9Td7o=;
	b=ZXGqvLLGq9a7oGHUAiNBdMaZ37kGjShGkwfDlKapwxM5S3YTrnQanejC57Hydf8n/LHQ
	 viaY4KEkbeDGeBPtxvkDC3FHdqt31hwAiB3vTfyGPQNcQJPn6s+V5Qdak8+hREiFBWqEC
	 6sscLStrvv9QR7X9nlKHmDzYFAkbC2aaLNVgrkeCiWliwqb6/8RIHpV2gWTq/DTIm4kZ0
	 JAxOlidQeIjG3duLbFCupH+r1ntUAzavFV+y3oUPGAsbxY0KWo3X7ZjRt3TBuT33drFL7
	 Dva4qpoa25WSnA/Cl47z/eY2bB3FQZ9ms2DYqBanLtbYHxZXbrzq3KETdNMtz57tEHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mat8pPds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F196B606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mat8pPds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47151F00936;
	Wed, 16 Dec 2026 13:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429464;
	bh=eceQrw6p8CkBuN5ejSnyJJsaRXMumtYGc9Qs4g9Td7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mat8pPds/cRAplIZffqfXG8X/KAA5c++G0wxRyYtdBm0lzawp8QvOzYgpom+rWJWg
	 PUrP7k59+STTf84xr4N5M4Q7luNd5NUJ0PxtK3xyrP8FsLb5H8BqPAWOYhVedG6nxr
	 JZ2QGAG63NzbJxVZxvXMXedK08Zq9XAgezn0xlxdkBJoLUj0RnTVZJZfkhZ0xLK/Sw
	 oKWL1kwHBqdBPtzqe+B9kDJallukL7XYSUEnqpql8oATX/9VPIx3OFzUC9eOi5ShyN
	 hdDt55MbkJKZ5zlI2Uu8Wm7hfwJm5V7Sd90k3u3OiPn3/mk1PMDJIawkrrM7uBJsFO
	 nnNYSeYCr2Dnw==
Message-ID: <sashiko-outbox-273128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/7] dt-bindings: arm: qcom: document Seca Ride
 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-seca-base-dts-v4-2-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
 <20261216-seca-base-dts-v4-2-2a286681f848@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 13:57:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: Co-developed-by not immediately followed by
  Signed-off-by
--

commit 95320801457bfe1d3cdc768916067b4652c9bb16
Author: Yadu M G <yadu.mg@oss.qualcomm.com>

> dt-bindings: arm: qcom: document Seca Ride boards
>
> Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
> Document its two Ride reference boards:
>
>  - Seca Ride, built on the GearVM variant of the SoC, where platform
>    resources are managed by firmware through SCMI.
>  - Seca Ride Embedded, where the operating system controls the same
>    resources directly.
>
> As with the Nord SA8797P Ride boards, the board compatibles use the
> SA8787P part number. Both use "qcom,seca" as the SoC fallback.
>
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.co=
m>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[Severity: Low]
Should the Reviewed-by tag be moved out from between Co-developed-by and
Bartosz's Signed-off-by?

Documentation/process/submitting-patches.rst requires every Co-developed-by
trailer to be immediately followed by the associated co-author's
Signed-off-by, and checkpatch.pl warns when another trailer separates them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-seca-base-=
dts-v4-0-2a286681f848@oss.qualcomm.com?part=3D2
