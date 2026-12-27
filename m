Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364438;
	b=GwN8Ml/FTzQoBRyXNX+hni7cyJ3PcLH7h+MPnWI8GAwr1FsgsM/2CSdPJD76uKmJhE0e
	 lI8gYkLa5O2smBM21Emi/SeZ/9jfp3VmV0sqPm8KLEId2XnZrXfDV0xlrwZnSuH9VdNpK
	 2N1uUTpIz1QM+rgcTGcEwgWgFp7ecmF+E8YFslEtHIdzjcqHPYIB8Km+lsFFvtF7sLZyx
	 K5OwrmSUmsqqRnAFa6xjfNQqtCO3f6TwZwld9cg+CfHp22RZWo09yswQ9i0SH2iIdTfzl
	 1MFj1KXGvsM41qq8PomDmJwN6IdyKvdQCkbBtZD3ey7TmMqYs8FBqlehyz/EN/zoBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
	b=DLZdsMayAxWIwHAvHC+Sb5aa2ZbEe+IglhDCGbn0rnqhq7s+cn4kujQmUHFhgdyAQ9VH
	 kuGE1SwggSt2lBbK7vfbVTqxJcyieCFIGNEyBtHsRYojjQF7xdp7r9mofrC1sstcq22sl
	 ON6gYEMxZUxTRzVZLUIxmd9xCdRVInwGSJSRHBfYdAsUHKC7GgWIwEq0IQe8ZAeChMBmT
	 oqDvy2sF37dcs8zWWwO2+gx8LKufVs+zBdKIKbbfriwxcLhOXKxTRAataW6DTMZq2OmRH
	 HGWIj3tkgtz9+o7SbjEEkV5jK0uHelNUHO8s/j5GY4+gSAnOEVVnrQSl0mj7fIlvPgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dn8ZTCNp;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F131606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 09:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F131606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dn8ZTCNp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd84544573so30453215e9.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 01:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364436; x=1798969236; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=dn8ZTCNpWNvZzIJ4Z/7TJbzdLKahx+lPlssrlakSMVru7GI5nf+Ms5wCSfsgF9lR6A
         VOMy4BENbxuS6eKmPvI2VxiKs8i1WbkZOixgw/ty9WH+dDKn6EN4WukEDsvvGy9Lf3Lu
         M9HUQE6/6f8qRYhYKmyhtQwm3ogTdmFkUmvFMr03bFYWN0hE507d6tDFURVC7rwzHjsd
         w9sNMot+qP6u6LjEwd/0K1Wp2pxwNJ6Sd1012WToaRWJJt+RytwKytkaPCvTt0iRvKCZ
         afHMjm18fjEKXs20QgFiOqFMM9pT3287Ts4Y1cGXHDuWVdO6Y606UdE7c0kdSJs7q30+
         vLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364436; x=1798969236;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=0ZHhobCKYuCBO9xEQuBVDT7fZUUYODX1b4wo1alsADuJhWFOOMRA/Ifhl4Ik9Uqkai
         sHPObuRVDvWXb09tE0sZhRcgGyytQeh3u3eNMaycQPOeiFEJrorGSx/O5aS8d7E+OaFE
         ZGAXjHjROLozmYXp8Cca6G6zk68JwAHtU7ByjHknapVZ9EGIa2GyYp4XbfwE5HNECCv2
         fwN3c50OgVDjXULHJ4xzisHA31rGieaH/S+ANuqsiclqovZRgW3X3fFUbrn0WkJ4vW5/
         MOGT82iMJfyn+TleslXBjstPfA2FkNt40/RxJ4ilFD4RI4nvRGW8uJjMg4NfW27kwwnv
         O6CA==
X-Forwarded-Encrypted: i=1; AL+hErFYqCPYgDOscfKpGUCAwgOp6zzJRYMMLeJnGRlXzB7AqP50OsqCiSIitMqs3XdAmiUviRR2hiL+oERL@vger.kernel.org
X-Gm-Message-State: AB4q+uGlO3IiK+TPV2nRjj0UdeFUXsxgUWFmziO6V0+bUa6IYNlaACNj
	IW2Up4oIm48FZ2jDDuccNUz1klakDp90ZNIwhEU77QCqUaNxJUCgKjKRuCoWjg7rLPU=
X-Gm-Gg: AZFdTZfgmym364EBaNU7CZZLaFerH9J00GDbH1tzc4yeYSV7l/vTE3KkxBTqq37ufmn
	ioO9u5L35lUcniHC1IHy4j/ZDWNCmLeQC6MElNvHsqa31v3pa6S7TUd8LIWWsqQgCl7COHaXLa1
	jGp9Jtl/Mi9Qu2QyCSAnIuQdJfuHJPTQsswMy0o42PzKC1D/aMx3DiN4k6lXfb+iZ8jaXIekhzQ
	PUvy/ZKvCLPptzzfM5YubkmHJin+APl3op3EFbUMgec8RGbZKbQJfMMOHSkiPbd7yzQxByigo78
	LPp2bAyH5rStCRJamO+NOEqfo4l3QLv2jm5ReM4lLOsytZfnjjxCcHM+30NxfLMp78qOjQPYxxy
	5p0+rJEmhQDQpUm6ff+qUMJyNYGCbXA+l6jfWcmgBwwD1UzSLxEaJAEoNLMpV5BR+wdiF7lHkiO
	PGEIZtAKhESeJzTYYwig66ZZcopfakn1fPTb70hnIzjXV6ADOtovoa/dRWqA6rrbTJ+nflY8YCv
	PnD0pg8MzF8XD5ncl3/ipOMWbeb3Zef4nlLc7kCntaQbNpErRd32o/50hmbQgU4XziCMjGearbZ
	onzTNdB2yEkkx07SKAWv8HMMs+eOncuHda0gq30IgCTfmcu88zkPJDU=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr277221495e9.24.1798364436369;
        Sun, 27 Dec 2026 01:40:36 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm555321235e9.1.2026.12.27.01.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:40:35 -0800 (PST)
Message-ID: <24cc18722111c87bc7d96026d2992b2ddec23414.camel@linaro.org>
Subject: Re: [PATCH v5 4/4] regulator: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:41:24 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 11:49 +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> Register both buck converters, the BB1 buck-boost converter and all
> eighteen LDOs using the Samsung MFD regmap. Look up constraints on the
> parent PMIC and tie the regulator lifetime to its platform child.
>=20
> The two-bit enable field also selects external control. Disabling a
> buck clears the whole field. The generic enable helper would then set
> both bits, bypassing PWREN on a rail such as the DDR supply on
> Zeroflte. Remember the boot mode for the next enable so the SoC can
> still control the rail during sleep. Use the always-on mode only if
> the rail was initially off and there is no mode to restore.
>=20
> Allow COMPILE_TEST builds like the sibling Samsung PMIC regulator
> drivers, since MFD_SEC_I2C depends on I2C=3Dy.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/regulator/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 11 ++
> =C2=A0drivers/regulator/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0drivers/regulator/s2mpb02-regulator.c | 190 +++++++++++++++++++++++=
+++++++++++
> =C2=A03 files changed, 202 insertions(+)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
