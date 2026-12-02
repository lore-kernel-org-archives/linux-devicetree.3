Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222724;
	b=KHCgf0VpfQjvpc2kvZECnyCi4YT5K3oDWa+dcTGnN8+koD58to2SQf6/bxqz0r9apPYF
	 1JqdXZ3efFM5DIBIsF1dxYGiFIw0iV3sQDOgFnJUiuv6GNxCZeQUnY51tO88QVOGJV+Gi
	 +D6hllcotD8B5GcR179CEBEHaUJ1ZjvAQD200Gun5Z9a/7NX4gdTkaD3zlVrvnYxxNOVy
	 JmH6YSBhtIfk3NV3JzHHBC+uDCB5KXuU9i1B/KmkCD2K1KHnypeeC+axIScJAaek2j7Ls
	 29ZtmvYNNwWzfPUsPEWSW9siKFjbLKWgvoApoXgmabrTyj5YqY4WsPYCiNauyWvd5sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
	b=XeZ5Z+fTCqxPS9jovbgHQy59rXcoDxOTjhRDrwH4me4bZcdawtkM4hdET1q2hil5GfP4
	 PVBMdS0VdJp2gr5qSGZquocmOVqO0WuEyIUXslRJRSZZJ0nXQ6Jst2Ytr/J/sPFz7v6fq
	 VnM+0yCB89ra78zvdcv95vOvM8gcHNPL/O+MDewkoXCadI+fzaVYNvPFpfdjemHAjepX7
	 XNHqvPambXhLkeVJ0vX+g2cOqIvGLLqxFbX7KlaxilARG5EHsjzLDaZTKbZa32UF9OKOv
	 LktiBVbQOSDVi3FuMpy2I7RmNlDzNZ57CnTMasJtO6JhwdFDDtySx0DqVUIJfrNR0qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd2Sttb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E969606A32A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E969606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd2Sttb+
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5118deebcfso1980586666b.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:45:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222722; cv=none;
        d=google.com; s=arc-20260327;
        b=Afk1bnNtiByJeS3tNPRScFCe9Hh1ob7EfM+PNb7ObAd/rAVheMKcV8IQkr1B12HI7z
         FHS0Lx7HJG8FQUaRHF1a+LEUpFQg6r1wH40zjT6ufUML880rF+woBaKj9gW5UzzZ2ka+
         zN4jo+OxbFO4Z45JqwPYBNytDUOTBBJjPLjBMxwtiPlxkLgLXlgZoZa5pyKDZtThM4sa
         Th27MxL0fHmaUVNrm4jEwCX4ZEUGTfAP80w/pMy+FGpvjHwYeUUIWPipf25HaIlRNDSV
         Ozjfo4pW/OUgXMcIcBlJper0DcBBXAjaZd9xiEDRS22LM+EIceVj0wAHx5pNVdyZ3iel
         P3TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        fh=tKDZvi82HtxhRO/PEyk67geaxOIzqUjjBDgzRHJB7v4=;
        b=cW9vCIvIqToMTiqEHGm/qtI8EmcB5HLngjPImlqpfgzBC7ilg3Gc66BufqVPAVdNq6
         fW+mYLFQmEFxksmUYYFIYXvgyH3bCxFEOUsmB527FAscyEUt2RAEtFkmRKVxXyTLp1xN
         onbGDLXiJb4sv8XUSQEUQsVXeHkPXCBEr8e4qKn68Wgap9wjondy+6Wz/3U9H6dYTDYG
         32JvlfVhXh2fUQA0HivfM+slqbIxUO80o2P8eJcpeqppAEYBodUsFPLUoPtoy21fMkYf
         +9iDonw8uhkuTclj/Bf303mYVAVQ0qvtFdWeMfLhcBVyd/BVonzw7TqV9f7Xgt/zkIKi
         LyhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222722; x=1796827522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        b=qd2Sttb+IiA0eT8Vo+YfXE0tDYlAKhpzysBlhRsP+HLS83dftvX3J163UJLdZ6Vx5q
         gvuR65xK7Y7HQA0kPk/oiqLVk2oVOMGQRXk6JWolrq1SmqHU5Hwdu1oogK/gDuUWbxV5
         XSUaRoqbDphpAAkGxJC3INUW9TcRlXDyTkOr3ItAkE2qDTdgoGDniR5MS0BUJS7WuWv2
         Luc0IUiGVtkgHCSYtJZean0czybK51nH3nGJbI9eNZPPrbDR8OJOSvPyA83LCJB0wfMB
         gamRuV5auf114ioaCGbC5ZVQpjXaG6f+Qs18WBwTT6moFpWd2fh6XUZgysFV/CU76Ge6
         028A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222722; x=1796827522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        b=wr42bXBAkNO3hZVbCDmnwscTyskWJVs561cITH0WdGrsfXxHk5d+4QnREDBx9FDUah
         KHxGImiQKiDKRAL+SUMocDCsWkJgsCmqhhXD2FtBmiWoXNPF3g2j65Mglu8mPKxX1LFT
         faJDGKluoWtCEM5nO1I38H9u7b04AQSrj0bDhrgnWOzKXyZSKk25N685BPzQyUP+M54C
         yoeI+zpsy/aFRZ5ln/BnSRQF1NIZQJvr0FXiJkzXUucaK4b+kf2FMzR7x/3zfqUeP40J
         spTqdO4xh6lZ2RNOqPfGzxY2l5eGR2RL6k5/ywFcGUP22/thEJt4/M104e9vnlR5DFtE
         7ipg==
X-Forwarded-Encrypted: i=1; AL+hErGXezNE41cFUI7vYDOFgGhbtvW+HPgcbhZpF6elP2igSOxgNINzv+fRLLHXfWnDXPseAslxYCixx1p9@vger.kernel.org
X-Gm-Message-State: APuU4Z+9iHK/vOL7R2LofvW1rU75aSLUgSYD7Ki3bbd6EO+HHaua/FD5
	cuJvPW3+KxBPWuIvJZdhPbIHt+5kPDvYnuCMSfxYbBO1degwbHlgtUl6XFy+upMNX5eV6NzNxv6
	qQplURHlG5LCl3Jmla/6AyLmGaA0oCbc=
X-Gm-Gg: AZFdTZfDPIaByOOIQkHGeeOvqUhN91sdM2lWT6GnYCYwUt16TPA31vcuSG0TF2E2mJw
	4qpz7fFWmVbUY+1ub9DOXD1oN13Gdvn57qRBbXCPYqoSDcA9NrJPuy2UBaUtCcaK+E8bdCc27uq
	efhF0M7Ce5Eb1OzXqeI3eFGvTwjvtKEqgln7Fzr1b/b0XcOp4SPR/qo8ltWggvGct4t9afk3Y+2
	qrBhMVCf0kRsWKYQS7rySY1CNbN8wI3Zjs8jOCeWpb5XCkr1NKq5OxjqDqxsCbNkVkZ990EnICt
	ra3WPqoz+BYF2pLm+5Li12slglYGylEp48fllR5G1JTJdsumPmDs0kaKoA/SZs7Y8XSg1jOKxiu
	dBl6UdQBFoqTwbr6zrHg2AdAcnml+0NePad/Lsw==
X-Received: by 2002:a17:906:81da:b0:c51:1d9a:323c with SMTP id
 a640c23a62f3a-c513a88b0d1mr2627973266b.15.1796222722017; Wed, 02 Dec 2026
 06:45:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127063708.3074433-1-a.shimko.dev@gmail.com>
 <20261127063708.3074433-3-a.shimko.dev@gmail.com> <20261202-vagabond-metal-hyena-8a2bfd@quoll>
In-Reply-To: <20261202-vagabond-metal-hyena-8a2bfd@quoll>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Wed, 2 Dec 2026 17:45:09 +0300
X-Gm-Features: Aa3M54o_ewgoC_avJGMnXc_ErQELb3oFJxxkc4XCGMte6lecyKQB0BzC0lkbrWw
Message-ID: <CAOPX747Csn-J_pBnDVQCNfxymw0_6DRMC+9-e4QrQuqmCJWgQA@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	maxime.chevallier@bootlin.com, pavel@ucw.cz, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
	netdev@vger.kernel.org, andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof,

On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On Fri, Nov 27, 2026 at 09:37:04AM +0300, Artem Shimko wrote:
> > Document the optional "leds" node supported by the DAP8211R PHY.
> >
> > The PHY exposes three configurable LED outputs, each of which can be
> > assigned a color, a function and a default trigger.
> >
> > Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
> > ---
> >  .../bindings/net/dptel,dap8211r.yaml          | 41 +++++++++++++++++++
> >  1 file changed, 41 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml =
b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > index 4cd0f9730d95..84efee27400e 100644
> > --- a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > +++ b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > @@ -20,6 +20,7 @@ description: |
> >      - IEEE 802.3az-2010 Energy Efficient Ethernet
> >      - IEEE 1588 SyncE support
> >      - Internal packet generator and checker for link diagnostics
> > +    - Three configurable LEDs (link, speed, duplex, TX/RX activity)
> >
> >  allOf:
> >    - $ref: ethernet-phy.yaml#
> > @@ -45,10 +46,31 @@ properties:
> >      maximum: 2250
> >      default: 1950
> >
> > +  leds:
> > +    type: object
> > +
> > +    properties:
> > +      '#address-cells':
> > +        const: 1
> > +      '#size-cells':
> > +        const: 0
> > +
> > +    patternProperties:
> > +      '^led@[0-2]$':
> > +        type: object
>
> missing additionalProperties/unevaluatedProperties false
>
> missing $ref to led common schema
>
>
> > +        properties:
> > +          reg:
> > +            items:
>
> Drop items.

Thank you for your review, i'll fix all the above in v8.

--
Best regards,
artem
