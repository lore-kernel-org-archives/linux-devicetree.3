Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147150;
	b=U9R0UvL6HZtn6T1zLz02y1oaRXs4f6AyBB5YoFBZjfs7O2NfjmeqWkvaTdFt/KoJcKfz
	 cSL8ZPKb8FaZBfvH4DjSJWMbeD2yxN1LYaJRdeTbt6HylKejaKTZodJI3bAcmFCc2lMeL
	 dpZ2j1MPc7BXbw5GstDeVJyL1w0rCurCf4jfdUiGFL82LBHvJOGyiYJnsOhna7F9lzruB
	 YC+Tnf0RHcbvjhQgF4V8IsFKyOT2Lz/P9ofPiKsBazqUuMfrhNEXAy4+fOHdPBltmNpYV
	 CW+6Cuxeodcc/B5VqJPCJx5ObJhWkhSZu/h7hC7G4z1ic7q51cK+wJzmYxdx44pef9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147150;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=qiELqjFHcTGq70VliYX4hcAT11RijcEC4e9vjrpbyqs=;
	b=kIGfs/iTwp4P6gUmeJQVXIzN+uG1A2nRMsGv5CjeRN4yNiETlvbpmkK3VdyuMsyC4xdI
	 IwLx1DzCuAAl4RU3svzWYO2Lx3bVW83QVduoYxSeLI2rVzhKa9XsqDsgOX3gavn+cfgJD
	 JUzNJdz2BLpVykWH+rcNC2PpPv4CfCXHL0/4AaqnXEL7tC3SZ8j35Mshnt/UIf/PBPk5c
	 xOiPv15yC1tu5aBPED5Y97LP7nGl17laxxqGnaOYJO88/q0w125g0SqRPIj6QqNy+GCgy
	 2+kzac3MVOALquYhkoyEUR60y8E2010LKcY6gKa1HH4SjQWHOpPQ7CVCOseAPzlRi1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AYqJ4D70;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F695606A338
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F695606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AYqJ4D70
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-380c28f9e35so12785275eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:45:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147150; x=1796751950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qiELqjFHcTGq70VliYX4hcAT11RijcEC4e9vjrpbyqs=;
        b=h6mHNR9YaTI43bazGb/jai+Wpp8n7wKP9qfy1mSxaKhC9C9ua12OxQuB3xRInQpnif
         M9S+tuPY0xLAeX1dMANsZ8GwnMoSnvGKsgYIb3ylNOf6ltF5wONHddKqmQczr2HbTRTN
         wQbklkAGYg2uUDjDMrD8wgaHVlSCp2vJ4q6f7J2PKN944M1PnjpOaT7TBEwjjOoHGi9L
         G4Usv0yA17eH7Da1BWDZC+LsPRJq7DSlIHUXXSviBewL34MhTKxPAGLWkrodIHp7x7ll
         wF8O1NUMQzGS01QNZDBUX5Wz4GUoXePUqF5Yje5IQyPuoA3dmJGJg1dqesZPRcS1XKG8
         /rxQ==
X-Forwarded-Encrypted: i=1; AL+hErFfpB4KuRzLCMWMghqeKMu3+o9F+UhuFsd6Ehjud5Z7/tQLXxbx6SXQ+cMsGvG3w49d3SPNEBvj2lSG@vger.kernel.org
X-Gm-Message-State: APuU4Z8KEzG5FhHGglzF95CkLiSQ5xVt9vNeEB+wzIND62VNeMEu9KDs
	ibRPCFIhJ7vUeRrt3EcJSXNFC7Y+NPPakocfYps7XEr6ncMX5KX5Tz952aZYdbqpHOjG/dXjO8J
	WFmci6LmcDqT8mj7A1j98wL6dZrl2vSwKPsXwiqOaEO8vjZcI3CqJO1SeWuYUgHe+xIZetoqIn0
	Qm8DIsUm1t0GyqW38pa5DDlkDO+G4S1BRkvFmIMUKYfB6vendBfIdLAJNh4maatXnFThaIj73C+
	+6DwcOF7GpuufDhWnNVvA==
X-Gm-Gg: AZFdTZcxL75cM+kzYwNAzE7gxuISU2dWNjEqOo8vQx9cYD78e/80ZtNE6IAdplNakVd
	59nC+E98Od2ky3wQEWbhs1yFgvZbBbUm7E4XI9Fpa3giCvDTZ/1dIE3nyzXIiaUGj620rZ0I65A
	89pCINGUy2TTO5L3OuK5VXe0G5CbF6eAIBZzgQjG2r4BANxacxw4KFYdm6+dvl2Onqmoj9wwWl0
	44Oyb95LICh06ZsmEWAEcAQpK7K94oyQMcKykqGJvYI1tGsSUoN2CWC8l/dHm7aewoPq+K0iUCj
	hOdJJ6T+bMBDOy5Es/5FxOMKV5Lnu8Yqlz8GFo0q/rBdPs50tVLHFJNaQxdBK09s6+TDHQjHcS1
	dnOKP6HGQBSYQL4DFZrSxDngr8gdqUvYg6MC/NeNoUSvw51dI+2BXJR7T7uMoI0kgK6scjkyiCa
	jSpYiM0OTd+hTPRuEwX2d9b7ULMbsLH1j2w77jOUnw
X-Received: by 2002:a05:7300:e908:b0:386:f332:951a with SMTP id 5a478bee46e88-386f33296e3mr13430190eec.13.1796147149344;
        Tue, 01 Dec 2026 09:45:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386d2f538besm3677616eec.14.2026.12.01.09.45.48
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:45:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92125693bc6so235224866d6.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147148; x=1796751948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qiELqjFHcTGq70VliYX4hcAT11RijcEC4e9vjrpbyqs=;
        b=AYqJ4D704EwpP0CuQrE+i/h1t/kUzXx2DzAjoTIAyyS/F/bB2XQXc9NIB1jrmEKPtR
         EBgTaSl7yGqIAeURX3X18f1NEWOKBYSSM0xdWobN1eWUpL0EuByc7pG2+Hjc+S7y98fi
         CQoBGc9pui02SWhIH5zI5iqVvM+1HbHoAFULw=
X-Forwarded-Encrypted: i=1; AL+hErFjaZNwnNDNfedlzVCUGAOt6omtyh6EHG85nUR8FZwsUyMM3/Mr2NHTNL6vvW7B4+cTZkUUVeEYuLpy@vger.kernel.org
X-Received: by 2002:a05:6214:458e:b0:91f:1fb1:850b with SMTP id 6a1803df08f44-9212e10f95dmr733337266d6.29.1796147147588;
        Tue, 01 Dec 2026 09:45:47 -0800 (PST)
X-Received: by 2002:a05:6214:458e:b0:91f:1fb1:850b with SMTP id 6a1803df08f44-9212e10f95dmr733336636d6.29.1796147146944;
        Tue, 01 Dec 2026 09:45:46 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm327221356d6.39.2026.12.01.09.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:45:45 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-hwmon@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH v2 1/3] hwmon: ina2xx: document INA232 support
Date: Tue,  1 Dec 2026 09:45:30 -0800
Message-Id: <20261201174532.3114634-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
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

Commit d1db9b08fbf3 ("hwmon: (ina2xx) Add support for INA232") did not
update the SENSORS_INA2XX Kconfig help text or
Documentation/hwmon/ina2xx.rst. List the INA232 in both, including the
supported chips entry, the description and the alert/limit sysfs
entries.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:
- New patch.

 Documentation/hwmon/ina2xx.rst | 15 +++++++++++++--
 drivers/hwmon/Kconfig          |  3 ++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/ina2xx.rst b/Documentation/hwmon/ina2xx.rst
index d64e7af46a12..78b8bbf936a2 100644
--- a/Documentation/hwmon/ina2xx.rst
+++ b/Documentation/hwmon/ina2xx.rst
@@ -74,6 +74,16 @@ Supported chips:
 	       https://us1.silergy.com/
 
 
+  * Texas Instruments INA232
+
+    Prefix: 'ina232'
+
+    Addresses: I2C 0x40 - 0x43 and 0x48 - 0x4b
+
+    Datasheet: Publicly available at the Texas Instruments website
+
+	       https://www.ti.com/
+
   * Texas Instruments INA234
 
     Prefix: 'ina234'
@@ -99,8 +109,8 @@ interface. The INA220 monitors both shunt drop and supply voltage.
 The INA226 is a current shunt and power monitor with an I2C interface.
 The INA226 monitors both a shunt voltage drop and bus supply voltage.
 
-INA230, INA231, and INA234 are high or low side current shunt and power monitors
-with an I2C interface. The chips monitor both a shunt voltage drop and
+INA230, INA231, INA232, and INA234 are high or low side current shunt and power
+monitors with an I2C interface. The chips monitor both a shunt voltage drop and
 bus supply voltage.
 
 INA260 is a high or low side current and power monitor with integrated shunt
@@ -142,6 +152,7 @@ Additional entries are available for the following chips:
   * ina226
   * ina230
   * ina231
+  * ina232
   * ina234
   * ina260
   * sy24655
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 9360a43371da..83916de08ea3 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2456,7 +2456,8 @@ config SENSORS_INA2XX
 	select REGMAP_I2C
 	help
 	  If you say yes here you get support for INA219, INA220, INA226,
-	  INA230, INA231, INA234, INA260, and SY24655 power monitor chips.
+	  INA230, INA231, INA232, INA234, INA260, and SY24655 power monitor
+	  chips.
 
 	  The INA2xx driver is configured for the default configuration of
 	  the part as described in the datasheet.
-- 
2.34.1

