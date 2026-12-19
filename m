Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695818;
	b=tgil3faL6ImWBc/kNnu5eaMKHz+UK1Szg37mMd5sky1UgnFiNk6YEETUNK8/7EY+yFZM
	 0HalIHBsSM9tw1s3xICCI9RAhc/oZG8YhPs2/f345Nga7HtzkWmnOzHXejkTpJt0ZcMcA
	 qiRTpYBqL9BqJHZTHlIY+mcRfWG4NPSAUaxocgZ54l7M39275KDmzsuVFOUlOrARln5RH
	 o22mXnMqev8CWk4C5o4qLIrKY2p8QgZ8pGuDIgryXx2t++M0dBtgWBAqwTmGIW+UmxOJa
	 AssEX9wj0CtCm10lKcriezCq65P4AkhY43WAV5r4q1qh5bbIcHu4MHbnEjaY3LPL7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8UmRkZqCqX4ElQ7KpUqZUSK3kI9DOpXSiyW/K4bMUHE=;
	b=LptVyveyH2FvlGTNVPsWySDOcmBWHYQ32r84GflzLLAgb0SRFH6EeFtGWrJGhipNOiGI
	 O+5OC0P6WqI4GiMl8pl+vjva5K9hxCCT3Ja+XpwcqalTM2t7ZwDXBoz2kmdfO/KbxOdx8
	 hEcfaE5Pt8ASp0WHE+Ym7dtlGPFSnLSjQt9r5xEJRD5v1XbPYKcy064cCxJDSv6LY6NoY
	 ZEbmXDPYkP0pZvxWGCtw7V8j19YcLK5uua6d7LoUQhe0lgbrjrdoFLRhEPvAbOKTIWLuz
	 wcpYZwZLCIho4Qjy3X0AiBM3Huz8Dpi4OFliPm29SnNJQeQ70kgG3NubrH4khtS9mAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyQHePUH;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8502F606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8502F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyQHePUH
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef558eee88so148414f8f.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695817; x=1798300617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8UmRkZqCqX4ElQ7KpUqZUSK3kI9DOpXSiyW/K4bMUHE=;
        b=eyQHePUHwiodoG7bLNr98sTJmWgT9iDYodYhjesNAmeowp6ppUZhUBSrCdsEMDVQ3J
         n5EHYfJRqTGb5XfnQcY3gIS95AVGiDJgUCwwXoqugBE2AVpOp/R9CHyhpsoHO35Q44PR
         nE71yYLZpsuPQnzfEE3sanR4nFzfvyib9J2WOL6/s9KdHFnodEfZe+iKEFshERYPifvM
         hFvkU71BQTATIQqj0a5WdPXwmrHsP+g20iJnZI13wJB87d6mMDH9ElBom3EG0FzgdbzU
         2rlgZ9XH/Naijw+IGcTtErmXp2qi8iAtGuHOu5C63/tfnSURokimgSVuHdydlqHJ2Y43
         hj2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695817; x=1798300617;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8UmRkZqCqX4ElQ7KpUqZUSK3kI9DOpXSiyW/K4bMUHE=;
        b=LsIEL4dY8bb4FTj6zabe5AoBGfqdkWRm20PNn2Mt9+iJ2x4oyNV5Js4XscqZKkhl6/
         5Dwi0rcfDFkndLO9pYvHlS3f12oHF6T9UpXoJi5VNPFUNG+kMsj3/XaBZAYsghWvkmnp
         2WbNhAMXAkX7u9/YNMW9Xz0nk1xDU6tizCWyLE+17EEcVOmZnfcWEsl3dihW/GyQQoYa
         gWL2LzsuLil6SmQHxAMnesZ67SbOCgbzTIMkCU+vKhBZP3YOu4xCc4UNu7oqPNytJsC2
         tkZxIGJCy06K3xBTBHNNhiX1YgEhw4vogdreU6nBygOWQ6YGWi6Blqf+eu9Q1BHPNWgU
         qmOA==
X-Forwarded-Encrypted: i=1; AL+hErHmDOY0lP8GiV817JijjyzLKjxP9IPgn24I3My3mQHp3YiiGNr1gVtB4hRFsEXzZcw7m0SY7B2nXmkq@vger.kernel.org
X-Gm-Message-State: AB4q+uG8EXZuXuRpMk+Ed3UGgdZPjzDD1pOJKjWlo8oNqNKsHeRWect3
	Xp7CmqjAQu4nfupdAkylWS1wt47DsT4FH9SLPqQXCijNuC4isH+ajfA+
X-Gm-Gg: AZFdTZfzG0vTf3TG5ImsGJSHy0IMT6+CXY4b3DY5DXAqA5UFeQDqZXT/D43CXnxaE0n
	oaGz1XsC0fy+5gdOrojUrIXyezlERcdNnU7LpRlkjpxQHKcxnAgr+tCw8keDNUdw7ey5b6AwLyi
	QcFZna+qOtrWmSC+PQ8a61gZMGXcynAou/s2bA0dAm5y559TsTom/DX1p90urBWlnMP8sTo7grI
	dMFk4rX/tMhhN5NTYc51ldiSdGOC96kOfHbVGOV3Da1zhDWkolY2wleoJyt8QNaAW6np1ZWsLP1
	Y2wY+s7AIMKk/9Ed6q47jrczgv/DDbv3z7R3LtyBbcLe5ecWqlhDFlYsO/y04DHkk2RBJ3F3QB2
	MQObwk5sWaflvFmPq3oxGEBlzwG313oY/JeDNxltSOci5c/xleKfbOzVlBAT6GPsczIkQZFjawL
	aqwtipy8LjSdyud/+mFNHghFTX2Bd39C9hdfWhiArlNzaJzMCXbe9zjStf85LF+U3GRavyzNwXp
	AX57aL1WHuHiNED8lZO5FTEmaaVLvuykJmrPqGJD0n/l4J4TYRl/g+SXBJ43NSJ+6R+Pg1ltmx2
	KJD25dJZvwvHvbdWvOsc3XCfEAZuXodtpkZt2HymWDRXbFI6jYlvr3SRLmO0b3COE0Y=
X-Received: by 2002:a05:600c:8b31:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdb2890e96mr36663225e9.9.1797695816632;
        Sat, 19 Dec 2026 07:56:56 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:56:55 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 0/4] rtc: Add StarFive JH7110 RTC support
Date: Sat, 19 Dec 2026 15:56:50 +0000
Message-ID: <20261219155654.97927-1-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The JH7110 has an RTC in its always-on domain that mainline does not
support. This series adds a binding, a driver, a MAINTAINERS entry and
the SoC DT node.

The driver is based on the StarFive vendor driver (rtc-starfive.c,
commit ebac2b5 in the StarFive 6.12 tree), reworked for mainline:
- hardware calibration and the default time set in probe are dropped
- wakeup uses the generic wake IRQ helpers instead of the irq_desc hack
- set_time waits for the counter to load the new time
- read_time re-reads if the time rolls over between TIME and DATE
- the offset rounds to the nearest step and follows the sysfs sign
  convention (positive = slower)
- the 32.768 kHz counter clock is described in the binding and enabled
- a stopped counter is left stopped and its time reported as invalid

Thanks to ziv.xu, Samin Guo and Hal Feng at StarFive for the original
driver.

After any reset, warm or cold, the counter is found stopped (the CFG
enable bit is clear). After a warm reset TIME and DATE still hold the
value the counter had when it stopped. v3 restarted the counter from
there, which is why it lost about the length of a reboot. v4 reports
the time as invalid until it is set. The invalid time Kevin saw after a
cold power-on is expected, as the VisionFive 2 has no RTC battery. I do
not know whether the reset or the boot firmware clears the enable bit.

Tested on a VisionFive 2 v1.3B with next-20261218: the time read as
invalid after warm reboots and a cold power-on, setting and reading the
time, the rate over 10 s, the alarm interrupt, the offset, and the
register state at probe. The 2000-2099 range, leap day and century
rollover were tested on v3 and not repeated. Not tested: alarm pending
reported as set, the set_time timeout path, suspend wakeup and drift
over hours.

Changes in v4:
- rebase on next-20261218
- dt-bindings: add Hal as maintainer (as requested by Hal); add Hal's
  Reviewed-by
- driver: make myself the author and credit StarFive in the commit
  message; drop the invalid address from Samin Guo's MODULE_AUTHOR;
  report a pending alarm (all as suggested by Hal)
- driver: leave a stopped counter stopped and return -EINVAL from
  read_time until set_time starts it; replace hardware calibration left
  on by an earlier kernel with software calibration at the same value;
  disable and clear interrupts left by an earlier kernel before
  requesting the IRQ
- driver: Hal's Reviewed-by and Kevin's Tested-by not carried, as the
  driver changed
- MAINTAINERS: add Hal as maintainer (as requested by Hal)
- dts: add Hal's Reviewed-by and Kevin's Tested-by

Changes in v3:
- dt-bindings: add Conor's Acked-by
- driver: add my copyright line; drop the extra space before the
  register bit field defines (as requested by E Shattow)
- dts: rename the node label from rtc to soc_rtc, leaving rtc free for
  a carrier board's RTC (as requested by E Shattow)

Changes in v2:
- dt-bindings: list myself as maintainer instead of the RTC subsystem
  maintainer (as requested by Conor)
- MAINTAINERS: new patch adding an entry for the driver & binding
- driver: drop the <linux/mod_devicetable.h> include (as requested by Uwe)

v1: https://lore.kernel.org/r/20261106175600.3877614-0-oo.hehir@gmail.com
v2: https://lore.kernel.org/r/20261108212826.15890-1-oo.hehir@gmail.com
v3: https://lore.kernel.org/r/20261109154501.63762-1-oo.hehir@gmail.com

Owen O'Hehir (4):
  dt-bindings: rtc: Add StarFive JH7110 RTC
  rtc: Add StarFive JH7110 RTC driver
  MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
  riscv: dts: starfive: jh7110: Add the RTC node

 .../bindings/rtc/starfive,jh7110-rtc.yaml     |  86 +++++
 MAINTAINERS                                   |   8 +
 arch/riscv/boot/dts/starfive/jh7110.dtsi      |  14 +
 drivers/rtc/Kconfig                           |  11 +
 drivers/rtc/Makefile                          |   1 +
 drivers/rtc/rtc-jh7110.c                      | 362 ++++++++++++++++++
 6 files changed, 482 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
 create mode 100644 drivers/rtc/rtc-jh7110.c


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

