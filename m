Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575464;
	b=JmKFTR8A6QQu/e4Rv8QW4LtyICLXZCmkl2Xp2cVYsxxJRglCNe/4Uu7ExIaXgWtkQ6Ji
	 NfgmMuiQ/aULNcP9Pmlwq7CMemgQ2P8h21sMuWuRUnGxQbvVX4WhusBfBG4EC69xhUgSm
	 vk/WxpXVfID8kdn/3J9nUbuxzNntAYCmXJvH8qYRfvoRWOMFwGRw9W5LgvWODEukvQjSb
	 6fvih4pljyoO0HsqRyHRvTGgRaR7hnELzoFyBqtIfwDjfNdv2VQ9h4WDL+36ESmhtEx4T
	 eFggY0qL8gwItXRWHgvFSYSTjkQ8yylealStert2FrBjsmeu/0S3OnMYVa5Isa6u1wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
	b=nLAn1ohA2/n/rXE8E79YJ8wDd3gMXyEsTK5sAlPtL/cmBpeIsV6J1x+6doZGNhQ9m8Cd
	 u3J5NgIYoTh36b5i1R+5jH1nOgd/a2OAAttCGzES8uAWJpylQc6h7zQUMYWc083MQQrHT
	 4aEbUxO45zq8GuPbnCRTYvdeUNHvGpqFpbwWdaiHx/xRGTrmaJ/KlfcBomoqzy/x9/gfT
	 6tgC0OIy42jTHJ6rMJjqltM4NQXL3HkctmTqBd+jYgP9MxdAsQsXbOeNfXYx/Ube8awbv
	 zAVGjEEyfzDfIKCOSJi/xxFaeyk1YS5/FDlRPOzCyQ2ZHFQVS20x1WdEgrtvTY5LHyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQzrgVU;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FA5606A684
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FA5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQzrgVU
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5276c2a802so157549766b.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575462; x=1797180262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
        b=kNQzrgVUstBGR4mxRst8ju6SFoQT2XEDHomux1O31jEbkV6PdpcVLQLSpBzCPLo9bG
         UAimHHtCtbbUUGBE+O4eAubHDghJh3KtJAgRrkqlztdvtU0mJkD9ZqUsn6TGqru/uGhO
         U4Y6KoGSNbgBKm5nPXS4d+riCxIfpCUkrM3XctprmgBganJX/sJMuwiDWrwXgTV8g6km
         s9EYI30F3R98nzgiHiAKdtdG2uRtrqf9b/6thmd2sZrdO98n/etAAnE+wQURh1vlmrq1
         UtUbQWb96TBT9knoQv8B/cLfPpfBwmGE9mDQgVNfW5HrnPf1KcsMh1l9cxuSY9/94+ji
         xaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575462; x=1797180262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
        b=vrgav6QIYw/klmU8Q2rwn0QR6E3WKfIXf5xT7hoxLHtGv9j1ftcUVKds3j6FMtj1pJ
         6xrLwuQD+kXIw43aD2VMp8hDfU7omMwiKTCzbBIyAPkCGviFFmPOq03HKmrtPAjKJnKt
         wHHOSwXVu8tKvpzxvHlwrKc1INebqw83mr4WHDh7QhwVcz6LFX3FAqMBn6ShdwAmEqVL
         N6AYk6Hf68W34YHNWbPn8K50sbVFgduoZ+0fY0xQnoqRyGgEvPozp81RiY7mAkVtUhDU
         MYWfgq9Iet94dBJGa5M3ARlrRaMZE4PvwhCBbN09tcuXt+MAWXqbQaaK6emQDqMkc2uS
         6zcg==
X-Forwarded-Encrypted: i=1; AL+hErH2CbHEXrIldCayp3OnlUt/yHH4jFzTWy78+0xveCZb/0gVSYS6Va2QChYLMe7Pm84DnJ229n9HjX/W@vger.kernel.org
X-Gm-Message-State: APuU4Z/a0M8nFXWXCvnjPWBWZ5BH47vjRkfgPsapwgFNHaAuGSsHO3af
	omtEarfNx7a/fZhcz7dMn3UjwW6cR43JAwAe9WPU/PcjFfq3qRNgV3ej
X-Gm-Gg: AZFdTZfiWsDgP3w1bcrYft9/hqSl7tIMS19O61p08DZnR2YpBrxXXCYtRPc9oo/epjx
	4k9wX9AlDsYE/qGhjGHdw66vhc6ZdQaD0j81bhS/91YnRkFgf+u5wRF0Hi0boq1Q5AYh4etOu7y
	fqrWQXaig2M4WkwA0m8wCMaSSNKPNUXMITmPNLF3W3ORiTTPOOvGPbvyF0RhVpVjQ/LfigO2k75
	5MKpDAdeJ/Erv7F37SP8t9yDzSo06tTgdJryvyFpRNFFzQIuEVShfvFntQIedy2GiaHvWPjoO1k
	tk+ua9MfIaNTKWUymWHN2zyt+CMym6hiBMzeyscs+dG99WqGvGwl8NVr99PgM5DdRwaCjLcWjQW
	bIL+ttmvgR48EkH6Qyz+IrbHld55xfmgrpoo7rvOVxtwaby67DhEbXqLVvWzJkRFq/JwuKoI8Or
	2L0Q3hCqBpc+UJw+UnyvrCm3yZ5vsjP+w+F/9JIbJX/PD+fUhk2wsFYNcPBtgRx1cSi+jJFBhGs
	82fS3suPWht+FUFdN8opcOLj6d6zKWea3y/zmTxQTvqOyCBC58Fb4rKMHHz/iTDa89Wt+cNOexe
	elaPHa685jUPkSMjDZQGS8g1exIl4mr29kltXvssiL9HUg4=
X-Received: by 2002:a17:907:60c9:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c5261a3985fmr488732366b.3.1796575462229;
        Sun, 06 Dec 2026 08:44:22 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm348230866b.42.2026.12.06.08.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy XCover5)
Date: Sun,  6 Dec 2026 19:44:19 +0300
Message-ID: <20261206164418.1881017-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axPwm2b85mMpF6CD@ashevche-desk.local>
References: <axPwm2b85mMpF6CD@ashevche-desk.local>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 05, 2026 at 01:08:11PM +0200, Andy Shevchenko wrote:
> > Andy asked on v1 why this is a brand new driver: mainline has no driver
> > for this chip or its register map. The two Imagis drivers in the tree,
> > drivers/input/touchscreen/imagis.c (IST30xx touchscreen controllers)
> > and drivers/input/misc/isa1200.c (a haptic driver), are for unrelated
> > devices, and the SAR drivers in drivers/iio/proximity are for chips
> > from other vendors (Semtech, Awinic, TYHX).
>
> Right, but sometimes different vendors doesn't mean completely different IPs.
> Have you checked for similarities? (I think it's implied by "mainline has no
> driver for this chip or its register map".)

Yes, I compared the register map and the programming model against the
existing IIO SAR/proximity drivers before writing a new one, not just the
names:

  - Semtech sx9310/sx9324/sx9360/sx9500 (sx_common core): status in
    STAT0/STAT1 with CONVDONE/FAR/CLOSE as an IRQ mask (BIT(3)/BIT(5)/
    BIT(6)), phase- and PROX_CTRL-based configuration, no protect or
    soft-reset handshake.
  - Awinic aw96103: 16-bit register addresses (IRQSRC 0xF080, RESET
    0xFF0C, CHIPID 0xFF10 reading 0xa961), configured from a firmware
    blob.
  - TYHX hx9023s: CHIP_ID 0x1D, PROX_STATUS 0x6B, also firmware-driven.

The ISG5320A matches none of them. It is an 8-bit register map with a
single IRQSTS byte (CLOSE/FAR in BIT(4)), a protect-unlock handshake
(write 0xDE to 0xCD) and soft reset (0xDE to 0xFD), and a two-stage
coarse/fine (CFCAL via SCANCTRL1) then baseline (BFCAL via SCANCTRL2)
calibration; a sample is a 16-bit CDC value and its 16-bit baseline. None
of that register-level behaviour is shared with the Semtech, Awinic or
TYHX parts. The only thing in common is the generic "capacitive SAR with
a CLOSE/FAR interrupt" model, which is already abstracted by the IIO
proximity channel and threshold-event ABI this driver plugs into.

So there is no register-level IP to reuse, which is why this is a separate
driver rather than an extension of an existing one. I'll add a short
version of this to the cover letter in the next revision.

Thanks,
Adil
