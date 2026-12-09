Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835133;
	b=QgoLmKuBSj219gCxV22fa/wfLF5tBsp65LY2QTUhCDoi75GEYJDtkQ14mTxc2hsnb00F
	 Nu57mDhlLVH9pDU4w9xTTlqEw75rZL8QxuxoNzXHLajp+Duxa4g9KWTSdlk1YWDjRkmSz
	 6At/IYoXdqDKpisxT+DS6KNY7n5pBRfqnWtt/VkwCF27WVaA8Gro03sur0TtLza1qN2Yb
	 GKB3eeXq8D6kgRPJyd9jg5necyK56CzkIIBLQTX0elB49p1OKMbrNQIXWJCL9jqLAN2T8
	 LNK3IfusN/IToRZYUtcMUSavPUO4UAMuckgRnNjLY5ooiQLw/CvAT35NkDsPsTF8H4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835133;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=9X04slwcWIocF3JgCsTJ6dHirusbAkrtx9qcW+/PvnY=;
	b=DlmAUwRl40W67OC1hN864kALfn704zKgNxhFpOap87D3uMLadY5X7a/2/qIqCUXBan25
	 K7Bhh2UXs6DaP5RqaqS1+2id0dG8/XYhDvhstzj0qGAxxpWK5w0eBQMRS2UDFwFLM8CWI
	 fVHqt99E0OsasZLitwy8mBDvbIZewM3XY6yH6ugeGUOPjJZvsdiOcNosBrewJRzuyf5wm
	 QBGNTPowjR0O0zYmvysPOW7yyrg6WzBybfFrxDBNYjMnk1smSbCICCWh9JDKA8n7E52/+
	 va+ro521NNnPzM+/HMPePRAtW448VzYZ1/6V519kWH9jxooD65DeJqgyDXyrPZO0AAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U9GChv6Z;
	arc=none smtp.remote-ip=209.85.222.225
Received: from mail-qk1-f225.google.com (mail-qk1-f225.google.com [209.85.222.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07FF606A69E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07FF606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U9GChv6Z
Received: by mail-qk1-f225.google.com with SMTP id af79cd13be357-93f269e335eso103353185a.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:52:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835132; x=1797439932;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9X04slwcWIocF3JgCsTJ6dHirusbAkrtx9qcW+/PvnY=;
        b=NbsB579/uagCrPY+CSu7AA9CKpXQ6UDFQnX/NwJ3FLePGvKXltV5lTa+Jl8/D24LBT
         nELsN9PmkFj1xcHyDMqlusCpdhElafjqoFN3DjLUrYsOnz1/xU9BN1IGT59SNAJ/8M4u
         fmO7URgITFkvd4UdLYe/8tW6aRJlIUsX1volKFrvSjaZTGhSGCreza3On55+GCcjGaYF
         TnyunNXN03X7PDvmJ16nIQCWq2hMLv62AvypdoNwjBHx4Uigo1v/jBtWbpzqDr6A0CGI
         BX0SckWLvm3jmIqQrhumuHmeK1YdDMTN/5ke3tLR0M9ZM6tbTmhheGrJsB9mOeDeWAZ5
         e8SQ==
X-Forwarded-Encrypted: i=1; AL+hErF++dF2CE17DakHk5reyBT0v1CkaEGeqdzHmmo5xeRIWyITr3x+arwHEZ58No4vrm3MPqEaB794flNJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+iYWl2OyrDKkytWfGVYr4O3ajT2KQvMPU/eDqfLv4Ql4KUguRJ
	q0K9Iv77L/oR7xDPNI3nKUV8ZT1XhJps97GU1Y5yV1O0r9OHIKC9fIOUdln1WdB0pBTQVhwnxOS
	isOGZRTDuPzP2J+pFy2dMCHOM3p9NsNZmOalKxHOGhsdXQD2t3ygVSrpbHq7yUohDAXfqhm4kO1
	giIl2q3C1KU0LRcpKhZJ3uL48kOA6an6wRKIZJCdPpNU1IQDiewMSLkXW+uxuv0YkIoLqHshrq7
	LtUZ4OHt/b7q3aBsg==
X-Gm-Gg: AZFdTZc9T7mDvNiVkpZuACxQn4VKna/bNTfddpXATA5OiEA1yEv9eU5Ys/MUvZ3Yoxl
	aHqyy7ZnpiVHisjwF6U9GM7nmmQe0Y6x504JnL61AvJOO8eppwiZUZQNEPxdL1PdM0KomvslPGf
	5Ir12g7MiJ2CJX0VZRkkC6lkUSFGbO2X/2jDY7+fAvJtxOBAyYZ6qjtn6BDt7LQHDruhUXJ0/A2
	NtSC+0kiYbDKyZ6/Z68icOxbYQsW1vX4kYAbL25fk4rqHT4rOa3M9pjvlSeamilXRx5eA7mq5iK
	tH2ltpCsuXVcvZvQbQhK5XabJxIegteu0FmHo0bL9GJ/Z+ImGi+xE5yVqbbc3AM1lo0vupBd8i5
	9YSVXD552q+AEkTJNYiBXIbGmkdvWdwWQGhzb+VUHPY+FRuAMb/KZOBvGlsK4646dq8eo6PnjoS
	rzXUH8G9MCdWQVz4zSjxoBoBGSmUIqd/BRL/6lqLQ=
X-Received: by 2002:a05:620a:1b94:b0:94a:b576:ee1e with SMTP id af79cd13be357-94ac2e80dc8mr593828285a.67.1796835131441;
        Wed, 09 Dec 2026 08:52:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-923c309bd04sm268376d6.55.2026.12.09.08.52.11
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 08:52:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4bb8bf464so13604117b3.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796835131; x=1797439931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9X04slwcWIocF3JgCsTJ6dHirusbAkrtx9qcW+/PvnY=;
        b=U9GChv6ZwQtYmcrfXqWSnHQsbtOQF4NiE0r34uC9vCechFBtZcosHdf6uWhP9mUonU
         7DQQ5e4ggNaVTKhcsuzYJK12JzWpAbYsBpjJW4kBv6xmTZd53GsNtL14lonLhD6C7+9c
         T0SgpyRtH4+Z2auMWnv4hmUUmYnPau0kx3vNk=
X-Forwarded-Encrypted: i=1; AL+hErGEln4NNmuNO/zgCCGKWZFfsgHbNbHJmdH9ZcvlXKRHv7i0+QEtEzrzk04LGbRaAT39PQIPWW8dboG5@vger.kernel.org
X-Received: by 2002:a05:690e:4796:20b0:676:8c05:8426 with SMTP id 956f58d0204a3-6802db68784mr716934d50.130.1796835130727;
        Wed, 09 Dec 2026 08:52:10 -0800 (PST)
X-Received: by 2002:a05:690e:4796:20b0:676:8c05:8426 with SMTP id
 956f58d0204a3-6802db68784mr716913d50.130.1796835130357; Wed, 09 Dec 2026
 08:52:10 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-4-wafgo01@gmail.com>
In-Reply-To: <20261209080629.24676-4-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Wed, 9 Dec 2026 08:51:57 -0800
X-Gm-Features: Aa3M54o7lxOQ6t7EtPa3kpD1e5n6t-9d3Sta4-43EJBtHuFWU8cYxzVdTBoSobQ
Message-ID: <CAHi4H7EHJEoXvEALrLZ4u_O8zTR4xXpTD6dDpKmF748qbBGJ3Q@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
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
	boundary="000000000000b5080b06623647ad"

--000000000000b5080b06623647ad
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wadim,
On Wed, Dec 9, 2026 at 12:06=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> w=
rote:
>
> RT-AX56U is based on BCM6755 from the BCM47622 family.
>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml          | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b=
/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> index 354bb1420cdd..10635b056610 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> @@ -98,6 +98,14 @@ properties:
>            - const: brcm,bcm63178
>            - const: brcm,bcmbca
>
> +      - description: BCM6755 based boards
> +        items:
> +          - enum:
> +              - asus,rt-ax56u
> +          - const: brcm,bcm6755
> +          - const: brcm,bcm47622
> +          - const: brcm,bcmbca
> +
Sorry for the late response but 6755 is the same chip family as 47622,
 I suggest we don't create new entry for 6755 separately.
Can we update the existing 47622 entry and would the following work?
          - enum:
              - asus,rt-ax56u
              - brcm,bcm947622
          - enum:
              - brcm,bcm6755
              - brcm,bcm47622
          - const: brcm,bcmbca

>        - description: BCM6756 based boards
>          items:
>            - enum:
> --
> 2.56.1
>

--000000000000b5080b06623647ad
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
0z2deQbZ6zyMZY+fvqczZoiOO11AdTYRkVkYolsS6p4wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjA5MTY1MjExWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEASMk3q4kDDo/Oku2e1BZAkr2/6Hsuiah3zmqn
ycAJbN3aT7+D63TM8ethgI1896Zzzb+6mxUBuD+r+FoV2QLcyLiMX5J3zjX7QWiaswlxe0HD525U
vqw67KWzuoR+v8iDvyIeHm7CGVr17F45rpoTW2zg90BDkGU5w0KHYbqJxRLW6+DrG9q7fzTrN+Yl
bUrpw5jSXJXd05UMBuOQIRra2ivE6WLPzXoLnyHuzqwI7qrexXbwRvpRamWjXoA+KJOdN0Bi2mgr
U4whEfsn77NlADmbBthpTPbso9S79Dh71ercFronKnX3r1ZLWiwWnGFnIwmi2Ym2o6hXLS7h+OJg
OA==
--000000000000b5080b06623647ad--
