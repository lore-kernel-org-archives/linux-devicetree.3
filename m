Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518323;
	b=IS1+iC6RfWo6vdfv5VZm08WK7oCzaNQHLXRvjt8FtnbtbJKlpno4gBoMY5XG2tKKn03b
	 zGUoYY25jGR33zxcPGdj9AB3tSLHsjOXAKLd6/y/1ThMY3vIzc3VWiMdq4QavCisKBoHm
	 ZmMbCxtZy35n8UrPgfFoeimGPTdE7c9LUYtr3nzZDaSSeu1hHASY6IlGz/xEHh2+PX5Vo
	 SeQAWIwW8p6zmelfG6ZTsjrzhQA5osHvPOSjkdqJIAg/x7xU5mV06T10/pXpLUcy/gnVx
	 IFcC92SogGxfNkyjaQ2+1ZdaJt5WnpOjf6JosYsF4Vp5UmrdmkHh4HC/UGzs/3B2LDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
	b=Yaiv2Sg5lR6NeMT7+UXDLyDGM6efI3o5tsxXxoJMtnIY1eV6zGmEDoLob6s+/Wq8NzNT
	 Rn46a5lmImkUqRk+P8t6zQXA8OzdM5YcmH7Mb4VpCyXZ0u+SIdo9Di0RryIHaxsPHyrJ9
	 uQ707CrzTrFt+uVCioCNOp/zXNfgyaTGnQeT0rmsYj2Fm84wT1LNkyEWqoAzTxm578wNI
	 UYSQE3zTznF8ZT+iAlOLikbi7DorG+pdQ1gFLm7A8Afm+KQkZ4Jb6OKFUaQdKIk6HgLd4
	 DqRkHFUW6/xtUot4JCD2XoRsn00m514glpXwc+7RkWZFc+Z/xVxoVGThOg9TmhmS4AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgMWo66p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D37606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D37606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgMWo66p
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso832549a12.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518322; cv=none;
        d=google.com; s=arc-20260327;
        b=J2e1IcHE0MRtOL0DWSVHUMnT+u3IloO57YN4VZuWCEEM2+vaz77Yvk52YLZNVjFGVz
         uByve90xtjNYq4OTIksrvqhbb0Y001lAr0AuA/ytXpubupU7ozMoTZP0UKelCQX6PQFK
         tYAjB8t+pzUUnyfCjtIG56V2XLaTrU42FdZNu4Oe6bsyuDQBYaO0GMp5taX5pn9WsEZl
         vlhEp1A43r6HyaCIplrR/tTKLeSrOVUXd6TfeEIHrdmuvIpOudJykpuTINmT9m10AIUq
         biO9Tg2fa7OC3EwaHgGQDI4GK5Cp8CawdTeke56baWrAAjaPIM3WrbBlNSVjCsP2A4OB
         upXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        fh=9hV9bfi/eqtn6SL1hvNf0Xs8Uyudd5Bu2binY6PrLWo=;
        b=iGSWMABBbGvJsGujQfo542t1QQuWj1tTmq8JWbz9hbhsjYz8fgmPohNOpdlzd8QVTF
         /coDqNDdDPiyTMvJQuMBfNPggZJysmgT6NgefnkEm/f2APcbeRB2XTycMPTUP42ig5kl
         sRBceSXhN7zmfo04fHMDRr8Jg7ANfXi55QtVbJFx5GbDE9Nccz+wxOzntINuGN6nbtVo
         xVfwtDEA4ewu6RBNabO89JA9MYX+5lYd3/Jr4AiabRhILBiDJR6OohFeoFkBac345oRk
         O+r6paRmEIC3B1kmkzePpMM0wTlaibXHIoDkhgTdggGqNs7ieosq8d1VszdvNH9mgEgR
         +lYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518322; x=1798123122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        b=XgMWo66pwPvYyNpoHM6aW1Ty4MdGPl+4tw1L5bQYgLpFR2CVWKoXZG3n29n6rTqShW
         gMxhzlj+ky+t+36nv+bW6+cEYdopj8OoXiJO60h/eC05cJRFKNsZFC0MQ7ELIVvLqwT5
         X8mquWeGTlBnAM02RCwyDFpedlJag11gU7zILnfrQoWPGd1LcAbatcedqA1M/TOhBxhR
         //aWPFNf8McqIJu+L6D2uDDTo9vG0s1yKcLHgM1vzlkXSRUCAZY8AZVQgjaQNqHtbnQF
         A1RPDwNjcmGv0+CHdOKbjjoktqeK8LKEWFVP9Lmi9+Pw9btPvYlwyzZYlG5XN/V1NttL
         /UXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518322; x=1798123122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        b=ikMdoi5wPjgfD77HBO8e47k1xLtkvLRTGwc8GXHM55iYA05nJRnlMa99TDO0FS9W5w
         Pc2g7s8PAeupznXDXR9c333Wc+UsLFr1Upf8MeWU7koJnz0SRBKN5Xw694X1es0jqxpK
         HDxzxSBoJY0Yqohi/NETeLE0gtxwSmaRmro9YLLMIzmVY7QH9auClRhLAX3DfyPn20fY
         7Lc1aL3h7Kp6SPYlYnK3I7CmGWhg8yYbLB3HYX3YsZVwm9iwDN+y/2xM7j7jNNrCRF4h
         J0bbGWRFuRwapUkWaIXKpVOLdm98VFQNWc/06qgqh1K9QLTA0fKOI7xxzl0N0hiD7U6k
         RWRg==
X-Forwarded-Encrypted: i=1; AL+hErFaMqVEAZn2BVwss6dO0X6YaQq2etUg/83mPH1S3UU/sgeiy1VhC3Xxk6SlrkIEAZ9J8AbZt9hElOEQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEoDIkNl2rKO09jYUdFW66+vplwUnel+8HcgVSDsVSw7UT/R+Ma
	l/SFAvzm9g/OuCdVDP2ZSzH5jJKKICNwyVTx3yX4i43u17jdV2G8uWVXu+3QwXgXec9pQ8tN1Oq
	tY1fX3lT20bpjbV4t3ZUPtEXFKa5ijEM=
X-Gm-Gg: AZFdTZcrd6SWFTKxl+H+Scuc++r6rQbkcwAqhTpYGJ5CjEc6vkRj7+YfBKLsww9b1Uh
	6EP4hEkKHMjIhn2Rhu6EEisMZ1m5kjBuQO5t8a4d0eL7z6kKVjs1JYnDZJ8w3NTKNyaU/GatRSQ
	/gxy4CQiraSySSbUTWcD3JcUCVoeJZQGfIn3JRlHzJLjtO64e8srnFScZc+CwuA/yOZ5d9kjLYt
	8fsQHJSdLCGfz0WfgZ+TmNou5JLSRs3jenCxaqYZ88V3VXT1URzaOfKpj2FDO35eQJQbB3xregV
	PeABsx/fNRslLqSQngcND+q0PXxEJ69sf/5MF1jIvvmBIB7DSMvNnrQESv3VLszY1QOoApImSIc
	a8+xm0fN/G8MAOAZbt03Hg292xbz10Steh246PYmpoSB7UWT637bzvvekIml1WQIwd9e8ovEfx5
	WxNAzu3KbAIXrtWbSZyg8=
X-Received: by 2002:a05:6402:270a:b0:6bb:d5d7:8c50 with SMTP id
 4fb4d7f45d1cf-6cb35866284mr1342919a12.7.1797518321290; Thu, 17 Dec 2026
 06:38:41 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com>
 <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk> <20261215170405.2073856-1-weihong.guan@gmail.com>
In-Reply-To: <20261215170405.2073856-1-weihong.guan@gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 22:38:28 +0800
X-Gm-Features: Aa3M54qBcpegJBxsfRih90nB2SqLDdmxsyc0YRQIqUO53MmQ32yGFRgn58yG-D8
Message-ID: <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Weihong,

Weihong Guan <weihong.guan@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8816=
=E6=97=A5=E5=91=A8=E4=B8=89 01:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> > +     if (option3 & SC8886_OTG_RANGE_LOW)
> > +             return field * SC8886_OTG_VOLT_STEP_UV;
> > +
> > +     return SC8886_OTG_VOLT_OFFSET_UV +
> > +            field * SC8886_OTG_VOLT_STEP_UV;
>
> Hi Jun,
>
> On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
> never used), with nothing in Linux writing the OTG registers, OTG_VOLT
> (0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
> clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
> microvolts reads 1.28 V (1280000).
>
> That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
> With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
> minimum. What does the datasheet say the output is for OTG_VOLT values
> below the selected range's minimum? If it clamps, the getter could
> report that; if not, probe may want to program a valid value. I haven't
> enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
> constraints.
>

You're correct. The SC8886 datasheet states:

    OTG voltage ranges from 3000mV to 20800mV, with 8mV resolution.
    Any OTG voltage command which is not among 3000mV to 20800mV
    is ignored.

When the range bit is clear and OTG_VOLT (0x06) is 0x0000,
we should return 0V in this case.

> Thanks,
> Weihong

Regards,
Jun
