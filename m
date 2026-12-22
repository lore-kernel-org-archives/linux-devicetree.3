Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933264;
	b=mlSANXrV9szwqE9g9rFlvKqKxPf5DA66yAA4bbvwrsF91PqyN8euCuWFlaIO1/lOZSkx
	 rzcbeJG86UJgI3LdPbdlnB0pMIrVrnVPxyAdPNT3saJ/p7APeTMdMXgq+ahTiwU1ucfUj
	 cFlISFflocelN7LisehfCTfOZvcyJUHy8zDgzUKmBJuPz+myKnlp7vkzxu+z//lV73h1C
	 YDazpuSSynZb9Ch09Vy6YCILfWtAhu/v7jBqs44H5LmZUjh8EgpyFxM3aNNZfU1KA2DWO
	 Gsht2TjhMum0IF/P7/7m5IZzdbFSW2GAHMK1mw2izDq0BNl+jUiGEG9lWus7VeJjyqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
	b=NRiDlT9adUESzGMHfkwD4b38VPiQgmg4aCkd7uhA0aNlKi507B9XiktZpbYfCDyGXCmv
	 CLtxfFw+xbHV49QJ2okKfDqs4QOEdLCOtpzzrrQXrbtYNT4JDfIa0PmFmjFzY+lY9lMCx
	 jJ0fDb/eR5jAkwLXbNfMMlQAy1RE14B+B6OdSMsJV/m/HtZjjGKBZ/JbnNlGDLYfI43eU
	 7/W9k45QPya++uKfmLsdV7952wkguouJizodGmID2u2YdxdbTQYRjpImSI1+yaM9ha7Qi
	 qEdtKxticsZ9VCuoUNPibBFPaKWPo2rqqZ42DZ36ymV517udp5w0aIsaI6QMOJMxt+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3x1N1pU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD51606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD51606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3x1N1pU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso216315f8f.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 01:54:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797933262; cv=none;
        d=google.com; s=arc-20260327;
        b=EURaTnwqYUD+goH7AbPurBi8ZB2gFCsRMKROyg7g83TQnrhM0D01OOQ/4lX53ST2Nw
         IyXW5eXaSj6NQrC/zD4Tmz+8+pl1qa1B1rSA+W6WqaO3Yn8cGH9DcJTKUBN3AqO0ys3O
         1p4Myh6cHe590LsZo0eN+pDsd5MRPfT6je/lgw17wcQqrVtqE1ucMEwxXVYCY/rzHtwB
         w74qGt4lrmkpdAQyJP0BPSamFn6XNm7+Lma6fUiAPbvLWKJjI0qoB0DFX28rCznklIQC
         lay5FlV9XfI21aqWCs/DpQ4DNxe/14wsfBpnyeWVeEx+8TjkyEz2cr/8i0X8+0LxOrOG
         EMpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        fh=bjXVA3TofVzIMjFVEAyI8JlsOXvWNGXOCUg+EsNfWic=;
        b=kV5b4esJzaChmLOhz4W/nZA2bC15wpE4H2m0URn2UxCbDt9XNkmz3yj4tnz58XwvAl
         FiQRk2zpnRLcZ00X0SZ1pWQ0zs6C8mFG6PNkaXo7+03kh9CV9pKxLB+XKlAmekj54VX2
         mFjA0U88lKpXJTyyXcTbsBUPA4qPmt+JDbUWeNtwZOTnnIvVMTkwYlMwJy8c6Nktxcjg
         Phav8M8RJegXbo7F01CF1TueGO7xlhKxw8nIBVo/UZdwo8eUycbFM6su4lINKYr9Q43c
         pXfBWtWuk2EBps4eWz0HJDDTx0NZ8A36XMQ27pzsN/yZyZ2SW3nXednIw4iitCjINlbd
         CbaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933262; x=1798538062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        b=U3x1N1pU2DRoM6S71+L/zdX2JSzevm3mWzQ/LQBiStu8AjkmuzjmA82oRuI/zKLmRl
         tA2NrdHk6/Ysxm6A44L+vcGlxqEWE34ebaV/TRPsntsfCzmAuTgcper1AyYUEF0iVQ6k
         /ld76zq4Vitu2eTm0ZIwzxrHmHOUopkBNZic2ZzTlCLDHyYR+KDbzX4GVROYSlInk8Qn
         RJcDaAHlr9ZvZf1MfM05g9ITqA5tGChq48kITDQIjUOsTFh+dHtDxD1DHQf+St/NjtTb
         93mGaXBu2zA99nZBDU9xGnMDwG5F/CB7RN88QN1CDoPZ95Ue4i1SdSuDnL7FZi58JLHu
         UIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933262; x=1798538062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1DwMRH45CjYEqD67X+uenCOK+46RQHbVTAtiAu0BLw=;
        b=DGnqO3VBLOlKrlxeLieAohZI5Iq4feCSIoaqDmFny851/dfWGwSt+ZjRZ6jMxT6hkw
         UQ5012XW02gHU4X6FnOZl7BJzTPZRdGrBJlSfut7w74Py2FIGQQWYD+ShCtLwk8Sp8QZ
         ITx9LGlemlFnm+YYVIKI4g39BLx1p3kyLA5ukIN4KSbUV7BEocAH0RNFHvqBtmkJOhf7
         ENh24Hh9G/69rGh7OoYprtHl0S/XypmcQt0voY0LjkOzH7Win3GcpHQvthxnJsRW6BJA
         R3RsvzNN0QaAUt2CvCwjM+T82vPH1RgXs3e6cdRD6daedTQv4mOnwZkUsVVEOBIneIkN
         LQeA==
X-Forwarded-Encrypted: i=1; AL+hErHgsFeBmxO1NzOQYs6NxBWu2vF/YV9FUnfT/i5IhoPTwKaRmJQFEg01wLbDYmrlJ3ik9m5sD1vXdyEW@vger.kernel.org
X-Gm-Message-State: AB4q+uGnninPZdwXK+oynAOgiya2wGFCZkUQ8KvN6YAndygff3/vP416
	u/+E/Gi2HqcDbzSPXNIcv6t4y+jYa2gJXKelrFunsSvmOfmWQdGGaoxB9aKthPhLaTS/rXRhzcL
	Zi507G4797Xf0JisTtJZ8q7bnX+FOcSg=
X-Gm-Gg: AZFdTZdVy0qHNpQXa3pPot/mXha5Un7NftjwGh5AthiK8ddRxKTD+ophRy0lwKta4XN
	JZCVT95aFHySLvB36xy4u7pqPU3uQkF4LzoS9U0FUXvcgq3Dmh9OALJjJhTIQ+ZJrWq8VKYX4Ya
	RrGLr3Gr7liFvgmXAFW6s2KTc0AiFfnjpxc8iOMJEFt+QS0ULty+vN5pRfBlEbhyl1tCU925T4l
	r2vJiBXQSRwJY23v1Sw0wNKpPWU79rBDMN0L4Oe/fhy9JeJGpCSqk8bVfRQ+n93W41MtNCvlIph
	oUz657U9DuLZqJ5gIy8fAnjtNd5aSvbsvbnl5X/7NlXLSumxf2N9ohBv3EBuJUNYhX7V6FxdTIe
	LQ3NDH2s3/HmytGFEbEzLTHLfAU7D0ZxyGKR4Yr7qHIehVc453H1OzJuUoKb95SNTv456PuksOt
	0DzYBARWT/FG3c9DC/HcxEsmfMiKKF58OwThylV4npiGPzn1s7ybOOJy5Ny7fdIiNhbjpwefjHG
	VTFR+qFDA==
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id
 ffacd0b85a97d-4f00dbfff8dmr2588581f8f.23.1797933262181; Tue, 22 Dec 2026
 01:54:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com> <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 09:53:55 +0000
X-Gm-Features: Aa3M54qQh4neDypaemFyaOF62YZx70TfAkdLcNZg9bikIx-tb3tJ7m-IB5mIiSA
Message-ID: <CA+V-a8uQA2BFrW2ftHYQJ3XzO4ymOk3O4REbT3bBWMhuJqgDZg@mail.gmail.com>
Subject: Re: [PATCH 2/7] media: dt-bindings: renesas,rzg2l-csi2: Document
 Renesas RZ/G3L CSI-2 block
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:43=E2=80=AFAM Diogo Ivo <diogo.ivo.sx@renesas.co=
m> wrote:
>
> Document the CSI-2 IP block found on the RZ/G3L SoC. This block is
> similar to the one found in RZ/G2L platforms but requires a different
> set of timing values for the D-PHY block, supports higher maximum width
> and height in comparison to the RZ/G2L, only supports up to 2 data lanes
> and does not have the CSIDPHYSKW0 register.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../bindings/media/renesas,rzg2l-csi2.yaml         | 23 ++++++++++++++++=
+++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Cheers,
Prabhakar

> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.y=
aml b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> index c5c511c9f0db..ad78b662f9a3 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
> @@ -27,7 +27,9 @@ properties:
>        - items:
>            - const: renesas,r9a09g047-csi2 # RZ/G3E
>            - const: renesas,r9a09g057-csi2
> -      - const: renesas,r9a09g057-csi2 # RZ/V2H(P)
> +      - enum:
> +          - renesas,r9a08g046-csi2 # RZ/G3L
> +          - renesas,r9a09g057-csi2 # RZ/V2H(P)
>
>    reg:
>      maxItems: 1
> @@ -133,6 +135,25 @@ allOf:
>          clock-names:
>            minItems: 3
>
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a08g046-csi2
> +    then:
> +      properties:
> +        ports:
> +          properties:
> +            port@0:
> +              properties:
> +                endpoint:
> +                  properties:
> +                    data-lanes:
> +                      maxItems: 2
> +                      items:
> +                        minimum: 1
> +                        maximum: 2
> +
>  additionalProperties: false
>
>  examples:
>
> --
> 2.56.1
>
>
