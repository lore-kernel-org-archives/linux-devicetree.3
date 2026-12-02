Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238296;
	b=qKEpgbPKNRgH1wqr56IzGhfb40fUamRW7syk7Jbldnof9UdAvkeYVkDApXYrHWtcTjP+
	 CpixA3TB+2J7lUXNHxNHwIEYs5cRgSl5qs7ELIuKUD++chg8w48p+UO6cIEKFxJ+JNB+E
	 eLj/QNiY6T+I41fumN0/cvBFC3TBFiede2WXyB27m1XcP8lm/94N4nuP7EbK5NaNt7cJ5
	 VZQH8sFXfV7/+Uqz57QZMdWT4Ob6zMseffCw4syyZDWhZYggwCpdGvHr36XqLMDFf/Z8C
	 ocBQVlICRw+4vHzjjHg+0A1b71f6U1Fqedeaf0k3JHMoJnq8VOCWCh1Nm1bEMR814MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
	b=nLaNT1XWA6tIIagkv0BQBfti1ZZ/0tG3dHTeToV6MyPXG3unOxrGAwY1gogvTH6OjkOv
	 7Z9by4pSTiH4Z1Kjp6ZirS28ilH2R1FDZz7qBWeZqYYRdV51LR8jImjblKQPm+wGYvPRI
	 0CHP1h1mx7lYPrgSjf29bjfLfV+ke7WlVy3Axz9k6pkdLPs3JZ5P3OvBYESzC1rFsRiLp
	 2D4J+Ia2L1D10vKGIOg2KZVV6hbPVsdQVu9mzcm8ixn/D/MwwlIaTY0CTQRl933B8agx+
	 RH2uICLVXRS1DwOFIQAOGMEugyFTDCbC0/BJjVkEgTiLo3YYdlb+l6a1uIBwq21qWpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uANalgI/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0955A606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 19:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0955A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uANalgI/
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b2d14968c9so130861637b3.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:04:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238295; cv=none;
        d=google.com; s=arc-20260327;
        b=Pj5O5bjLQkA60lJQYL83Vbb0wiPtcMxlyRAdRy/0cz9htGTrEXffEq0mHKy2CKLVw/
         0dBg3xCjHRpIK2hBk0K9G+5nH7mHSrNYdibN4Ma7YOUY8gm8PQwzU/PzM9w/86kbH5sc
         StHWF0o1BiPDTi/nRnrbyB4gJqIA1Ma7kZMjHbLepdZRl1/0IbLalP5DLJ6+bLQXKxXc
         2ytNwTIlmML8faTOUp+SGVKG6A4j8/VbYBbWaRpNMgbxC66iOaqHwgCBSHbhQNX2z3Nu
         f69xerrHpEbToNibh2m+Vir1LGgZ2xM/yubMbATFt6FLLj/NQwC/CP3C4Q2iIarE2cml
         sHhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        fh=5WxNX3fU/++BNV3L3vhN0gZi4GWI+jqnI5gYBqvgsfU=;
        b=mZkBgZcc+S9m0bSbNrR0qImofZ/qEAhhzyEMqWDJhxMjC6pfgdoOYglssC+X6NzYWN
         kCkheuvxRl1yAhrrGkk2eEfe1dBR2MaDUL9Ovq3uhVPI8tn4joYQH5/ZEHdVMsKHPBIY
         wPCKXvCqEfgvsw1ObSGe6/WtfmCR4yTYhnJri/otDYs6oVK2K94UPtsQzbzstUvhdiHy
         qQJBRbyNUJQAx9Ku5NrDLrzfH3eyxhYvSeiVNL5FNRhjoBZoPK99yFQEZ1zFBuepqZ6X
         5mThOuEnRAyXyli+IZbnmTD2A+QCMv1M9cvIQ6ewT/OpPqDLdsouNuyqeMTcTPTRQ+63
         Gfzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238295; x=1796843095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        b=uANalgI/TEIDnTel2E1aDYg+qbMIDH0UL2g2DrDMRZ1vda19O6PRSzIskT7EHU/0kJ
         9hSmD0Fuf4JUIDEidVtH1w4C/poMqKe+unlCPRPbu0fAPKjHWt1sNynMREGyY1raGSqK
         U+Fzkk4VzB8mZ5OIbHHK3AtCbXpQrLBw0/i8TL3mtff3k8MdyRATDWVnT2hF/HANCzzS
         k+C29oRnSM1GV7Kn816EQRtyoLCKAC6d0PcLhXRS4LLiGD87sxtS5gn4dbPJp7RO/16J
         ZQ3ixW79zFePW8T/rQQHiZH+OTBgDHgmd+6nFyj8xLJ306N3sb1cRTm/VF1Rp3NfcIWG
         AqnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238295; x=1796843095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        b=xlOZdVpfQuHHFK7kChHR4TiOn74pQPmNThu42G/MAkpHztMD3Cc7FBbUj0IyoUJ1w6
         hXkFJe613mxQUBSNZDaCfg6JR0yBdJ077Oxn1Lc5VZ9MDqE4ALQoEZJup9UsNvpOYxHR
         bCmuxQNj3rxGegIwRLWjJz9jMoqvDDiZqP5z1ub7ECy+M1Uz2TherNIT5CbMUNiBZEdQ
         HyVP9nt1rruNoPDk6FAa6xb5JkJPr6o3EEbvKwwSSRjtwgrVpfq+RR/zAlQgulB8us7G
         q9gasWkyhAjPK4e8XsaOzlE65v4Lc0W0zD4pvEcBaDd7qJ6Uls4mVLV2zwnop3vDXEpy
         2SOA==
X-Forwarded-Encrypted: i=1; AL+hErHvwN8HVOg7G9HwzghUoHLsbErv+vzlADrdQBq5B37sQ/oY/hkJXkkw4Wjid6qXN0nZnzJK8uuBVXEA@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z7B5HTQ4mrxDu9vt8BkR9kLMu/kmZbaFuHaBnv2MY4B06Fa88
	JXh6CIlzKlE35uSdOFu9E+3m/OJoRPnlXtFoz2cAqU1xaldm5NJeK/gXp/QOaUw0CNMj9ria/5p
	N09kPJNyvcUONc+QWDbe1j03K8vMini8=
X-Gm-Gg: AZFdTZc/zxDuYuJT5Y7yn/dtRbvBgRH8QonXC5EyvFYTBfKFnhNyR2NDIzhI29QPf7Y
	ZK+hbSymUSqxdyxtJSTd66fTfS299DxEllAJgPhM8yP4cqOSI4ga97iIYyo0xF9TsCEaXOvbJOV
	QL+sEgbwFIHzXCS7SmPbxrZvlr+eZVplNBzFi7hVKbsQUXk1apusimNqUUYEKIkj1PqHnPYfUbH
	0OyYesApSn+eLSVDjUOBQizHvwKgX8Wx/GUd09qbB9LOqkkUkOL9heMJh5evaV8C9qc+enzUATV
	zfvhhxjAmK43Q5nqOGlGBqVdp4LbttVUINR5v1uV8jDVD6mB0khTzNqfqadhttzRVVMgIPpC2eK
	AWE2H3vurjEt6xkivEPkmoloije4eKCC621cHNPmtS26Afll5Q/Y2exW1y5/30Efv4K3R
X-Received: by 2002:a05:690c:4d02:b0:8b0:97f5:a858 with SMTP id
 00721157ae682-8b520500410mr154613327b3.59.1796238294862; Wed, 02 Dec 2026
 11:04:54 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-3-beae6b70d575@gmail.com> <20261202183602.0dc10175@kemnade.info>
In-Reply-To: <20261202183602.0dc10175@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Wed, 2 Dec 2026 20:04:42 +0100
X-Gm-Features: Aa3M54oFhRN4vJBWO5mSSbndhzE5eM4MU20w_8hgj-RbQPRxFXIH1pBjorecsCk
Message-ID: <CALcvxfE6KDQ1iRZyMjX1ww3O9DitiZD55jXfJuRv_h68pRECqA@mail.gmail.com>
Subject: Re: [PATCH 3/3] hwmon: Add Maxim MAX17135 temperature sensor driver
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:36=E2=80=AFPM Andreas Kemnade <andreas@kemnade.inf=
o> wrote:
> just in general: do have something cooking to use temperature you graphic=
s
> driver?

No, unfortunately not. On the Leaf the panel is driven from user space for
now, which reads the temperature through sysfs and picks the waveform.

The vendor kernel does it the repaper way: its display driver averages
two thermal zones, the battery and a thermistor near the eMMC.

Regards,
Michiel
