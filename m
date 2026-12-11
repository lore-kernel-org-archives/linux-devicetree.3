Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796951233;
	b=nWZ5axWDB5XgmqXA2G6Feb6veAllVWyxPeriWxUyebHTwrV4R2Tw1OxN7TV8Acr3udgq
	 CJOsfYR2VJsd4XRAe08MJaJooouP98FSiWH56JvnfSwMrOv40RJA7nK90z+jMACpETc3/
	 enX7Akd14xm+bmvKPeJkPg6ob8LTR7FNC2ESntcjIXFEVuw/U8C3ZGFhCNVS09xlMGepz
	 2bWvNV2fv9ubc0EeHTr1GS+FBGQ6NltJFE1IzLKauw33UKcdnkMggrHUpqLEvyZAo5OXe
	 N0Ty9CR/A5eY1XMaCZqicZvfMM8D8KbmoMewrtDEhzBMpQAyTchUcwF4fRUfx4fjDQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
	b=p66VIPCFycmiP17ZCMu5CZYazBkoKdK+Rs72Pxn/UDLmByfhhVpKh2MsH930gIO5Y5L7
	 vGbaQmSkGFq05hhkQRQaTcVd0TJ/N3PaJjzrpCWR8IklLL4XDBT/Gd9YFaJMvfmMjnoMl
	 UzS6Y8NOmthW3nLA0QzgFs9xqk2b6fDb3aAWz42x3Uz/0NEEimXWRzlzyo8Tqrnvezhfx
	 k6pXcFYwqIEOWzOcofI9qq1KCzSu91foJBqVklyukR4MHeA7DW89VZamJfN4WoL7mBSy+
	 CyuVADXIh0coJbf9NHodprWZxd5kJhulcli4/GQ3GqOEBS1aa+gjUlVVLhmOfI6xIiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhAsaZpn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D11606A32F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 01:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D11606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhAsaZpn
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so224726e87.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:07:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796951231; cv=none;
        d=google.com; s=arc-20260327;
        b=kVuM5NKu/91vGhREBab2+7VxgxobRrL/D5F5l91DD6zGboGqyaOtPc4oxwcJmm9uXz
         aF1bzolDRCtXaMysacLcKOCrNojNaWi59Az4Bh6QWSKf1w0umVfnqpLoQt0GNpPiI5Xg
         BF4e8r2hH199PgXHXrrPLlVn4Uwp8cY1ogNFtY8Qcu3AvvtNMO5NpsNPxgZ6LTLcX8Ox
         0u7+H53rGMqa46qtyw9l6nUAPh36WkDibrFRSSmVNCToGJNEhWsL04H7w1a31mAWoSfi
         BCI6+9anYbE2VHpGVAYqOX+Jf5csPpoYB+lC2R2ZGQWZzNlAJJR/6mLmDPDEplIntlOX
         hEbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        fh=j3e0G1ETcxLRdSn+OSiZuBXmBZZQmXH2coxRSRT8CYg=;
        b=pXs5PQqaOWEcvG5MutbAQOmfhMrJExvU9yRWlHIJZYVZ9z5d5r1c/89WPLpyL83/TY
         FWjXy497h629W5wcG/73nUE2JVsVRYr8WQQihFUnjrl0KTPYR4Vq4K8g7yVb+cVaLryb
         Riunxcss/y40jD6OYtNiUqW8L15zwGkcqr9sJNoBhSseRw3EayXjQnyIkcW8Ai6/i5s0
         m39db3ylDYuSljVpUdxCsEKqoAmz1ZPtalVdGFtj6SocWvVLLzRbhIDjJEXgBhMFdiRR
         hgsssZ/1f/6y3B/c1gG5rlsXYA+1K0R9caRmiE2dB6+OGNEoT0VvzsIYl395db0Pve/P
         qXyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951231; x=1797556031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        b=HhAsaZpnKtNmLc72K2eWPH6so4QSx7o9XC0o4GAIwEKS3BVJ5tdNXhfmNzg9hWPAJf
         GFDxlWIxozKKpcV+nNAIfbdfvQ+JX1qTVxgc52+tj6FQA3Mrw6u4NWU7SFylW23UFyRY
         S3Ak+158eUMewKRfATdpRjgdP39fhXuaa5/YrU1pGbGpL2UbOID4Qfk1uVPJbhmJze0Q
         vVwT+4xH94Msg+bepH7LZo1ZJmZedHy51gm2EXnTpM7bVuv7lL64MOA0VMgHGfdt1PzI
         CKjnCWP2OihZM2RlQYdWZXcxXYpp067xqs6L4uX3QQDRk48MBdPzw/fVSw2UvPPSOqkK
         ptlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951231; x=1797556031;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        b=vD5gqjWZO5OsjAeE8Jh5FSF0auDR9PR4DenEGbOe02Z+6BMnwxPWKZTOsdRKyhfoCF
         8eg8ksyOPBeEuoxGhcDy4s986sFO/Bycqqen7i2SBkda2kASwZu/EZ2rH1zyyo+1NV5E
         Tjh2iyiofSNeCEvG0AjSd+IekDfARxl1EJyRWhazbsmqLXRCIMDO4hcjisR1NS08UgeI
         +CXnDSUPqdO3bX0lVMQVyxW/XoCWxA7evdUFehQQX6g2xhs0NtsxIu7D5QWrrevPPevc
         6/e/BsFQSXM4dxh/fZymtjVK3k+jabv4LBgJLSCcZF5hHhzPjBBBlMM8xs/Rx5c3kEz/
         3vww==
X-Forwarded-Encrypted: i=1; AL+hErFuCfLnnM/tqkfWUy60BtxKfTbUw08mnIAB/hA+iWYwlp4Xwx5kMyF4FIIkUTAXh7oDgrn88q8sdjCr@vger.kernel.org
X-Gm-Message-State: AB4q+uEwj7+WEk21Eds+/ix4VJ4+5TCeEKpC9C8sLjBw2VA5/i/77Mzk
	+J1nZPvdfYsV/QeXbL0wb5HJMw8Wjg5fq2sCgJznNZQioOnn2G2JINN253FgJgJ9sozvpz/7WY2
	fcjJBqeuHGSrYoh4RxdkJ2RcWWcPcfig=
X-Gm-Gg: AZFdTZcsnhJDPNwA3zdIdgFDbGaOCFj4HOiJ+oZo2G2nF//2gVJXziyS9ICzP95qCDa
	rftWkQ2EPNEJ+RcziNLyL/ELXrh+eF18Uh47u449l/c+saw7+5aoj50On9hgtUrohLZqvMXOVND
	mxTKUPTwhTXcc5O7ru1RDVkTNDNENTLQoANyzfbPKdwfJu7fENb/8G4qeQLIoP0yii1AveCn7NK
	MvxLDFJS7KvaHQVOsVNirGrJ1KnJxKO3zQW/zdTyLs5aaemaZf3BXFKcZl6LeN/PMm98mzTOMM/
	e5qp//p4HU5mhOhaoJ85c1T8z+4WEBPJkdFUVHOsysOXT6vUkq7GsejN2199l+lXELGmmpVoPmV
	I8MVm9g4TSNvG3hk/8u+rjItuF2SQZ66T14SNtw==
X-Received: by 2002:a05:6512:128e:b0:5c3:99ae:a5b5 with SMTP id
 2adb3069b0e04-5c5054e5f91mr217533e87.17.1796951230757; Thu, 10 Dec 2026
 17:07:10 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084635.5694-1-syhuang3@nuvoton.com> <20261203084635.5694-2-syhuang3@nuvoton.com>
 <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
In-Reply-To: <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Fri, 11 Dec 2026 09:06:59 +0800
X-Gm-Features: Aa3M54pKUkbx4OnzCEqge24IB_ZPckNePaOiU7wT_8XJDIJr8TOU7ij2W-dzXTw
Message-ID: <CACW=pY5WmvB7j4H2S=WvYVgPSUaYSX5VgKL5Nws+0p+CpZMoog@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Krzysztof Kozlowski <krzk@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8810=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:29=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> On Thu, Dec 03, 2026 at 04:46:34PM +0800, hsyemail2@gmail.com wrote:
> >  required:
> >    - compatible
> >    - reg
> > @@ -105,3 +118,13 @@ examples:
> >          ti,beta-compensation =3D <0x7>;
> >        };
> >      };
> > +  - |
> > +    i2c {
> > +      #address-cells =3D <1>;
> > +      #size-cells =3D <0>;
> > +
> > +      sensor@4d {
> > +        compatible =3D "nuvoton,nct7719w";
>
> No need for new example. Also, Sashiko comments were not answered so
> dropping from DT patchwork.
>

Sorry for not responding to the Sashiko feedback earlier.

As the driver direction is still under discussion, it has not yet been deci=
ded
whether this chip should be supported by a new driver or added to the
existing tmp401 driver (tmp401.c). Since this decision may affect the DT
binding, I held off on addressing the Sashiko feedback until the driver
direction is clarified.

I understand that I should have responded to the DT review in the
meantime. I will follow up on the feedback once the driver direction is set=
tled.

Thank you for your understanding.

> Best regards,
> Krzysztof
>
