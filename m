Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014156;
	b=j3kkhUJajhVBhfL/Vn6FxVcxfmV2NqpliiOxeqUB97yzDT6S8ke5UJDIJU36CDSEmjvg
	 2kUOKxfQOXt3Axqs/n11RKiWdzSpJjW2FVSked4XAvey2e5va3X2J28Jb0VyCaA3mvB2n
	 TJJSMSZC5b32ymv8O2ncb2a1k5TlRdL/oOj9T2WwRtQexTwxjV9LXVYB+iFpucq+AZLVh
	 0gmVv8BovO5sT/XN8e32E6/0T5qFwG5gpuZrCkIi3XqvN3aDnBvQ4E1zAk9IWSts3z7G5
	 08YCV7pi5Wdmx+5LSxhLkhMkiqR+qS9iTy16QINCaL8VZ02KjZzS60hLtfBHa5UHq3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
	b=D0GAFiFQ8B4wyswTHgyGCLMOGJrM7qmf+q6y0pWbYYH7cqRfrx4dQaOOFnrB/IKCqe97
	 HuGAduXSr3YW7Lg/ojse7BEP0maafOStsyDYdQRZOHyUR36pxpu49er0UeWsNrndftzoq
	 CWbi5/twbLM8+iH8d9DWOMRu32IsK6Sz44fcMr3VXKUO71NKb7JUpGg+gVXciZuTzlcZV
	 Zqi4gKfyN8vcXmIh95mqk4zbT3tgD35L3I65VuZDYdjCD3aW6EhE42AWtUrM547Vt/2xd
	 /YKDklNmN/L8tpG/xB4yPuJnpiI/RzRsmWYf0akYRDyWy62Xaj90XJ9jBG0m7rchFIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEr+okc7;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D49606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D49606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEr+okc7
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a9f9473029so7529808b3a.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 20:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014155; x=1796618955; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
        b=aEr+okc7WQW4/fX1knlQiZ59caeT9eqw8BUGj50ljE0bp2VHOnHj1++UgazAmswIbG
         fy/dtoZ5jK8tSNILzYJR0zZRDvyVVGS2/VdU4BUgdVugxLei68+z4CICG6txIKPQwXpv
         2H15jK7+ErUc7adJqqEtxccH9N1nNRUP05wuNTYiYnq/WOvlRLsD23vg4CBxDmgYhBW+
         3V3GD6WEVhjGEcVZ+1/VMPCdkV9arNizYHWqwD0FpuZaoM9mtp0GF9ErgstsHKcMrxOP
         k3VxS10pszr1XN4WtOc+ld3h4KxQieUPlOJ1p8hDRM+FRFDSP6hS0IH/QTPJ4A3ug8Z2
         eyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014155; x=1796618955;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
        b=tgja40axWRp45EskevJ46g39Qvgk8c/7VJpGzlaRF//4MAemLMDLQ3xfw5MrK55mVf
         cuO9OgSbT2TcFHL25dun1LAK/F4PXDWu32fqE4F5HHlHU3B98qH5gf0NdsR1Lbw8MNfh
         20nCH8VEIr6pUG4clRZ5cpF63lMHqCI8tlnXfxJv+6vB2kGiF3aQVK6qjEM07OhFkpjU
         TFe2BCSO5LYw+xwYUlwR/nkSk70LwhR2EDWnrI+g5qqjjCVC+BDYQtUDYWFvBY3CSSyx
         bB54O45/d4ZU6zvKC2zWaJw2JtLdBUDGPjjIsFCtgzsbb29lk8hsKogbawN5fAVNWg9Y
         e/Vg==
X-Forwarded-Encrypted: i=1; AL+hErGpjprfYHzHjKXUuRkWj28PB/MYhLVH83JpISS0NRtEKpXmGJv0wO8UMRuCXpJ8VGNk7XhwsQxu59Sb@vger.kernel.org
X-Gm-Message-State: APuU4Z80+zUkoqAwEAkq3V4zeuyyEZLqg7K13dRNPmrxonFil2TZ1a6j
	FVEwbuTBDcWjnFAVdbBxltLUlDiOTOR5KxQTgSj+tYmlhC7joL2A057c
X-Gm-Gg: AZFdTZcWd/QTCkWihq/1Bhg8r23O5JybMkYUpFeUrtFqgC2qn9EUnIzxXqTPNlTs43C
	5Q2jB6DWuy0Gaj0VJMRsd1XgVpi8kgaLLKDxKpPSSFqswpu1uKiQw5mI5crh5sZVZViLO9qvrT9
	arTDpAX8VcPnEt4fUe5BhGWJv5elfwlekOC2v3+MsIzJXtkSgCy6R0H6+3SMzzoc+dMsEQ4ycn1
	LI+YiO1Wl1z+Xwd3Shs/qQxquUvtkDRy3f7I0TkuqQa86D/nfSNXb4Ncs8WA28z2+7RfKKgLSn/
	bckFBRryfm5BNZza3lEC/nmS0FhBlBNl6J6mt5xKUMkzF09Nig7Wq/hkQ0c9fVRNo5zn1K15h02
	NOgxOeCBcujwYXMF1lkrYR1EfcsDHfPIuuukpPCrTVgDgTQNUKY77EdM8sITOtPTRjmHroZmaqD
	Vektrad0GawBR4ezNtgBeXOkGzJ0H8unCdUtxDv+xnkq+GIz9ybkcyoI6jMWd+yb+kIbgOl9UDV
	D6DMGpaTzRnzpKLeRZ/vRPgdpFY5cVpV/uFzFDb9Uik4ydJ8jFg+32XpVZz4hQcXQ21MWgpd95C
	5GBkxbj36LnVgak1URojyJyz8P/8BALwOcl97MBr1Ghb54lp
X-Received: by 2002:a05:6a00:17a3:b0:8bb:1b05:dd39 with SMTP id d2e1a72fcca58-8c87bdb43aemr31657588b3a.11.1796014155089;
        Sun, 29 Nov 2026 20:49:15 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm16981498b3a.18.2026.11.29.20.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:49:14 -0800 (PST)
Date: Mon, 30 Nov 2026 12:49:02 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Guo Ren <guoren@kernel.org>, Inochi Amaoto <inochiama@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <awz_5OWxt6tiblE7@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <awujpqBwzap2_nF4@inochi.infowork>
 <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>

On Mon, Nov 30, 2026 at 09:26:37AM +0800, Guo Ren wrote:
> On Sun, Nov 29, 2026 at 12:03 PM Inochi Amaoto <inochiama@gmail.com> wrote:
> >
> > On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> > >
> > > Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> > > ---
> > >  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > index 0b34ed5b4639..edaf3af49912 100644
> > > --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > @@ -18,13 +18,15 @@ description:
> > >
> > >    Following variants of the SSWI ACLINT supported, using dedicated
> > >    compatible string
> > > -  - THEAD C900
> > > +  - THEAD C900 (deprecated)
> > >    - MIPS P8700
> > > +  - C-SKY C900
> > >
> > >  properties:
> > >    compatible:
> > >      oneOf:
> > >        - enum:
> > > +          - csky,c900-aclint-sswi
> > >            - mips,p8700-aclint-sswi
> > >            - spacemit,k3-aclint-sswi
> > >        - items:
> > >
> > > --
> > > 2.43.0
> > >
> >
> > Hi Guo,
> >
> > Since T-HEAD C900 is marked as deprecated, is it better to also mark the
> > compatible thead,c900-aclint-sswi as deprecated.
> Yes, I would put below in the next version:
> 
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> @@ -18,8 +18,9 @@ description:
> 
>    Following variants of the SSWI ACLINT supported, using dedicated
>    compatible string
> -  - THEAD C900
> +  - THEAD C900 (deprecated)
>    - MIPS P8700
> +  - C-SKY C900
> 
>  properties:
>    compatible:
> @@ -27,10 +28,15 @@ properties:
>        - enum:
>            - mips,p8700-aclint-sswi
>            - spacemit,k3-aclint-sswi
> +      - items:
> +          - enum:
> +              - sophgo,sg2044-aclint-sswi
> +          - const: csky,c900-aclint-sswi
>        - items:
>            - enum:
>                - sophgo,sg2044-aclint-sswi
>            - const: thead,c900-aclint-sswi
> +        deprecated: true
>        - items:
>            - enum:
>                - anlogic,dr1v90-aclint-sswi
> @@ -82,7 +88,7 @@ examples:
>    - |
>      //Example 1
>      interrupt-controller@94000000 {
> -      compatible = "sophgo,sg2044-aclint-sswi", "thead,c900-aclint-sswi";
> +      compatible = "sophgo,sg2044-aclint-sswi", "csky,c900-aclint-sswi";
>        reg = <0x94000000 0x00004000>;
>        #interrupt-cells = <0>;
>        interrupt-controller;
> 
> -- 
> Best Regards
>  Guo Ren

That's good for me. Just a reminder: please put the devicetree change
as a separated patch.

For these two separated patch in the next version:

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

Regards,
Inochi
