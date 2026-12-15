Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355408;
	b=TEulXtR/WwdOp+OdFF64eN+Sp/C5kUGiC5CnWVv+5x9LyGPU96i6lUB4TcNe0anecXTM
	 /W20Y366wLFyFxBlu56Purnq9MoOnReFa2WUBI7BWkK2zqFMmBZ2BFxI5r9VqyzwR39eH
	 AVeIVAEOhi82Dx/pD/hJclnFfKXqT/e60iZ9lWyTivUvkQhPDi96XmcfrVAAdyM2mgK74
	 8rrYx4bXyER34+JT7zFbTVwfvFLsAw/E+lRHfRDUYnt02+kDhcHywfSxTWOXX29o6gIcI
	 8Hl2RwHGLSrXFH4fnbtr67/txyDT7U/SxL6GIIDDtHAigeldUjqZhzYZyIrhtiohh5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355408;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=YIOu3JAM1LvkxuBkjfUkMW5wEUNSqBJi+xzXWNoM7hM=;
	b=KRzgW2no24sW/hWMXOLb3BaruKHb//gs8qi2PUyVz9L5T2vJ/fpVmFXd+7ZitjfyQJw+
	 B3ldKQ7NHCrjcHNNNm8Ugx3McsYWNumfmbI7o4gIg0X4VeB9862TUfYdkj9rQdEQyBdFf
	 hdkRAUCmKEBiG2PjMMHgb9uZCsHUJWdQ3s7x+ZNWqhGzlSkKH3o2r1IqbCIJUTyWSgtOP
	 ZEDViWdo+Pm4M1QlfQI1N1FMGCHxuvtzEjCQ+tmIHCt1aylwNNgQRgwMibEFLlhsID0w7
	 FwXRFsjiJrAKOo15X4iyLEcq6Pmo4sUDjC7z/F+Wc8pnrz4Z0GfEyg3n6smCsThGVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Wpt+brCg;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810F8606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Wpt+brCg
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e9316550d7so520300b3a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:23:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355407; x=1797960207;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YIOu3JAM1LvkxuBkjfUkMW5wEUNSqBJi+xzXWNoM7hM=;
        b=QTtrdgbBZpe8An8iCW9QrOZvjVSJDl6yWwZPGHNpfdO+pq8FEVvi8FePvDWhJ7YOQm
         FAhgYa2NeLQi+YtcAf3Sqr3zu1VbZn34n2BXAGlRNoqvOLscbhW4NqoQSU62YzkHMZTH
         m4KdgfeS0PT5A/ReXH0cEUt1/geFaZqegZVgIFVoRh+dkRx04MbfFJPTfNpF5AeDSJLj
         dk7IgZ+BJWue8XvGCk7mfJtjkhowhwFSBX9cfEIQXNbAh852ZxoyFVkqxrFBvyEiHv2d
         pVGFGdBQCAgbXEuk0ROKQWx7qt7EU6lGhoRNMR1o6mTahLWmdStRcFaNM4hJVoWAQMBs
         3rMQ==
X-Forwarded-Encrypted: i=1; AL+hErFOA9SszbAa3Ok5HY8QSAtKH6hhuMbs4k9us3LUbbsmVo9nTG9M5BdC9L8ir7ieASE4fpO75RpjxflA@vger.kernel.org
X-Gm-Message-State: AB4q+uFJggbhP1yjRLh9IeKs1lfcMfaekRmaA2ielWS3a+2CxGWaHnfp
	iovN4Jv6HwwSnyHXVcs9Hj8GWZF2Az6nZq87akeHC3FI/y7DSAFZLSTbFWEvssABOBcGIg4gDpC
	Ozot1+j9kLJTeE3Hc2rPEqyAnPCevoPZxqgTmyvC3rraQhCpqbrFxi61+MBQeyPyqs5PHQC/kPQ
	LSKe5nPl1fRtc3UX+QQJSQBW05ntrFmwyDpJmMmdRrf/1iFQld8ZZGx7ifZyKG2ieEqcEKbo+Op
	gi86tldXDp39IJEJw==
X-Gm-Gg: AZFdTZf7WSzhEJmVqFo0zAokHNKyqQlbBIRCNw1FqWggdchYtPNqSOwzrwLns/9msaT
	NxSvVileAEhp4aNW4QgGABQo2n8ozunXMH75Q4lkSXQGr2Iny77IiDV9gX5v2LLMBPfQmWhuLib
	3OQdsHOEK0AmhnNnyX0LorsU4djsC5cX3pePTzLfyM/Le1ydVD5e6Ey7uytvDVUa6OwuQzQsXUh
	EfhU1RHabEL/ZcSIlDvmlrQcA0POXFi4qejFbeePFvz6Xv02CPKbjubuIdBiLCKQHbn1uhraFXo
	Av3k5ge/FscxETRhzUEHa3QHR+E0uy6Jbsw5kcDusGHTeQVs3FjRTEXYD5IaKvGvF4lXIiRfAjX
	VxZZgPTX5j58Mjj7gnBDET5VJLFyLalGinoq7Vt6encBzW9hxvma5Pqn/PWTJdWRqdslW9dfa9G
	gpx5pm0XuKhrhQ1Ya9blbN3a7R2g9lCH7Vr1N53FcwXO93
X-Received: by 2002:a17:90b:574d:b0:3b1:8300:f48e with SMTP id 98e67ed59e1d1-3b946021b2bmr254673a91.49.1797355406623;
        Tue, 15 Dec 2026 09:23:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b945e47c60sm46872a91.5.2026.12.15.09.23.26
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:23:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-677c4ca2265so1666379d50.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797355405; x=1797960205; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YIOu3JAM1LvkxuBkjfUkMW5wEUNSqBJi+xzXWNoM7hM=;
        b=Wpt+brCgb4NUlvat4jR1Et0mMte3OGUqBcSBLEO3S0/vye6wxHbSjnksMv8UcPf7LH
         xzB7pXvey05n+Jq5/OhHevIWAanBhGIvQCM8qnYYNMmwHG2aMxx/AAvMnUuKV2wee+FC
         x0CW3XAkW81IeSVklgCT5ngpSd74HecsWoMpM=
X-Forwarded-Encrypted: i=1; AL+hErGuIGSVGD5tQU2keW9tudnhi4lYza+/cwlqMxMqlzmJFxLFtRwPMuxNjS4zTRKzcOUEe5v5tEntVd8j@vger.kernel.org
X-Received: by 2002:a05:690e:4881:10b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-68067e3ec04mr2447574d50.94.1797355405299;
        Tue, 15 Dec 2026 09:23:25 -0800 (PST)
X-Received: by 2002:a05:690e:4881:10b0:67e:63cf:63d5 with SMTP id
 956f58d0204a3-68067e3ec04mr2447566d50.94.1797355404929; Tue, 15 Dec 2026
 09:23:24 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-2-wafgo01@gmail.com>
 <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com>
 <20261214-prophetic-debonair-ladybug-5f5282@quoll> <20261214125309.3215135-1-wafgo01@gmail.com>
 <CAHi4H7E7mrhaTwvOh3x0Y-By5Qh8Ak7havM2xyi5-XCr88xA-A@mail.gmail.com> <20261215090233.3679843-1-wafgo01@gmail.com>
In-Reply-To: <20261215090233.3679843-1-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Tue, 15 Dec 2026 09:23:12 -0800
X-Gm-Features: Aa3M54raDGkGt8hcUlkISYawtMoyThTkMCbSJDmsJEYt5NAoS3Hj9IgqVbMcIAg
Message-ID: <CAHi4H7GLaAaY1H-Tt_D48hZqeyhwuF4akAZvP_pMBSnJ+xKPYw@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000007c5a1d0662af6a2d"

--0000000000007c5a1d0662af6a2d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:02=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> w=
rote:
>
> Hi William,
>
> On Mon, Dec 14, 2026 at 05:21:16PM -0800, William Zhang wrote:
> > The reason I suggested the enum is to avoid adding an extra entry for
> > a variant from the same chip family. There can be many variants per
> > chip family. I don't think it is a good idea to create and duplicate
> > many properties for each chip variant.
> >
> > Understand it may result in invalid combinations, but  it will be
> > obvious mistake.   To enforce the valid combination,  can we do
> > something like this?   Or any other better idea?
>
> Your oneOf works, but for the schema it is the same as two entries,
> only the description is shared.
Right but they are within the same chip family that is under the same
description.

>
> The file already has a pattern for a chip variant: the BCM4906 boards
> use "brcm,bcm4906", "brcm,bcm4908". For the RT-AX56U this would be:
That's the only exception. I am not sure how this got in.  Maybe I
missed that patch email or maybe it was before I was on the email list
But we want to prevent this to happen again.

>
>         compatible =3D "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
>                      "brcm,bcmbca";
>
>       - description: BCM6755 based boards
>         items:
>           - enum:
>               - asus,rt-ax56u
>           - const: brcm,bcm6755
>           - const: brcm,bcm47622
>           - const: brcm,bcmbca
>
> This shows that the BCM6755 is a BCM47622 family chip and does not
> allow wrong pairs. It is still one entry per variant, but each one is
> small.
I don't think we want to have 4 element compat list where we have two
SoC names in the list.
I would rather we remove brcm,bcm47622 and make the 6755 a separate
description if we don't want to use oneOf under the same description.

>
> Krzysztof, would this be ok for you? Then I will use it in v5.
>
> Wadim

--0000000000007c5a1d0662af6a2d
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
PRi27wH/XHTDMdyL0Org+kxniXue6MSNJvcQwaLO/UQrmgTygBlVGa+Qg9ZFfS00xvuqeYH7tImO
48WiXeu9rgn5KTH0IWP1+R74KIgxJQ+65la+caZvxwC9V3ik5p/LOGA2qS4GEjGuaYF8QKhRTR4h
/QBSktqZLbzVxpjJXrqFTA2BLlYRp9hPhqNxbn46WuLufpMWhFtjUoQi/8fRRWRsMAY0o1J0f+kB
6EI8FoxPTOpvuLRonqHIWMHk5YRnDdqJ3G5Oc8zmV+UCAwEAAaOCAd4wggHaMA4GA1UdDwEB/wQE
AwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDov
L3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5Bggr
BgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUG
A1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUF
BwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDag
NKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJQYD
VR0RBB4wHIEad2lsbGlhbS56aGFuZ0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQw
HwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFHjI7pbQZurVKsSRE/a9
7gUEyVCkMA0GCSqGSIb3DQEBCwUAA4ICAQCFA4fU1GnG8sY7kyUXp5tle+VeWveoWb272jPauU5R
w+udkhVXmnR0Kg7RgkCD00PLTKHNRyegXXDMArs3N9NhO3s9eSp9KjDh+h3WuQWCJH3QBHLGW0qE
fyV87wUtBIy/QsHwO4S8OlOZiXECR7V1EGIF6t3s0W+3UzgYeHL+Ttuhda+2wIVY0EbS0eNH9Vob
4YG17VTBBe7hyobXFpd9d1JGENFzIWncPUshOE0Wv7KlkrRc6aBOpL4p5xO1pHi9h9w8utyHkMoV
nefXixkn5YVHnuV/jbSF/IM4Mlqt0E+n/TRp2c0eR+1AauZKENV2syNBo4aMa0BkmikBjLSnDjt/
TYQdwHNWdV495n71idvueWwTFUhUsnudYcnh42eZENopBOYjVu2WhsffyrNz0hsuR85LriqSuBbf
drd9DMo3DgtfJ7hh4sEAhSw/x/Br86rfLBftZMU02htlnkOI9Tp1QuDsr9+MsqY6AjKeXAy67m7H
TVAZ9uyO9N20yU0p7igESOWKR1ccL1TPA1jrSHK18Y75ot5199FNWeE/UKoDKSML39iPZho9XPh/
/RlsfRFiVOPrI5Gwi4YfIfi0jjEWf310/CYEmA5jrp5gUQSdo/+FgfXLKDFiEHCf5b3B1l70r6bR
WkDCNNacYJWZtSp87i6jmw+l5xx7OkEJ9DGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAX
BgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1F
IENBIDIwMjMCDD2ooFIye/WiO3KgZTANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg
02oL6qff9jGgsmCQKOE8vJ8R5XpDiO4UL6N7V1wD6h0wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjE1MTcyMzI1WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEATPtAh81njBVqbxbRhoBjUfiCksiAHBpqE9D+
7+3Ki6PlxXqXQbW5tCqQrcK6F6UrtVTKAQExUwJKDkTkmtLY5UneRGGYFmLH0QiovO0J+2M2TUZl
jwHUuqYCvD1qVngL5fdpXh25cGeX388ADrjgBs4OFJWoc/7C9NdBbBqwm1GefWbzkK/m8zFyzPH0
+J+fImPC1ymFAl1Ywm/ki31BfLQesZ+ykXBUeVfy5g7q86BNY/SOMmFAH2ECEaOKcXFjUo9kx3Tr
lIeIbivMmDN3Xk/q+hdghYJDOWnDn9wCUHDbsXzo4dEhQ7yimRSCpe4nGu15AlIg1mYVfBvdMGok
ng==
--0000000000007c5a1d0662af6a2d--
