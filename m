Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964852;
	b=jxpjo0b2nA6Q6JQBs9oezJjNncQc/PfSrzPf169SEgGaLICgO6hMAEjV8o60jrpSUdW8
	 2TvsXRVR85bI5nInnHkreC9a/NqEZS7cnL+cp8M2+ben5zi5wXot4rSTl/8D5AyrLZ1Xc
	 SQfxYorjI3NNCRQp4txlD6xY8lnbM+16XQUJ7jmKp7Fu85kaGFjYDI5Cwv0zAx0oX28SS
	 wmud8OYqFwJCHONuoQqWDUFRK1JvrOgQcDUfQa7K1szigOuX6CzOF91QXHNRBg+SW36Xc
	 QRjKEf3F9B+d1qtDh6nXaQH1YYYEkmkvWj2Xoou3Q9ahHxRx4Tnefu7+8B7HgYLTmhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
	b=xxRc/wxLLNga0O2BMTx/+ZhB1/k0QRviIkTSgpsSMTsqu9dSnT3XKe/wihxEyEkmzFr6
	 T5H7g63Edl9Z4cbreVTX1Jh84dJkJVNN3ZLyMnJS7JBd/ZI5ba4OvpYikJzhBDHKDaNSk
	 KrDFFEJk4IVqkzRwurmb6K54ULutIxShTDPG82e19pmO9E0yrnuKlmzITEX80HapdlAcx
	 NO89raW3ggXfyo1RGyvfR8Uu6ACX9AyHAawZ8uvkxFMrV8depPCeYA9gkKxkcA2NLIy+Y
	 6ojGfA+tEvq0Fz8I/R4YHSG60Iwzy8doqBgapko5tq7f4qbwX4Ijo+neEpugI8cs5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFSNof4M;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56FE606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56FE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFSNof4M
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd69954c755so972988a12.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964851; x=1798569651; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
        b=TFSNof4McUgionzt5CtEWNK0OD98Z72Hw8Se+DF2WECjh3puNiQuCYVkLPKCH07N8m
         tYXYNPxXeoy5QUscahr3aQ+Q81oeBwdkXh3nmnaJoEtC2kSQUiwSH6CPbK1EBUGV9WxZ
         8IfHZ4Ogu6Yc0Y94+svvFQMRHJFfWXvs23p0TrZvXdFFNa043C9WRUctteSq/tIjYAP8
         ulnRM/LAh5Sc6r4tszja4pDImpXdWGRVmJEOzCgVFi3k6/mPXu34a91vxYVrXWDGf2E+
         g0tRQxFGKvUjEjQEsBk3MAZtd+tTDSMDqq/rXt30XuVMYnjEGML4T3d6yo1m4ggwPAHN
         66qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964851; x=1798569651;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
        b=ocY8uE3VrT0QTCn1nw8rhtjns4pUT8lJ3efZn57VAFLtnT4VLd35IwBXM2mRwswap3
         pzG7SLMM641fmLOX9x3IjzSJVF0D2UwQ/Ei77BQSjeBNMFv4v2hr+WYWilWE6V57YtRh
         v/Cn5rkO2T1c9L1JlXHJ322Y3LJVnVFwvvwIDZSh/iGGRIsnGH1bJcC3bexGThWHCRqF
         xxf9ypoEAG/fP4q6VOSWywn2mxhxlHMECBX2pjEvb109E0GVwE1Rl8cEFBNWPaH9xa8B
         A4GSZuQdYX9gNXS7nzieltL/h89PYOW6GBda4ICjCyJpXNOKZtdfMM+ifxwuhUQG3DZ5
         sRrg==
X-Gm-Message-State: AB4q+uE/z0XNIRy8ND7ITqrnKzWbHVsAcgM9Yjmoya+tHyVU/6tUTE3z
	y/5N47FMhC99PKOuIVMZregwtpJKx5GaXlpas2luXRPpoLmeTYRUUCBX
X-Gm-Gg: AZFdTZcR3qhZfTe846xQ/LkEpiTtpLSa8rqBK7IuW3xiu7pLbfcPg6rV3l23CU1SBD1
	/D35Z/sS51ryBPd4mVik5i6O1t4uJjBfpnaGXO75dJOsKADtTvfVzfaH2b07E3F8GUtrR45v6qb
	dY/w1HAWfnnT93uwkJa/wIFSLrh1cmkXSQUJHazEYqPp9FvtFvNF7anD9fs0mAk2i600Kjk+r56
	kDQJXKNXdq1CjVYa6c5Zon4SZsfmoSDiOWGeUFGkpo1q2XHsptbXXzCx2jAJ2IRtB9KUk/R/WWc
	a+G2K+mkmPdjaMhJBS3gdUx5O1E9mo0124bUXrV9pS+ZnlJNmuWvECahhOIOMSilSr3xnKgfnwN
	DFuIUsROwnBdr+EH62mJpExa/+pHMOOcH6x3hJW39NrmocwLB/357GfkGwDNh0Gk1H9ce1dDxa3
	QYibOwB8Pxfwm7uhoh0oCjm2T6doOthXv4b2bxuAAe1VcpvNLC+86IYCU3O+L4vNVF/4yTqedjV
	W8tdg7irlCGY0a03tAKj+yJQYyGGF2Dr2r7OQMLPm5VCSlZvNZCs13ieXHb6ghEacgzvwSuEJHk
	vYuVpcVFYi5EHppnGykH6QiWGJDZi9qykDW/F2HoVVPIuiwuFFWOfk+9ucBmM8M=
X-Received: by 2002:a17:90b:524d:b0:3b9:b5cf:2ce0 with SMTP id 98e67ed59e1d1-3bbbb4c6805mr2553240a91.36.1797964850760;
        Tue, 22 Dec 2026 10:40:50 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm18050439a91.7.2026.12.22.10.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:40:50 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Tue, 22 Dec 2026 21:40:40 +0300
Message-ID: <WiwrFokmQWa2Qf9etqY5Bg@gmail.com>
In-Reply-To: <sashiko-outbox-283369@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
 <sashiko-outbox-283369@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartdY8De-C4RV6VyN3pHyOm9A";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartdY8De-C4RV6VyN3pHyOm9A
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Tue, 22 Dec 2026 21:40:40 +0300
Message-ID: <WiwrFokmQWa2Qf9etqY5Bg@gmail.com>
In-Reply-To: <sashiko-outbox-283369@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 00:57:04 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:
> Since the zte,zx297520v3-socsys DT node is a flat syscon node, the power
> domain driver can bind to it directly for now and migrate to MFD without a
> DT ABI change once a second subsystem child driver is added.

I think this would work for me as long as switching to the MFD parent/child 
setup when I introduce the ethernet resets doesn't cause problems. I think the 
MFD and pmdomain changes will have to be properly synchronized, otherwise 
we'll have two drivers fighting over .compatible="zte,zx297520v3-socsys".
--nextPartdY8De-C4RV6VyN3pHyOm9A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqxCgbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoiSFoQAKXzhIzTy89CCzyjjzFC
x404n3hs8B0m/U3Tsfe7n31rve4BQNP2sxe4ZGIz/skHGr1xtRbj4bBWnm/wkLc/
rKadPY1Ov33mDoi6DDnQJFJp330Yp+4AwvqD+fTn9E9n9Ps647ZBAYIQGB4BGZLc
RJYJtV8xupeCh6wgWRntjBG5yhywn7iVrE4Op6tU6x+wALpOsHv2QrpLMW1G39vG
zgEUFzaptsu5RDHjCAzAm8VYIfUySzBIR8FdgCxAy/go74igT9Nd5j5iRSJQpYwH
sYZHIY9AgrEl2Pyin8IV0bo97BTeTb3I01BaDNIdANokmb3VxylLuOXkNlbABxDC
YyC8d/mV3QKAnXC9oNVBL5hmKpns2J4ZWm6vKJsl66QUfw6WSrOyWtWN+hG0QzYW
mZG0sE8TYQpRBmVmjE93Odr05x1p0oSRKGNKDmW1pohlBHydL+SYELL++ign5Uh2
J137rx4YARBOCwkBIFmap3U820ElHq/YpwB0Scdsj3sPkktDKTIJUM1A6+Yr0ZcW
3PRdbDSCSehhRp8AhZuAAuxv7mtkHG0xfzAkUDMyvJXLQQThfsNbR3Es9mYD7PN1
eXkT2bzLAvaZ0xK8lXD4pNPmPxwzqi9947DqY/Vfiigs/a8Ci6WlKSYa9kX1DQj7
GpaaM9uk7A5p8718068X+YvU
=U2lJ
-----END PGP SIGNATURE-----

--nextPartdY8De-C4RV6VyN3pHyOm9A--



