Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806642;
	b=4VeltJRf9wOfxs24oeBUQO1AUQHgY/M/8gwxlfT4ZCOW4KbBWp2vA5g7JjxUvMIFxJmd
	 HXo8BQG0/EjZTKoZaqqY3OjtEdQrVt81J3/jNCbTdQCzNU/c0aTmWZ+ileHuvUe5MnMqP
	 swK8W3ak6zq/TAlk2dQL/vJYzXKZBUhShGu4Gg4TeZrVG9QndJldxoRArAgMr0wdIcy/l
	 JVii1eg+OnPl+QaFZZNtSzmWElkD7QTBCdrbUiryYmYhVJFvX8lY1GyrGTaA+uTj5helV
	 Ew15Z7vSw3rQlxphhBRPqFwns/iDO/sn9Dh14wuHrVGcGW8w37BBEuyFtkNf1nsgHuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
	b=Mm5e/0ut6vSDwXfoMdT93wyFSqm3XheYD+y5oDqN/55G8o+rKvVoFfCbJBl4T9nQODd+
	 VcphgIomtOHvydkBLzRC5IDWQter12xFY3pluvAPDepquEj8zv1qQ0NX11iJXAjlEfaY3
	 TOTCGDy9Fp/BAl/3PRyc3EjUMMAOrtjtuM8KHqme3t0rdzdGQLT/riBs+og4WCUT7A+iz
	 xVy3BdaOwi3UuzYX+X3VK7HFxRwHWOSlFyVnAhz2K3GjloM6xvOH4TZvuwuzQx5Zo/8RP
	 FPIDkbaXZ99Fiz2ibcFinaj/EvNTwZGw71gGk6o1P4YjGrODkAQuis1htBU9NVxGE2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PDJ0/QQF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3E4606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDJ0/QQF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so399964f8f.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806640; cv=none;
        d=google.com; s=arc-20260327;
        b=bchVnx5k0QD/7h7JO/jO1y0zcqLZS6HUdPKKNrRr/JQGT+IWB5moB6B7oTFV7NBMx0
         vsM8datBV3Td9C8fEi8OGSqpC1ORS0yXaXIpOFbDBrJoq2vh5+cuSV452NaCtLJZepeB
         CX4QJ2WCp/10pgTcua08+cLtaJWIlJ3hcea5SERTt03BMBJv3j/Od8cLsjmcvPBIy9cY
         irlNm1ADFE145gW9NUFVwSRS7CNqZ0l7TcknMXq2FRJfaN8802eky7pguPMFuEJeXoc1
         +wXYQO0I1YWZCaG2z1fsUFaT9Fj4pq2vb+iIKuwuMZxRbmmRLZkel9bQIIzou6Xfl1sQ
         Capw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        fh=96J8Qlxr3aTq8uKM1+CSN9jF8an2N2I3L91VSkWhIXg=;
        b=MaBT2WCfkgrinUbhVrnUsXe3sITEy8YBqSwGEsNZPJC9x6qCHkgVJM6uGws2rsIi1U
         LpkYpytsZz9+TQ5axD0JerGd82/UJ0I5IeldmTnOkJAiVqGZkzeHei9egFXTxL1X+1Wu
         GjKlnFveME9ICdcAjSItI70hNWTo0NvNP4Y//hX+pfimYqJHZ4aIz89PbFgQFJc5ctfL
         UaSYUIl8cK1TLITWm36Y614jBCmeQ/5AusLrR/aV22t/IvGnPFSHri5PkVYc+uBCv+fa
         T5XF6llB3yCctiysSt2mqT9LYe1AEEd+ZwVpcVUQtA6Cj8Avq+C7ts1ctSEyIQrpka8y
         AZOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806640; x=1797411440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        b=PDJ0/QQFiOSB3S6EE4pgIsHSs/5kXQyHbOZUDKYflVZGY2iem1Dsg8eLJ18WBPARwL
         SWtkRFa38PwgoeEEarT7ofWoKMlDm/V7VaVV6JpkiIGwF5FBheim/BTTYzffGdGIg7TG
         a90CJKMXQduYczLxLtlGG/76ssEyrjrWez1pOgH4z36zWiCSd/1xIbBEWqw20lavZzPJ
         4fi0A6ZjOp0pH9A4vPB6KWhYR9Si1lmy6nN7gjC/Mek32SIl9KvPSFPxoeJEdAxvI9Aa
         KWZj4lLzGpOXmRKdi/Q7htQKv4LMGUllNVffSG2WQiG2cDnNhacPf/SxNSp4xlsTloBt
         c6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806640; x=1797411440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        b=gMuTcwK4Sit2qZT/ERUdLaDCKGmsmNmZkbbg7N47StrhJ+FqDc7NyPp6QPJsNvAVRS
         DHLIFvlQpgQjF64i1dN7k54G7RIVU93KbsdbGk4qIbwaO9GjBrV2t27xD0gWJnMlUBwG
         Z4DD187l78NuDVt6+wiFv3K9GzSHsfrNyDHqKw1rgdnYD2KfFp1XXn+QKGHimhoDSpjp
         5z5eQM0MoCsy91BCqVubp2VXP4VvU/mwqqkaf5cmCwjN96MiZ9Axb4eSe0tF5Q1RgGsy
         N7YJsd1YO6SShsdVkxQ0XmP6GQJwv1JgLjgBjs5mrdoPZhi9pxUFifHnIPTkjJctCJsl
         hi+A==
X-Forwarded-Encrypted: i=1; AL+hErEFPjY7rZMjMMc8q8ABeIhGggqlDlr+APbiCP0O81wvDRmJPM4jYlXj0LyE7ne+xutyA+gSlS1K2+wY@vger.kernel.org
X-Gm-Message-State: AB4q+uGk5vhf6+NIgUUHHhKYCUYiJCTPYKnaPHe+54tQxx0KtDhwRjOe
	iLlYqCZTtf5VMhah9YQdFbvH6qPsYuDtPC/m6OwZkJJQTh91DnK08TRhLXhQ9dQTeSij7VJvIRi
	da3SJAIuQi4oQeCaOy77Yje39RfIZbjY=
X-Gm-Gg: AZFdTZeVyjX9L4zKEpd1xa51YbtBzK6Ri2t8Ca6wR+n+4O443RqNcikL4pR5Cubw8kE
	1eK658Uri5v31LwG4yxQ8KCCO5DPko/iGldSw7Nk566kLXqujW6+Oll108QvTPCJ0rfoDlOUsHq
	zX0p+BmMjverSqF3H+JIEG4ieP/Gw7VJgOvzlKBNBQIQnDqds1qdsNBKhhc0+Xjd90ezB1NmYES
	9bEv41Dd6Imk7G1+ucj8unSgdRQw6Uj5IRC78kSjyK1ebFtjTRl0X8Yh+BZ2xfvD3S+EyvZLx+i
	c8yDQF8FTpD87hoJ61BMhzfXSeXklZy+0LHpkTWlPuFY46JLRjl93CAA0MVL7cWemd70+XCGPYa
	rB13MetbCSs82SnN5CCJeREGd/jeZfWh111u1KFDRSwOZnR6N60e++C006RwGqqp3SZfYTmTPJE
	hnmCE75HDhM4NrCKkMgWDX7e0Y6IDRgnVSbO05AgfRlbp1nLDulE8HIdtg250l
X-Received: by 2002:a05:6000:1449:b0:491:a219:8506 with SMTP id
 ffacd0b85a97d-4e0484b874emr3912180f8f.48.1796806640190; Wed, 09 Dec 2026
 00:57:20 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org> <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
In-Reply-To: <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Wed, 9 Dec 2026 08:56:53 +0000
X-Gm-Features: Aa3M54ogvs2PvSivWYQAkG7oRCzO92soFGFWV8J0ZGBH5_IC0NsTgyrBDguXJOo
Message-ID: <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Thank you for the patch.

On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> interface. Describe it with a SoC-specific compatible followed by the
> RZ/G3E fallback.
>
On the V2H(P) SoC the CRU IP is not identical to the IP found on
RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
input to CRU1 (and CRU2 can be an input to CRU3); this configuration
is not possible on the RZ/G3E SoC. The driver for this needs to be
redesigned. This work is in the queue and should be posted soon. If
you have bandwidth for this work please let me know.

Cheers,
Prabhakar

> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.ya=
ml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> index 47e18690fa57..e2768609eb9b 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> @@ -25,6 +25,9 @@ properties:
>                - renesas,r9a07g054-cru       # RZ/V2L
>            - const: renesas,rzg2l-cru
>        - const: renesas,r9a09g047-cru        # RZ/G3E
> +      - items:
> +          - const: renesas,r9a09g057-cru    # RZ/V2H(P)
> +          - const: renesas,r9a09g047-cru
>
>    reg:
>      maxItems: 1
>
> --
> 2.56.1
>
>
