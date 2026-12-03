Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310863;
	b=1nLaC+fSM2H3KdxbPQzP374lL1qR/a73sn7YbHFPiPnbLrHvrS52zbtt0tHtQEnI7y0Z
	 VgrBVsutrjE5R27taSoAaHPDXmYitskYK1wq3fXW9uGBNaddp/b+WVk/qe00teyG2B4t3
	 FB1gOGjhbPgcrm1fIlBgSN78y9gqfokmgcMUVRUqWETal7kkol9H5AFnywsvegtL3qibs
	 2Fw5duWATHiFWh4ffoMilrUsXihAD2CNLqfQAjwt7O4zPRvsQJ3M3cqpDUTUGx93TW1iK
	 8wqmf36JClH6iUQ/7lskiAWHdfcIxnVsQovGL7uzPJVq5qCUFFeEGR9Oz6S+6CS4ZbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
	b=SrBUksWDtUEpM6j1JmXCp25rrJY7F0MQ0lhWGQqXZXu46AaafhPjBOpFsFjEKCYLoSc7
	 6P49+BWWZ5G0P+XAMivxl2+LzgHKsZ9CuRzE87rEH7805ei+BC7JPQ90lKlJAGzfHEjE3
	 gihX+dqqxb48YC5Wyrk+0w8t1pHPLClhPc66xxz5C9djJyKeIyOkImdKjFouSVoCuaofL
	 mQHtXjJnJxhubj0lVcrDsrZkkuYpnzgR8oX/hIaEsNSUrgw9paDZ0pECW2cuhHV0BaIcw
	 t1Kdb6xXc25hxMur1vrEsAHILaCSVGcmfPhDQ9tKeW1laVTtrlPBFbrqQjmncgQsVLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwDqWUFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913AA606A684
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913AA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwDqWUFZ
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso2827869a91.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:14:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310863; cv=none;
        d=google.com; s=arc-20260327;
        b=MXeyqy1ZbFQPOxgsSoJ67nQMZY3bWKIChohBbV+B7mTi8mEkJjpgrATy2LY7UzSgd/
         TUs+3vk8EzONIE5tjiS5lMMEQoO5teginYIhkoeQrBAtbOJVG/S6fkLmZCOgcZwooDfe
         UmBKeWXNcE8FZVYNOoo2GK/+u1Pjzxc0nmQE0MsAuvdbdeHAm7mkqJhBrDGqMSjkrTrS
         x5sZb+WORgSRXMBN3Eb0GFr+fheXs2Pa6gwt8dMHYe6IpersBFtKQSeqbJnEXyIQeX2s
         6M1HXk49Cx+tXa+lj8pEYpUIz+EK7Mc313WdEFgO9HT4CZMxhMG+b4+EDh6db+ydHMZW
         2Wlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        fh=lbw4dRuAOKneY27pAoK34mCo5IYL74uB32TsHpIpGbE=;
        b=Xu3n25ucTItJDSe7tywwUIvo1/OD5WNeaI3g5A6cVH9VCjNf0xjrch8BVonBE/a+N/
         SPHUIppPV809tFqClCXiWOIEWJSm1Hibm1cR/BdTQS0Y6J0tqm8D7Oh9owKAOoiQPHIP
         wAf+4KdEfDecfAyWT3cO0ccduR3u2TdOoRpHzwDvoGcDOHVl9XbtI5O60dYtZKDNjVzJ
         IyruzZuL1KuCyzWhQtgGWQJ6+DidDKjwxLucZOoDihCMPekdWaFe7GK3dGBYozVGuefi
         VG8cSITjkUOHFhCpn3p/ysFsIxcZIpasHCNFjEOcTh0AmVX5CHLwZJPaGFqymXKAIsmY
         3tMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310863; x=1796915663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        b=pwDqWUFZptzNjoPTkUUk/5JzCmXs4pcXSaKTJEKCdCOqE4ivWArAg/s8qnXXmjtQ6x
         JEUmwUBToVqzh48Auj1NgdS5EHFHakleILoQfEQ9bLC8hPqYH3qB0t0qUvN4W3BSdOby
         nD/BL+L3oZzEt6ojEH/hg8H8wydIiKuGR4g3QLGX7btZd+3YXNW50gpKZteS6OKyuxbL
         ZaNuqffEz6Ujvxhz7ORa5M030ccEe+qHE8146s4c9BZJLNnAaICmnyChUYIGTsJGBD9p
         kL2EKmzKcwnRJ6CRyiVYGjsKrNGGR8GZVROjmmnRFQwzICy6XBUcP2VAC+w0erMAgOBT
         3ppA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310863; x=1796915663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        b=JOMfcml5Qf1T6tJ8nlKrgPm7sH4a9iQSQ/Je3iVjjplxslsg60E5odrUaUpZq8P/VL
         xtUBe1dEughLsjdo31i9EP52ws95Rji7IF8h9gSEWMmck8idKfoxkMJdW362oMsq3L5R
         GDyPdPH9239tzLtEVnoemes4yzLz3TYv9cU6nNWJkJof0YTka0Eiud5LbjxMcc7Lq/Ho
         bT6q4STTEoauU3JmcBX6IToHNrOvbuHH+hVUZWK8C1qH4cv037yH20nVgtcWDxeekSIn
         O6Rb0BUoF2/kmyhww6WU83TJu0jkQ6ZW4rcVgJc6yXE4+s8Z7rbKxeM2thwTYW8c4Drl
         knYA==
X-Forwarded-Encrypted: i=1; AL+hErGu4LjW+BgtzEFQ5DHPQVXMDzFOHVsPeB+V8LmC+rL231Nd/6gaIBjKrGADQCu8jaEQzDkspxE7I6IU@vger.kernel.org
X-Gm-Message-State: APuU4Z9eq4bHQAOlL0VGvafB7wWsHBtGk7+dhJDPts0goLq4ohWmmn/1
	lL0eRsU6ztLMs1qzQTfFdfWGgP5rcxpMNXG4yvTpco7uNa75sP1Ch3rPzOQWjJsLLhaWXH5kmJJ
	FdXmjAjodCoEFtsRuj8AG0EpDmeJi0A==
X-Gm-Gg: AZFdTZe/WoXi5R33YfdKJZxRT/66Sd4sy024ZxjshHJYY83GpUhQWq+r50KBe1Mrze3
	JzF0FPUp7jg4HAVjHUjA5oizneUHUXHeHJUnefO0Oe4cdcgu3PBkk1vZhAHrZktCynyUmH/Lz3T
	mmhsH9OTaHYpOfpgqdTKaYebtvOqjjhVp2aVHyNthZci0PE9GMIDYzA1ZO99Ic1wtuv4loembte
	8HWSZUEi32QzgwwjAsO0Gq/65J/MwVWsbDn9Woz9AHrpFcOhYgSddpRZa1dEtV8af4UERZqXu66
	4pMeC37ahWm0eBaGHuWZeiwtGvZVlqB4tLA3kyFZSI5fHJ9F9A6G7DFndpCyStV2IJrUVrMUlt0
	dBJ8nxFYgoG90sbYr2SHararlB272FzBMH1BX
X-Received: by 2002:a17:90b:17cd:b0:3b0:99f8:eba8 with SMTP id
 98e67ed59e1d1-3b41c97c45emr45948373a91.66.1796310862650; Thu, 03 Dec 2026
 07:14:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com>
 <20261112-m52xq-nfc-netdev-v3-2-725a61ce4148@gmail.com> <5b31dcc8-8fc4-40ad-8c09-aad8d77965f0@ixit.cz>
 <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com>
In-Reply-To: <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 3 Dec 2026 17:14:10 +0200
X-Gm-Features: Aa3M54o_yBOpLPyDaSYlr0cIN0k9s0y18TjSwopV9y9A-cWOCLVJ-o2AW53yYjM
Message-ID: <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/2] nfc: s3fwrn5: i2c: Enable the pvdd supply
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

a gentle ping on this one. Is keeping only the optional pvdd-supply for now
acceptable to you, or would you like me to change something in a v4?

Thanks,
Asdlerto

On Sat, Nov 14, 2026 at 9:03=E2=80=AFPM Asdlerto Korry <korryasdlerto@gmail=
.com> wrote:
>
> Hi David,
>
> thanks for looking into this and for the schematics pointer.
>
> I don't have schematics for the Galaxy M52 5G, so I can only go by the
> vendor kernel's device tree. Its NFC node describes a single switchable
> supply: PVDD, a GPIO-controlled fixed regulator that the vendor driver
> turns on before enabling the chip. None of VBAT, AVDD, DVDD, PLLVDD or
> TVDD are referenced or controlled there, so on this board they are
> presumably fed from always-on rails that the OS never touches.
>
> With only pvdd-supply wired up, the chip probes and reads tags fine on
> the M52.
>
> I'd rather not add bindings for supplies I can't verify on real
> hardware and that no board would use yet. If a board turns up where
> e.g. AVDD/DVDD are switchable, they could be added then as further
> optional supplies next to pvdd-supply.
>
> Does that sound OK to you?
>
> Thanks,
> Asdlerto
