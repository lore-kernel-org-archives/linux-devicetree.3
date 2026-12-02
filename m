Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229812;
	b=iK9mGn0cbVIJYjaI2S4zrsmtXtRnL1jUff/eEao/XFzqN+sj3FqX7PWEIt2VugTVLTvF
	 QlembWz4yMmv7SlWBa+zh/Y6SL4bPz/0wcppzZkDpKUQiOA11AEYEcuJhb9zt1rP86GQ1
	 uH3wz5Cae6q28CzpcZ2cF+UNtGlkTZw/laXSa0tbE6nb8MshaCbO8Ii+f5lWiyaqsu2Fq
	 FBIS1IJM+U8aTHLWhbuhGHM2hP5iO4k8H4aNBeIO7cu03E3DtqUeissZnrtVB08K6aeZt
	 zWeElcp2vujd1oeiY+wDwc55/PfcFkrU6T73Mkl3G9EBnZGg9GvfdB2A7cKBASZObVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
	b=KN2o75W2xviya2B6ZMB3C+iMZapTmu3hL6FfV0zuAe3gujixpOpWliDKW6ON7rnkzYLq
	 wb2iEK2OQnLpNAGVXv6/6j0MwGUbouQvNrgeet9KJEWwmoh0zu/a8J2P8RGhOq9NSshzj
	 e58EhglzmzCZftCYCw3YdboL0mtdXpICSnPlo2ZRLxm7LRrsToohJm22Gx1RZqH2xfISP
	 t8hTJNiRZINgt304wwAWMX5Lis2w9LBbneWzkIHTgxuyGCsPgTrYn4P453yY4XZQzUpJS
	 4YxnLNNANaVlyBASytqMwCFgsN4k95NmDzn02p1bFY08mb1uEd/vbzaI/H9eOg9QgNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGC2nf+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA901606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA901606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGC2nf+C
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so22939578eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229811; cv=none;
        d=google.com; s=arc-20260327;
        b=iBULt3x1tImilIKvmfqko4L6Tvm61Kdz71Fn2sZ0NT3AOYqmoqrOZo2KRkJXYGSIuC
         DWtHIyo7+ecql9PcrVVoCHQwjstcWXMKjIhNoa1NkKxGqVvcFc4ABfEdZKxNnqna0/EA
         QCzmRVoBYW6dyt/KU0am2L9mo2ao0PJs7LfFU2vbBIWaooh8NPAPt02ORtXN8XZTqbqa
         uW7+gqcH8qduCQtfQg8eXnaQ0IpRrM4T2VTAmOA2G2ugNRg/oz7LW446KHrj4bNdDlxE
         fQD21zsAHs4drN9zfxA+0qA3Du81BCHj0FaIdyAHRiDaPu6RNAutLBaqyFC3T/jYjBtF
         gwzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        fh=OqN3VDXM0rAPWuiIY2yk6oP8CuT3rWrH/H0FblM04/U=;
        b=YHcO/A+DGAyl0FJ/0yp8WkeH1Y97NGp8pesUMhCHdrwBUldW1jS7Ti1RhPgoHF79Dg
         po27rKpqCU4jRRoI6a31zj8ylh8Lya0AWE5Y9IuZpbCjj/lmaAUSKmXrYJp9pkUCLjIU
         0ASCFJBYLeBmaQt82NNwCKo7fuBwJC+w4jS8jEAuUH2E9nUUhQ7AYMWW3lM6cuhrFU42
         ivjze6X60egRTBTjyJTg25iM4H1hmig4x/w8+OImJ1vLt5ithhuVeXMAZ7yFV6TV4D9Z
         clqueZLyFgVxntBNBtlihsauh9BcUPWgPxxBf3LX5+r03OkM3Y8JnlH6SCBTj5q02ggP
         nofg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229811; x=1796834611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        b=PGC2nf+Cicbdw54y9bQM3x6JGuNWrguD46Runa7S98KFn5eyZm4OicMq2mIIBBNYQt
         lWl7VJg+/W/ZMAnamTkW4nSP4h78RK1+V42vZvP05WT48Bwm+GktgmAYzwGqsndfj8Ie
         X6wdghtpspPAn0JRZCTei4yEC50/ypiEnI/OupUlfibmP1YTPI0pUfpVZ4rdWiMODQ4G
         CoyiemTjzu2vNdoKrjcmhRgIAgyQshbSHA/p+06TXduLn2q8ZPdTDzuhlpiIvW1X3+Gy
         05cKcRQsP+3aZeej/nXs33F78n76ZGgBB9pYQtsEsNVtwXXx7XqD7LljV4DkSt2t2SgQ
         mWDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229811; x=1796834611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SgjxWuZuGy+Kq92kL+FdbTzD/edxnxEBHpYYm2FHlRQ=;
        b=vjPG7OJlrZSZ+JeqjfVYn+1AroTCq7Wjop1rCgkV/V9yjqFxzO+rQwccl1uh0RDUtq
         OU00JVWijqgmZoVFTkUYzkeG8V7iGeY9D6O+DxHW0RvfkMsK8s2kAXAPAtr5mIsIKANs
         4CRK5e/z9Fj1PCDqinzeeXMDUuyz0NT2g1NgKWDhx+bM3jAQR5vRr+VhzZhMWumfGgBK
         ful8xLwX8dMc1PjW67RlDF0CcMr/ZwTZWgqnJ6vRzHcKsd99eU3b4nmf26rxN6bUyWeP
         1gpOU5ddS3Oo171FEaAoIcvJM9L9mxS33ktkbWvY8/liynFmA731gtSMIh465J66V1wb
         zHcQ==
X-Forwarded-Encrypted: i=1; AL+hErHs9yqwo1b/l7mHnLy+9hQyOnii/FEzQL99Xh5/TJId5xmBTLW5JhKVPBwBTN+9uQbMjphgkYQa0kHs@vger.kernel.org
X-Gm-Message-State: APuU4Z8lzlqL88DZkcOWjaZ4S9mZN4QuDpnBJ3Lt8m8YZKJ2QcaGn+y8
	8047tbhQY716fEahdy8pppHICcOM9LWlIdxyNwO1CgomgpZ0vd5EYeJBlerUNW4e828sVWrCDHy
	7jcWtv1f/SK33G+SPXF0NDxU80uHgLBM=
X-Gm-Gg: AZFdTZej8dmAQvCoy34xNMoBlufTfO5yJ661Ju3kUxzSRp1zWczu+Rzm5p13rdrei0o
	sjJYomL/JEJWScBbPHM1RxJu6+8mhayLL8IhoDqBciVaaVwFs462YwH2PW9AWU0JCVo7BSOwlHt
	JtdQFsVPBRO/x5AUK9X+5NGkRIpUWxZm73xr2eSqtX7fTyc48N1MCLZ7UAYoFD5GDj/hJQNS2MI
	VOZej3ETIaxfQ9N0OBBYpWXVukW7XyS6ppbHG+1h1kfSRTll3hPe05rD5bE+CaJwldxQCKoc5W/
	48fAGO7r513d7XnTNz8DEUp8Ft3TQWy5NwDGMTLZSUgg4nSzNtJBQcBT4cahEMFPuHej9WwEMoD
	+i8BovJilSztONb+5RT3Puq7FTLTerU3hi5B+zBxYeKtftkxnYkYCizisJ8lNX6NDQ+YutJ9rkQ
	qHadPMCx9i3eaM0yuh5CRGJ3+6XuZiMQ==
X-Received: by 2002:a05:7301:f02:b0:378:7434:a526 with SMTP id
 5a478bee46e88-3856f8519d9mr39707361eec.14.1796229810897; Wed, 02 Dec 2026
 08:43:30 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-2-clamor95@gmail.com>
 <CAPVz0n1GzY5BJLUZrdCgJHrkZ+45Kix7VP05EJeiY5FVycwKBA@mail.gmail.com>
 <9a9cac1b-edaa-429e-a5b5-46adba2841ab@sirena.org.uk> <20261202164138.GM43081@kernel.org>
In-Reply-To: <20261202164138.GM43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:43:19 +0200
X-Gm-Features: Aa3M54pJEsKDF1CfT_LjeJF38YR6bHyoBcP_41t7DAk9zjpo23t97zVvCdJcL7g
Message-ID: <CAPVz0n3n8H9EBw3p1cwiu_Zt8DbesbO591ri-h3t+N=XNnd7Lw@mail.gmail.com>
Subject: Re: [PATCH v6 1/5] regulator: dt-bindings: maxim,max8907: Convert to
 DT schema
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:41=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Mark Brown wrote:
>
> > On Thu, Nov 26, 2026 at 05:52:22PM +0200, Svyatoslav Ryhel wrote:
> >
> > > This patch is prerequisite for MAX8907 LED patch. Since Lee is quite
> > > strict to what he picks maybe you can pick this, LED and ADC[1] devic=
e
> > > tree patches?
> >
> > Please send a coherent series that can actually be applied, it's too
> > much work to pick random patches out of independent serieses.  In
> > general you should try to avoid dependencies on in flight serieses, it
> > makes everything much harder to manage.
>
> This set looks entangled with Regulator one way or the other.
>
> Would you like to take this patch and:
>
>   regulator: dt-bindings: maxim,max8907: Document LED support
>
> Or shall I take all of them and send out a PR?
>

FOR MARK: https://lore.kernel.org/lkml/20261127163612.280186-1-clamor95@gma=
il.com/

FOR LEE: https://lore.kernel.org/lkml/20261127164044.285910-1-clamor95@gmai=
l.com/

> --
> Lee Jones
