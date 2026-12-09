Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856047;
	b=QnJyqx/VRWhjNmYjiKsO4CvZIhD9CUVKL/nsmVqdGCE7i8fBzZ528XFwL2BRux8KM59r
	 gMgxBf1USm3aLg/b8fcXjv31hJHdhJDajeiuc3nYRaRNs4Ppjb2qJTW560l/c5vOZF7lh
	 gF7N7e/YQ/gAuBYNEI12xcloZjfPRxRjhG/KPvhEbUdzYwPpdPPQgr/c7PkKvsmGBOW6p
	 4qW8yN3pgHBcm1CZvqVLGKMtqcuIxBMysXcyC1mLjjZ2mfX9VLIC8gTXgNm6++YIqzwuD
	 MX9n/q5FFUfGmHLR8OpaIF7hf6sa9FLGvoNYn2IIMNnBIT3HFSl9CA5QBrY12Fome7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
	b=KTS3hsiTAET3kVsBGcomBvmAzDppEEnvzxhQ4xMTDOpcXi1PwW18zGgog13rqbT64uWK
	 u/exfSm6D9jI7kEgnhKbJJcn8BnRb0cuDFLvGFjdvFqiltgRQuSe1pInku1uRzr2ZxK59
	 lL1uhkZlJYvSciv9xHDEgZbS2va7qd0q2YXRHJsmJ/Ihs/x+t0Rlh0G6eZ6AOSNTVp8z9
	 +mgdR8FqSdCBpGAKB6W3X5Lj2qcIjRwcdJgJCHUbrseOFuGIM2/Pg6GDHqJiBu9f5gdsl
	 m2nqF6njZRLdJ0y+6uyiRCK840d6im5gfcAlPmamGnkRLs7DueCPoYqxfBmQhMJOIOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+E7xpV3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AED3606A325
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AED3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+E7xpV3
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so869209a91.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:40:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796856046; cv=none;
        d=google.com; s=arc-20260327;
        b=Ckj1QD0DFQs/wyHkU0cpY17fv+ZvEgb6/ik49I3UIX+290M5cZjYlWcAhvatBnG0Qn
         IemNFeG2lKoJiMzdG6oPXjeqzUBZhSgnjQklaFm7jHoxgzHHB3EJmLiGMm1bqDCmBd5F
         ymAan5pWE3SPrpikFslS3pRcKoo0v2tnvsjIcncMvKi2Dbg7soo7kIT9NjQ7UcxYYXW/
         TUcA0/HWks2OzQMmp6XyVZa+PM5+ZFk6ismNLfr5OZe5pKXRTKjoH3hIXTOJDnzW/n25
         kQh7LtnG8ao67Pf8SObY0BMuUbcxZwMAyVf209HS6C59S2Mm2vmfSrZ3kXg4sbLOIfto
         nnQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        fh=sqqYobtV6tbpjLQP94hRQXI0w0FQKD76NWvzegOe1sQ=;
        b=WXtlvwWlunyvBOMVgcAgKnd9IVk9wF7qbs6LjPJtlKA2nS4To83qdivGM1yoyHQZsb
         pGR57fywcRKaXPjoDaApNwfDHmhe2DrK6N/jasLHnpZQFBPe7b/SE6Gdm8NCracwnmOe
         IWB1TFk8JKawYEkaXSF1nVbcCppiIKl6W0JaV+E/TMo9eQ7mQ2iIWaNioM4TEKBvOs3w
         rA1xmo8WeQHZpLRsvWam7aii/JHFzVfz4cXoEUbN+A+il2y66fkXSzORWQeSsHjABJ56
         Y15ZGfu6O0hOlYqyiKssnHMi4lhVeiTIm2VaViivYqBHDssYfpNIWIeI2ipiyvDA3jDt
         uvIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856046; x=1797460846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        b=v+E7xpV3K2aob2qfRcFLBl70rZzOGJ8uIJiIIiPjPHGBPcM5AdMx6LhlmEINz6dILS
         4KoYY3LxBG+/4+ub5nhbwtTH+mfRHunGx3W5K+UvUN79OhIXssFY7EvXJyBG9zoQ38fM
         8+J3lpz+tpFZpIrcIfndULLBpGWAXypX9VM7kiSecld6sfOClYXyp5OkqkAbB9XKm5q+
         7G/QzT7BblFhq94bohzg9A4RTlf9pd+0+vbLa7bK0oLg2DIG93BRuPKl7zYr1xbVZpmG
         oteJBVnvAtSMQnnRZny7/IsntC9IpRiZ/3UcEVN5pE4l+Yr++nt1YZM04LCf541gETUT
         8fJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856046; x=1797460846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        b=BDusfx/Cr8aASBwTFt5LjoEX7UuIOFOoLvxtgCe44zxcW10mL831H9mCAnERbhwHA2
         E4l09ejZs21kSqC1WHmluWmdl4TG83XhOawbSnEiEA0ZOBqhCQEwHmxil4kcXbbp/dGB
         DmJOAflcX6Wnc/yLuyBm/17cSuSCEoS1+uF8D1snhrk7jv0MNzdlHtuEsa7Pqv3+5F2p
         oV8GdIpZ2nhxFckczLY3/hyiD98QwlnduhQfEiTw7IkNJfo2MIdrw4uxcEGVS4FJQRO1
         3xEL9NWxLsWgSN7Z7ijfdqtZnddGSpSvqECgrAjDcL0V2CpIRxVTVvozRLDjDBF0R568
         87XQ==
X-Forwarded-Encrypted: i=1; AL+hErHiM+vCbureHHibu8jxv35BF0PcLiSkBSCqCoIB3gcaQz4ISjsiwf43xHdYU29rqXXC8VqUWpyC/2gB@vger.kernel.org
X-Gm-Message-State: AB4q+uEYKGZNRe9HfWdVxiSM1LfLfru0eTP/IEfi97G6W6zFmbyS3Yws
	mJetsIVr45NF5GgmiU58YVesl+Pp9ITfYTrxz4nWJe1t5YpRBazezY4TWWh0Q4gHLBOd08NpqLp
	fCdFyk39Wdpp+6ww47D/7sLc62fCcwA==
X-Gm-Gg: AZFdTZcGmB3BYOFaAaZMZ45x5Zepzj0J/rnUxvlI5SfjcxGuwJYvez1LVhmbiWH7RVG
	vq6M9C2nzULX6Y9qtrs6Desei+HcC4lkpZCIXVf1A6ITNr8lG3YiX/8HLqaqiI3S7ULIrA1JDg6
	EC6szaiiYinRMWFJzYoKfaAQigGcpmzgK0A0x8nl8Wb2dKy90VLKQHfdNQT/wRaQEWBL67k0jCm
	1HjpG6lIwLAQPJ7YeIAOSSxVz8AcueAeMpDj8Bl/JHoTE1ONID6625KubJwEBRo+8BFWTtHHfie
	Icos6qXbimSbzaK90toQq7dhM4GULihqoSG2wZVD3lCOIlKjnJVKIiNbYK6rLw60fGId2sKXruX
	ozrFK9MP2WM/ZM3j5wo5KVXTC7mT/jWRmtRaG
X-Received: by 2002:a17:90a:c2c6:b0:3b4:625:3d2f with SMTP id
 98e67ed59e1d1-3b86f4f2d80mr4252585a91.55.1796856046583; Wed, 09 Dec 2026
 14:40:46 -0800 (PST)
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
 <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com> <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
In-Reply-To: <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:40:35 +0200
X-Gm-Features: Aa3M54q5TbWEoWBS07GSET5azLvgQKPQk6p0017GDOVAZTdlhZTsfoTKcotGUYw
Message-ID: <CAARotkf1HFaoLn18tYOQsqGz+t4cKZqQyV0UryNA9eokRkcDPQ@mail.gmail.com>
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

I went with your suggestion after all: v4 documents all the supply pins
and the driver enables them as optional supplies.

v4: https://lore.kernel.org/all/20261210-m52xq-nfc-netdev-v4-0-b757b24adcca=
@gmail.com/

Thanks,
Asdlerto



On Thu, Dec 3, 2026 at 5:14=E2=80=AFPM Asdlerto Korry <korryasdlerto@gmail.=
com> wrote:
>
> Hi David,
>
> a gentle ping on this one. Is keeping only the optional pvdd-supply for n=
ow
> acceptable to you, or would you like me to change something in a v4?
>
> Thanks,
> Asdlerto
>
> On Sat, Nov 14, 2026 at 9:03=E2=80=AFPM Asdlerto Korry <korryasdlerto@gma=
il.com> wrote:
> >
> > Hi David,
> >
> > thanks for looking into this and for the schematics pointer.
> >
> > I don't have schematics for the Galaxy M52 5G, so I can only go by the
> > vendor kernel's device tree. Its NFC node describes a single switchable
> > supply: PVDD, a GPIO-controlled fixed regulator that the vendor driver
> > turns on before enabling the chip. None of VBAT, AVDD, DVDD, PLLVDD or
> > TVDD are referenced or controlled there, so on this board they are
> > presumably fed from always-on rails that the OS never touches.
> >
> > With only pvdd-supply wired up, the chip probes and reads tags fine on
> > the M52.
> >
> > I'd rather not add bindings for supplies I can't verify on real
> > hardware and that no board would use yet. If a board turns up where
> > e.g. AVDD/DVDD are switchable, they could be added then as further
> > optional supplies next to pvdd-supply.
> >
> > Does that sound OK to you?
> >
> > Thanks,
> > Asdlerto
