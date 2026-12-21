Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797820821;
	b=rF50vHHdGiFBbGq9Zz2L0ozB339YMcTUN8XL0Qgnx+z7WvwPMd/A5TKWeq0BLNv4Zuem
	 D7FskpFBl9DilPisKXwoP+ZOfEEJnfkyUGbnntVBZbBNLV5MI4HZ4rQbyeQtU/GyZJcPm
	 PRVaGm2UHC2uq5Dl5zH1yQ7yCrQjXw33JvIfO0G6pGGA5ELoF8IoMycLky7rC4+AcdDde
	 6VsiBtDbBZtoV3WXZ38nAWEryObkBiKqGXhFcbHrjq7IRbPA5vRMUPs7VY9RfmLGPrW++
	 WuPvCuxn3d2zo0i7hvIHDGTOHzhkrjWw7IOw4p+aqr6GbaSs4iKlb5FgvuwCw4iaXeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0qgdOUxft5DORUbIQumlUp87guDi0Hn2aeJO6iM/Xfk=;
	b=URZ4FQ//6GDYvbL2padIm4W3YqHOxt35/HPzKVlUzKp+5sBRXegMBrtZ2Tjs5hRWTkU9
	 9Y03YbRl+0TLaqqmkbN0nuZdBiaWLUs9PmD08uuJ6OMgwA82tq/tFE+aMkQQC8w9potya
	 7Cp9eNh58N7JGGnN1visgC3uw5I2KbzMxPDilih+kla9B1PZKL/a6oCmTT9DUOyTsuuoS
	 BvjxSasc3RC4evFil2yPjZe6V2HhPcRKyFzIYGi4DBrw8kNqwgSCHdT6BBX5cBVUBwOP5
	 J3XdG2hUzhC4DE7Hq4pg/n7Oa7/d7IPjIlSX1xyNvTvt8oVHOgLnwHsf67bpq8M9rmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6cOxzEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC88606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6cOxzEW
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3bee35a6c17so9750061fa.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:40:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797820819; cv=none;
        d=google.com; s=arc-20260327;
        b=i13jbbSjQTdp3+6JtfiwjRImcmfFNKO/R4vt0lcKHKmtToCQVMppLLqr0yo7PPxNZW
         CyG8gbfpDRb436Lcwqen6NaUOWCo82Owoo5L5P40ciVygp6ZeJpO2YHVPfeRr54vh1ay
         CwxSeoIidEamOjOA5oMQ6BH8DeBvSps6xgnx+ilVtS0kmpVDQpvchfScbjbhoRPJP7j+
         GCMb4CrZ4nEmYHasaWO87hoZ6CahEOZOV0gP32o7modZ2plv5IP++R2Dd6z2wBn1xoQX
         EKvMahIjHPfpVVZSEtcubsPAMZWrIafkwNp2nCFNkEodH7+whhKqVr88WoRw/ctt0NXt
         +yug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0qgdOUxft5DORUbIQumlUp87guDi0Hn2aeJO6iM/Xfk=;
        fh=0qOcyP0D4HSQXJ1TY48u84w/oHeFMKYxFrRDt+HZ4yA=;
        b=fIWZkGLWQQ/v7V7hmuvDt9rQK3Qa+6eMwRFU0SxSgBamZvJ67p7bvJz0CnVO08GVMd
         KHDsmyzH3FC3gq8YHXtidk0G/up6fz8klOSlkajY44yPfFrrMGeH7QX8haZlHoBLRDy4
         Da7jf85Jva0biYEfC2Ktgv3QQvSgjrQDUPndi6637vRWCqrqAxLOyLm5aaTzQusUGF9i
         gSROkH+/0QTF0SkNvvK1z2ft/zXy5WzOmSJp8NqJRgAlDeIMQA00T12Ws33e4cxLKVrN
         9sRLCNXxDmCkgSGe2UD0+bye3Rc+VlTBtDB9wuMBTb97IULU8MJLnb3SW1cfxuaTMVsf
         yVkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797820819; x=1798425619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0qgdOUxft5DORUbIQumlUp87guDi0Hn2aeJO6iM/Xfk=;
        b=y6cOxzEWsTOXBxlXTBgmYkAU4gqN8f98riebxTgAA8mtU+UfA1GgfvhMpQ7iipCoo+
         MxeuY3+aUM5q4Bw/CkWRCUU9hjG9stkER254ITyDg8nPBMWkpHet/OXg4edFzZ4XzVHq
         4mmf7XJN4wuVSu0dq9er45hTB6IeKe0F0P9I0S9DtC6NyVytsWFYQKowKf1VaKHQPUoG
         AI5iKD9U7GhFcHOt5igqeUVoqL7lnKXlXL7NJd3NRiQbHnB7zxbg4kG8KoeZn9v9yBbj
         UDZrjMu5wO2jKBWCOwiMWV/juPpYsZRInF21r+LWRnmTr5KSmEb3gTyLLZft8s9xmvpx
         AXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820819; x=1798425619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qgdOUxft5DORUbIQumlUp87guDi0Hn2aeJO6iM/Xfk=;
        b=kxiHpl65BCuCVVtb5lBSHFO5aUDQ45bsM+zPRczsgTrLvsPVfr14UKwstab/C13OmL
         gvVU/Kipo5QjbNCMnEZ2SE36n7hVWvzOJUORv1FFrcJt6IKI/5iAz9KSA7ZLbgrWXOfv
         t3TXlmHiwfBlW7a9lLvh8/7pw4ibKV4JoahE0MhIeAV1YFWyyiw2Krf3ojmIOnHaQN1C
         DMgQ3Dh4aCWuphhbuv5UNK0dmI1/eBhq0huDj/ua3UqycVmlqYSDJernZaRhAPGExSv9
         /E2ByCfPmrZAT+2M/QB2A5CpkOwi3cXWeTBFb93NSJPZSdoYVnSyFog9QixMunnZhNjQ
         /FIg==
X-Forwarded-Encrypted: i=1; AL+hErEPN9C8fQlir76Y15P2ClFkzCy0ILv9yMXhAwNU+2diLweMTR/Ow5skL3CyDNLjiHe94wrmq/W3Y0Jn@vger.kernel.org
X-Gm-Message-State: AB4q+uHIn/hE8kvthuIoc10Gp/A7pD22/8KnNiY8smu+33hp5ZvTOHsA
	rfsSIxkHS1gneVQOO/XrX+tVlqU9SPY6649rjONeX/3bmkZ3I6lmxKWMEmtm+mDRz+RTXD65Gb4
	JrFB14sJrzZxMED6Lv1n1HIixrCILxGw=
X-Gm-Gg: AZFdTZdWW5ypfaW8nu0BZthZynzgnPkCfdC9pw023nVzp2ts9tuDJ4aFMg24CIP3vKw
	nW2/qW1yLFmyLy+OmvXQbVrF0jQUYvxlgcQIaXZKajtbC56qWshiPKIB15WXJ70SttRSVFILDnQ
	tnnx+NYGbllAAdV4/3MEiP52Kl0L6FnN4wgsCo5LQByY0P8U4rdYyCksVNTJYvg6dFhexeEjrLt
	s80jY4F5v1gbWQodr+NnBGZSu6/JXia9UG4yB9wF/OmjLdzBP5bJezP0SrdacggD0i4gDWx/nib
	otSK0tA3jn//cAL5xz8UwqM4Sgr6kpDZzflylH/TF9Agr/memYTnX0bmS6nhKvMpTqGBmt499Vq
	wKDCpRXytP+q6GDMMSjzHJVCNettqEu/gqX21RjYkdZ0DVwnLqBF+9RcTdg==
X-Received: by 2002:a05:651c:c001:20b0:3b0:121c:8d48 with SMTP id
 38308e7fff4ca-3be74762f7emr6351321fa.29.1797820819053; Sun, 20 Dec 2026
 18:40:19 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-6-dc_redstone@outlook.com> <08ce0933-86f8-428d-8e29-a484f0fc3c65@oss.qualcomm.com>
In-Reply-To: <08ce0933-86f8-428d-8e29-a484f0fc3c65@oss.qualcomm.com>
From: Stone Red <redstone.dcity@gmail.com>
Date: Mon, 21 Dec 2026 10:40:07 +0800
X-Gm-Features: Aa3M54pDE3bva0cINWyIcjYBgMAZEA3wuwnx51DapzwaLzvuyyGwaDitLiAbjwU
Message-ID: <CALkEBsxrmEO0w2NG+aCw_cw-9yPm60-z=nqkAi4syecqvgEFUQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 5/6] arm64: dts: qcom: sm8250-hdk: Add support
 of QCA6390
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: andersson@kernel.org, konradybcio@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	ShiTou Hong <dc_redstone@outlook.com>, KancyJoe <kancy2333@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> property-n
> property-names
>
> in this order, please

Excuse me, I couldn't find the document that specified such an order,
and it seems that `property-names` were written before `property-n`
in most of the dts files. Is this a new requirement?

> Drop output-low from both, the driver asserts the gpio state

By the way, if I drop these `output-low`, the bluetooth can no longer work,
which is pretty weird. :(

Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8817=E6=97=A5=E5=91=A8=E5=9B=9B 17:40=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/14/26 11:02 AM, ShiTou Hong wrote:
> > The sm8250-hdk has a built-in QCA6390 WiFi/BT module
> > which hasn't been added in the dts file.
> >
> > Enable the UART port of BT, add the bluetooth node.
> > Add the QCA6390 PMU node.
> > Add the wifi node of pcieport0.
> > Add the missing regulator node of PM8009 which is used by QCA6390.
> > Add the pinctrl of QCA6390 enable pins.
> >
> > Co-developed-by: KancyJoe <kancy2333@outlook.com>
> > Signed-off-by: KancyJoe <kancy2333@outlook.com>
> > Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> > ---
>
> [...]
>
> > +     qca6390-pmu {
> > +             compatible =3D "qcom,qca6390-pmu";
> > +
> > +             pinctrl-names =3D "default";
> > +             pinctrl-0 =3D <&qca6390_pins>;
>
> property-n
> property-names
>
> in this order, please
>
> [...]
>
>
> > +     qca6390_pins: qca6390-default-state {
> > +             wlan-enable-pins {
> > +                     pins =3D "gpio20";
> > +                     function =3D "gpio";
> > +                     drive-strength =3D <16>;
> > +                     bias-pull-up;
> > +                     output-low;
>
> Drop output-low from both, the driver asserts the gpio state
>
> With that:
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Konrad
