Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147147;
	b=LsEj+WjXy6mkytAG7mVI0SrI/j1a9G9iJJVwCqtED7yI0qWioUurr4y+wuI+Rof3wIXq
	 8+Q48aifXubKnhr2ZaqNm9DfrXUHeWFuUWELY3TOkY+l5QXSvHUZZ9BZYbMA4PvJ+09XG
	 YqhAaCKyD8nY/94xJcnodJcPoJJBD2ePwcnm7b+Jeuc4WOarjJ38oJVGEFUzmZICJ+GWN
	 YxjlJNoYQchfantTWF2GTVQ2M6rFUnKnR8bzbyQhpt4CPc28DOFGaMKlAxvlT1fAUZfKz
	 A0Sznu86AAZjv1RkQGmfyNyes/N5qaEsOiFEZIZT8+Rfo2oya7GcE54Ry7gGntepXDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147147;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=5zbR9xNCzowA+AlDCBXYHq58B8XgaKiq+n7OG4Xo9eg=;
	b=oPjXCeK8m2ZWxia5DJ4h4VZ3ktA6beplvIgedK4hgUGHLNyc8MrwTdNkcJCLKX7ME0l+
	 rRxd1VC/1WzTj73VZ8378hf71OVoU7TjTOopSjfJPlavbwiidDCvpyygk6wpRo0QaP1UA
	 7bNmK1YNwtjsJqcRTl8NmSz1rtTJ3dw2KNtzjVC0oV2g3lCY1a/N1CwOhSdh7Txeg9NMi
	 DxeLt6SDZr7tgsixZl1RTX2U5tG68knDz/07Sj5W1CW6WJaydI8BCUPN/C6ZBMFiPvHtq
	 8KOAmtq+0gTP2n169xedfkNNLy2lqL2ALfQQlzhrwNp/2VC5UHE0HcL6rRXXTuXSmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZAdFQeWH;
	arc=none smtp.remote-ip=209.85.221.227
Received: from mail-vk1-f227.google.com (mail-vk1-f227.google.com [209.85.221.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E277C606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E277C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZAdFQeWH
Received: by mail-vk1-f227.google.com with SMTP id 71dfb90a1353d-5eae1276409so4322106e0c.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:45:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147146; x=1796751946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5zbR9xNCzowA+AlDCBXYHq58B8XgaKiq+n7OG4Xo9eg=;
        b=kVXxKg1GaP+TTx2oXK5DAm84IJtSjjEXiplYW47d/Hh/HHgp8tXw/fU5v/gT3GPg3H
         NO6fFNRLrVyuUtMZDQtHQsyvfmDeiWRJ2CnXNlLDQhnWa0T1Tvgfqzwg8j5rrjngHVHa
         EmRQ2FcWMjQ8ll4JDd01gduyH7+r4Fhisd+V03+dr2IVaAx3MyAgpK2T+pE8jyxiGcFq
         hKQjzzvEHAD9nHMqZHx5j1eGi8hn6Tz72mj+UmnwI6lbOUrYaODQqgqO1kBBTg8XiuZ3
         otcoMU01TIu5xPrnSBQ26mK9G/ncOuXwBR+K6iDEXs4pMdi9QF2Ee7bCNxdsZCsOktHA
         3XDA==
X-Forwarded-Encrypted: i=1; AL+hErGuxWJj3DflHpb6YP44Msh5QORrqt7kgUh2g/cNmnoZ3CfGi31XIbZbOo0jQIVRW5I0HH3BzQbSbtej@vger.kernel.org
X-Gm-Message-State: APuU4Z8qiXT0Fp2wAu7Zz1/sYNuiPdvsaJaStBDRIM+aA1+7fM3VF18d
	K7w1MALVq+gPucQEpDZqglhnkYbWUtFmbbI8uaS5YZ6vgjprXmEKqWRoqRa/oVgmyezK11zmzMU
	nlvpupuyRvjgTFhnkpPptN6tbjxQTRSIocGtp3+JPDgZd1OtqdkBtotNeGVh9YYEoKgqgZQjF8I
	L7+fVgnnaiXaR3sZgH6624MMhiNt8wip/GPD2gFD3y0IwKme8j9B4gfPyzttQG2/xvHLfMxH8NJ
	wYRitb/n3XWz8wS7oONNQ==
X-Gm-Gg: AZFdTZcpNw3iIjlleGRDUU+oL8jWOJBgi3pirENM7rW8yJne4Wy0XJ6rCDkVkBZuUz5
	hzJcjj3kDieu7dXuZpbNMhFvCwS46M0pX7WlcMcufmXEu6fv+8w/sZPpgIdNPpL9pkv2lf2kvnZ
	2QGATsKEAlVjnHHhygPsha85G4Ikcf6gOa25kzXo5D5n8PaATKM9H2BtnF4teL4vNoO17vJEyPX
	TIE6C/25GcXmjcEKOrOAPl3G9vSZoHzB7FP4/XjmIzXgWQLjd0etbwzPjqaYzmR2eVmUXSJvYjt
	tIPYpkxQlehI3l07+w4MJ7OQSkGbTAOGFXacVbcmU/JYfh2zx7TP/7LsU+dKyX8WCjk4ck4bfjX
	Oqg5OAextJXrg8YC/mWu8eqn9mRz6ozTsGFiqZaQ7PWbd2A5lw7eUyRksUXbjmvzHkWixhepquN
	om+9TKjT9z2Zcc5RyI4hIV2/t7Rl7IL2brJFpUxrKMOTU=
X-Received: by 2002:a05:6122:208f:b0:5ec:c3ed:7d99 with SMTP id 71dfb90a1353d-5ee8aea67b8mr23593856e0c.6.1796147145702;
        Tue, 01 Dec 2026 09:45:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e170197sm2903516241.14.2026.12.01.09.45.45
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:45:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67dcb5f084cso21930037d50.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147145; x=1796751945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zbR9xNCzowA+AlDCBXYHq58B8XgaKiq+n7OG4Xo9eg=;
        b=ZAdFQeWHvr8BwaoMD4Ew1hkXMNRG6ZOv1Obz+S1YxeJY4cRxvO0AFV3PfZqJLWdh/7
         NXFH+t2qBRaJ2Pu8++T2pFG6sXmBk32/5a3GGLha/93XkDDya4jmAQkAVeqNsZ1iJGjd
         wMm4veBtJh2uwrDKH7rNrVvOrpksqTqnBNLEM=
X-Forwarded-Encrypted: i=1; AL+hErG561lxP1640QX4su/32IMU8zgedIN3pqZGEBYmAV3vkNNTLdbrFMIcWCukJGO5yBLjFNBtBjMIH1qR@vger.kernel.org
X-Received: by 2002:a05:690e:4396:b0:67d:b585:87f4 with SMTP id 956f58d0204a3-67df444c4a5mr8132949d50.93.1796147144825;
        Tue, 01 Dec 2026 09:45:44 -0800 (PST)
X-Received: by 2002:a05:690e:4396:b0:67d:b585:87f4 with SMTP id 956f58d0204a3-67df444c4a5mr8132931d50.93.1796147144401;
        Tue, 01 Dec 2026 09:45:44 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm327221356d6.39.2026.12.01.09.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:45:43 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-hwmon@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH v2 0/3] hwmon: ina2xx: add support for TI INA236
Date: Tue,  1 Dec 2026 09:45:29 -0800
Message-Id: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series adds support for the TI INA236 current, voltage and power
monitor to the ina2xx hwmon driver. The INA236 is electrically
identical to the INA232 as far as this driver is concerned, so it reuses
the existing ina232 configuration.

Patch 1 fills a documentation gap for the already supported INA232,
patch 2 adds the ti,ina236 compatible to the binding and patch 3 adds
the driver support along with its documentation.

Changes in v2:
- Add patch 1 documenting the INA232 in the Kconfig help text and in
  Documentation/hwmon/ina2xx.rst
- Reuse the ina232 configuration for the INA236 instead of adding a
  separate enum value and a duplicated ina2xx_config[] entry
- List the INA236 in the Kconfig help text and in
  Documentation/hwmon/ina2xx.rst
- No changes to the dt-bindings patch

Florian Fainelli (1):
  hwmon: ina2xx: document INA232 support

Yuval Raviv (2):
  dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
  hwmon: ina2xx: add support for TI INA236 power monitor

 .../devicetree/bindings/hwmon/ti,ina2xx.yaml  |  3 ++
 Documentation/hwmon/ina2xx.rst                | 28 +++++++++++++++++--
 drivers/hwmon/Kconfig                         |  3 +-
 drivers/hwmon/ina2xx.c                        |  5 ++++
 4 files changed, 35 insertions(+), 4 deletions(-)

-- 
2.34.1

