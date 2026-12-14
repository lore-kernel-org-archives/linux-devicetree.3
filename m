Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259279;
	b=d1YKpKb82MCUvo4UsaIxCvvOSLNR/98FYp8c04NdD2ZPPvMutrKMDeTI9vwcaY52zrf9
	 xXNUaxV4bBgHHzDPUQInifSJSglX4rp2g2o3Hap5PdhHqSLKdEVGVGXGfHtJx784kIjam
	 vdknA+hIg+bOoJ5wv7t6/Qrk5bVPJpce8iEPBQ5Kixc/hSkdBETtN4ISGLiW6wssdLhNq
	 PkG4Rw//52MKrPRe0D9lbv7/OsioBlvnwOlbylg4wUepRlG+t28wsj0/FgVH+RC+itfuf
	 Z6ItpMHtreZBbkilUTlTyXpaHcZ+qjpbkca6rbNEVz2Y1k6iAyixa43veX27/NAS9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=M0cvfkkrn3bmpf4mHYuOk+whuD4w04eKq1S8+kkdMfs=;
	b=3pyeRxJpIvOj5wRdDJou4vmFp9PXQ6Kgwfd8KIS2GsiAnpGxqAHeI9DGOJdCgapopASR
	 BTui21VgwIyf+mUtTrvFiNvJKypt415Ti2z3NQRPaYOJnsZdBTNAxbgXoUqa2do13vVBu
	 l58YV+Th6KGYYuj606lM1jc6s21OfBq3ElzB4IVdJgWefMHEfGHu/cyejn33K2whwcXbb
	 4HrDgIrDqbn7YSQjvrWpteGhTInZySKrfpoUxVvDrXwC7l6wLbrPAqgPzJqOpZluAdPY2
	 cX9fE2Gy/SGIIweuiuxQavjhijKZL++Gtep/ALB0y+jgcOaYrwKNdJuQGUYFJR1M+DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QLRoKuv5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E52606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E52606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QLRoKuv5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2665087f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259276; x=1797864076; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M0cvfkkrn3bmpf4mHYuOk+whuD4w04eKq1S8+kkdMfs=;
        b=QLRoKuv56vcofbVwwkoS6XVv1xK5il5QemtnY/9/9qBhBvtlxLm6Rmn+p4xTQeP2/0
         K/xQrDFtfdu2SttRRSLfVpjaqdEjl0T0u2GcrMjPF4/UkJuS5vhuiXtZJJXf5hxSvSbZ
         gCVWuk0S21qRlrFdpJLCOGVkyjOeVeLcBBhLp/6njoofxJh+UMAanqbfQp7sFfg/Dfwu
         lWPn+ZIRKGTPpawcZPEePaZpS2qDG5MoOqJmDgOjmY1fAxlEjaOFya4DhFnf7s+dVcqq
         8ps0j4Lg03k6ZqNJwesaW1BhsuV4V8+8ZRZlIIut0USuumWJnsU42tCFnGmFPcHtbmzq
         wt+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259276; x=1797864076;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M0cvfkkrn3bmpf4mHYuOk+whuD4w04eKq1S8+kkdMfs=;
        b=Nq/smtvh2zJn9BHrt4MtbKePpLbGQap/bJvJUHTb17ByOOVkswk3blGJfC1agTKvtr
         DuFyrj27LsCZ3TW0MGzyJw+WSmc4Jbc4fIFqMfYG8P9vhKKnjj0JBj79N+FmYpO7RFIw
         Nw/kkmmQqVLy2Gkm7IwmvlfDT6ANzY9uEBZcX0VgLanCe2IUeFHrzw8Gw1U7JmuIXZJA
         kK0TOGp9X965RMVyPKmDXc54G1Z1q+1dR9nlk+UL6CzHqwZQxEpdK0CAvnnPZDrZ/eps
         2S7COR0vt2hzXQRAjxJXtwHI0hKlyrPePW8w4X0Z/q0RePb5v7o25vH1CcDbcHxLRTl0
         M/2w==
X-Forwarded-Encrypted: i=1; AL+hErG1HWt/jVfkOiDK5aFhYhnI0ZiKl0I9xoYBgnoWr1mjJ/vMRK2tRPeLFPcE4R9XW8dv0WzuKdOstLc9@vger.kernel.org
X-Gm-Message-State: AB4q+uHo8OhY53q+tHMyLjfJ+YtjaJtDW6AJmlVG97BYH3rwVGSIFLIn
	j9U1ezB4/wFZ/S0fnRf7g5ipkTDUSgPITzcUutOcoDjL6TYOyrLnGSdbMsEJfNdzIS4=
X-Gm-Gg: AZFdTZdR7yKF4u9MdhP4Z70GRIBg25oCvgy8/N7DBALKFvY1h1aEJ9PbJBFC+6kmMtc
	6YThF7azgpxn6kCZvURdxbjbd/qJCBmUHCrB4wgqA4FAE2HdjchgXqpFUtNaReOS9PMn7TBt0Tl
	tghrPsOj8+cCNx+vC2posC5y4pKMAQOtBfwaK5QJXZmBvVxTXkL8XBH04FiexdPwZXrQTYZDMpH
	igkXX/Yqmp9CqOtG2K/dAT2nnGd28vNehOQ2ajToxipYfcCew1KJvETwiqbzb6MW3/Nh9tdRx9S
	3D3TD1XAagKucfR0DqWvANhzDXFtX92ycKSq9iXPMvzC1sD5fYL9RqULySdREzo1fWvpnh4l2+J
	9WxBm3sdB9j+e+v9XSjOI9F5mRRQTwRRe52FuV4tPDL1bFFsiuW3qKKHCZ0OZ+fJk7Ks8z3swvt
	xiBWTgCwwp9SzvVzClctv5W4azAha8a8LWTgL18RJQ23S6/BD/O3cVdXLh+Ag+ZcLpciO7wfk4c
	XgRA/bbpr4HqZTe+5aYnATqAgcogJpAqLylmFb+9rFPCvQTo4ooUtptG+T6FEE5YvLunR/ANdWD
	RYefK2RE/z0/yAEb3fyToU7a974xU8wx4JWAQLGvshFcjMTW6dUpOw9mqvaY6LY4DMNrgsNW8ts
	d08fNwK1zbr91ntG3LfYWZ1Y/LIoUILcAHWJLJJKVOf9GyoaBV9O7RLnizJk=
X-Received: by 2002:a05:6000:4207:b0:4e5:3ff8:83fd with SMTP id ffacd0b85a97d-4e55a21269amr10629255f8f.28.1797259276265;
        Mon, 14 Dec 2026 06:41:16 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:15 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Subject: [PATCH 00/10] LM5066Hx hotswap controller support
Date: Mon, 14 Dec 2026 15:40:55 +0100
Message-Id: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPf/H2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNT3ZxcUwMzswzd4tKCgvyiEl3ztMSUREsDyyRDM0MloK6CotS0zAq
 widGxtbUAkiCZT2EAAAA=
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=3236;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=N80/AsuZpOK0IFSgw/N+gzgw0H18OOuW3xPWxHRy7/Q=;
 b=kcpjslJCaevjcIt/vJTR73MpyCIMoXHxyfhWNSO1QK2GnvvSghh+PpJZ/9juHH+fWUJwVP+6l
 OipHEloS9+0DXYlsqCJhkRtniJEvZYOQva9xECPT2AhiRWrbJzOu4zt
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

This series extends the lm25066 hwmon/PMBus driver with support for the TI
LM5066H1 and LM5066H2 hot-swap controllers, and fixes two telemetry scaling
bugs found in the existing driver along the way.

Patches 1 and 2 fix the current limit coefficient selection. DEVICE_SETUP
bit 4 (current limit setting) is only in effect when bit 2 (current limit
configuration) puts the register in charge of the current limit; otherwise
the CL pin selects it and bit 4 is a don't care. The driver picks the
current and power coefficients from bit 4 unconditionally, which scales
current and power by roughly a factor of two on boards that leave the
current limit to the CL pin with bit 4 left set.

Patch 3 fixes the VAUX to VIN rescaling of the vmon channel. The hard coded
LSB ratios use a VIN LSB of 2.18 mV and 4.53 mV for the LM5064, LM5066 and
LM5066i, where the datasheets say 21.7 mV, so in2_input reports about ten
times the actual voltage on those chips. The conversion is replaced by one
derived from the VAUX and VIN coefficients, which also takes the offset
coefficients into account.

Patch 4 adds PMBUS_VIRT_READ_VMON_AVG to the PMBus core, so a chip driver
can export the average of an auxiliary voltage input.

Patches 5 to 10 add the LM5066H1 and LM5066H2. Both are the same die from a
PMBus point of view and share a chip id. Compared to the LM5066 they add
output current and output power measurements, minimum, peak and average
registers for most channels, an auxiliary voltage average, eight current
limit thresholds instead of two, and a selectable current sense ADC full
scale range. The last two select the conversion coefficients and are
described by two new device tree properties. The manufacturer specific
status, configuration and action commands that have no hwmon equivalent are
exported through debugfs, including the black box fault recorder.

Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
Julien Panis (TI) (10):
      dt-bindings: hwmon: ti,lm25066: Describe the CL pin fallback
      hwmon: (pmbus/lm25066) Do not scale telemetry with a don't care bit
      hwmon: (pmbus/lm25066) Fix VAUX to VIN telemetry conversion
      hwmon: (pmbus) Add virtual register for the VMON average value
      dt-bindings: hwmon: ti,lm25066: Add LM5066H1 and LM5066H2
      hwmon: (pmbus/lm25066) Move chip specific setup out of probe
      hwmon: (pmbus/lm25066) Add support for LM5066H1 and LM5066H2
      hwmon: (pmbus/lm25066) Export LM5066Hx status registers to debugfs
      hwmon: (pmbus/lm25066) Export LM5066Hx config and actions to debugfs
      docs: hwmon: lm25066: Document the LM5066H1 and LM5066H2

 .../bindings/hwmon/pmbus/ti,lm25066.yaml           |  62 ++
 Documentation/hwmon/lm25066.rst                    | 103 ++-
 drivers/hwmon/pmbus/lm25066.c                      | 928 +++++++++++++++++++--
 drivers/hwmon/pmbus/pmbus.h                        |   1 +
 drivers/hwmon/pmbus/pmbus_core.c                   |   5 +
 5 files changed, 1017 insertions(+), 82 deletions(-)
---
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
change-id: 20261125-lm5066h-support-7fada909b161

Best regards,
-- 
Julien Panis (TI) <jpanis@baylibre.com>

