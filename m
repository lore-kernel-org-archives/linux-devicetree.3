Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419798;
	b=EKYpjJS4RuAHL5TIf7vLKWua8ech+N1PSfnL2lStZ8PqLqWVb/14sn3ZtztwS61nStEK
	 Q5OW7NkSs0ZDSpriKPvAeGcO9PI6ckMe6YzGRaBSmZgxvo3zEXSrv2+jrslglOBgWtY8G
	 KyYEvwBIxu/uQTb6VpuRW7feZ6d3vUp6LDA4KfMhJwWH6y1LrWrmJZAcMY/K5aGGqr4EB
	 U5iQA61BO1z2wEF2W6r4ERKHItdNaGeA40WBzNPBAoScbfsWNsWbN3JVax8aKm6w8lTLT
	 bEycNcK5xTXrDRI3V37Z60vHzxofuPpOGR9zq+3CckhjjFiJztwZ/tBxgPNhuN4Kv9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
	b=bXiXcd09xV5Tgx2XY4qsKUklZ6bBTzfeSZMU6aScMv1+i+bf+qk1KKxnGAiW2E60zd6H
	 C2+QSiY1GjQRtSTgOLcItgpCaiskWcGhNTnwCxq1fUXMBGQSulwRce/6nPoa5xTWRjAC9
	 7wnCPUqeQ2lW7wQ2okae2oAo0dESNysV0796RY+QHZ3GVluGeQkEyxLzErF0BrZQg5RjW
	 asIFCf/rEUwjdrON92DBw8fQ+4OwR3UP0NDUB8EOAjfeQwm7LqCF94ythN+6EggXGoWUq
	 JmNDmjH4PMhH6xswouzVCZZqgBSNXjXEn0WpA7vYXXeCwifOxaiK6nkLEZ+s/7Yx17Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="jmXFHJ/1";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B4A606A690
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B4A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jmXFHJ/1
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c527383d51eso304375866b.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419796; x=1798024596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=jmXFHJ/1YHmygjOOE8+GHSUCvEy6+YYDAuCen6a/J8mpY/mPJfEAvEP1BnxgqeOYcL
         kw3RSoTh37pGe9VXObm8/e7hFG3OEPVeVuY9deGuvZUzR2+JOr1+7ZR1jIr+t8fq3S0+
         4WRApnAMRCVoXNH9TVKhUb9Pew99RRSKplcF59NVHuS1FKz4r/+XDTvoOM+JC8RsrRfz
         Y7leMKBsAFEfeUnMJKKmvJvpsmvn+cwZL65k+WwMaPAgJoVHfL4tq22quQ3U8g9Q3pyI
         wun/+8GDX42W+8piR/UFdbizOItj/NAcOYeFYwtXWUnHrDMeDrA+TmCm384W7GVMWddk
         wlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419796; x=1798024596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=0aqAxLezMhzNK2ZCf0f9dx88ARpb5jLUDN6jIXALx/cDT/yGBKywOEs9Lq6ZoPOpyG
         dRBNrQmvsuA2cWu7liEpQkUebmRhfHQTn+kqVi4Jrus2FWEeKyxfV1Nzp4/lT7kIpUhz
         AVnQ+H0vLgbINORkPOJf6OGMbtjYrFQiyPX1tzcuFXy+SjxzBTmdojO2OnrL3urjK5rQ
         n6AuXdMXe/9pYT8TA7eQlzBFV+ZGEztscwKdkVhCqAYBepv9jSTZcqrB8g7SW/yjLTiy
         k7JKYIVpmhHSOt+UP4BLX3tKWAjg1uSj0uhaxbdsdK2rFF/50zgAMl8D3WiB7qo8Dsd6
         ojWg==
X-Forwarded-Encrypted: i=1; AL+hErHnIKZaOtzL/4kCgfJwlfwyZxTkVNzWbLQY8mgnqYMdJKNJpvMLx3pYkbCTxYtvuSEKhOz1RuntOmTz@vger.kernel.org
X-Gm-Message-State: AB4q+uG9Nr4d/VhxbndFZqkmegaVoYhvBTEazAwkcmJ+4cXo6Xy2qgZM
	0NbXiwdjpvHK6FczbxbhDOj4FvAptCJLjKHm7rsBTYchg/N1nBXTzEtpx8Ox1QGrz7Q=
X-Gm-Gg: AZFdTZf/27zYU77sGSr0MpIcEjR4iIc+0m8eHmdsVh8fTJzSzHvtgB3sL3xALyKN0KG
	VDE9czSKtkentMDT+oF8hDPojfkbeeroM4lwsHEP5awm2imm9W1AWgVE4R+9fTuvfnnCbtsk7zd
	i9MBT0sQ+2EGZBGOv61OR/2XFLwzVDrZtPcbdT/bb2xTb94oee965pYOOriYDXzJsm3pjkJRmMl
	v+Kh1X+x7dCvJx5KtHToRKj1tMfIaIP6E5fc+BgSeFIFM/70LN8yadCH8CxXnEH/ES/mLVAkDfo
	Q1YFyJ4rTiXRDPP6WatYwlzzuTukmaKUlPL/jCLZfm+PhtFmelHiozwpGly/Wt0YCkgLM8DNLNW
	rdch257rEIfeGGgNTwFXzZFVt1vg3KL+p64+wkz/YBHWyMV5j0sE1Wgh2a0WlPHT0FqPld8HgUn
	Flh9I0wVFLvLT/PqJiEL+OdPQ3i4Jf2oF9+N59ufcWwrZHY3GpqhDc8GmzrLOi5pUU8RizUHS41
	MdkxZQ9moNdL2J8X0tayXqOpmlu2pmwqpzHULt+fhpF9PGo58gb2da2Njn2Oo546dp4Wr4Frx/8
	NdsxQ9oDCAuAl3rbucaykhNu8S18EGfT/Y81TLfohyZ8qpttCotVb3TsqUkOzVksQm3K
X-Received: by 2002:a17:907:1907:b0:c52:4a90:fb91 with SMTP id a640c23a62f3a-c5674bb5c22mr151459966b.11.1797419796108;
        Wed, 16 Dec 2026 03:16:36 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:35 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:23 +0100
Subject: [PATCH v6 5/7] ASoC: meson: aiu: add I2S Capture DAI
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
Message-Id: <20261216-audin-v6-5-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1482; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=KsaDhybMkLGTxWiiF5S/+IFh0Ltf4+5Cw0KRez9dhy4=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdxclw7dKjzCsEh+us2tyF31NvmHWVIX2edmt/l8P
 ejuOP9uRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACayx5GR4Z93XaL29Wu36yqU
 vJq6H93+o3baOm1LvOH8y2ueBt85/YLhr8iy1ov9j2Z+vqW3dKa/0EvZlZ3Pc6zetIWJSR68sGD
 TWxYA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Add capture stream to CPU_I2S_ENCODER making it able to handle both
playback and capture streams. Captured data is formatted from
"audin-formatter-i2s" widget, buffered from "audin-fifo" into an internal
FIFO and then bulk transmitted into RAM when the FIFO is full.

As for the naming of the stream "I2S Encoder" is kept as base following
the same pattern used for the playback stream and with the goal to minimize
changes.

Supported format for capture is currently limited to S16_LE because it's
the only one that has been tested. According to the manual also S24_LE
should be supported, but this is kept as follow-up.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/aiu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/meson/aiu.c b/sound/soc/meson/aiu.c
index cc890579487a..7be288cbdec6 100644
--- a/sound/soc/meson/aiu.c
+++ b/sound/soc/meson/aiu.c
@@ -153,6 +153,13 @@ static struct snd_soc_dai_driver aiu_cpu_dai_drv[] = {
 			.rates = SNDRV_PCM_RATE_8000_192000,
 			.formats = AIU_FORMATS,
 		},
+		.capture = {
+			.stream_name = "I2S Encoder Capture",
+			.channels_min = 2,
+			.channels_max = 2,
+			.rates = SNDRV_PCM_RATE_8000_192000,
+			.formats = SNDRV_PCM_FMTBIT_S16_LE,
+		},
 		.ops = &aiu_encoder_i2s_dai_ops,
 		.symmetric_rate = 1,
 	},

-- 
2.47.3

