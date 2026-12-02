Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207661;
	b=vAsVOYE7SkLINsZ04hZWNBkDMxxtJ7fbkbbngo/zfZnERoZwfDyPQDWNaqu3dJp4U+FD
	 ksnVbAVDbjl0jLRv6avW0Y6PO4uNe/ABBmhk75LaHJ6FPcU9oytk4rRk9bFtmfDhIH/J5
	 1sI8UVbrEskusIJgv/C3cIm3XThkeKuh/iANtGEm6o//ZDWAh1U1ItiRCSZmb/+AFW4m6
	 xUkmRp8j5r9ucvqcx3pMxQxbnutx3j3S+xlBjnypLr5PhY0vz9SB8TZ3mxUCgSPSqpcL3
	 47pl1242KOllc7jzJ9HSn9W4QAStwvxyIME/Gg6yyVr9A2md65ee86ebq0sMPGmca+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
	b=yj+v2JrBN0LVko0mw00kaUQTd0K0dLVr/fikHrfK30jGtdOX55fWaaDMlv03fVdgKtpw
	 2bTSFdLUM2TK/ruF22PSplyKLJ20Tm5uJtBsmo5e3QStZ9Xw1HxZiSJcz+iftU9aBiGQ3
	 NycQEMGueIOIecjAEUpMtQWRizumci68ZqQ2kUFvLxYO4Eqh6lP/ugPxNMVVsP5QRQ5jE
	 LyBO0tPR8L4fnsdRlP8MXqiRcljeGcRhLLj9sYU8Ill+ehi6PcHZpQ0e4cLuRkgu+5Hps
	 1IqY8g6D3il+ZnvtFt/5lD2fysgTog6Y5tSF4i95rMrPzDOZgJFNXrh7+qJewS82fSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pvKyLYwB;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666BD606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pvKyLYwB
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11480986f8f.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207660; x=1796812460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
        b=pvKyLYwBB0UKqjFElkvqFShLCYRuT77tTpN8N+gzNwWBeXt/MnFqeknrf7gKYqO+5V
         8KE1aNwSScI9l3BJ9fAbsBjQZBk0oWkUjCSTAENCFmk5d5LZxi1/gqZGxZZoVPr6Y1Bb
         OR/G/5cGC69UzC8GQL9GxBVXcw/7h04HjnPqPqPt9gkKR7vy82u/qmSzkbnbRrIbcs6Q
         OsxmNlDJ+mtH1EfNQwbzsL1WE4VF1zp0kcQuULdQJHtZrktfwFpMY6kiSk3RY0iF3e0S
         qMh7HT9tYetZ9+P/BfSVmX3TTDOWK1n73rwyAebU9Cg+3TiGsLFN5YKwEpAgtZFLOyzD
         ERqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207660; x=1796812460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
        b=Sx9XZq1fbglTrBaTrAjnyo5cwtcdwRl/loeYgQCQ0ES1DWUTJJyXKqqLY0dr/38ZYB
         oUkrJBquIL7ceVAZquETtNlqHLO0DWMmOHxLTUR0OGhn5XnijPwWkzlKtFWMDmTxNxMO
         6e3xHw4hTPFVtrjANAjNsCtz+CFYMKE7oLeUWiJ0cul9ZBxqqytfMwK+01D1T+97DDCg
         oOqn9vmzeZ7hjkOI3wANsugALSX4P5ttILRbn0yUUritgcdrHhhe5/Lm6y02Y9V2vauB
         vihpq10sw1lNbjEua8ZzMrqTfnE1cl4KfxvYX6kwF2ihGQUB3Thxt3RWJC2CnSUVkVWi
         kcRg==
X-Forwarded-Encrypted: i=1; AL+hErGvauXODWHWM7jH0AOasTXEz5ysz3tBm6f8KZklwL0c1NROf1Mh2Iq0pzVh8m3J60aEmH09bvBCHVqY@vger.kernel.org
X-Gm-Message-State: APuU4Z/jBdmYvW7K1E2Mo5zNrYCjcmY5QfhdJhnsmYRJG6eaQNsCq1jC
	EnRsIRlu30Xj7gDODkkwo+fXiwckgqpzxzzEa/DLLFuwTZttzp8c4rxbRtCfDjVOrgU=
X-Gm-Gg: AZFdTZdrIVI/nz0wcv0P+sF4J11RmRdKy2RI37en3VjxbrUDATcqNrOW2FUxnuyjIlU
	RxFUGQldIuDoVbdzCsG7tkdnvUghqUNcK0UL6g5jp0s2WV4FBUHaSl7pES8/4fqx//bUr0T+bAN
	XAvWF9F6Zbxv40HLy93HjCFaSCWOFJUAG5wDqennvrYBf7ij7jFpMPZZ5tRSV96BTS6M3PTHwqv
	PEvmAZqi8N8NgS/uh5d+FB96NB2ZFWE+g50cNLOlSJADIko0nxRQB3N1ytfUf6GrQKFO6aogLT6
	v1t8T0+coIendcouMXrvI0AdQYeNARgDsry8vZnLy/T8Mm4A51JN6m6BfzsGkNAdeL6fRzv/1+k
	nMJXbuWkm6YQeXJwL9iornMUnjQoI8edYf7t5kmdD0uQ64/2NVJMGD3qkdcj4D9JWeo9UOijRJR
	wu53K5yWmB0pxQ7NBtqC94SfYkdFzSeVvYERwfXqyzqN+6NAob6kViL0cYUl3/TQvKaAXtFbKDq
	JkMmoIF9tW0P6J+Q3axeSNV25Co1q6aDsI/mzfqfxUsr1dxmXER9Xgq935mvcZwRHEbtJMSjwAr
	pC7vEqFiWC0NIl6c/qojbr9gdrl+7FAJwkOGImCHRGGTZWMnK6rscjjJAdgSBMFUHs2AXrAEbY8
	Vt1/qYteqZuOlhQwCegrtaPWtGEVcqholKWlqN24E6XXI9QohPmlsUkwNXq3Tk0TFp6r7UJ7hOE
	arf5Wx2FCcNlZy24FTJrPaw34IKuiRf7oOu1l2QIQc/AjjwrCXezUygio/NOhlHaEaxqTemfFHP
	quhPGonKOYfdSs=
X-Received: by 2002:a5d:5d0e:0:b0:48d:f831:2681 with SMTP id ffacd0b85a97d-4abb7d465a9mr88769959f8f.38.1796207659789;
        Wed, 02 Dec 2026 02:34:19 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm75012151f8f.49.2026.12.02.02.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:19 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue, 02 Dec 2026 11:33:35 +0100
Message-ID: <20261202103335.2-reply-pablo@aheymans.xyz>
In-Reply-To: <20261201160713.20869-1-pmazzini@gmail.com>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
	<20261201160713.20869-1-pmazzini@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 04:07:13PM +0000, Pablo Mazzini wrote:
> > It is licensed MIT OR Apache-2.0 and builds the three files the driver
> > requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
> > xr819/sdd_xr819.bin (this one is pure calibration data).
>
> These are the names the vendor firmware already has in Armbian and
> other distributions, so on those systems the driver loads the vendor
> firmware, which then asserts on the first WSM_SWITCH_CHANNEL_REQ.
> Could the open firmware use different names?

Good point — avoiding a collision with existing vendor firmware files on
Armbian and other distributions makes sense. I'll rename the open
firmware files to xr819/boot_xr819_open.bin, xr819/fw_xr819_open.bin,
and xr819/sdd_xr819_open.bin in v3 and in xradio-open-firmware.

Thanks,
Arthur
