Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772912;
	b=CawiyOoS0MDQCd/cmRu4VaZCfCrIxzrXtlCYiw5q8o+734CtYmZ2QMwdsIPj3AR9SfMP
	 qddkXtWDpnSsz/E64p7XhH1JwoiCx0E7DZAV/dVbg1A5iWjm6qMZeBF0yA7oZe6YS0T9C
	 3KCFhcESHhsHGglGc7ZSb1iUGeCRyklCo5aGSVfby//3LMwtjnHP+UXM2COQlNi0M9K3H
	 pALabI3yf/jGmetAPKYCiaLuxBy31jePWudGdEkTihlUXfBmj4VKNCpMVyVO1dIxVRHOH
	 tTTHpK9t4P0U79kMi5y3M95U4JPhP5NGXOwXuxNJ5vmgLmyWw51ZMtuEwzDb8XHGjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=76xgNoe1z6o0MEKw603pkzqI4Jx7+1/hBWOQzQbMtL8=;
	b=YsnOonfb5me/fNv1v6gjaXkyeL/tsNMpJC3VNfWOrQO+SlD+zFjvku+4hJ9SSx5TH1f1
	 k6ZEndvZHUOx/PAW+ck2W1rF60Gn8QVphn2VVvQLqmQ0r9l20cJCTOGh5Z5y62ir9Woc4
	 a4YYo+09hLR9wF8AkRCVu+zV1j1Kg8IdRPogkfSxVPF+HlQGniluSRa/AEPuYAFiAfjOz
	 WKKzWdeU3bOZzPf8c/3YCdMhq0SvzABD8RjiUUXGzQ+hN2KbqsoKlaD+wtRErs4On/SPM
	 jIU8paWSwVVraEVqIrYyXqv8L3D+4ry8iyjyxT+k8y7gWEeU8WjYtXc5UCI5c9uAUGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVEgVVI7;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0E6606A683
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 03:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0E6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVEgVVI7
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so2090994a12.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 19:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798772909; x=1799377709; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=76xgNoe1z6o0MEKw603pkzqI4Jx7+1/hBWOQzQbMtL8=;
        b=IVEgVVI7KqJHYoacUe1OkNu6Wyc5KnXi9X21gtp17Cr9cPP0Q/H+kl7HengzVy0ydc
         oPdjh/9NVKF/xPUzYMHSUDcz86g7kgmXV6okXyZPVXfAs7y/HpKoi+SRnZ6nt7tzLo65
         gdC27EHJcqBqF0x90Sp7Z5Ef0V3VTIZi4NfgbbGg/qby/cFneazK/c3n+n2YVUgEPs9y
         WZYUSLb2BvCW7Wv6VbwskiB9NINy5MkAZN2s+nAQ0jf7Hv8gnZpkNBlXO/4RhudYK6nj
         8NeNXIhDnkLGbuWJB17+UEk9OlUPGz65CNAN5L1AXUUDjdkO6j1WCu//wZ8aq5T/Dt+t
         EDtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798772909; x=1799377709;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=76xgNoe1z6o0MEKw603pkzqI4Jx7+1/hBWOQzQbMtL8=;
        b=RckwsgwiCUV6VgKSnHq/iry0Py6ldS7HTJo+jEyx8pFGjB/QLq6SHbIYTwzPDQeSRU
         nb/XSws9v9xIQvR/CBsMSob9mLv+pWnxEEHNEgkl5WLWl5hz6jn9gmp8py7gTtrVESsT
         w1HUF4XojotXUsnn9Pu/tgIv8G0yAiXhhCL9IOTY/qYUqyKXG6DQ8OayJsgGBM5N9LH3
         xV3wexrpcTqX0CBKtyxM1TEUR7mexo5V/9WVluu+dbDMEDsAxhyjPlZHCGry+Vvfu00p
         BtfKFnlrk2OgjC2u6nu1/EBcafaRoUBaDHGQ//SJd7Rfgv+3mZtW+j5JRnh9y3ZK8ANQ
         4FhA==
X-Forwarded-Encrypted: i=1; AL+hErE/1ij9DGv9d/Bx+YwGbjg/KALpDivcpOlKxSMPpAY4fUqLS3YAw+sxe4xqKkRIrHULZvhq2QLNQjnr@vger.kernel.org
X-Gm-Message-State: AB4q+uEPIpWNVyYFW63jQcJzoR4y9cC5oTrnCn++IZPif2F5Mj3PP7ER
	Y+dWo6yvs5k2RnAbbKfCX3kRLD9VkiKIfynkjm7XeB+clmG9i6v5btBN
X-Gm-Gg: AZFdTZfrgTtCfVlprKJyKPWYxN/7HCXlQc46mtL9q8fbw2j/BlwelvJCNJvkD0gCLqh
	iNsgoBDygFppHSxRRgPpJs2oSGZtScWO1ekWagIjgb1u/RYi37HTXkySHSZ0desnb2UOD9D8Fsf
	VFN3hAhZH0nm0p56Wr4hvCQ7Cn/s2LfL5lg2dv77fcEaMj+x4qrZGq4dRsNlBPuyLWnSLyjfmkw
	1TGQz5t+h3gNuWJrwlXDb7BlM9j55BXMpClAe7skboDn9Q65CZ1jAygXSKnYY31y5aWdXuTr2Ir
	7J71xrseeZoCV7w/6krzCd4lgkldjsBL6F8ro1epiNSTIk45iDlAMP4TkJOG7guI3B7pkTEf+GP
	4GR8CvYTydE9ToQW1rYbRyORUoCPb8APPDssI1G5Nr3mhxJIyu8PKclONzJ/T+QsL+U0/lgGjnn
	K/q4B1mnR4kQ2+o84cK7/0Qf7mKhflAX3u5xbWXtmOzGxJjI0PivQyovfWbUsRHs4kSCnTpbgpy
	iltqyTjt2BLkG1O5MkQg+UPxjVmynTd+DOCms1MxQRsU7tbZyAhN/9gmUxzb34+7U6T4JTHXu2b
	WHIo5CTR9Km4kPaVIhszJQpqYPATL3iLGBnTZeS+2zQf2nYb51iJhsc=
X-Received: by 2002:a05:6402:190b:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6d2ff301e0fmr16798897a12.10.1798772908470;
        Thu, 31 Dec 2026 19:08:28 -0800 (PST)
Received: from [127.0.1.1] ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm8866636a12.13.2026.12.31.19.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:08:26 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v6 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy
 XCover5)
Date: Fri, 01 Jan 2027 06:08:22 +0300
Message-Id: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02OQY7CMAxFr4KyJshOm7RlxT0QCzcxbRClKCnVj
 FDvPgksJt596b/n/xaRg+cojru3CLz66OdHCma/E3akx8DSu5SFAmUQlZI+DrpSQNIwY0eOyAC
 IVH8Gvvqfj+p8+eb46m9sl8znxjXMk1zGwFQoscGmSnfAVlddayTKhZy/j6+Y9pyGifz9YOcpC
 0Yflzn8fsaudX70lSjQ/7vWWoKkru9b3VQWTF048q5VFyDWBagT6Fhb6AGVM7oEt237A2jjrfE
 sAQAA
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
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
code for probe/bind, runtime suspend/resume, raw reads and threshold
events: with the thresholds at 300 (rising) / 150 (falling), gripping
the lower-left of the back swung in_proximity0_raw from a ~4 baseline
to ~13000 and back, and iio_event_monitor reported the matching
proximity threshold rising-on-grip and falling-on-release events, the
chip's GPIO interrupt count tracking them one for one. The chip can
occasionally need a calibration retry at resume, which the driver
handles; it stayed calibrated through the grip run. The runtime-PM-only
behaviour across a system-sleep (s2idle) cycle was checked on the
device with grip events enabled: the chip is left as it is and keeps
its interrupt armed over suspend/resume, and runtime PM resyncs on
resume. Deep (mem/S3) suspend was not tested.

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
Changes in v6:
- IRQ: request with IRQF_NO_AUTOEN and use enable_irq()/disable_irq()
  to bracket event delivery. events_on() unmasks the line after seeding
  the close/far state and enabling the chip interrupt; events_off() and
  the teardown action mask it with disable_irq() (which also drains an
  in-flight handler), replacing the synchronize_irq() that v5 used.
  This closes the window between devm_request_threaded_irq() and
  iio_device_register() where a latched or spurious interrupt could
  push events before they are enabled.
- events_on(): read IRQSRC before IRQSTS so the INT line is released
  first; replace PM_RUNTIME_ACQUIRE_AUTOSUSPEND() with an explicit
  pm_runtime_resume_and_get() whose reference is held until
  events_off(), and add an error-unwind path that drops it.
- events_off_action() (teardown): disable_irq() before the chip
  interrupt disable, so no handler can fire against the autosuspended
  chip.
- read_sample(): return the computed value through an output parameter
  instead of caching cdc/base in the private struct. Both halves of the
  sample must be valid (neither 0x0000 nor 0xFFFF) or the function
  returns -EAGAIN, so a sentinel or a mixed-cycle pair is never
  returned.
- Drop struct members cdc and base, lockdep_assert_held() calls and
  <linux/lockdep.h>.
- Binding 2/2: unchanged from v5; carry Krzysztof's Reviewed-by.
- Link to v5: https://patch.msgid.link/20261214-isg5320a-v5-0-de5c0b012d65@gmail.com

Changes in v5:
- PM: runtime PM only. Replace DEFINE_RUNTIME_DEV_PM_OPS() (which also
  put the chip to sleep on system suspend) with a dev_pm_ops that has
  RUNTIME_PM_OPS() alone, so system sleep leaves the chip as it is, as
  the vendor does, and an enabled grip event can still wake the system.
- probe: reject a missing or zero IRQ (client->irq <= 0) before
  powering and calibrating the chip, so a device instantiated through
  the i2c_device_id table cannot pass irq 0 to
  devm_request_threaded_irq().
- read_irq_status(): read IRQSRC first so acknowledging the interrupt
  (releasing the INT line) is not gated on anything else, and drop the
  unrelated sample read; read_raw() reads the sample on demand.
- events_off(): on an IRQFUNC-disable error keep ev_enabled and the
  runtime PM reference so a retry is not short-circuited, and
  synchronize_irq() before dropping the reference so a handler latched
  just before the disable cannot run against an autosuspended chip.
- events_off_action() (unbind): always drop the runtime PM reference,
  even if the disable write fails, so it stays balanced.
- initialize()/read_sample(): use __be16 buffers with be16_to_cpu()
  instead of u8 buffers with get_unaligned_be16(); drop
  <linux/unaligned.h>.
- mode_normal(): scope the retry counter to the for loop.
- Add a MAINTAINERS entry for the driver and its binding.
- binding: collect Krzysztof Kozlowski's Reviewed-by (v4 1/2); the
  binding is otherwise unchanged from v4.
- Link to v4: https://patch.msgid.link/20261205-isg5320a-v4-0-a9bb8573c064@gmail.com

---
Adil Hüsrev Tepe (2):
      dt-bindings: iio: proximity: add Imagis ISG5320A
      iio: proximity: add Imagis ISG5320A SAR sensor driver

 .../bindings/iio/proximity/imagis,isg5320a.yaml    |  54 ++
 MAINTAINERS                                        |   7 +
 drivers/iio/proximity/Kconfig                      |  11 +
 drivers/iio/proximity/Makefile                     |   1 +
 drivers/iio/proximity/isg5320a.c                   | 806 +++++++++++++++++++++
 5 files changed, 879 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261122-isg5320a-6ee19adaa600

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

