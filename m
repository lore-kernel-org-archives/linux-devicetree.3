Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441747;
	b=cwJmNzO1e8pJzh+BLL8TWmpzPYd7eiNipz4FS2087C+q6T8vD2XCFT1+6BEhV2IIamU8
	 Xg1yn6Rzc09wt+1+M84HOfPFQcFZ65h8r1005y/I+x9Y8YmC6cMymNRt+1d0kXuTiD0yd
	 XMdHmI7Y0bGihUrmO18qMCjYM6OlAwVLORy5NGDto91kdrVIdmqWQlUHacNUR9eGy3d+A
	 9i0h8TKrVZn+3lH5DcUw3i8CXr4Vp7M/7puWmAcinvI8zaWLsWvt0CTVgpSuV/i4XD5ZU
	 XEIC/puv8mS7oknhLdPbpXIh7RZq1pQa90Y8PjEFMJgXLQ6AUAQQ9KiHV/CmszsUKVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=CAOL3+VhYtY0CYBXNSqdccsFg10H2Fna4VJ0NmYXa04=;
	b=dIh6Duj1jTeb/CJPb5kJyahqKHoTXY8HDLf98FskKbT1vLeOQf7gssVrOT9NEHAUH1cL
	 7LTDUrM5Iietg4eKbUnuhwozZwYmQpTk5EY4+1CesGT/2Du6g095QlqZva7S0LBUIbJBo
	 l4nO5wyPqYHaB+UB1cIifbGtDPK/25lA8HQ3WWoj3QKTiPBZVDtqREr8IodQ0G6tJNIpj
	 At93H7rKLaAgEqvC+aW1xalQsSBAgi0Vunc0LhtXLxc9GhGPExyo2O8v8Eeq29Fu2ga6Y
	 /Fbi69dh1ZPDTPN5SFvXvLf5iXkVTG5kjhabKJdJJOvUAyET0RXq24tE1mSuCgGbhdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVKkP3mz;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D28606A32D
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 03:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D28606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVKkP3mz
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c54840de9ddso28832966b.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 19:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441745; x=1797046545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CAOL3+VhYtY0CYBXNSqdccsFg10H2Fna4VJ0NmYXa04=;
        b=FVKkP3mzZOuZjXk+8oyJeFUgFBWsS/IreYzeFhkioXNVEH4vi8uSZBY890GJdnvfa1
         jR/JrEw0kEAnoP3D9fddVEq4CzeCwbVoCtwyvQTHFb45xMv9qqzyMKLBU9FoUHnK1IMH
         CEEIP5hUUfCINx4e99UYQ0bNFma2+gcfpIQexPoySNwCsymekCNl/6edLhvUmtxrSeRT
         TqgQRJ6+Na6sseJ8TFwCyVeisDT09zyrn73erP9c7Vthzs4RaRG+8sudNhGfe8aYgVrS
         mQMPYPqmMicC8a9hfRGKaOYUSvODSoMdlztcbLDahbE66fyweeThdX7M+7oIZheFgrf3
         r/Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441745; x=1797046545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAOL3+VhYtY0CYBXNSqdccsFg10H2Fna4VJ0NmYXa04=;
        b=Le2sKq/yXxy1CRF5zKKb/DE7dYgxVsLEHD1dsXj3VNXiTSPpNkaQQbJKAWfT9nwI2o
         yHuF9zZNr6FsMGV4ivgrqJgumm+yqf88tgo5k+f0d0Wx+Cd5chgHPnahGUVPt09DsDBd
         +LI0/rADWZwWR5GFQehscrS4FM6m2DvGNEbn61DEXm55K2vDNw//wzFT9QmnbJJajPVu
         +mY7k2aqCavUlZAfxKj0PVxrQzU1eFkqgwBJ5tbNpb/Fw8CkMN7c8RmJ/j1WaRHsqAmf
         AuBFJmYEYoCImuj5wBmNautFq564RaxbiZkJJ5VJ2s/F9652eA7gLK1Ze+geC6jCYn49
         Yo1Q==
X-Forwarded-Encrypted: i=1; AL+hErENw1GBAMlbUNGNAe6/Qy0E84EaUmW7EVBD07HmD2iLoM4zxorkFAx9KULvOsHD2x5dUGXO4BJN2Fp3@vger.kernel.org
X-Gm-Message-State: APuU4Z9DmO2p1gE2OLbhwgehVRPgnApXCoSdVnlW1dwEVZZBwse3SooL
	qYcVrQxzEzywDvPffEk8J1BM0iEteWOap1XinEKX7v/apPPDCo1lE6cX
X-Gm-Gg: AZFdTZeWbboeKxQGTtZ0kt2xyayx3fpSmcq1TKOTjl1yebdfRxs9vFe19abLVbUyHQ8
	1gT0yM0vvJqxdvNEQWpCe4BfD4okjvq6T5D4ygxR3xFB1XnFWDa2PsVYHzXaLdKr1NkDPJ/udMg
	EoM7WxnAF/j4JBfy5nLU3owSJ07BmMUGta+tufj/UIi8GxjHi4EnlIGRhl0e7yNhjNag9L4d9ry
	txJz1Tqx+SLS0GrUU4pDLZGHpsEGhoZDa+1LOIlRecoa/GlAeLWxMSBp/Dsqq1pm489UM1sJoSi
	b7eN/2HrezJcoQbSKoKYEy5otGnRy+pTsmfpNRUXdC7GWuI7EsXTsXIFcKQlfoSbjwvXaDD0U5R
	0b/od3emqvktSa8Bx0DZsV8sl6sm2e008mV19yloRo7ZjMwDLfDtHRCGdEDUupvFQsLE60owPnG
	KRQTpDsd8jbXHaaNTB5846uJ4etlZ7m3i5WQTM0pF7oTohvxQV6Cbd+QZgy1/T4MAiKIMFa3I5S
	7kEjaIwBxI8hZ2ps9VIm3pXg33qpbOyTorBQ/ct7rNTQGm19AN07JkS1xc4OhkCk4ffy9FdZ59j
	rSuR/4ZkMH75PToiCFpXzzvPgHoqAFIopQ==
X-Received: by 2002:a17:906:e290:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c5272555b0fmr134702266b.9.1796441744848;
        Fri, 04 Dec 2026 19:35:44 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7568sm199708566b.2.2026.12.04.19.35.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:35:43 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v4 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy
 XCover5)
Date: Sat, 05 Dec 2026 06:35:39 +0300
Message-Id: <20261205-isg5320a-v4-0-a9bb8573c064@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Oyw6CMBBFf4XM2pJOkfJY+R/GxUgHGMPDtGBMC
 P9u0Y13d5J7T+4Ggb1wgDrZwPNLgsxThPMpgaanqWMlLjIYbSyiMUpCl2dGk7LMWJEjslpDrD8
 9t/L+qq63H4f1/uBmOfZHo/XzqJbeM/0pscAii0mxzLOqtArVQk6Gfg3xz6UbSYa0mUfY9w+wH
 gAFrQAAAA==
X-Change-ID: 20261122-isg5320a-6ee19adaa600
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

This series adds an IIO driver and its DT binding for the Imagis
ISG5320A capacitive SAR/grip proximity sensor (I2C), as fitted on the
Samsung Galaxy XCover5 (SM-G525F, Exynos850).

Andy asked on v1 why this is a brand new driver: mainline has no driver
for this chip or its register map. The two Imagis drivers in the tree,
drivers/input/touchscreen/imagis.c (IST30xx touchscreen controllers)
and drivers/input/misc/isa1200.c (a haptic driver), are for unrelated
devices, and the SAR drivers in drivers/iio/proximity are for chips
from other vendors (Semtech, Awinic, TYHX).

v4 reworks the driver along the v3 reviews from Jonathan Cameron and
Joshua Crofts and the v2 review from Andy Shevchenko, which v3 had not
addressed, and fixes the two Sashiko AI findings on v3:

- Reads much less like a vendor driver: the per-line vendor references,
  the init-table read-back check, the CHIPID read and the dev_info()
  noise are gone, constant write sequences use regmap_multi_reg_write(),
  and the 16-bit registers use get_unaligned_be16().
- The init table was checked against the values read back after a soft
  reset (one unit): 29 of the 150 entries repeat them. Two are dropped.
  The other 27 are next to a register that the table changes and stay,
  because the register layout is not documented.
- The binding now requires vdd-supply, so Krzysztof's Reviewed-by on
  v3 1/2 is dropped. The driver uses devm_regulator_get_enable()
  instead of the _optional variant and always applies the power-on
  delay.
- Power management is simpler: no disable_irq(), no wakeup support for
  now (DEFINE_RUNTIME_DEV_PM_OPS), devm_pm_runtime_set_active_enabled(),
  no shutdown(), and the chip is put back to sleep if probe fails after
  starting it.

Per-patch details are below each patch's "---" line.

v3: https://lore.kernel.org/r/20261117173333.1853986-1-tadilhusrev@gmail.com

Tested on one Samsung Galaxy XCover5 (SM-G525F, Exynos850) as a module
on a v7.4-rc3 based tree (7.4.0-rc3-00023-gdcb8b91fb779+), this exact
code: probe/bind, runtime suspend/resume, raw reads, and threshold
events on a hand grip. With the thresholds at 300 (rising) / 150
(falling), gripping the lower-left of the back swung in_proximity0_raw
from a ~4 baseline to ~13000 and back, and iio_event_monitor reported
the matching proximity threshold rising-on-grip and falling-on-release
events, the chip's GPIO interrupt count tracking them one for one. The
chip can occasionally need a calibration retry at resume, which the
driver now handles; it stayed calibrated through the grip run. System
suspend was not tested.

Build-tested on arm64 with W=1 (no warnings); dt_binding_check passes
for the binding. checkpatch.pl --strict reports one warning on each
patch, the reminder to check MAINTAINERS for the new file.

Based on v7.4-rc1.

Tool usage
----------
This series was developed during XCover5 mainline bring-up with the
help of an AI coding assistant (Claude Code, Anthropic), which drafted
the IIO driver from the Samsung vendor driver's register map, reworked
it for v4 along the reviews, and drafted these changelogs. I reviewed
every line and take full responsibility for the contribution. Review
comments are welcome and I will answer them myself.

---
Adil Hüsrev Tepe (2):
      dt-bindings: iio: proximity: add Imagis ISG5320A
      iio: proximity: add Imagis ISG5320A SAR sensor driver

 .../bindings/iio/proximity/imagis,isg5320a.yaml    |  54 ++
 drivers/iio/proximity/Kconfig                      |  11 +
 drivers/iio/proximity/Makefile                     |   1 +
 drivers/iio/proximity/isg5320a.c                   | 745 +++++++++++++++++++++
 4 files changed, 811 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261122-isg5320a-6ee19adaa600

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

