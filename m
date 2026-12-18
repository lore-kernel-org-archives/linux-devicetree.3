Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602609;
	b=oJQqIxJjKYa2koiWg2sZwIqv9RKFjlxMb/G9LtaVEUI63EwtEFoubfUl79J1K1wSOXev
	 Zqyw7ApV4VKwwU7PgW5kJGHG3IeRdMNKYXtoYdlym9YPg5FOQufKeWzqS38JYszWOa5TN
	 LoqwRoCPlE8SBk62uegAnG8lyq3Y6hEJXx9zEI7VQQwPeYZafMn5OvOH3iR3oRq1ieW6G
	 omCAw+NXGy8fchB4VoctB9hsn7cy5/ohr7LrG3UhaQZXdM2+vLBLHAvDtuapYyjM5O9pl
	 lOjJJzI4icLDpUgBSn07Cea3g0b4XRuBa+kHB0hxJvcV+S5v347/PFypf+wAwphuwDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
	b=YkyAN50tqB6DU8K1I8KUa2AC8iS3sVXVjg2OwqxZeQeoSrGQwn6SkYQoYZ9FjtycT/us
	 jWPey7HlORM4IGQ8tWQYk2Ja/ycXc+e3hVdSDs8MGwlMGcf7zElysaHp3yZJIBPiKVqSP
	 hv5CxZpWiITQ3Gcd38LvvvVY+aS0HNBpktMzEOw27tTanhxk4G+hOuop5YGTndEsG4Y9O
	 wyvSx16b2fJpJUvz9mSpnupnfMFQsO9vd7YymU5V6aQjEzVyY7bBlrA10sxG8xxxzhO7q
	 QMype49RFChr1ZzXsDBfPoVD5J6QZVTnLVMUVa0eA0HTgfrU3RyJKvl9fMKImlfM0BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooakgO76;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA03606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA03606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooakgO76
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5601f4d41eeso8362041cf.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602608; cv=none;
        d=google.com; s=arc-20260327;
        b=M/izpebis0CvPsTewm4lNuxXsCbgm2EjD4JWco4xNeut85zNnsa7JYhwgrOdV4V06L
         XGLpBAIi8RPH9sGiBkWKbYg4SeJW2V47t8kbApPtEARgXQffP4GkUayQC3az8aMJ3Wla
         uiqhJllWlB7gaRyRw+B7QEJmnWLlN+dOwJErfo1RrlX7pJX5YAiD+DNPQlE4O3kmqLDP
         1UqqXkYtP/88gZ+CWcMdqUIvwCrSHSlv5LX6ywF6NKH66QSvtweY4gl4zmNJ/fVTaauU
         4TLeBKJTYFXb64ax3RvEn6pBuvUfPcIRjRj/mNFxUbLic46CKjHWa+njGUcSrUMkLiqX
         ZFpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        fh=KHeiICDh2/BS7iVTsPdPcYpty/eO6KBTC0Fr5xKSUmM=;
        b=D3qcYN5Pk+C3avmhTF/NRxe9Usjoi2DOoQgDzgv5cHFBkaRoVCvNsJmnRLnlGlPI6x
         V9jyYplH/u2tORqzJ7HwzAC/A8Js0A7Xh5Ty1AI06bmN9qYDGHISRy1GL9LZglmjjOTb
         OsjHJIubyE9zZBFyZ151N91J/lj/ZkcxtoHvmL5lXPezeCtUv0c8F1RtWHG7yZV3f2CF
         GzkRhhT2xhSckf2fSLew8GISQ+qVB/bVWsUIfEA7dcZXO4EYaSUrfnTUIjPi/qhLo2mt
         nQO/8yU3G8+RwG+1Gw/DjehNu2uJk8I83YuabOOKEPAsH2bkrsJadDmkvPAMT72m3xnF
         kv/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602608; x=1798207408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        b=ooakgO76q08+17g8G2mKMW0R1Cgn+3Co1+iCmAXmthAed6kGI0+OHO3kdexIi7N4bu
         ayxPZI6zoKxaUk9VRV5FtjT5GuoMhZEr+3cRKh1yx1rlzjM3Wijhq7lwdF4mq9ls0zFX
         BC+iobMDVk+BTt2BI9sEgGFC2qSGCFQyZMHg+Kj/kVmEoWv4cbgrmkprg4fDzuK2cVRM
         oCaiqsN7mZ+i96y3YvE8a4EgmHcn5cvPsFHx8e20Xd2M4fqxjLfu5zy8Uhizvwj7kMNL
         erb7JKhkDXWjdKbpTl9t0ruHBQnCH+a4beexfS/JNQgVtUUii8rN2rovYFaIMbOvqqyN
         826g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602608; x=1798207408;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAjDKWpqFC9TTBHwzjYvpUV2eSJlHfDnHLCFnfj6nFQ=;
        b=vb4kxn1PClsWKEl5CDXcDcgtudF30g5TB+5uBQQfTkkJxrr0DuYaNfda1xiHIUPHYO
         zGVhkmBiBgWsFTEAdjidCKqda+NcM1QRrV5aB5POplv5JS8P1i3G+JquVSvzHaukLbII
         29OCYGFF7vbPFlmxxfx6qj2oT8qh1A+52ygQGyWD7qSeT2KDS88S8ABNhFnAoNmP8I0+
         E2WxWqJsDLYRDRGXOl8nRkEeup9YSe0AYeOQFmiWGjxS2OJDkU5A7QdqiO8cdv6PoIDn
         KYwJDnhzCz9cxaNEjnHX4U/WsYN84HyAx4EOFdU0xT6F8YLngVNVUdDSkZM3wAIiQ+L8
         LW/w==
X-Forwarded-Encrypted: i=1; AL+hErFySXvelmiQAtHsMfgRX+rLWnnzVN5v7FAcBqC3NjkFwBsHhqP2+6knirWhsGIpWHzBhmjfiSA80FiT@vger.kernel.org
X-Gm-Message-State: AB4q+uHmfGxV/ed4W0xo3n5XqTTzq0kKnM3OAJW7xw1jYNsDgRRb+ehO
	w13wnqovL53JKkGergyvzGr/gFmBw8Z5kmO/ndWQkUH2b/DhiK5mhQJwan2UVJHch8e6poI0RvT
	C+4qM5eFmDC88PWyggVdeMsnnu5U2sj4=
X-Gm-Gg: AZFdTZfbjZn97E/RUVd7WYkduntopi04PwiYR4eKufC6tmlcx5ppWY+REeVMAPdautn
	izS7y5DKJDsgpDs5xu8TJbiuULlUp5j+xjSUtam3jKO7bVJAHED/hS0SaJxqq4sXrdyX6w+2ldp
	UJuTuQoNh0uRlV4Y/Ea81ZqQo1PDSmpOmK0HNReVHjgGZSeQ1RERiGKbKfpin1jjfzHznZKR2Zi
	1V1maNMJ91FX7a8bw/KaD7VdEaA4C/x6G8LeubVie4x18LuunLmVDtdDvvoYhdnsr3PetkvPRvN
	nKCyF1mDfSUYBjH8s9w963gcz/iXCLXG5WbsDMd1MeP0Gyt7U8hfSzcOa1iRWeW/r2WqNmOnDlR
	1JBB6HP7nHxpA1CBGV9TnmwD74CXj2rzlZ1gbAFU23opCkRa0ipDJj6TD30n8Lui7eoI9862MuK
	0xzg==
X-Received: by 2002:a05:622a:44b:b0:560:2965:172 with SMTP id
 d75a77b69052e-560508e1fc0mr81442191cf.10.1797602607573; Fri, 18 Dec 2026
 06:03:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com> <sashiko-outbox-277820@kernel.org>
In-Reply-To: <sashiko-outbox-277820@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 14:03:16 +0000
X-Gm-Features: Aa3M54oMPl1Fb4gcbdTtrj_5QttjQBG84O6PjYwwhMvIZpeH3Xm6HELALkW-ar0
Message-ID: <CADT+UeAVyMH-Vu9dN=Q-Bt3SwKto2JROcKPXiaKB+F=pH51-7Q@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:49=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: serial: commit message contradicts cover note on
>   PCLKSCIn mux
> --
>
> commit c5d9e4538fbc485911079f0672d0e1829373cecd
> Author: Biju Das <biju.das.jz@bp.renesas.com>
>
> dt-bindings: serial: renesas,rsci: Document RZ/T2N support
>
> This commit adds the renesas,r9a07g076-rsci compatible for the Renesas
> RZ/T2N SoC to the RSCI serial binding with renesas,r9a09g077-rsci as a
> fallback.
>
> > The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) an=
d
> > RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
> > source mux has an external clock input. Hence use the RZ/T2H compatible
> > (renesas,r9a09g077-rsci) as a fallback.
>
> [Severity: Low]
> Does the RZ/T2N PCLKSCIn clock source mux have or lack an external clock
> input?
>
> The commit message says it has an external clock input, while the note
> below --- says the CPG mux lacks one and is handled by the CPG driver.
> Clarifying both that point and that the difference is in the CPG would
> make the fallback rationale accurate in the permanent commit log.

It is a typo in cover letter. RZ/T2H SoC lacks an  external clock
input to CPG mux for serial clk(PCLKSCIn).

Cheers,
Biju
