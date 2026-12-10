Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796910821;
	b=bNgyWAFci4r7F/KVhoJv8FKAJZJDpho3bJboehj0O9oRkraBAEp2YO1ZxTafjyu2RYt+
	 peenXTHqkGhzyYrWvRlMsXo6LTaoGxKCdb6bc3XiCpw2w71psoFfE6Zlf1R/ZqA3jW+99
	 jRJvnAFVX2FpJn3U2T9g5jO9FX+kYDv6GlmPtNcgiK4QvKG6Z65aJyOWvLfj18vAwe56j
	 25moLQFxUhxVpQcdV5aasusZ6I+8v9WKX7Y3ngZOaOAlNlVIcpWtnz3+4KPt5+NJyKcjN
	 hyxfmyOfJjPoI/Ght4lv0fL10Dh6QS+Yj8PFj9KZsIRfMD9vYeGVgndBCm6qdwj83zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
	b=2VE6+9nbfC3uB75ZycMp7H4Fvi+71jQy/OgXck5bFCykca76ciwmAmdZ+ERZijPrHZXZ
	 pOp63ti5vQBZgdhuLKaUAecON61KTVrFiGYAQYXfextkxVVWXT4Sx01FWg0cLw7iMTPGd
	 ME5dfdu0+T76BUZLzNz3qifG31Gd3+MtbH8pld5SfD/MYG5lbDa6+cqP0T8Kq4ZI0HNXj
	 Y+GyNd/9escADEBtYHyrqk/3kT6K+aFV5VP5dlzSuzCp1lW5Fk9ksIqqoTBzvFWgakjTa
	 A4/KZqz8gBygAJS8zlPB8MUenzFfNunZyHkWm3Zb5G6NVwycL5TVSWE3RAsASFbKlUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PKpgqt/7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AFE606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKpgqt/7
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1430965a91.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:53:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796910819; cv=none;
        d=google.com; s=arc-20260327;
        b=V6jpmXUXKe8PB8lZIt+DTCNyVpH8dTBEO0BN7YytihD2mlLupo4zmlgfDn96DgN5LB
         66p66miH5I3bBdZPCB/eqtYhjXyjzw3VGRI21AMvt20MF83tpDnoVZnUC09Q9eJXdCz9
         KSoNSNSL2CcfpUHqOzKoQLvPF1x0DNULpAnNZipSMU4g8dmj2NaGDg7CzYK2EW+tXQl5
         0ig3miFrCwQTqz7Slm5Bvy1GGyfOvQviiu6xm20VX1iXgI+rQnXlbYoGF+IPE9jOY/qk
         FaHIYbKzMksANhS78W6xT3J04+xqxVWOcCi58p7bRZeHRb6G6729QZQcKU3cXAuWzRKt
         U1Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        fh=oa0WlAmqmeiMmPjvDoHyBESq+eguaQ4Lh4/l5/OX7/U=;
        b=rfFGmopgCAohAUb/zcJYXqTUWceUyTkWnFAguZYPplTXTOIAqCFkUa2v/dGFCR3K0Z
         EPPktFOpDyBbRy7Wv0KtTjPnpqWmuI4XVE+7h/GNUwPD5012AiFNhi9w7hfHX9/z8rNl
         EaVjFZHwZB6z6tfm0QWzo8aSvLV91LUd2fEVWv9zmiZg5iZEBkxneL1ggKgu6TXWT1tO
         GPLesHxEB6zlFrWRMXBM0WUADl8Yc1jJ3QGMHbEfqHN4CE4/jpHHW8ftsDyxEKM5y+rG
         V/+rAK1/UBkG/znh8uuM0Zui0ml2HL8gNQDzlJdUFQptru4QErf0NLs2mUMEyBbOTxuV
         dkSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910819; x=1797515619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        b=PKpgqt/7CUVjOok8isHYYImFBqaq7lQwPgpjb+vNGaTdLw2pnQgrRi7li8PPvRZHI5
         r89A29V1gkq1qt9LYSbm11+w22eFAdqV/lveUSgl7iRo35Fi08zPTtGp4yR1Ci3wtyma
         73BXEVQex58myzj7OHLWlO0mCryc2u8peFBADElDq8G3dUGo/MgXsvK7GF2BcjusLHnu
         2wUejVCaN4zwIKg7IkKY1k9X+xKhXTeZmvYC5MPn7EB3GSzbZZYi2RulPuEkOQbgLQqL
         NTjXxCUlmFu8KqbvvCcZf4tiUZxexOEzueQAEoyAZQo7UUCp+m/eHk0FZhB6DSgcmszc
         WgtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910819; x=1797515619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        b=v6gnCGXWSTgKjP8WkuYOrW7K07c6bUwnseg9XYTnIjG+kekF9VSVAsCaRl257Ufkq0
         zOvBZGtW/KB0J9z/ERbL+rMEQr5fWsj1C0D9he/gXp+tU6pM0Pxeecw175BFNUoly5tC
         ZNzh6kLSbJ/c6JR+b0abzZgOxXslvp1vwdUezxMjscHfn19lSX6Sg5/S0h7pSmsg3Mn0
         Urf+7idG+YpCI3Ljn3wX2sSPTueG64OivVpW7M3R7lo6TErJRbKmunr1FUboa3KWK6O9
         D5aXHafaOVdSwBszNDAQkQek+IemF57rnB/439A03s7rUQv36CV0ictFOjsJJdiDT90o
         55RQ==
X-Forwarded-Encrypted: i=1; AL+hErF0j6qcPZdQmTE6RiPDU3Elnr/aBEpAbDVK8JIVnfsP/hQ7gIoE4xXNWosQG5LUcJ15+WzsmTj1eS24@vger.kernel.org
X-Gm-Message-State: AB4q+uHC67p5CQ+RUjSl6iUyPRFeTPx85bQ51Zji7XvRUF38zCEgxXAs
	rp9fS3s+UjVIsIMweSaEjLDQpmq1tb5inQVq+IU67ohfOz3is+jBvLZ8ANmxrr8Rl3rKeT0WgyA
	ZH8MFabTMKfRqu7Wrv+lJeWlRMjZxOA==
X-Gm-Gg: AZFdTZfQLF/lDBbNgjuvz1tgtIKdiQHYKLlzJOPicDoF8kgyOglQFkyNgGFttr6gbPP
	ZMJwg9hPWsO+GfuFh7qyS2Shixl3iiuiVzEIYMNnWLSrHe6hNSvnDdhf+CzNiqoUYLIt1eb5IZA
	ozWabGXrkeYIdiULuoSpZGHMNJNVr7s4YGVUJkh7q4n4bRLOsM8H86WS6gY93ac0yODkT3B0Jk9
	RY+PeYmc1KSGwwOKG7lCrgR2pyBLYU+4/OEVyVKUI8baCUiXi3gmDLGas/uxALzwd5VP17KZAID
	n8YcU1nM2LnNXYSAqOOD8Me0seYPyr6gxCUg1BST29SjV/Qt77SDBsqfVPqmjbK+qkSSwr0ao9Z
	+y9UbpX/mmf2qtIXscY37ePfYv9AGBYAj0tZW
X-Received: by 2002:a17:90b:51c2:b0:3b3:fd13:6846 with SMTP id
 98e67ed59e1d1-3b86f3cca6dmr6573921a91.11.1796910819305; Thu, 10 Dec 2026
 05:53:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
 <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com> <20261210-active-lush-mussel-ddc2be@quoll>
 <8329b9b4-aea8-4842-aa97-c714f86a6aee@ixit.cz>
In-Reply-To: <8329b9b4-aea8-4842-aa97-c714f86a6aee@ixit.cz>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 15:53:27 +0200
X-Gm-Features: Aa3M54o9-GIe9aPT-OCePhEkBwAeSA3lFWqymS2oW_Ds5kojWV5-7DJvQHT9gmc
Message-ID: <CAARotkeZCa31kd0JAp2sYXLk2Vd9y1h6i6fLEjrCWArWab4+Bg@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof, David,

You are right, I did not verify these pins. I took the pin names from
the list David posted in the v3 thread. I have no datasheet or
schematics for this chip, so I can't show that AVDD, DVDD and the
others are supply inputs.

pvdd-supply is duplicated because I based v4 on net-next and did not
notice that v3 had already been applied to the NFC tree.

PVDD is the only supply I could test on the Galaxy M52 5G, and v3
already covers it. Please ignore v4, I won't send a v5.

David, thanks for picking up v3.

Best regards,
Asdlerto

On Thu, Dec 10, 2026 at 1:12=E2=80=AFPM David Heidelberg <david@ixit.cz> wr=
ote:
>
> On 10/12/2026 08:57, Krzysztof Kozlowski wrote:
> > On Thu, Dec 10, 2026 at 12:32:17AM +0200, Asdlerto Korry wrote:
> >> The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
> >> TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
> >> PVDD supply is switched by a SoC GPIO, so it has to be powered before
> >> the chip is enabled. Document all of the supplies, so that boards can
> >> describe them and the regulators can be handed to the driver instead
> >> of being kept always on.
> >>
> >> Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
> >> ---
> >>   .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++=
++++++++++
> >>   1 file changed, 25 insertions(+)
> >>
> >> diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5=
.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> index 12baee457..280509dbd 100644
> >> --- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> +++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> @@ -34,6 +34,30 @@ properties:
> >>       description:
> >>         Output GPIO pin used to enter firmware mode and sleep/wakeup c=
ontrol
> >>
> >> +  avdd-supply:
> >> +    description:
> >> +      Power supply of the AVDD pin
> >
> > That's marked as output, so how does it work as input power supply?
> >
> >> +
> >> +  dvdd-supply:
> >> +    description:
> >> +      Power supply of the DVDD pin
> >
> > Confusing, how did you actually verify that this is power supply?
> >
> >> +
> >> +  pllvdd-supply:
> >> +    description:
> >> +      Power supply of the PLLVDD pin
> >> +
> >> +  pvdd-supply:
> >> +    description:
> >> +      Power supply of the PVDD pin
> >
> > It's already there, why are you duplicating it?
>
> not his fault, I just pulled v3 shortly before the v4 was sent :)
>
> David
>
> [...]
