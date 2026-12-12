Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797087985;
	b=S0LDyb7lQr4HD0RH1hn58nMoe1FWmG4p1SLCUubiA3Vm+ugzZ436b6zrUmWQYHunFD2G
	 m8AeCvq+U90A6Kd0xjLLFxYqRxa/OtwC3uCWh9BKdDigFW7Mru2/AXytG5GjJ2QDFmiMy
	 Ni3lXNe/1i5KVjoAYiOtgPMpMnbPJKDe+GbUjhDJ7uKY3B80yWRBUxb+8qzKZtYDzmMde
	 eD+qkextRNYwxwC41WgyDTJSpCae6U3s6e9Lv+0zDzJZcf2zR3wE3H37lILz3O1Lqk9Q8
	 mfh+Hh/HPzppT+0orEwcRo7SXctIHvaBR5NJnJ3/Yb203zTn1roYxapqIy2LP/DhmPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
	b=IPrRWzWDn1vrrctRIcREUtidy+mwr+pVEfatU8LJYFF5dfflzG2zEMAPINMuO4JnRAnJ
	 YtTvvgFgQmAz9WO1py8b5YbqMGt2cig332M0T2i5jlH/23lKk6Z4H6lzDHWJiyvZPnLjk
	 4VtYpv51B4V1A7HbR02277rLAuXvFwpXd7HihrYqNdb3sQSYtQbim/iywU8IpbpPtkWGN
	 T3c4c+mtlGmGpGUjfDeCH5zfxQt+DrkhZO0WvTmgRch2nKawgbeLNBLQI2LzEk5ZAiKuM
	 qRNO5fRSAWp/GZkt7oRJZiatjspYqrnH7hNBKLsF8Dpc9EBW4ahmWAU98yy3a9xhJhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds7mRzF1;
	arc=fail smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE74606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE74606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds7mRzF1
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68025ff7ea2so1633784d50.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:06:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087984; cv=none;
        d=google.com; s=arc-20260327;
        b=YGrRMd84Jjfjzgj1kcqKmR7TGEFkvgjYJFTylk2Zuya7MUxErMP6Q0C8QmIE/ULRlz
         XFBWeZYL5cKn5IBaFirM2fzpvEMMVMza/4aWG+ZWOIX5UTTDeAmGqNAa4hqxMDMzPHqq
         qcq+n3pi+TWWOKZdh2p65hc9Z4EfYmcgqOxErrpdXaqXgFDTRSh6zNKZztTBDXy0EyQ+
         wmyg4ygPEBMSqkrIi1SxFkfhZO7jIvqaXSPUjHgN0BBHc/b/Dq/FYQ/W9g2wAAVYbde6
         R/ACvkyb+5N0VZwcfPBsxID6vX4TGyVDV0rVDDsMuPOgq7TzVLKXNPVrinxX4IelW3kK
         wZUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        fh=LWThFLj4RcJB3Fs3Sph9o6c1XaG4x412mebYvBZ3kbU=;
        b=Sy4KKmiCqPRZMV92jVscu0noeQTU3QoYBu4ZSkFaIEKK4gpGiqjOcOPfba6A/gW8Mk
         zRnJUoQGEiwfEr/n5NKJWFdVz2fjKDD5pJtr9Vfq0UmtZAEQ5to/jWx1cSbmi9CeYJCA
         8DBwnRX5o3oEiT6yUZn/bLuKGXJ04N4CKxl62knQV4hnKEI9ap5tf12UwfKYNSE2fmTo
         LCQGPFqZsA5I0L/L0q+80CpzJOGB6dHNEDjeI+asJgMxk24G5QnyIOKpmWq8jo1q9rqU
         y8pmEnA2x3Jac3nIqZ2gk2OFVcNMABSSNsAnhR1TCHuhk2Yb6E5jmGzH7cglQ1ALC4yD
         RJ0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087984; x=1797692784; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        b=Ds7mRzF1rvBQXiJt9IkV0s8BHvZVIKoGgbqSFoFTHJ+347wuK0wqt1xp+bDXjeBLfN
         D64qP7cjXWCKLJqBJi6dIJ4c5OW6GkKrX5rTZBd8XetCsyUwOTiBIZBkbzCp6t49W+CJ
         eOhLOYESxmFOW7XMqpPI0y3DPawJdkFgFoSJ6UtPT+QU8XeWAtiw5J6TrK3Loew7POLn
         ctbRpaeTdskwQN6tMVC52gtjaqSHZhqZlWDAXw8GYGW1VsE57HsYCQU+W3pMC312J3Hy
         oGU7Ac/GoMtbKf6Ipwd1H896vEl1lUM/dkfaoHM5DFbH9Pfcx6krgHXo77o7HG7jThKU
         FgBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087984; x=1797692784;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        b=xXXEZ+L5AIxBI/TN5U8TsQ4ji7obYy7gvPEmdCw85bskInp+3QruBwsPvmGOo+HwmS
         W1IUoAA/mVQV03ijwDNvSjBzHrVosuckIR+CdY2oo9Cy7qamvF/sx8WiioirvSV0MJqq
         jLiRb12TopAQRjGQBvjLnHzKZXU9j1eJIHBM/gGyw+NyNLosRARej5n1GHoGsX/rWRg1
         /kVIMXMyRjfADW8V7IriInnsJ41MIqfEmLuIBRQ4LNUNEb+QGhOpETh9ew0K7F4cN6ZL
         wVCyybgcKq6QPN6a0hcDsKPSGO1qw3YVClfchrpFpcLHDWr/TVUthZ3YEzAEsVE+ZVj+
         zE1g==
X-Forwarded-Encrypted: i=1; AL+hErEHnVm//C+Qw4CTib2nHJtWFQc+nSysswomB+iyOTAnE36wzX84ifS5VfcDmZPALYRx0X8AQ+q76BCV@vger.kernel.org
X-Gm-Message-State: AB4q+uF4QFYAdkTFr05a5PtSMBAeuSMUgY49WWl7/xvALP32rOYiv5C4
	lkN5r3488HvY+1Y57KArgarftsVzRfzzl8FGLL7NkPhsYIdQyj/JzMGQtc4xkeFQNQPTxPcOXcZ
	BcnKHVBBgxaPYMTGolIULgarweTDLrig=
X-Gm-Gg: AZFdTZdjb8lMG0DNxMxhSHiqqzkvJDLBawyFWI4VAVjrTojiQmejEjIt8XXMnHSyg2c
	OIEgiR8yPDWbIokUgZecijsA/3H1R4TIFfhmjwfq905LgkHQjrqSiVMkoHLld50ytstj45bGVrM
	SqXs4XgJhoJSzQb5aODfH3rEKlNC1OpBRtaeOmGu0xfOjDpxEwiRGPiP/TxeKh1G0Fml+gtrvfq
	EK7CCfinZ3MkmCIpoDX7yp8MjTJkjcAO32MLNnYGXk0IIOZS9a39SubxEmpZLd7sQPV5edK7ww3
	NiofBoNVytZPPPTMxo/k4K555pWgf5d8pXeuglXDCcoVOMYuBNPj3Z5ug+nl7FORjL7Tb9uqBQP
	lXN/kmmeG3/l0Cf//tcuxDs/tg1n8xJVaQLQCsJCYyNZIOULwVJDxlPnd/qJqWZhUWV/U
X-Received: by 2002:a05:690e:140e:b0:67e:ce69:ad7b with SMTP id
 956f58d0204a3-680644a553cmr461193d50.77.1797087983629; Sat, 12 Dec 2026
 07:06:23 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <179685379814.65207.2456386783788588697.b4-review@b4>
In-Reply-To: <179685379814.65207.2456386783788588697.b4-review@b4>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:06:10 +0100
X-Gm-Features: Aa3M54qH8NoJNrXEtRaE9wuovBZKc3avK5-3Dqf6rGw3vIj-bFabgGLqsEcF9iE
Message-ID: <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:03 PM Mark Brown <broonie@kernel.org> wrote:
> Please keep the entire comment block C++ so it looks consistent.

Will do, in both drivers.

> > + if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
> > + dev_err(ddata->dev, "VCOM is not calibrated\n");
> > + return -EINVAL;
>
> Should be -ENODATA (see set_machine_constraints()).

I suggest dropping the calibration check altogether in v3. I reviewed
how tps65185, fp9931 and sy7636a handle VCOM enable: none of them
checks, they enable VCOM with the value the chip holds. The MAX17135
datasheet also describes the factory value as an ordinary preset. The
driver would only warn at probe when DVR holds a default value.

VCOM can then be enabled at a value that the core moved into a
devicetree range, which sashiko flagged on v1. That is the same
behaviour as the other three drivers.

Is that acceptable?

If you prefer to keep the check, I will return -ENODATA.

> This suggests that there should be a dependency on GPIOLIB (with an ||
> COMPILE_TEST for coverage).

Will add.

> The regulator API rule is to leave the hardware untouched unless given
> explicit permission to change it by machine constraints, why are we
> deviating here?

I missed that the core already disables unused regulators. I'll fix
that: v3 drops the write and requests the EN and CEN GPIOs with
GPIOD_ASIS.

> I see that we do not have a register cache or otherwise restore most of
> the state (eg, enable).  This will go badly if the device lost power
> over suspend, we'll have software state out of sync with hardware state.

My proposal for v3:

- Add a register cache.
- Suspend sets the SHUTDOWN bit, as now. Resume reads it back. The chip
  resets the bit to 0 at power-up, so a 0 means the chip lost power.
- After a power loss, resume syncs the cache and enables the rails and
  VCOM again through the normal enable path, with the fault check and
  the wait for POK.
- Without a power loss, resume only clears the SHUTDOWN bit.

Does that cover what you have in mind?

Warm regards,

Michiel
