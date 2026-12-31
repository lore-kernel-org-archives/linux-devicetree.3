Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734918;
	b=Y977DjqCX3dNbZ8pzF/GAG/OS6OV9kQ7ADYD9jgw3kn5HAHOtZTye2EpIwfpUZltziz1
	 GbriJD+CnbvYvU7HQy0NYSbruymuZb2nzv65YCvw2SeM5cwIgI+WLV0IiiRFlxdxrhxaP
	 iLovAk+u+Otsbj3+Hfg+arxBfjlQclHai4eo7BQqnRtoRZJZTDOKRzBb6iMYNVHEPv3qd
	 AfnzUdLPYxk/FN8McN/rrpXiK3mDaSicaA0d9FrTh/36Uf9GptlYF2QMDd4IG9xmV9i3R
	 TTJ4rfzY0p+jiEhsr7qQlfb/PSPczcFLTmCkyQ8C378uO2gzleocNqnTLsSSouD01mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BO2tN49BHbpSU2dro9+WvgMnlnT06iH9VgY+LaINfXE=;
	b=gJH3bNtK7M8YK4uFd7b6xvM201MZNB7TB/jpwto39jiO59JyhH5uRasXju0LbeYNOEVt
	 M7hl6BuOUMbB1KEBMczzS2+36kGyh4CnDtOMO+EUgSxFUUWk5Q7FLv08WwtCjU+jjI7aN
	 TA4rCYOKFl6+zhG6GAoUowPfyINPJh/emCyqKLUaEac/BOh9+kQmd66BQOXEQ5c9u41Vh
	 oS8ndr3Eb2T5HOGUMi1wolQRwavn8p08NdQF4DdmWWCMmOzU7ZfEVoMAB5/bnnY/k4P3A
	 qLJZORxQoj+hVpFEFzc7paI0cQ8BKmLyQEp8X26imRjpUYUagGpHWC00TWvFbQoBLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjsSpnzJ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554A3606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 16:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 554A3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjsSpnzJ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so16800104eec.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734916; x=1799339716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BO2tN49BHbpSU2dro9+WvgMnlnT06iH9VgY+LaINfXE=;
        b=OjsSpnzJERUDK0tGoLFdkLz7HOB7s5BmZpsL90HZQjwa7PeWDWY/X+KL9+Y3gn0MDr
         rEXfUqFCdyfZ0QAOldO7xb9SyRVx2tPomjQyD2n2/rI+4RApB0KA9zy+8FTCaptWxSbq
         t9L9+6Xkp/hBJpAvDPlZVI5ryKI37twYkS9GyFtc3He0mjcGpOA7kQGqNL751fYTDDOI
         vj/tH/DA6UASkmzj7mg/pQTAuWFybrKGYT3NQxeCdv7v+EWwgGuWI7GdgsNyb/DZ6YzO
         B0Fqvwqa736wldY2N7iK84fNwx28cE3HzYPGYJbivuB//CUQ/Wtgxo6FXYOuqPDLMtbN
         baQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734916; x=1799339716;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BO2tN49BHbpSU2dro9+WvgMnlnT06iH9VgY+LaINfXE=;
        b=2T4J4UWeyddB1Suz7M1fvnJvfdX9fim2X6wPkFqUMOhtsSyYUEKs8Q8XDsjvh0F7qS
         4jOKsGCOXHat1kK094zeSP9gcw/LdAFjyr6zpSqsKaAOatjzemG9RbeuzB9kG6dLTZV6
         n8A+HEQtYgzladB/wyWkppJ23nnk5GE6UMGlRQ4BZiGmyYQpylmAe0pV+S3MBWNB/17H
         th9hAPdyppd74tOTphhfF53pPdUd8HJUtQf86XCazfVHrKMR/0LwIZpYqZq7R34NWy56
         HmrwIFayg0U2l/oB6jb09n+8/sMAorWaBcxukEtkjE+wNeaqNHdwtO9eIiEq6WMwo1SZ
         vc3A==
X-Forwarded-Encrypted: i=1; AL+hErFItOEi7Nc/fyT9vYgL7/Z7fTrl2yLmA4wPIkjvq6pZCdRMJgXsl5c4uRJRN9u46SuoXjSRyl5F9iRK@vger.kernel.org
X-Gm-Message-State: AB4q+uEOvbumr/2k5JJHAuLD0ZTAL79R9CRsSZrE9JDffC+S48gf11WT
	9nyOw/FZrBYWyGAzE5MdxwV1D6tIa8ss9DUtHHa7KELXFxMt4kpJ4X17FB8WBQ4R
X-Gm-Gg: AZFdTZfPKP+Pho+kQ9izRwKsyS9EiH7rZMzqQTvIEEUd1+ViloYU6p0TAFogEFt4pjA
	xi9oPJerBX4CsK598mV3nFUacrLR34RSi4Mt82nROn7kR6A+ZoZD2yXq5dym3Ad/6q1184POOQr
	HfQniIvcmXB8X63Owf8jktbY2agspzNV+O2ohVFUBwsYsoLNBDhyO7ByUOg7YZ2qexHgbD+Bqmj
	KESQc3ilGZN2+HgvPxojKuZjYojo5OPS80sJhmF4AMHwQplopEfU0XRQSZfeeH95bXJT2iv2vGU
	ZCx6qZhmMW6xTX2gfEkjm5fWRpMiJUeyohXbDJlR6c8PYXQJ4hObiil2OZ5exYgdxax53rdt1vb
	BJCgGwDL97GLci8eE/oxYs9qbpPqJeOvpsdGcRD4PQzFSEnFzQQOag6TzwpSdkbcW9OnFkftbhR
	PZJNN9h1PELTstbxNJ/mGFACkTYwj3eef4rlyOeMKFhi+9NUWcJFIJGQIDg393oP9sS5l5aTSAv
	sZRxTDV2hanErOeIPF1eIgbHyPb35JaG2C1rt4BR9zOywP1ryaHmGTbeseZUp2c+54Bn82kTqQN
	v8JJ4XkWXci/nnjxluLSULUJy01CXVZytNrksnEfWFBOoxEWmz9BBMaZq2YFPWXPhvl+b5Z1yiB
	ev3FB0ushhjxmOw2JXsWnfDa1vmxkcuqPVQ==
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr11464397eec.1.1798734916163;
        Thu, 31 Dec 2026 08:35:16 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:65b3:7295:2197:5836])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm54705107eec.18.2026.12.31.08.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:35:15 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Hikmah Gumelar <hikmahgumelar@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin@gmail.com>
Subject: [PATCH v3 0/2] media: i2c: Add OmniVision OV12A10 sensor driver
Date: Thu, 31 Dec 2026 13:34:16 -0300
Message-ID: <20261231163418.609454-1-franconbiasin@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi! this is my first contribution attempt. I'm trying to add support
for the rear camera of a Mi A2 Lite running postmarketOS. The bulk of
the work was done by Claude Opus 5.5. I read all the code and ran as
many checks as I could.

These patches add a devicetree binding and a V4L2 driver for the
OmniVision OV12A10, a 12 megapixel 1/2.8" image sensor with a 4-lane
MIPI CSI-2 interface. It is the rear camera of the Xiaomi Mi A2 Lite
(daisy, MSM8953).

The driver supports five modes in SBGGR10: 4096x3072 and 4096x2304 at
30 fps, and 2x2 binned 2048x1536 (30 to 60 fps), 1920x1080 at 90 fps and
1280x720 at 120 fps. It has exposure, analogue gain, vertical blanking
and test pattern controls.

Hikmah Gumelar has posted another driver for this sensor, as part of a
series enabling the cameras of the Xiaomi Mi A1 [1]. I'm Cc'ing them so
we can agree on one driver. This one already uses the CCI helpers, the
subdev active state and the streams ops. I'm happy to test on the
Mi A2 Lite or to merge the work in whichever way the maintainers prefer.

Testing: on a Mi A2 Lite with qcom-camss and libcamera's simple
pipeline handler, on a v7.1-based kernel. The sensor probes, every mode
streams at its nominal frame rate, and repeated capture sessions power
the sensor up and down cleanly. Raw captures of a red and a blue screen
and of the sensor's colour bars confirm the BGGR order. The Mi A2 Lite
ties PWDNB high, so the powerdown GPIO path is untested, and the
rollback in set_fmt() can only be reached with CONFIG_PM=n, which I
haven't tested. On media/next the series is build-tested only (W=1,
clang), and the binding passes dt_binding_check.

The board devicetree for the Mi A2 Lite is not part of this series: it
needs the MSM8953 CAMSS node, which is not upstream yet.

Changes in v3:
- Collected Reviewed-by from Krzysztof (patch 1)
- Set vblank before the exposure range on a format change, so exposure
  is no longer checked against the new height with the old vblank and
  clamped below a value that's valid in both modes.

Link to v2: https://lore.kernel.org/r/20261230160959.4030891-1-franconbiasin@gmail.com

Changes in v2:
- Use my franconbiasin@gmail.com address
- Binding: make reset-gpios optional, add the optional powerdown-gpios
  for the PWDNB pad, use MEDIA_ORIENTATION_BACK and a 1.2 V dvdd in the
  example
- Add 4096x2304@30, 1920x1080@90 and 1280x720@120 modes, allow
  2048x1536 up to 60 fps
- Report the 4112x3088 pixel array and the crop of each mode
- Read the 24-bit chip ID (0x561241 at 0x300a)
- Add the test pattern control (register 0x4503)
- Handle the optional powerdown GPIO
- Update the exposure range on every mode switch (Sashiko)
- Hold a runtime PM reference during probe, so the error path cannot
  power the sensor off twice (Sashiko)
- Restore the previous format and control limits if set_fmt() fails
  (Sashiko)

Link to v1: https://lore.kernel.org/r/20261223173139.3673586-1-franconbiasin+kernel@gmail.com

[1] https://lore.kernel.org/r/20261127134507.125513-1-hikmahgumelar@gmail.com

Franco Biasin (2):
  dt-bindings: media: i2c: Add OmniVision OV12A10
  media: i2c: Add OmniVision OV12A10 image sensor driver

 .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 +++
 MAINTAINERS                                   |   7 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/ov12a10.c                   | 763 ++++++++++++++++++
 5 files changed, 895 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
 create mode 100644 drivers/media/i2c/ov12a10.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

