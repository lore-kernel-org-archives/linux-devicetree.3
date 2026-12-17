Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492876;
	b=nvVWZsZZGWgtrKWKPiqpd1+tbOcuEKDdznzgvAwakieCQDgII7WzB9r4C6Hp3SEK6pl3
	 vT7Re+ny51hhUAY+cBS1fSitbYtGNa5Qwx0iPfJOF1nyVC7VTdrorlCXXSxDpbNEU+fB3
	 /DUY/Q0A5dl9Leb4H1gS/ChWatSZLHx9HA8RP95N6aVvaV5j8FQS44G7ViZCm4Y/KL721
	 jOyjB/tTe2ArLMO/3isz2i6PP/SLFufax7mAOas3s9lkGhWQ3VMXbBIJkMYI9IZ+7h6Pf
	 sKVnytCckPqheR2hbOhMNz91JoogRfay39qEQtoH0z/0hGQY+bc0xrrlw5QyyfzdOcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
	b=eSdecr3LH/2a7XAUFqtVZSEVtPl5t9a9rH9M20gzU6CpHmdzwb6jgxjN/ed1L/Qr+7nR
	 Nb9oCE5ID/gDHYEKGirSFl36FH8UYykvjpdT/zHzVHcFOOJjaGYySk2U29Ymmdh4b9bar
	 xe9dri/OH2pFRO0tqbNo/z/kdnfCmgeTrhmZv4r2JsItjcMadnmNE0DKdW6zRkJSQTthi
	 Cur0Nxgum1afzmy8zguOPlYB50rCj/lowy553N6/y4+JgHBJFzdwOPlbN2JFq42+T7R+N
	 L2Od/frIC6QNf8HcrjZc4jySas/kwxdHa4v7LIsM4i/tVV/4e1dSQkpErNeqHCIH0fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh3yzE63;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCFC606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCFC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh3yzE63
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so4384531fa.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 23:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492874; cv=none;
        d=google.com; s=arc-20260327;
        b=Hvw9gorCi0BdZ0/67w13F7kg6ykNiYKONPoc4QfDv8uF9gClw+5wkLvEwgJaCTci8M
         n+CqfM9GJgP1lytkQ/xsVECx+m0+mhcslNoWUf97Vwo0bnMyRPd2Rs+/cx1zj1a7WuGP
         590f7CTmlrdLU71txfwgZRlX7Bo7t3M6m1KOB/21TYWtSRM9HfGTGiuGCMbopaYMSrJB
         YfL+qkE2SYBcf1qw7m70pMd0ybMoICZsofVpyqCfTkhpVY933iQWwZ0EyWcnyhGjwL37
         vQrssrrOCOtHoLE9cGbhLNEQlV5hMbcq/LQztbAdaultDGg8jaik89vFf7C6pXKB2GZr
         Ozrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        fh=deHx1DtXriCNgYkz5k8mwrt2V3cceoQf9TJePaK6vhE=;
        b=VKgYnRCN2LHAkMPmEGFITAaqqKu2eRwIvOk8EEgt6cL3oCLBz+URU6KfTR+tMGCBsX
         70sDv3DIC4pv60/8PCibJMYYzEtDCY2L30xw5K/BY1nFeSYx8Mf3An45Iu6iy9LzK6lF
         9bjWpQHTSIGq030u+cNYEyNNBcS8ggAgbbZ+vOuwlY8dccqDPakcU0eDleN217ozRi8Q
         3VFXiyk2EnOHCyjGfEMGpoN3ilmJlyMTianESN1vnIGQkYLL4VNYQhVLc2EoIn1wALiV
         v0BckqqRSr1/FvyfqfbFz3450h9Ds7brminvd/ui3jKPRyMFey4EnK/90CRDoJ44ig95
         wxfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492874; x=1798097674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        b=Yh3yzE63jAXN+Y4tOfh3oSvTgNj9fX9OOPyfENfiHueo2Bz7S35m8tT1kbpZcskjyj
         VKXLqcp7FDUKITePDj5mxZc7IYQs7qeWXa4FkTojbkSErqVEEjqzrg8cndd9eQtjGItj
         oo6VvYR9cLGDZzIxyHRowqpvqLoJ4qY8jcGf60gpbJIN/MGxT8damdABSoWFJ7bNALp9
         jj1uaVt4ilECzSArZKrs7rIxzY6dtBVEimRgVYNy55j7fJJvT8EAfd81VK0C1Yd1JTpb
         aeDFzYVzt5ab00/QciYlXvVXMkl9jUF7YpqTiupGhDTXTWf99R5OmMssHwZLEpUdo2bB
         iGoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492874; x=1798097674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        b=iE3APNOj4f+fF6UCR5AEY3fX1tEmh6wLAbwenwDXzZPGUfDJNEHncI+g3pKQuMa/f2
         rOYgnH6s76hPGxeKJ4FrbE55ci9i2MWY7OPkcO4yUCM5RHyEBuY+tjsgJ54+SlV3BBBW
         qFpnWqyPfunPXNsP/OkiHv4yrbrTmbKpcc3A4RJIaIdnrK+6T92xqrwzGubRVZQgqMco
         V6jdlAGdmybrL4rzUqhmHG7YgAugyMJCfh0p8753UGqewOYP9J3gGIbOyJluv3SaybMB
         J8Z8CB2mWBlKzqQfNey7rFiIXhp2xxM6kOpLpeziw5lbwV/MXHNmm9fctKC4JfyA8+vU
         Genw==
X-Forwarded-Encrypted: i=1; AL+hErFXcW42fHFy68b224IyRglDEwxNHVUyRch8hBeipKlP1WR3LpJG2n4mG2nuoGvNwTsSeao0woSa0VgZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGKMdY2zXkemdnxgEP/aOl/lBnoEeymEmMyiB7OyAJmUB2eAad5
	WPCjVhvZstw40Vc71KeLGcMGcddEc90tEOEl+xUCMLKdRFCqUyzOrx/9JBsuyLjAOKdSaQQxRKa
	FzNxf0vRxXuE2g7T/tIilRmSWhRSFubQ=
X-Gm-Gg: AZFdTZfrTRK/gZwUo6E5fReWGJSxMyYPNZN4iZdZXUjIgpDtsTz50hd0lQmFdllKCVr
	IkS3GxB/kmFDOadzwVjEK1OwEEqU382PhwpWahoCZViteB2yxWaj731HehiQWe2fKa642uUJ6Ql
	1+cnOdGby3DzZvuuSVlTZzOXN/TqAhJrGOO1f3tG7Z+LJP+GypkiIakTIaZ/fhlSdC8Uyf8b6hX
	LRuI5zASD5N0i0YDh37EuYTFvJAq95fLkbFOPm/IG+SbM7ZrVRTU36H1ApdE+STfNKztD+WBcCM
	OYHCT6bY8w6Vo4inwolXYUEkf42AJc0JZ0l7xUcO16Whh5hG+uIbZQrtcBEqlzTG6ngo2upOrWx
	smixw8d+WtuF2+WpuDTuQ6uXdRup0/prY5BeCjvLFaGC0gVHC38nCYYX187E=
X-Received: by 2002:a05:651c:a346:b0:3ab:3607:df9e with SMTP id
 38308e7fff4ca-3bba57f45e6mr2330021fa.13.1797492874032; Wed, 16 Dec 2026
 23:34:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084635.5694-1-syhuang3@nuvoton.com> <20261203084635.5694-3-syhuang3@nuvoton.com>
 <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net> <CACW=pY5xxR_NiRVDTO27QaFD4Q8GOii_6cm3GadcgzbbRcwk8A@mail.gmail.com>
 <2c64d7cb-45dc-42c1-8792-c61efe3bfb4d@roeck-us.net>
In-Reply-To: <2c64d7cb-45dc-42c1-8792-c61efe3bfb4d@roeck-us.net>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Thu, 17 Dec 2026 15:34:22 +0800
X-Gm-Features: Aa3M54oBhAZeTyizntLbbM81HMY1pGkzcD8_RUr9776PHKjJ0lK8fKERX2HDOz8
Message-ID: <CACW=pY54Ve-iNwM47qrUTsjavTbmMWZBTjdBJmChTvo55F7wjw@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
To: Guenter Roeck <linux@roeck-us.net>
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Guenter Roeck <linux@roeck-us.net> =E6=96=BC 2026=E5=B9=B412=E6=9C=8817=E6=
=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=8811:58=E5=AF=AB=E9=81=93=EF=BC=9A

> >>> Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> > Thank you very much for the feedback. I'll look into folding this into =
emc1403
> > instead of tmp401.
> > Also, I'm busy with other work at the moment, so it may take a while be=
fore
> > I can send out the next version. I'll review emc1403 and work on the po=
rt as
> > soon as I have some time. Thanks for your patience.
> >
>
> No problem; it is too late for v7.5 anyway. Sorry it took so long
> to provide feedback.
>
> Alternatively, please let me know if you want me to submit the patches
> (after all, the AI did the work already). In that case all you'd
> have to do is to review and test the code.

Thank you very much for offering to do this. That would be a big help.
Please feel free to submit the patches (including the dt-binding update).
At the moment, it looks like it may take about two or three weeks before
I can review and test them on the hardware.
Thank you again for your help and time.

>
> Thanks,
> Guenter
>
