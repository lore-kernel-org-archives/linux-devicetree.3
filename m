Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686910;
	b=OXXoKcaUSotTpjS3qnORuYNTkrVALoYgylYIcE/tXjVxiIu7wd3wl+ILnQ+Z6Wm/lfod
	 XlWrdGZznn6g5e2h8PCmMoGvDAPpLevueHfKO5k45iuPFV/KjzreTbFfGwdP1oHBOtHko
	 ASbQKMAbEsCJCOQ1NcY4LrHGRcF9FuGz81vxjnMfrHMceS/uhtxzXiIYMrGnLqFPS0R7S
	 ysE/WFFaY4r+tT3hZztfStnLsF8SXghbkoRW8G5lcN8Xbizi5/r/PYsDISSQs9FZvAI0C
	 jEzTgHpXhSqm7GN97++7K0qSM6o8TCSQrAdhTXxADJm93LFQqfz7jnh2l64QWa1a7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
	b=QI5/p1lVn/Sg8LgKYCSdLk1i8Fw50COKfUEPy4bq8V7hoA5jduI3Ke0M6csSrHRhui3f
	 fku3ulNz/94E1t7d0mns5EEQY0oYnvIEZBIdotHUUY4drgl/ctt/aDCL3p44IkfVlAWMN
	 Wfphr6BAiUp5xBu6BboTntoWnahWN27ksdSaZ4nI3y9V46Fh8k70+9Qixd9cTjAw8T05/
	 jV/hMcPVaUlkwcj+0Dxj9J2xbe239Y6Wyn4ehYvgdbKm50SYvAoPSeaVyLBcVmyHpdw8L
	 ibla0x4Brr61ufWTmwlWd+uFTR15/vYCbZvCHc7Ep82xwsivMj+dMq51zC9UI4/44PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIHTw5gf;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2066B606A686
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2066B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIHTw5gf
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2e8c8eadaso1256144b3a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686909; x=1799291709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
        b=sIHTw5gfeBN4iL92xjFpaIzLAdF0JeumFSF3RZUH+5nZPLSmvRFjTv5d+9vKqM5Bz9
         DsmoC2p+KLUClh7uk24iSvGRMP+2Mj9Z+oyX4Y0tIlbrJqf3UeX0xmZ8imOarZuY3S0g
         Jo77D2hiqDQwSDtiMtOjfJ0nPBL1W7hFaW9lOPS82jiPd2bGy5vqEs8L256MnTYWf1Et
         cX74jDa9asfoZIe90V/+Mm6HMwGqpIRZVWlkjG2qJ/vs14hP0jqRaUV0AD4/xMdE4ZvN
         ca/KIkkXAkGbgXeFuQfXQ0m34Jem5NdFLPPTeluR+m6Wzwsm5ZO2Nv06V3JcdJbpftBn
         /tWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686909; x=1799291709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
        b=OHi67f1ucDH6lUu6zvcmRBcNyVeJDl4gxmbRSSaB5mP4pCsecTV6i2ZcOacujzNTAg
         r97Fod9w3NL8C3HRUY7Tb+rLS2f8v8kvW71vWAsJlPflvNJlCNnKRkpOamUvV1/JUEwK
         UpnvbPeut+mBiRuZXQxfsty9Jxy5VJjBhlc/H7AGRqH66wuFV5ifkvlYYM4c78/cyxQd
         Y059TNF5sh4y0H+zH1mkXIdfs/P92eDJspZjxrkZ36tgAQGpGKGprs7d8HYdrchPkMmM
         2DDZu1OCxby1rYT67zYuGsE8UFcUJos+l/6qVrAyugaCFc5XKk5EJ/zshKLRZNh3O6Yq
         6Rrw==
X-Forwarded-Encrypted: i=1; AL+hErFN7i2Ad+SlhP1bJL4Q4t/U+tW4EP5fHTVHPF23NaaSo29Dx3dmxsNWM5A4URH+tHZwCzS6tMXegVQC@vger.kernel.org
X-Gm-Message-State: AB4q+uFLDs1BZk4h28v+39lwBw+9ypGYl/kQwVsxoQl2t2wY86dMCuT3
	cdLKmzlabaYUS3HMpcbeNqL//wRqtA6aF1vFAlneYSMmrdEnA1UANyZI
X-Gm-Gg: AZFdTZeBNHkI35S5zH/XZgA+vPIDUXJrVfhw/y1FaX6EFDcL0XtyG0s3PXwr3QXPX5T
	XWh43F3tZ9iuRHkuhLcRzepqJrerRPx95ay9qz8SEGhY++KXTGycVV68vu4xRkE0dxrYcf+3d6E
	vcfgGmBMSAx4yFf6ZiQEJAT3wi2XAcLwUjvcRxzpv/ZK2tz6xWcZeulBw++zAhyaLMH2vxpMO8C
	m6aMmuQk+7kpCIyo0BKUCYKiR3MkA5rzNyRHbTmGfzBo4WCUh3cY02ri7cSuZPvT+JHH64S2UmD
	pK+Sy2mDdh30tcRb1i7+9L6MMrZXFCdixHzBEXL6HOWSyhGEb6aaKy885NhT1cULIx12IG7AlSh
	I2EH0Kdq9nlw/E7T8TXSNCHzuElM5RduXX+o2d3qShyq0K1WSEEF0xHuvmZAS/FjitbVC0XBUwj
	lAQafS9LviT+1AT9VLRYX27oRnYC2kCry7K9E7ZryIj9ToCvsiBuYDVeeWkgXI0qwfDo2RMbWdG
	Wj2oL2lfd+VP2F5IrFWsoZdjelOl6CBF3wE1moe1cIiTApDFCyuzBwv9SJ/3OmNEsnQj4A7Sdxl
	o4T8RIDGw8kKnlV7Rx+AIKzkayBHbCGkjmfxDI53/W/Yuh2gmgcribAtfNIN3EDJZwdNE2h45Dr
	HZWKTb9YuxgJ2mXaYd4BadJyu6+SBlKPVrqJ3f++vqdCtGGWvhPA5GHQnmUmUBcMpzuV3RnuLaJ
	E=
X-Received: by 2002:aa7:9063:0:b0:8e1:a567:6aae with SMTP id d2e1a72fcca58-8f274c0ebbfmr22947025b3a.8.1798686909466;
        Wed, 30 Dec 2026 19:15:09 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:09 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for the Galaxy Tab 2 ALS
Date: Thu, 31 Dec 2026 12:14:53 +0900
Message-ID: <20261231031457.56-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

The Galaxy Tab 2 7.0 and 10.1 connect GP2AP002 ALSOUT to TWL6032
input 4 through a 24 ohm shunt. The channel selected by the current
DT exposes only raw temperature codes. The shunt needs either a
processed value or a raw value with scale or offset information.
rescale_configure_channel() therefore returns -EINVAL.

I would appreciate feedback on how to represent the dual use of
input 4. This RFC appends logical selector 15 for calibrated voltage
while keeping selector 4 and in_temp4_raw intact. Both select the
same physical input. Is this preferable to describing the pin mode
in the firmware?

Patch 1 documents the selector, patch 2 adds it to the ADC driver
and patch 3 switches the two tablets. Please take the driver before
the DTS change. Old firmware retains the original raw-only route.
An old driver cannot resolve the new selector.

I have no tablet for hardware testing. I traced the firmware and
driver paths with Coevon. In a separate QEMU test on x86_64 and
i386 I used the actual ADC conversion, rescale and lux routines,
with simulated register reads, trim data and completion. The new
route converted code 2048 to 624 mV, 26 mA and 398 lux. The old
raw reading remained 2048. These are software test values.

Both board trees compiled. The binding passed dt-doc-validate and
the two DTBs passed the targeted dt-validate check. Codex assisted
with the changes, harness, test runs and patch descriptions.

Carson White (3):
  dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
  iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
  ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT

base-commit: a999f037d999464714494a93d3c784a0b8014c43
