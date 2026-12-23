Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046930;
	b=FmkSP6kJeIvqpI96dryU3aHNCsS1YxW2q5dMHifCg9a7z4bq3us/1z8dapjIdjLQVjPC
	 ZRd4jdI99UWZqIwhdiZhM73I/KVfDGN0fwy6976DOzThJSS8X1SyxRcrTg9eJIItbllBZ
	 WWn+bTq0YSaZXT4Czi8X/Zy5PuNRX3hffzFCBQUi2xdRj6hidxWT+DvqNx/LIiIZ2msfg
	 jMKsatMy6SP5z6+xfmbtoWTTWcHFy/BbZp3/qamDjNvp/UhKezBvUWY5FDI4xlxxaZBmJ
	 HlbEiVy+fzGZkkFZezxpDKdzkxVMHaaDPiNKjbBSOuPryxZcncbKprM/d5nYKeyZYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G4YBvqkJ8XmS6BbcgHojCvsr6yNMFNbxPgz0bWdI2Ys=;
	b=LI5UhJZNXUtDx9+zYKk+V3UhwZkObhwyTe9rFocCIPRSMwBDn0B2hr2vcwc4UilVxX5W
	 jHJBYo+M1FGxDthT46x3Zwa9Y6vOfYYJ78/OYX4paSTd6a5mFH1vgjajXTdXlSeAPuvOM
	 dmsS4c2QOGb+ZMqPWwxOpYL84i7sSvwMGfhoPE2/e7n51vfAG4ptiDnajsALRUgTvMUcJ
	 8Z9MI8en49o67WZvECXhXUdxGUPy/g1/Kg8i5My7MdelDxKU+bmw4LWoSOR71Tt1c3ylG
	 W5XI9frOWsVtgn1UEnfL1OSUNQ/XQl/xPW7j18DlsH0d1WvnV3VtsvD0AJs6xFMWLOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvYI2UDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48FA606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvYI2UDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542991F000DA;
	Wed, 23 Dec 2026 17:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046930;
	bh=G4YBvqkJ8XmS6BbcgHojCvsr6yNMFNbxPgz0bWdI2Ys=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VvYI2UDwSYFgI/oj+gMcVmGnyL9DMZrSgu9hVxwKNYr+/hgJa49b7J7qqLE2f/3IZ
	 IkjJOaIHEWuiwPHyhMVxnHOVFTOIypbv2bcD7T+5O18k/cZ7NY+Gf9TVjio+kn2Anf
	 5+1icYDMYT2qmXV07c3vYxdYEFUWy88kna6rMm6zHzky6pXdMpIRai4KOcjnbq19L0
	 b76MFN8l7Fn4YNcwQZetYbEl2f5RDBsoI0BTjdGeceTZi4FHY4KjFi4Ms1wDMUN8rF
	 nGeHcZrkuUpadJcdcCcxVKHlaF8ynIpJylAgrFtb3DUbkJd21dEYjGfbousWUbiuLU
	 5WDGn95un9iRw==
Message-ID: <sashiko-outbox-286478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 1/2] dt-bindings: bridge: Add Lontium
 LT9611C(EX/UXD) MIPI DSI to HDMI driver
Reply-To: sashiko-reviews@lists.linux.dev
To: mohit.dsor@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-lt9611c-v7-v21-1-b0af163803fd@oss.qualcomm.com>
References: <20261223-lt9611c-v7-v21-0-b0af163803fd@oss.qualcomm.com>
 <20261223-lt9611c-v7-v21-1-b0af163803fd@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 17:28:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: display: bridge: title describes 1-port LT9611C as
  2-port
- [Low] dt-bindings: display: bridge: commit subject claims to add a
  driver
--

commit e8483b85e0e63f92358f15307ed031c7dde13d7c
Author: Sunyun Yang <syyang@lontium.com>

dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver

This commit extends the Lontium LT9611 Device Tree binding schema to add
compatible strings for the LT9611C, LT9611EX, and LT9611UXD variants, and
disallows port@1 for the single-port LT9611C.

> dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver

[Severity: Low]
This patch only updates the Device Tree binding schema and does not add a
driver.  Should the subject say "bridge" instead of "driver"?

> diff --git a/Documentation/devicetree/bindings/display/bridge/lontium,lt9=
611.yaml b/Documentation/devicetree/bindings/display/bridge/lontium,lt9611.=
yaml
> index 429a06057ae85..194aeaac601f3 100644
> --- a/Documentation/devicetree/bindings/display/bridge/lontium,lt9611.yaml
> +++ b/Documentation/devicetree/bindings/display/bridge/lontium,lt9611.yaml
> @@ -4,19 +4,23 @@
>  $id: http://devicetree.org/schemas/display/bridge/lontium,lt9611.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
>
> -title: Lontium LT9611(UXC) 2 Port MIPI to HDMI Bridge
> +title: Lontium LT9611(UXC/C/EX/UXD) 2 Port MIPI DSI to HDMI Bridge

[Severity: Low]
Does the title misdescribe LT9611C as a 2-port bridge?  The commit message
states LT9611C supports 1-port MIPI DSI, and the allOf rule added in this
patch forbids port@1 for lontium,lt9611c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-lt9611c-v7=
-v21-0-b0af163803fd@oss.qualcomm.com?part=3D1
