Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374350;
	b=yyeHAe97hKZLNwUVUyI+5KBl1hO6eE+0ev3osN6y675lI/eYvfjzivqKAL8gWd+0Vs/o
	 yb+vblwYYzfAxGN0jSfjc0OE9FDA1yV/RU7CfCoEMiB9/ye3U5zeKTJDbFwDnKVfzUfuY
	 itBF6JdgBmGRcjxKDq8UP9AbV+5cqwZCJPLe+vBCgfXii/EOsrz12xnm4vq+tz1DGxhHj
	 1sy6wIQN4dxoA7e+EIeGqefQZauFtOkR+pAWMV24NT6jbPWKpvGr+WS+shrbBU/FKTbwf
	 nbXFiC6GKXF1LpKH3BBW3Ya5eZwsKbMqhKnWPCXfkCL+P7g9BsZwNqouKld1F8TkUKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
	b=GD+ImzJ8SkLgK1gUaioVq30mDUupkJ2D1onLKEapSuV755vCVCX4GXkvBstKYBc6rOXM
	 2T51GZ1CpTfVtV4jlU3yPMeVarc/9vbNHO8XwabUYJF5KTLr4J5ubPDCNI7Ab0A2o9KYr
	 M4viIUcEYFoXTckCniA/pTFlQhZ1c329O3iXNQbCVfAP/DvNIPtdsopKw4FaUvh24miR6
	 YvY407OOU1pG5kGk1tFeVc2KKK/WCteS3DEUUxxVuo311R5GWGGwvD44tjyXyfvNDciEd
	 xyEgePsjtXj1NfP3O9I020SFJgPHS4ZiztiiF6sSp8clG/I71JGhVMoUEfqswTXvX/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJjyVb5S;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA16606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA16606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJjyVb5S
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10546075e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374349; x=1797979149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
        b=GJjyVb5Sl2mx8BqnWkn3f1jRIwGsEKJAKM7DvtMB/iG7NVJPLvX1MqludinSmubS1S
         +IWq+vhgqrvIaCqJgfe5ZgwqwoxTInzdPB5bkS2OrCchZvDOTdzlVYflDQZ6usljX/qV
         hBdPt/PnOBbwnklqWJtNB/xPze6ZEcGP3PODXQoR6IRMx9Tnph5lBpudJbEdNqqt7IWW
         GEt7rKhv8AzKTQsLkagYg3VMjwVyJcWumUV5R2yha5h3Y0ImTQxWFa+wuoGBGTr/Sopf
         f+ZQ+6kmFGCykZJJt6OOjyK2q19SA3vQuwHQ4Lc4EwWbK5SKH+7aljnr5NM+fzdZPbra
         rbvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374349; x=1797979149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iIR6jEg9ZddbaoPjxDjsHtL7gLDmm9qBI2E4JxLg/To=;
        b=dtHoKSrfvqidBfHyzr9Zw72h6HNIKHyp9tEHEEo1KfbulW1qQh4KQNW4Hz6B4Q0c0p
         xAIEnlp5soc5ANXrdrdTi0f+Iox22ZxJxXnM9x5TOhtLo9UaYEVtMKSEd1fFH2ElMh+o
         /0PFryGoiMA/BE/nYvUR5KVaEbb5XF13IRrUckQBb9gPV2leizJnd1AR9Z0EbDyk+Urs
         HnuMIWHZ/c84FrcMVKDvtePVa5PnKNADrln68yWErXLUOlgKEHHAjclMfZPeDHfUCLRH
         eEvM+/E8U5RUInqo4OqPH2F6Hd7k53aIgYGcFhAmKS1Jcw2id9f0vm0uG7EKFUmdt+GJ
         FhCg==
X-Forwarded-Encrypted: i=1; AL+hErFifzqQtW7DCXY4XUfW1lKtLxCOYTHg6eSDq9gcIAC+3jHtOGeb09jkHqfWtyXMFdF0SHIeX15sJH0S@vger.kernel.org
X-Gm-Message-State: AB4q+uFcL5sV790eXgVanbHSeqcj14hpXt24V0KaA7I5Nk32sTof4gaO
	plXk8nlrxema5fivY0C6pR4Deh14Gl+7SsO/F+y3G7HaioAw1IPkcwj+
X-Gm-Gg: AZFdTZcYb8NL8W23ojpzg/B1HoJTPDBsFwa5nXD+Kxy7O6rEONo21LGG0M/dXV7n6Eh
	vKsiqmHGJaxnJJIvI5rVOq50zMlw1QGnvnt8oelKZ7b7Xrp+km8JUXeuxJBKMntplUEI8FUdMN4
	jGYSAZq8J9iPgQMVePNY3N97NpFq0/0H1xFLDcEBql6yhgEGgV12r8qc28cMaq2x5+VI8jKZgw+
	Wk6mTsq5EmQ4b1VtCyNx+UlQg9jbwlphg93XuSNyVo466fVgfRbpNw+XZ+n1zdhHidetNisAGrv
	PXwO4N0bukmPwTo0NWh82soSdQT5Pw0vJgJjHNGxOMnOp2s2vMlHK0SnpDSrSR92TXK+BDAPilZ
	yrUSWYSL+SlPqG7Xsojimtld0O50xd0r8JUR4Fmwl4007UIRf/dYH93Bb6U/BHIHWF39eJG2fEM
	TNmqCnB9rnXOPDRDkDiKm07Bglf78MZbuahRa6kYRNgCqKAjK6lyqaW/W5443EluFKBSY5XmqOX
	Rnkg0urrNjSi51CeiFQ1/qWq1CiGHGMtaDqzAhTNmEeUBDhAAP57Nvmx5xODMyO/0RAquzKIJJ5
	d9vaHBEXTmLP9Kijk/8yKnJ3Tqg=
X-Received: by 2002:a05:600c:8582:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd92d0cdf7mr9947325e9.9.1797374348853;
        Tue, 15 Dec 2026 14:39:08 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm70770315e9.5.2026.12.15.14.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 00/10] bcma: Support the BCM47622 WLAN bus
Date: Tue, 15 Dec 2026 23:38:57 +0100
Message-ID: <20261215223908.177979-1-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a bcma bus seen through
a 16 MiB window (0x85000000 and 0x86000000), but the enumeration ROM
uses the internal addresses from 0x84000000. The cores have revisions
of 128 and above, there is a core with a slave port at address 0, and
the 802.11 core has two master wrappers and needs an FGC pulse around
the reset release.

This series converts the brcm,bus-axi binding to DT schema, adds the
BCM47622 WLAN compatible, and fixes bcma for all of the above. The
ChipCommon of this bus has no flash, GPIO or SPROM for us, so bcma
skips them.

I tested it on the ASUS RT-AX56U (BCM6755): bcma finds both buses
(chip 63178), the WLAN driver from my RFC binds and runs on both
slices, rebind works.

The DT nodes come with the WLAN driver series; the power domains are
in my bcm-pmb series. Jie has similar bcma fixes in OpenWrt; we talk
about which version goes upstream in the RFC thread.

Changes in v2:
- binding examples: gic stubs without compatible, no pmb node, fix
  the order in the required list
- out of window extra slave ports are dropped, not the whole core
- interrupt-map uses the bus address, like ranges
- more checks on ranges and EROM base, window check includes the core
  size
- slave port at address 0: skip at once, do not try it as bridge
- bcma_core_is_enabled() checks the second wrapper too
- readback after the FGC write
- BCM47622 match data under CONFIG_OF
- Fixes tag on the revision fix
- split out of the WLAN RFC

v1: https://lore.kernel.org/r/20261213113411.2139181-1-wafgo01@gmail.com

Wadim Mueller (10):
  dt-bindings: bus: Convert brcm,bus-axi to DT schema
  dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  bcma: host_soc: Add support for an embedded WLAN bus
  bcma: Translate core addresses through the bus ranges
  bcma: scan: Fix core revisions of 128 and above
  bcma: scan: Skip cores with slave port at address 0
  bcma: Add BCM63178 chip ID
  bcma: Reset the second master wrapper
  bcma: core: Pulse FGC after reset on d11 rev 128 to 132
  bcma: host_soc: Add BCM47622 WLAN bus

 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 ------
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 152 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 drivers/bcma/Kconfig                          |   4 +-
 drivers/bcma/core.c                           | 108 ++++++++++---
 drivers/bcma/driver_chipcommon.c              |   7 +-
 drivers/bcma/driver_chipcommon_pmu.c          |   3 +
 drivers/bcma/host_soc.c                       |  51 ++++++
 drivers/bcma/main.c                           |  37 +++--
 drivers/bcma/scan.c                           |  79 ++++++++-
 include/linux/bcma/bcma.h                     |  15 ++
 11 files changed, 416 insertions(+), 94 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

