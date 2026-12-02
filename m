Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254100;
	b=OBilFhHiQt6ZBzDrJZsefrpExVzFoUTgKsEh2fIpPQdLyR4dOvo0JHOXWUCG37rwCwpG
	 1wmHNiklZkWZONKeiwUV1n5mPmtU2gzw65RGn7bTNLpsG0rAt5nodsqLSqmRdU0PPwVte
	 13KsjxMfk/U2t72AJiD3xnvUhOxQE1atuirzAsQYY++MYwx4rhOVKAU+cyekLsXo3TYnT
	 OK76KNSgMd/OZDuWPPLXcndot0qI2aGFHGAU+TG9ScCSI/Zql5NTrimKuQxEQR2F7HS09
	 TdfGPxWCwpB7FiVnYA/qHo22UbdXQnPvmfJDbdbsBB+DAqaxt6XWsyRNrPDLZ0lRVRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
	b=ursMpTGRk3SCp6MwTbCPHkGbnEy7rbyKDbQ2OZTmTaTFwMco+0IsLd7WL3vUJh6dAh3F
	 EcHwCu6Y2y3RwE/CDksBbIUktuafK2ju6cNvB6n+2Ovm08Ed+yBBV16tJUQoM5kFLLEa6
	 m4i7zhkc7I5OeG5syB5N4g3MsO8ygQrrgwtl1Ar5O1vlkrTORfBqQ4U1+Ex8+mEc9Yi2y
	 BDxy705Yw5COF5kw2KBWEj+TQyD8VBDA0JMBw1l2Bqf5ZNjbEjbUoE4ptZLhO8/8wcIVQ
	 eZXV6vTkir2+5f4P7THH4DIb8GwGMuMjHz60PlIW+xAVwyaXk/58x66hphX4K2LEYTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iMUVuXWO;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC352606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC352606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iMUVuXWO
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde827b7b95so5030352a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796254099; x=1796858899; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
        b=iMUVuXWOkkqDNXLeFybAtM0Q93Yu6QPXgmDOOTRbWsO5NjmlALg1yj7EKDIGdhq8mz
         dN0aA+9RiWvxHuyCXwIDtoe4CviTtkoSoqRBgSky/hXmwMfIAtApelOGsMsj2GRutbPH
         47DQkITg6mZMnsHdtHY32xVHBZx9ZRV/xznZhEPGePsf2WHbGIoXxcvgt1an5OPdMfte
         NMtzYRPbiN8GP1XmeQ2/9eGzUtTvwOo1FhT1FRAkrAl7FukApLWLfLHMU5Is2V4I4aFF
         YNUpm5V19rJALA15XDdBnmBQ6JfnIyn6yR0096+/gBs3/46nFzQ5V2ECkz0fCOgo/Apq
         +Yvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254099; x=1796858899;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
        b=l5wyAnOVnHZRr2b/SiN6De8A7x5pIaL0MUrfq/ONcOEeXUPc1Ey3bh0rIfdvl7zp82
         HJgt4hmBxxTF5tHCwn+3PJmgvlKNSNkYYKn0kUlVoUlBY6AEq4s5uKma0gICFWWcSkgI
         UD56PLzpCzU6r5R/goVN0h54TI8rvPomeWHDusIzS1A8kZEK0ww7S3oOJBkNKkNjElN4
         Iu//I0Z39aGQgjGWpfCzz2lZTTvQTjhqQ3Lk7pM8PMnXhBf8V4p78yQgUsyIaxk8JIJ9
         bDUd6txMhoWd7XfoWNbybaZXYI0rvfyM4Sh9YC9t/YitSJXp3lfDyGJAbbdbEKbIdREm
         B+zA==
X-Forwarded-Encrypted: i=1; AL+hErEICZq7PARbX/a7qTR2OQAPqAiVvUE1SZJIL75VMrBPxQG1h3S65sW4uzJwsXeWQUVGGJn4muPp1z9u@vger.kernel.org
X-Gm-Message-State: APuU4Z+Vj8uEkACOLxbmmgtCbRkYa8n+03pp26rCB6TR0RF9Cvhowpk4
	wT5T9YDy8d03fVdK7ucMZMtXbbz4cSMciuFAOSZm5iXMDbYMIY1xhVqdZ21yOTZo7+M=
X-Gm-Gg: AZFdTZf2NRwCWF0GTnOTiz+fu9QJ1zU8d6SvWhMf/SHetfACe6JCtOlHO3qWGzvxuCz
	V6YqK4FRd6Lki+H7oLOgbwvd/phfSt4HXP3zZAwBQJesFS4BJbVXSK8CnAZPmSyw9d5y1BdOyx/
	k4LA1l5JyvlPZcWTBT3vQxs7UT0J+TZ2ILG83CU+HdfUOIXH+iFPRdEyegwhH+JNEI1hwdtyChy
	R5n+cSjjZnCTCH6TcgUtSdeKYz+CJvqyCjZLFb6dxyrcrkWLX5TzuVl66ADaaznCjEoPEwCeOYk
	6SswEoTuqnR9RpY9zo3IVxanOTNKm9SjzSaaGy1Osqjv4/cBWVExIp6f/ncfq8B9p3wBF3ZIZZk
	BDnrj18mcDY1vL/Db4qhvhMoXL3cDtMUv87lGiWFjS4WTKsQAFbU2eunS/zmzsR7x2SjRsnCsFU
	0SD7wMBcnRp+z/YosKQCP9U1dZIfr1Keluwl+wCnNZipxh79kA0uCtIXeu1+sUc4pxGtfv/Pqvr
	zu38ooD2X9P4Tj4BAHUanIepkcUalqynyLmWRavqD0KjIMlkAfGCjpwciIyauRx96ZlA+6Xj3tX
	l6Al8Rj9qtsFz7EO2XhE1j3e8g==
X-Received: by 2002:a17:90b:3912:b0:3aa:6b5d:9fe4 with SMTP id 98e67ed59e1d1-3b41c8e171emr40851814a91.12.1796254098895;
        Wed, 02 Dec 2026 15:28:18 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c784eab9sm1298145a91.7.2026.12.02.15.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:28:17 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, Tony Lindgren
 <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andreas Kemnade
 <andreas@kemnade.info>
Subject: Re: [PATCH v2 2/3] ARM: dts: ti/omap: describe omap3 i2c via ti-sysc
In-Reply-To: <20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
 <20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
Date: Wed, 02 Dec 2026 15:28:17 -0800
Message-ID: <7hbj73ntym.fsf@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andreas Kemnade <andreas@kemnade.info> writes:

> ti,hwmods is deprecated, and the power management there is working a bit
> different than the one in the ti-sysc way. So if something is changed
> with pm incfluence, it has to be tested on both. To reduce that maintenance
> work, convert to ti-sysc. Also fixes an actual crash with OMAP3 and
> suspend.  That was caused by a commit enabling i2c access in later phases
> of suspend until the noirq phase. But that causes some state expectation
> mismatch between omap_device.c code and the i2c code leading to the
> following:
>
> Unhandled fault: external abort on non-linefetch (0x1028) at 0xfa060004
> [...]
> PC is at omap_i2c_runtime_suspend+0x1c/0xd8
> [...]
> Call trace:
> omap_i2c_runtime_suspend from _od_suspend_noirq+0x44/0xe0
> _od_suspend_noirq from dpm_run_callback+0x4c/0x1f0
> dpm_run_callback from device_suspend_noirq+0x208/0x594
> device_suspend_noirq from dpm_suspend_noirq+0x1c8/0x3a4
> dpm_suspend_noirq from suspend_devices_and_enter+0x10c/0x840
> suspend_devices_and_enter from pm_suspend+0x25c/0x3fc
> pm_suspend from state_store+0x114/0x130
>
> Fixes: 7da7fd7e66ac9 ("i2c: omap: wakeup the controller during suspend() callback")
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>

I've queued this for v7.6 (after the driver change is merged), but I've
dropped the Fixes: tag locally.  If I keep fixes, it might get
auto-backported to stable, but the driver is not tagged so would not get
backported.

Kevin
