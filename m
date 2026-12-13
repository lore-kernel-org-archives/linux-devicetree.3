Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144582;
	b=dwV7B73INw2PzWcro4zp+sIsCybbb9MIxBq3hrfbODvVGZ3FMVwjqG4sU20sMQpCoodG
	 tnNH/Bb19vZ8a/6PzMScHh4SFH35X3DFSCRRt+0MuadOLYVS+SUhJgLFklAxXUw2msxQI
	 3brr5IX+jQqFWBspPgN1+zJTnSKWU4RSNNyIeQsQ8ElAPL+Ui6hriNT+bT5xG5VeqPwYZ
	 vGYZ6IeoQVBKXzM8Lt0avhA+3OtZyQACrS32gqHGnYbMwJ32W+3L8U1f4Cyiw1UZb1p9c
	 1UXj7JaOfHhRoSyxXKqcn3wiwO4usN9sEIAv8b6zEFSbuLycrklvQFFS9ZzukAXDXQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144582;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=46byzSZkCOnVQ+PAinrK9UvmvRdl+QCd+eOk0W1l6os=;
	b=fin1U+3BtemjZsaZZhxwPKbhVxw+uFR0RU1G9jGeEeDVDmyZBRhD04r8MlEOJT8stwgk
	 wOF+zFIZqz9yDSl4lbYG5FOWKEHfRUBUVPe7/o081MUKAMSXU/dEDFXKM4G60HOlWlTVx
	 +fhFfpWwOzP86GOYX6NgqRswueOOXuilEDl5ItG6jd3ZlS+FPeNRSXIBeHAyv/WKoDE5r
	 mlbEgWmmIl5C4uJc9WnjWtZpuoHC1KmQ+KySslHwYotcGXhme5nxv3b9ed2AybfW8oNzp
	 rJ3InI320H7XyODg/FSFtO7IiDF/Bswf0oqpINvEqNp65ik+wdMXcMUdbcMk0HGYzMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="eKHb/cba";
	arc=none smtp.remote-ip=209.85.222.97
Received: from mail-ua1-f97.google.com (mail-ua1-f97.google.com [209.85.222.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779F7606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 06:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eKHb/cba
Received: by mail-ua1-f97.google.com with SMTP id a1e0cc1a2514c-99e0b1ee864so849724241.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797144580; x=1797749380;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=46byzSZkCOnVQ+PAinrK9UvmvRdl+QCd+eOk0W1l6os=;
        b=WzRrOnGkVxxulUQbuHL1kriT0QlU+o7mK9AzAGP9bnhzrpPBL1XqirVGzH1N3/ZGMN
         +FWNElICB9vON/29M0Vj2/WWAwP1cC+AUpxEBMLU/G6HMhYVplGP3DmRp7It9NhLtwF2
         WFGcnxHkN5GQzbIUDGI3ANMiZtk7vTMJZJQR0RInp4+EtIiac8fMnX+pNoodkBsYftfM
         xBIfXtgaeEEZJ0tevrlATy18ht3G7aaE8vnOuZ/ms8untkGaUP1L+GKTB1VluU5AxK1D
         Fp35pjA3ZMfl8NbVXWaB3qRQv/mDqUQvdQMfxNa+1w0ZiIL+tYyElFnW5LVnnI+wXHEz
         YOUg==
X-Forwarded-Encrypted: i=1; AL+hErF8/kL4YOblP+3lSrW9QO6q7EBDGF2cUsECN4ofvkh0+ZFgl39UVBL/v4K6zg/XP2J7ykZTrkyOVTlI@vger.kernel.org
X-Gm-Message-State: AB4q+uExLi4Dyxa6Mvh8dqLMbhCQzMv0YQR57GmLj7kCk34dWDd4qmrS
	mKgIf8rxbC0jROrU0M8I29dV/DRGV7+0rmvimwS6MA9fSN9doIAbF+EH7OM7oEl5+5WvP6ux3/F
	Sj0Q1lxBrdADn6o8GWZQVjEzTxnflxycoBjGSHqQSnXzuBPIlpNEveVlgKsgdAAR18Zy5J3P4hs
	ICWZ21e7r2xaNeGCobsK2NZvdCZe3fsSjnuajbmbvbl4vkHTRR9mraPbaUsl0cw2uc4MHHj7LrM
	5MQ9dOCIHOTnYQjlw==
X-Gm-Gg: AZFdTZc/LSuq5a4G2o8mD34fdMZD0EeqPhzsGfKIToA7iMmmWM8QkezHNEYVQnKBt+M
	osGGX2vidoE01AjwYJluYevZlzFvs+sf1UUJVwZYCki/T97opBnBwfNykxPUBn20YMrA75/ZceD
	o3ZO8kQQAhqZxRKMKJ76InwBh6Jwi9f2sQZjQ7ihkieXckfbGRTBwVTNvR4bP/JkWvXunIvokBz
	+bEiVw5cOtjAysLvNBWNzPNM12OmchU9oQa6q7GJ6hXSG6Y3a210AatrotFhyOxsl72yWnoBYmz
	5+6fBtSeektesH1b2AlV9aubDIYvWW7E2n7oTnQPXY0tU4gP6aP/OGp2LBOVPGZ0YPNMXTwzmpf
	cg+UdG7d8gxJtGAZw9wd2nkqTTPhtjDA/QmhorZEIZvKYaAywO1zZcbGVtW7YyZUC275P1FCx77
	jMKj36gKW4DFcZhowBGR5r4HyF59BfCwgkx7IH
X-Received: by 2002:a05:6102:5490:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7db8dcda418mr2167412137.1.1797144580375;
        Sat, 12 Dec 2026 22:49:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a1479258e0sm173355241.15.2026.12.12.22.49.40
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 12 Dec 2026 22:49:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ed72293aso31507147b3.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797144579; x=1797749379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46byzSZkCOnVQ+PAinrK9UvmvRdl+QCd+eOk0W1l6os=;
        b=eKHb/cbadQwdFkevWqAWnC4cO092loy/kgqHC0LSXS0YCb1VqEhC34PtNP1ByK46XS
         2a0Gld+gjvFEyepq5ag27I0Nz2X2TTPdl9bq+7RUZx1RLZ/Xn+uWDv8Trojr+M0vbCjs
         yFs+bLEHtL1StExW4a8B2+ExHyyfSvw8Cdso4=
X-Forwarded-Encrypted: i=1; AL+hErGSkNnk+IlSDPCH2EISzEVgwwyxdgB+hziW3UJbJasnn9lYnT6xOIDshhk35lWnxMA67b486QVcXp5w@vger.kernel.org
X-Received: by 2002:a05:690c:a0c8:10b0:8ab:40c4:ed5 with SMTP id 00721157ae682-8b77781d3f7mr4312877b3.111.1797144579545;
        Sat, 12 Dec 2026 22:49:39 -0800 (PST)
X-Received: by 2002:a05:690c:a0c8:10b0:8ab:40c4:ed5 with SMTP id
 00721157ae682-8b77781d3f7mr4312847b3.111.1797144579200; Sat, 12 Dec 2026
 22:49:39 -0800 (PST)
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
In-Reply-To: <20261212125311.1494299-2-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Sat, 12 Dec 2026 22:49:25 -0800
X-Gm-Features: Aa3M54pea3bY_-sklz97WT70qTWwQOgyF_SuCg7BqVAvKH5Ai2xo7Xncu10s8hE
Message-ID: <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000004b76ec06627e54e6"

--0000000000004b76ec06627e54e6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 4:53=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> w=
rote:
>
> RT-AX56U is based on BCM6755 from the BCM47622 family. Add it to the
> BCM47622 entry and allow brcm,bcm6755 as SoC compatible there.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b=
/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> index 354bb1420cdd..62f0ca8e1775 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> @@ -25,8 +25,11 @@ properties:
>        - description: BCM47622 based boards
>          items:
>            - enum:
> +              - asus,rt-ax56u
>                - brcm,bcm947622
> -          - const: brcm,bcm47622
> +          - enum:
> +              - brcm,bcm6755
> +              - brcm,bcm47622
>            - const: brcm,bcmbca
>
>        - description: BCM4906 based boards
> --
> 2.56.1
>
Reviewed-by: William Zhang <william.zhang@broadcom.com>

--0000000000004b76ec06627e54e6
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
zF+Zx4NVjXZJpIUMsLrkwA9d5pJOByrbSmrzFLf2iLgwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjEzMDY0OTM5WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAO2YEZnKknuTZ0kxWq0EFSCgFPpVcgxuRBk9I
DO5A7rUVR9+eUDBfmNzBQBCc9VJtaWupzd8eA7x8zB2m7ZFpnoppuo0rpmGujx0lMury0UeY8nqF
d+fFmzSnoIGn2XavyFbOrjaEbExr5HmLfI0V+YBzRUWDhaEwKCw9yn8pn8bB7eWfBl7X/St6y8cw
QdAMgrpOQadW18F0RZp74LhPhdJngx8fq1xBejLUZcwGDArsFsnmyAUog+XwMmnwecRdD6OoVpuG
+lW6m/n3BqH1uHPzsMRxi759Z6GfpCwZWG+rlCX6wPNuVTXg6IN3ldQPkzSaKATdSg5qIrXvjQez
NA==
--0000000000004b76ec06627e54e6--
