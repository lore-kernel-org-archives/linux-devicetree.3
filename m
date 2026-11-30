Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063888;
	b=H0/YsWWgD2++tViy8DRZ2tadjF+UFeG+7D6uLuNuwdsqTNxB9jPOfa6amWX5XFOwHC65
	 6wfkiQWa7VgVTV2dTa+IQcbV2mKdriN8LcDxVmgrLe1QLSx/WwBLZEJlHyfcysvlLG/4i
	 G+HnbiNL3tldj6y84nN5fv0TXLPqZSubBKenF4qnEyDHrV8czCmVA2L/BfHGwrILRFNKt
	 WdXayz79P34n052yPq1/SXrbkElroM++aGoLoD7ZmpNfdS3N3sKI6a2QjHsZ85C5fI9D1
	 h/wtp7Cu/aifJEfYDOORIOQ18PfU9N+OuXutg8tXSmLYielpyvsWw1oSuN0MoelA1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
	b=srVJj2VD4bKL1c1/G086vNDfZZKkCvPeXAamg5xMHOmfs01CdKeDQFwRfXmQu7u7VQCW
	 xi/vHevWsD22DOKys9vep0wbqzRC168/Uzq0j7vkY45h1zAzwFA9lrhPums5i8cDDtqP8
	 t9Sb8kDAqVVWhoYhl+6dSALu2iACG8mgfp2biyjWr6cVWfm1cO3Oob35e9ELfj5yeG+QC
	 EJDC/XTKDzH6iMebeNKRxhaxznwBHFQJHdusg+PiTJ9p459iBHojnYjRD5lgYft/N7Bi7
	 zF6iZ0b3rqEwWPkHaAG222VhacplC3smdxLRdinj1MLH2YOJ4Ot1NMjxWKRdM6kNDkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ll9i7dpN;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BAE606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BAE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ll9i7dpN
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb549so659321f8f.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063885; x=1796668685; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
        b=Ll9i7dpNwuvaanebBqzqL0W7z80pESDq/rxMZW3Cv4Whp59jsD5yeRNGKm71IcOY++
         eakE2H3zpjLaPIrzIgehUu/Lln9rFs7Hd6TLOeRAVlZExWTFdNcEfXqnydAleNeLZb7s
         VSYVcxPLCXdmK+3fQ3p+vwVlHrz+kCvS7pTbcTen0ds4qWuVPoUnB/AbiDe3b2Asd9jS
         wABtKeqNgjBN9soriO4jt7dSBJAllhz9n2kiE2OcuZ7qZk2WL0pZLM1/D5TwayFTY0bY
         NI+Rjc+Lmy0uxFjJMENVtkLjZfAzOJLKm9xR9+HWBWlTKFbpc/WF0yoj6iy0lqG3ujLl
         5PGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063885; x=1796668685;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
        b=YBffTr9paE7uMploTqWAT8cgXsrqobjC6Hq/p8bpKXtMPdC80pCTAn0RNa2KK1gvEk
         boKijxPYppWAvyuu6VS+t5BOlUr6Rw+9AGk1uR8pfsG/6gN3KlqcBjFT0pprestXLWSI
         0ZWE6JUriktThYvjiQ16n4m269ztilcfmRi1vKGq24lfuauJbaSWClahJ0gnBz5tptk4
         xnqDOPZ6c/BMBtvaYdx2TMmHN5Si1Or+hB9CXdJpxKNfKSWP1PKOtQEZpBhhgrAOICxg
         tX09aSop9ML5mNU1P8QtrOY8MYLpYPAg595aUaFjK79tO9UA3DbEpM8x3xkLh7ui/TOo
         zpVw==
X-Forwarded-Encrypted: i=1; AL+hErFbiFybTfGNvRIwR3EeaT6PQ673o9OHcMD5TBLf+V6eIu8DzNGyvjPW1H6Wae2CV7FtFEJTyfRiqthy@vger.kernel.org
X-Gm-Message-State: APuU4Z815ZFNE6TX9UoFlCZ5LF2blycyt/tb2FgeTtpMdq8e7WRROlrH
	qmL/aa5q37R2QlNo8jUq+rc4a4QJ/l2ocQwv/5XSEUaZN8nwFv10///n
X-Gm-Gg: AZFdTZcAU360xgmoHM8LaGQnkqOtogJkJPWv3kG358xZVejyQbBtprw7fVkLqKLyWKH
	/yO2rEc0tuMQv1fu7DIBhLN013/4lULTe8KpECU9iFtesMgCPV+xdCefRlY73aeAAbaPV//h8ML
	xYCpvXCkTLyheZLhjkClIHBkHiHcxKA35xp7LBa2wkbOBJH3UyPNNRYtrNr9Q6Pgg6/IbRjJ5uv
	Orygx1nR4GM9R1Tv+EvpbYlb1NMRBh4jx8BFCyfcfwynp60YCavmbLTlSic+ysVTzD5sQfLIT6t
	nnSFcaSWuV6fQZOmrtEYO8NKpHi/TavFopAn4uL6LZkDpVl6Fi5PalzYUA+z5FUQtqwDFsvD8N1
	zFPZ1UjJwlma05yRFsygk+7RA3hoxoO/jaDCJ3GKCGjgbarfVQbTbAfyUa20rXVN+A1ilWupJll
	hKCEXJho16W/RwLsLKmhzstG8DFigCkA9hW2WueA7KKGciM9CeZICu0sJbIXhp2BaQKb0eMbtk8
	8X3BgTWc3rfmPFaf119y4VOcVZ11V9rDlAdfOaCz1Ysphk/7W7G61Wk0AG5VF7AS7YiWPaSG9h0
	IUsFosvteB6jQfgUD4xVUe2IMbw5tGsKIIVHSUhR2xR/+8oQhsinUgiUPlS2Pm7ZztiQ0rkgr0p
	ocGj26VK5y9tp0+yQyjZTL5V8C1RnbCA4ClrDpJ1r5IgBsv9J7o61HVHjuTWb33TRdSGcQxrOT9
	fwqBm2j6hpuvX8dgflLSNE11xpXFkt6SCPRJQVHCcSPq4W0QqEem1jUGNBbEmqQHLAeQkGU2FXw
	gWCMiF74dXAoPjcSUISNkBLUvgvKrJ5hO9VtsPqI1BQJRYbFIvnzig3A8s1H1c=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id ffacd0b85a97d-4b98ac3f6d5mr36193133f8f.48.1796063885441;
        Mon, 30 Nov 2026 10:38:05 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm63260587f8f.47.2026.11.30.10.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:38:05 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Zunyi Hu <roberhu001@163.com>, Zunyi Hu <roberhu001@163.com>
Subject: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Mon, 30 Nov 2026 19:38:04 +0100
Message-ID: <quIurHd-R0WRtNR-ot2NWA@gmail.com>
In-Reply-To: <20261129172027.2410-2-roberhu001@163.com>
References: <20261129172027.2410-2-roberhu001@163.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne nedelja, 29. november 2026 ob 18:20:26 Srednjeevropski standardni =C4=
=8Das je Zunyi Hu napisal(a):
> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> compatible string.

Before going into review, where can I find any info regarding this
board? Google doesn't find anything.

Best regards,
Jernej

>=20
> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  2 files changed, 7 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documenta=
tion/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01..f91c7f6159f0 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -579,6 +579,11 @@ properties:
>            - const: allwinner,mk808c
>            - const: allwinner,sun7i-a20
> =20
> +      - description: MR-DHV3 V1.0
> +        items:
> +          - const: ailian,mr-dhv3
> +          - const: allwinner,sun8i-v3s
> +
>        - description: MSI Primo81 Tablet
>          items:
>            - const: msi,primo81
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..80315fd860b9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian
>    "^airoha,.*":
>      description: Airoha
>    "^al,.*":
>=20




