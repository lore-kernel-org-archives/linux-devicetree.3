Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230236;
	b=J2o5mq29fEyWIcuobWVaGDyR4JviefpFeikCULTlV+HFH8j3/nChfHVwk9je0DPlGLzO
	 Y9qkjF0v2HTaO6WFoxuUso2U6/uiwbj/EQctApVs5DIeFnq3I12Bux/7BOPy6fBlFZbTP
	 TQVNSOosdIAhTnhsw2nzhc2vkWG8iXTAf02z7heTt7jzWDrreOBFTiLhUko0QVsZ5eyqg
	 D/iumCzQQBuGDpgbdv7Wzc350p3Cxjm/Do0nQW/kT3PzakOJLp80ZOqHdUwF/sHKlZBJa
	 EyqZ4gxXuQJ64aLaAO41gJC+bYUzpSfFpeEihD11oo5Je9mqcTJQ+i4eQOb7XtYmrLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
	b=LjiAUkTzvUu9VMoMFtJMCTFFkzIq4KACr1etZ07KZdxhbHlo5vB6XuBzZ6f1YGpW+vYB
	 sZkcuiZJgoRleLuaxIEW23X1aout74xQM29HJ24RJc4Gjsixxz0BwVrLEQo13toyy2T+E
	 k/xvEkb9zfv+s+7VVKLhFlDgj0ODQS0zNeGEoj9jBo9qHgWIr3Jm8hOaAnngev6V6obLO
	 Kg7hi6SdzndzD/etdK02lqYPz7TrmOdqH3z7OmgnSpSNdQVT66guETK891Uvl/9sbfZaP
	 YEoC/fw6lzDj40FJUiezxloHwqLC932MhGwAHGtlmqcoIugQn7QxCuUwGjeBbtfUU8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5u9m7EZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8D3606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5u9m7EZ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so8440811c88.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:50:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230235; cv=none;
        d=google.com; s=arc-20260327;
        b=Wqc2ZGVH1MHmPtmSmEUj4sKqa0FVKdg/+7yhacCmeMI7xnMw6Nb1ib5ijVW+rXQ4ok
         rUibvNUm+d1aBeJv3E41nKBGbcOmV3jEqP9+d1Ou1y8QrM6THC9j1TGAIvgrEaoj/MNl
         oSsTvqcjQcxyunYuGsLDYR7NzBph+5HU4RQq3p+x65I0zAo1KECka3oxIlNfvbqwM8nJ
         EqipAwtk4IoVp8Ar8KrxIqmN6jEEZAc1cuMxJrDfJAhQuLvCrrvrhyh0egtxpZo8QW8T
         Mo0TEQMh2flhDVg+yREImoT67eGWCm3gR459bUveAq0ZLY052Dy5Kbz7UBUMro+cnWAq
         +KUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        fh=DBDcxQAVA2Rm2dxxgGekfIaRlAEZB5SSviz59kXNa9g=;
        b=Aq5EmsbeQfvTQcKf+687ZyWqNGjZr4cG12TEN9E2pdenD2MvK/yIFt4kIIcFl4Ffa8
         JfTHYs+n7Pdh1100itGkwUAaPmVGhcQ9zqKuz0vgVg9GPlsBYnVwuV/Wj72krt4lbEGf
         x0CwiZJbiGJ1sa2iqKC+J8xHEEaRUoYWYCVBCZA0wNF6lZyuAvoKWC34AVs5qC3+VLhE
         TRWBPDsG513ZsnPEA7VWPheQ52Kewi/csN6dAT1EksinIT7kCj683cwbsL3IlvnCQn4C
         ew2xGB9jWJUdatT9xTckfJTKHsKKWi0Ypmfw1aRh6G+XNu5fsZYmyQ95b6w9PA6UF88T
         PPrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230235; x=1796835035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        b=l5u9m7EZaX7x2nEJRv1VsjuBW/fzvlAJh+JnRGZ4RJ2LY0bCBgTHDs22fH4KAc/MeS
         LCXe87O5omnjYNnMfNOh4BaqjjiCHDZ6QUAC9C5gYQI1rWMlaygdVIUoAIgLzY0T7aiP
         xc1cDi3AUgYvLLOAp7oU720uHb5ShmBBH/oWd0Zbk9e+X+ZICWtSEPYLDMRQGSSqC7dp
         nOsGA5nz4TbuKhiqnl3Z+kxiTn820R4JriE10PSoae3AkBrl1ZaNan2q1eFOF4XEDvoQ
         vBj3vWUOr0cheioEGY3C0X9/GY3He9Be/xs9aFwSXtMEhQfEsqhJ+aNgeDr/mNrx0pc/
         +UoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230235; x=1796835035;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcgG5v4KgAlFbSpSvK1XtFvFupH0WwBc3zAI7w/XWKQ=;
        b=ZcG36lv8Fl55jjIp1NPPto6NlKIVxS8bQfEUSjG5tESEYOzFLLUvengjsyH3kKvKoa
         wU4ntoARo1cbAFUOZpl1BEoWCq+VytriM/bHJ8+0l4WheOi39dYaYD3GYWdneM42S4i5
         OvxW7/XY/Yuyj5MrLD9ss25nAlXNUgIVP0RIuwvrfViz5f93fRh06F54Cl3uVwL9TpK0
         mFbpoNd5GHgQuNyUx5o9wa/ur3SwZHDCgoJTBuZMbXEjomepVVgdd4/VvRnnYTTPatej
         jXa0UIu1qzZsKeuth36AQVbGThRjt2LYvh0zN+Mz0a8ER8UfTqS/vz39VdUB1/s6z/k0
         K+lg==
X-Forwarded-Encrypted: i=1; AL+hErHaZV1pCn+rx/0fYzI/hRpZZXgQmx3he465yV77/ULZ/lgy5fMSQG26oa7Y7Vs83tlt+D5zUNhRygG8@vger.kernel.org
X-Gm-Message-State: APuU4Z897qbDSgwBTNHZP6YfTR5rZFRxiTZO+/sDFFtLwi8S1jHtNlyM
	WOzVJ03ePYWTqjIgT43bapRmHc8kI2eCUBPTZVClM5wlcuOo4gH1q7IG3cmFztc0evlwPpNDlJM
	dyw29OvCQxVKA4Eb5z7dg5D4Kfb8CNBQ=
X-Gm-Gg: AZFdTZeXkA+rKYZkcSGK+UR8CGs9KPTKdy3Of5tJrB7wUL2QPfMc4T/k9cX2+DLGY0k
	5vivjcl1WbbQSvVy0gxTAa8+dDt1SJWM/ocyvhVbXzgn1lbg2iMWP/lQd12+mKYqd4IpXStxD5z
	DXBe8LuKSKc9rCbZ/IZ+aUQByb1T6Us+IAAOQJWzE81vYuqI2MbUn2iS6fz4LE1xx+uAniAb4B8
	FcMiKXOXIV4+aIg945ELlxdkY8oMm9sbffhDMAfYNoDQEpwgbH4dFGbrSgvcIdL91uD627tKFDD
	s0yO7XngvXFc8YRiIFtCpx+FZUopHDx/R/iDt5AhTpTIjCXdNlgnVobWNas1oEzze0WHOPBsWLu
	5n+vc1ywMy3BzgiT/wlW9YVhTJo1E7ZjtSiUrgdxAo3wiCFl8HOYUKjBezbr45k5WNfDVxvGz8B
	5TJ5EAc8g7g3iC8fFSGBxZnsfAfu+sezwZWVB4saeDB/H8dMv0vVg=
X-Received: by 2002:a05:7301:6408:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38570f27a56mr38022341eec.32.1796230235411; Wed, 02 Dec 2026
 08:50:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115090520.102216-1-clamor95@gmail.com> <20261115090520.102216-2-clamor95@gmail.com>
 <0670d537-0f9a-43dd-9d48-90272f04f1e2@sirena.org.uk> <20261126122936.GH38590@joneslee-macbookpro.roam.internal>
 <c0bc9e91-fe8d-4c0c-a6c0-f7c8d4d086a9@sirena.org.uk> <CAPVz0n3tpcEteSfU+51_FeJaYYMwz522h968nWHSw2gz6+336g@mail.gmail.com>
 <20261202161150.GH43081@kernel.org>
In-Reply-To: <20261202161150.GH43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:50:24 +0200
X-Gm-Features: Aa3M54rWs7Cg8xQ9D6ZbkhsJfQDDY5emvCueqMX5YKSSjkoeq3-0E5nbN5mTltU
Message-ID: <CAPVz0n3k=N4aZGQdQXU+Y=WYAJ4Gu4-saLVQ2EF72TCWN2eJmw@mail.gmail.com>
Subject: Re: [PATCH v6 1/3] regulator: dt-bindings: maxim,max8907: Document
 LED support
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:11=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
>
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
15:24 Mark Brown <broonie@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Thu, Nov 26, 2026 at 12:29:36PM +0000, Lee Jones wrote:
> > > > On Sun, 15 Nov 2026, Mark Brown wrote:
> > > >
> > > > > On Sun, Nov 15, 2026 at 11:05:18AM +0200, Svyatoslav Ryhel wrote:
> > > > > > The Maxim MAX8907 PMIC supports a single LED; document it.
> > > > >
> > > > > Acked-by: Mark Brown <broonie@kernel.org>
> > > >
> > > > You should just apply this, I think.
> > >
> > > Well, it doesn't apply so...  :/
> >
> > Obviously, Lee did not pick up
> > https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com=
/
>
> No, it's still in my review queue.
>
> Why are you sending patches based on other sets which haven't been merged=
 yet?
>

Because I don't have all the time of the Universe to wait till you
check and return previous patchset. I am not hurrying you nor asking
to accelerate, but mainlining of asus-ec for example took 10 month.

I have clearly state that this series depends on
https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com/
in the series description.

All patches in this series and in ADC series for max8907 are built in
a way that ADC and LEDs drivers can be applied independently, others
should go via mfd. But you asked to apply schema separately hence all
this discussion popped up.

> Let's put this one on hold then.
>
> --
> Lee Jones
