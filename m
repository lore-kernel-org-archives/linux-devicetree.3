Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640100;
	b=Z85YisJ9EBCpEguNSOVwDcqrTems9WUFzGxaU9XpPiNmAiIB9F//NurGu+1BWeLwKgpD
	 8eb1uqbHS2kocoSizVaG4+XRjOBwHJTC5zchpihgCOB94zRnnV7n6yR4E4iEgtNY8bWWH
	 PnCCpyVYAYqkrur3wytRl1+wZ9pKmMn9F08SQRz14i1NMlyLuyedDA25GLAF2SxpUWI0Q
	 ZBQuBxyRpS9+yDMT08ZmamKDfInyQpMrok20G2/MJjjPXLEWFrWu0N3vmb8BiVDo6gGxT
	 kQbuMenlJBU0HXkFI/nY6F4hRywwrzDiHvZYNZ3tde/Cg+lczEq7BgsynbJjcOQYBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
	b=L9/r226i+jRCVFBW7qdjYXqWSRXsWfZGaXt65mrA6YWF/SPO/ZFU/ZbdHudTyY/ONeko
	 8y/V1exeEUkiry1SeemBeCHQ/KoEd12VCijik/MHAsXH3de1AItu/pbv7pTSNh+dlgnaS
	 VHqqL/nuyLl9aiaPe+1NeHTfsoKUwsBxHfsSgxSP0ip6gVUSAoePHbweMABMKuyIsZEz5
	 rTyJdgUMBDm1mFoxpyoqJOts16RynYaimBcsenc/jtiKWCBsStaND7hfw/ZdOS31uYUUD
	 exiSyp/H5TnfGOX+wKR+8yLXgGB8QTrjDTMWvG5vYAvFvHSAWRMHayjrlDNQa8Z40JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtgLiXTq;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C013F606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C013F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtgLiXTq
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b7839816d1so10110032c88.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640099; x=1799244899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
        b=JtgLiXTqi7zo+/7MwRVfijTH8fQ2nHWj9O575ScI8IClFmMu5v8TQfG1W403q3y/FN
         U1eMB+5ZLPNqiEk5/9h+S4GVafI2JgEouWC26GxsEztNcX141A90LJfPz2bM2jzuU9oN
         IJIEwWmZSRrMY4d6CDL7W+3aBjgwSGA/z+T33+d7E/EQjPo/4nHjt6ObLLjZTa9PtWk4
         ltG/xZslmkea1em8ZMu+hSXPwArCF2QZwCX8VIMJrWL6kVJ/A3tIU0xivhS7+MhQvaRr
         5gzIA7VPoZSeI4nFuvNHyW3/6jcvMlffazqYWAx1oK0Y5fzPScsRP7w8TmBfQICrT4rq
         TINw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640099; x=1799244899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
        b=L2XF1LdXCZP8Ggs9zRnQxzUiqfMV5SFFk2qXAoin5D4yN7EakPVTXdMTXT05aKCy5m
         I3WqbIw8dgh4q1FcLwNyaheICjhf80iNHq4Y9AubwuMyDMg7pAn2+ExIK9Mypq6FqNl3
         M0X2Cv22/fN/u0qs/OzPpYb5oh9+Uy3qcQZ8DzlLvViSWl+g9zIFz/beA7f1G7cD5fPa
         lAyxtqQBoSK661xqvSaoGkWD27W/9AysO3MHpiaFfFah58/aUZmYbdIOXth9j/evdeGf
         ck0wbHCCpvI4utHAlWoS5h2v+d54q2Hlv85lkmJhRTy5KXcunCzGoN5wQ0/u4fzRQ7FX
         7dgg==
X-Forwarded-Encrypted: i=1; AL+hErH5MWzAB2T6SFIHcGNvL7yaCMtPywqUMqF0fpZhIP3CqsgruZth3L84Iul60WTaDcs7trLtAqCFFKUN@vger.kernel.org
X-Gm-Message-State: AB4q+uFXV5jNsVu+5CsyQsApO3mxrGlc2qzgCmEqIsitTK3JEurgETD3
	ZYHZY8XlA+EdvuLzXLNQMCXFxgqjm9MhEpqBCiCMwW5aw8G1emOJDCbA
X-Gm-Gg: AZFdTZddlPPciIxYXV1Q74v0c1B88KSO6ohM/k1FWLLQftV/IbXs7S3NTPIFqQJ1qZe
	KCx3dlwK61oO8UmMhDcq2DKL5EAVof51M5A6tW8Tb5ANheYpj+dz5w/i/ruV2i0ThtOwGoxIlZp
	GXJQ9IVHl/ARtP3zyIlN3831UE8X3XEqy0ZxzsYmLIPbM5LhZcDmDESClx4oYWeHFBhRx6NGzql
	Uhq4jKx5Y5U/zkVVC7RQ22LZLOmlxi4986fjmQ0H+BOrF4eZZ/75G8iEySniXejt9Ml1RTLcSdw
	SBMUOpAdz9TrRff4AICUGor6r6n5KGLdgtBTestbDwbxZa8JRGyDDxvLQQ7qIKtSnqjboyogWeI
	9SoxhueFlU/hkUPYuU4FVmoYB4s/yP0J+bOFfLH+s2iIsbKs6MmMNZHimVaB6VV93mLAMi1OE9g
	LNM7/dRI1SII1253SXMU8CoP7WnhYmIloIx3eK1zDjWDhqfjSzvf7QWxerXFf6Oqn2lO+Nzss+G
	i2Lzsm9YRfwQjO6ai10B0Kf+U9KA8SjnT6i8R36hzNEpejR8yRlu2/hXWNLZPcObJalmNyPyNLJ
	QA6+da8ZApIdOkBeHwmECdyhUNhm+rukm53cmFvSdQ8l9Hf+PrPPw55oOaI=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr40136706eec.8.1798640098616;
        Wed, 30 Dec 2026 06:14:58 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:14:58 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 0/5] media: Add DW9800W VCM and OV13855/OV13358 sensor support
Date: Wed, 30 Dec 2026 19:43:58 +0530
Message-ID: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

This series adds support for the Dongwoon DW9800W VCM controller and
the OmniVision OV13855 (color Bayer) and OV13358 (monochrome) CMOS
image sensors.

Tested on the 10or G (Qualcomm MSM8953).

Changes in v3:
- Split the dongwoon,dw9800k dongwoon,sac-mode constraint into its own
  patch and move default: 4 into the else branch (Krzysztof Kozlowski,
  Sashiko).
- Pick up Reviewed-by from Krzysztof Kozlowski for ovti,ov13855.yaml.
- ov13855: default register 0x3820 to unflipped (0xa8).
- ov13855: preserve bits [6:2] in ov13855_enable_test_pattern().
- ov13855: use OV13855_EXPOSURE_DEFAULT in __v4l2_ctrl_modify_range().
- ov13855: check pm_runtime_get_if_in_use() == 0 for !CONFIG_PM.
- ov13855: return 0 from ov13855_disable_streams() after
  pm_runtime_put().

Changes in v2:
- Merge OV13358 into ovti,ov13855.yaml and ov13855.c using OF match data.
- Factor common sensor init registers and drop unverified secondary modes.
- Migrate ov13855 to V4L2 CCI, active state, enable/disable_streams,
  4-arg set_fmt, DEFINE_RUNTIME_DEV_PM_OPS, and endpoint validation.
- Fix ovti,ov13855.yaml binding check issues (drop clock-frequency,
  use powerdown-gpios, fix example bus node and 1-based data-lanes).
- Update DW9800W description/comment and mask dongwoon,sac-mode to 2 bits.

Link: https://lore.kernel.org/all/20261229142530.553993-1-123v.mathesh@gmail.com/ [v2]
Link: https://lore.kernel.org/all/20261229091725.345469-1-123v.mathesh@gmail.com/ [v1]

Mathesh Velayudan (5):
  dt-bindings: media: dongwoon,dw9719: Constrain sac-mode for DW9800K
  dt-bindings: media: dongwoon,dw9719: Add DW9800W
  media: i2c: dw9719: Add support for DW9800W
  dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
  media: i2c: ov13855: Add OmniVision OV13855 and OV13358 sensor driver

 .../bindings/media/i2c/dongwoon,dw9719.yaml   |   33 +-
 .../bindings/media/i2c/ovti,ov13855.yaml      |  127 ++
 drivers/media/i2c/Kconfig                     |   11 +
 drivers/media/i2c/Makefile                    |    1 +
 drivers/media/i2c/dw9719.c                    |   17 +
 drivers/media/i2c/ov13855.c                   | 1049 +++++++++++++++++
 6 files changed, 1233 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
 create mode 100644 drivers/media/i2c/ov13855.c

-- 
2.56.1

