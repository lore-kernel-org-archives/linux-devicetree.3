Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759219;
	b=NQR2TWx/4Bo458/NKyvE+2B7bHfF43hgzaZgjJuVSOUb0AI7bTv91ypw7uFa9w+Vvzzv
	 8SOvUgiWwicFKIf7jmKzQHkivKvRIELpc7dGZr5EzWkGSp9uM5fsVcDJV8wz/QlLowet5
	 uEpcTZ6qQaoQoUoNgQNpuGCXLn7v4xhU5LRoSFJ0k4L+Sw79SPBE4+74Xyo5g2ZNAJ6j8
	 B7c+cYdsIwLrmanznrO38UD63DrARVKNIMV4eVbAL3xRw9hhMnvtYcYjqRa9eAcHxQilX
	 aBluHy1fGoizluD2tcVoNagP2MdNPp5wHBSHR51UJ14CjYrTj+z9Zj5cp9yPQlXhqMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
	b=xcgyZ4k/o/jaRituCyZsGKFtKwWAas6ZGXheegFTxEhaLESfixVitdYJNBn5Xb51Ugld
	 TWqi0XIeVDAyg40kYK9MWbV633KlZlc5Gq8kCr/8ROYqN4EBanLmQ/Zqk/yYYPJx7G47R
	 nuUrCA53AsPPW61ZiLFDkP2iLyfzftFOqNL6WABOFgHsoW0HSuuScYJqT39jJ3aNwF+xU
	 qOCenbJtMJXuiAJyLftYII3k0X8RVNFSMx0MS00gY1cp5HVG0sXINtHRyayDic5fkqNWn
	 0BIqA5eGuANzwRkDhaDapIJZs2zTjjJfQIY1p37zSzncjIpkQlS51tmPAaElhV4XPaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRWsb4Oy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB4C606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB4C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRWsb4Oy
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67da3d03263so238885d50.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759218; cv=none;
        d=google.com; s=arc-20260327;
        b=Qt5Peh9Qw1qW5fmOYiTfgMLMTF4/DOG4CioAWKN3fG2o1i+7STx6mf8O7ptwiMJxVE
         wTJWClGSWSf+0P90aKpgUe5Q08Jj5n03CmtsUdLHLwUfJdd0TcZ8gLascD2lHT8NsEiT
         94+xtboXLHMI9xJMhSLIcJ0qjB4TGGbyKPM8vMXdRJoIBNeKUM4VAvjvnyAj+wd9fWeM
         jFrOJKfiR5vGDK4NOlZke3HjdY4w8BWmd8LL9bO1bv/h2kWboyvk9UnqAVDuCh0DSZGo
         Yy52UTxGOew4lotBZxEuRtWFNgXAPEmmfz0uts8miik7BZdto3tNZaLmRoJlMFqUUEh3
         sW9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        fh=XE2QkTtbipjTNrZZk+2+cvr7rEuKpAipmagEhRLSYfs=;
        b=XohGGk9NHLDE+1nJIeTsfH6hMHNbYWG0OwdARMLkdSpTlex4AxpTJhAWXChx7PMBbG
         ofPqNBIbeu0xL/YlLz4OCAP3ICGQCM4InoFqg2oph6r3sEVZQtGEKGyUB/l8HsM91Uqo
         IamPYEJupFuCLFsAbCZrJSO6o9E3fmOJCfTJG917y7NI1PsQb8Wa8/ICTzSj29nkWFBO
         eRHrTWAVU5hVymnEJ24eySMEQ9s6noBB6QPI1Rjfjwibd9Hpd5Z5PkU79ToJbQa6FpP9
         0lBmUPULFOgS7I6Sc3VSV79iN3ua7r7fXkygEakQOnJneS+Sa26bUDlmvtIdYHBR+ta6
         6TJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759218; x=1797364018; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=lRWsb4Oyd/HmSGigQf4KT7q+9XDZtk+hiKCxdU6F/+HmyMPdRu67vmgYi7oEXkClz2
         TaDFyPoeZHdhkZut5g96dxPk/omycbedYTYKNndY73XU+Wa6OmrlSE4crJ9MdrY/2Bg8
         +edhmx52nI1INT8AtTqr9hcDFz3ls5ldDQxrwKkH+P2E4odqW7FOmK9HGP8IENLIX2Y4
         DHWcj4E3ZFibMw7GZ5BG8hq/VHu/f9viCVCUVPZWx2B8WFXvwJ12XjG1KOqS8gjYKdfg
         3G75fF6aM7/xp++R9Xx3j3CfhllGau5nGefg1JBR/vQKUAYvg3w2XXmdLWz9RfpN/6kv
         hc3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759218; x=1797364018;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=DjBJizrk45QFAgFuw0QiHwoHs4MbmjZOrIaOKsYWyXFkdhtL+UqCU7d2CruRowyIUH
         QQhpCmcrCTjLPkBAWLGhQFt75yN9lyLfZAVBtzslkTdPtJtUGl6WEGC8yYxJZJ2MusYB
         IFq854kCA/1qmmC4IMEqfYJoLvNxSlY03HNiCqDaIj416y2z73lr7HQsaaX37rqumZo1
         0lodOSWRp5saIhMGpgHSJHbCE6aLrQdLltn9mwaMtIMFRZ5C74ebuliX2DMfMz6hnOwQ
         2LxZkrF1suKJeY+rvJ3kQf3n+wf/WVALKzJW43/IJ3R48HZDMo9bI7p7IJXS5du6vvlp
         PByQ==
X-Forwarded-Encrypted: i=1; AL+hErGhTb4mo6+Q4AVvk4EwF/VBApjSze+qSgq24UKD42Vk+QqriR/K/OCRtW+ruPxXFaHx5saa4ONOSLmM@vger.kernel.org
X-Gm-Message-State: AB4q+uGlr0LN5xVldyhsBVNLid66wsDMs24Id/NmAVXe5EpuvK74gkBQ
	EvL+lmG5/lM643kzRKXqMqSDjK7SJPHzw00ATp1gzkl+qhzz0Eff9lvjihBV9VToZwE+vIHeXoH
	UiXcUw6g5KKqSrIHJL3x8+lWiPaY3r/0=
X-Gm-Gg: AZFdTZcDd0eDK/fsaIZc0NcU54O7LtivbTBH6lC5DSmeb4JkwHRbm0VGiWCbFBBKFjA
	VLVNhryrg0M/3TmDRLTtbWHgEQIAe4kb9tGcq9Bsd/+qbxds/J/FSJsJKD+weRCWgopwb0E6aLn
	4nz5kdnJKESMZoh8XDlNXju2Z45sqRQDFcsjSAD4Ea8frMFF8U3cG+LeSLs6KIZRJhh/J+ld+jf
	PUAngRcePMa+yEF3msyG/Aq41vmQa8FWlGwwQ/vItQCLZgdZ7RxQ6Me1yQLS1a86VDvNb9pdPAU
	2WOKaTzBHKuiVVzZXtWZKlaDZIv2WTy2IFXNBXeLQ2hJqLnfR3szakWqPUihtBBp0KmXQObHFjF
	UgDOFphxQNbKDykdmpILJAuQxBby5a0LXt6LJmoHGLoyAupKoHdDlldoDBv2qK2xC/MDXBQhXek
	qj6I52R/xPMsJd6f2wU+ENAmCJBi+7gMdtgNIuc6is+TJKgs6pgdJOUGZ5gMbr9qRGYZR2vU6UU
	oQw+j4O0IMjFvDYWkAA7LkN4qTgvlUsNPpbV7A7ow==
X-Received: by 2002:a05:690e:43c3:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-6802db2bdc3mr25212d50.61.1796759217631; Tue, 08 Dec 2026
 11:46:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:46:57 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208-ankle-evacuate-9c03c9379d2b@spud>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com> <20261208-ankle-evacuate-9c03c9379d2b@spud>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:46:57 -0800
X-Gm-Features: Aa3M54rXTZ4x39eZdnc3I-n9RgwerwdRf9O3mGSb1mriM7CFplr8M8jvKeL5yXM
Message-ID: <CAKb52UTgQhgqJ1zNHT4=oib-rX_rxsT2-pBNfRS4WJ-WLxx5Uw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add the
 MT7620 frame engine
To: Conor Dooley <conor@kernel.org>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Conor,

Thanks for the review. I'll use maxItems: 1 for the MT7620 reset-names
constraint in v2. The common list already requires "fe" in that position.

Gleb


On Tue, 08 Dec 2026 19:00:13 +0000, Conor Dooley <conor@kernel.org> wrote:
> On Tue, Dec 08, 2026 at 03:46:07PM +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > The MT7620A/N frame engine has a single internal MAC in front of the
> > integrated switch, one FE clock, one FE reset and one interrupt. It has
> > no ethsys syscon, and its MDIO bus belongs to the switch.
> >
> > Add the compatible and describe these resources. The single clock and
> > the single reset are allowed for MT7620 only. The constraints for the
> > other compatibles are unchanged, and they still require
> > mediatek,ethsys.
> >
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  .../devicetree/bindings/net/mediatek,net.yaml      | 49 ++++++++++++++++++++--
> >  1 file changed, 46 insertions(+), 3 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > index 6bbd83c6aaf7..ef8e98f3e914 100644
> > --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > @@ -19,6 +19,7 @@ properties:
> >      enum:
> >        - mediatek,mt2701-eth
> >        - mediatek,mt7623-eth
> > +      - mediatek,mt7620-eth
> >        - mediatek,mt7621-eth
> >        - mediatek,mt7622-eth
> >        - mediatek,mt7629-eth
> > @@ -31,11 +32,11 @@ properties:
> >      maxItems: 1
> >
> >    clocks:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    clock-names:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    interrupts:
> > @@ -58,9 +59,11 @@ properties:
> >      maxItems: 1
> >
> >    resets:
> > +    minItems: 1
> >      maxItems: 3
> >
> >    reset-names:
> > +    minItems: 1
> >      items:
> >        - const: fe
> >        - const: gmac
> > @@ -137,6 +140,47 @@ properties:
> >
> >  allOf:
> >    - $ref: ethernet-controller.yaml#
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          const: mediatek,mt7620-eth
> > +    then:
> > +      properties:
> > +        clocks:
> > +          maxItems: 1
> > +        clock-names:
> > +          items:
> > +            - const: fe
> > +        resets:
> > +          maxItems: 1
>
>
> > +        reset-names:
> > +          items:
> > +            - const: fe
>
> Instead just set maxItems: 1 here, since the first entry is "fe".
> Looks okay otherwise.
>
> pw-bot: changes-requested
>
> Thanks,
> Conor.
>
> > +        interrupts:
> > +          maxItems: 1
> > +        mediatek,ethsys: false
> > +        mediatek,wed: false
> > +        mediatek,wed-pcie: false
> > +        mdio-bus: false
> > +        sram: false
> > +        mac@1: false
> > +        mac@2: false
> > +      required:
> > +        - resets
> > +        - reset-names
> > +        - mac@0
> > +    else:
> > +      properties:
> > +        clocks:
> > +          minItems: 2
> > +        clock-names:
> > +          minItems: 2
> > +        resets:
> > +          minItems: 3
> > +        reset-names:
> > +          minItems: 3
> > +      required:
> > +        - mediatek,ethsys
> >    - if:
> >        properties:
> >          compatible:
> > @@ -473,7 +517,6 @@ required:
> >    - interrupts
> >    - clocks
> >    - clock-names
> > -  - mediatek,ethsys
> >
> >  unevaluatedProperties: false
> >
> >
> > --
> > 2.53.0
> >
> >
