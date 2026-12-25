Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201021;
	b=3uVI5YVAqBua1gjVonlgpPAf/VI4+5Q2LHNrSAD5wr46+oE7arvajMv6jm3O4MbuW0bB
	 A9rjrlP6lQjlrpUoK70tfmnzdHBJYjXmF5srjq5va7NEej+VxZUGziMQqLQPzlttbEZ0K
	 0dHy5Lp3IkGrs0nOZi64qGiv2zK8HYiFh95Kl3VBEhMXxUCzRtbcVlXfPupt4XLwoNZ7f
	 9tra199R0OPVzI8zOJQqOqd+RfTBnxzu12sjs8P5mAKJtQ/+i/ZXdbrcBSEOX+OQ4fLW5
	 LnVgg3ZaruIc76cOOd/o1wXgBDv40bTqt0ehZ5qWb35tH4Z+2bA9pCPX6NQClFn3RyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2UIdewZjRr87X556YRh3F/lV+XeQXGw6zTwy2ABKRcg=;
	b=dZr7GwD1+wTNKcpQaGOI3GqbA//6hJvWgkhHHVQENKBTnlA5vI91BZxF78w9GUrhS9p8
	 PBawSDHryYKq6XnOFVU5yIVQzRHHVht7JFy3GOkoy9y7OxsiEyqWvr23aVxeqD9ktPzTX
	 l+b4M0AoaZldSdl27PaIaQdu5hzkKUubF4YvTwl8hGfBrovi0rNel/MGko5Pxqi0+7ITE
	 0HplhZtpiEBn83hMoPuIXyWP5Ic8e4pqiS4lVjSK7AMtH3ncU2PQRN801HH0Ji0ASmacf
	 xUl+Fpm+rDo9yHziD50bP2bxXv/rulYhtk4Kd0Tdyy157jsNMKzB9hSi0aAIpC4N3zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2QynW2q;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CD6606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 12:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2QynW2q
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso4785155ad.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 04:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201020; x=1798805820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UIdewZjRr87X556YRh3F/lV+XeQXGw6zTwy2ABKRcg=;
        b=D2QynW2q3lR6aGT5emG3tO4YYO3p1+Vd96uN0391ky/kp54sWg/Nc8gZ577hr/VrPF
         K3IJODcxGBhIg6gTE/QVqQhtqaUInnBogQB8tPLm8+2l1Qhyw8JuJPCu26TcswPTk43f
         JpN+XgTvKA+1h52CxlhvXGmz0zSEffUW/EoLHVi/pKGiQa2R2RhJY6nE7Gje2HzvWmEf
         amcToB5TDZlcIzA4OffRKESwF9uS7TqfR2aucCXYdSx9ojviAb2Wfb9eCbO/jnJ9Vquj
         s7Fcn0p0/ftat2+7DPSniMq9p3W+LJeJOXw1Gge7nDx76srl5RROGj5qHrVBBB73uvrd
         b8fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201020; x=1798805820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UIdewZjRr87X556YRh3F/lV+XeQXGw6zTwy2ABKRcg=;
        b=dL/HXFDhjrs+IFmnqISNP9tQuPsSxpxcKzukRpKdCw93FnYLsOBE42OEiUmPYIZo5U
         HzXNJt0ljEki7jsu9ZoO45AOUso9W6J+YU/IPT6U1AOMCsX6shESjR9/ZZLKd1QpdvTG
         4mrkolFouKS4wC82Y6AHLdrpKNoN9HVHXyr/DG7CzY7ao5b9B02tBW+F7m8ycc4O8Zzx
         Ia/76mocKEJUlC+Evkig1MV4CpDnJNQo/VRC3eK5jmVZMuzJAlm3V3oOQVkeKMxP+T4r
         +VkQTerTBTs3ZsFd6+M4OjhgcXfTer2HhFbKCmPdmyeUEhyzfF51JYYYFM5peNJ2m+GB
         06PQ==
X-Forwarded-Encrypted: i=1; AL+hErHOXR8Qpjy42WhIevOT4ajfqk68yW1TTB0txeax7/XfqZaMzOp9BTBRT4nxgu9XNTR2a5ZmrBc8Rfhf@vger.kernel.org
X-Gm-Message-State: AB4q+uEHUydE4WvccDaAfjLS2viYmiTgPYWxptdXYRVQhwzYFV1ysKZ4
	NgQHdwMxieMsreqv1JOUeXBO+iBYY5Wzdoab39k7lnx00SjW0Nshc9Pb
X-Gm-Gg: AZFdTZdFgTmuxvjafjuHSRkvE4U+1o/PgCOgiz6cz9PgwIXy7srNSBTP25ULmnNihwZ
	9em+yXmRU5B/LGu/sqPvj4h1lHQLgx1g/tXUN5HbZ28isFOZUtHJ3at3Xvovr2HfEFmUl4opxZv
	fd+v+8ErEULkoy0HxuQqGPR2/yqDolIQKImKZSUqhm6llRWFWIyuaSuB/Bf8SOC4FDt7PuO6oTp
	OgsXqTsWmd2tyEu9vDEDEeK7cIHDJ+TSW/e4CH1TDbye6ax5O3BsdL3nfV2T0Ku78QgpAs3C9kB
	tpD9cDFUmGXlPug5BrkGMWC1m6W6dl/F5b36xzRDm3Uaq/I4IK5aX86ZWn0pTiHi+ubdoA3Iuao
	qbHAROnA/3O8438LrKr3zFUAnueVI0e9MuvrFOP5stl6ZZmgeiFymC3hhnjWeVyC43I6nL6+gxN
	PyH/RQTO8Hc0TydOx578pOZYQ1+IX/MrTIVJFrxHxr955V6ayTb750iSdVp3MyaQedSVnC3Tedv
	omWgnoGOwNGyi32DLrMEBZ+PAlHUncf29+cHFFvm3aZbPBwByWwquVURdhqhN4JgipcroSQawqM
	1XLPBD6xR3Ce0lusclw4hKurXzsVSNitZMbuIo/NSjJONRS4bY/POQfWN9uzCLXD8ylrkg9q4SQ
	ydGbzw9FnNe7rlB6VkXxVDZsKC04bxdJWd4bPe3BEPQ==
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id 98e67ed59e1d1-3bc15811df6mr3955427a91.65.1798201020268;
        Fri, 25 Dec 2026 04:17:00 -0800 (PST)
Received: from zhang-vmware.localdomain ([171.83.83.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm32687020a91.6.2026.12.25.04.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:16:59 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/2] iio: imu: Add support for Bosch BMI423
Date: Fri, 25 Dec 2026 20:16:39 +0800
Message-Id: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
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

Hi all,

This series adds the Devicetree binding and initial I2C support
for the Bosch BMI423 6-axis IMU.

Tested on a Raspberry Pi 4B over I2C.

I wrote most of the driver code myself and used OpenAI Codex and
Google Antigravity for coding suggestions, code review, testing
assistance and help with the patch descriptions.

References:
https://www.bosch-sensortec.com/products/motion-sensors/imus/bmi423/

Thanks,
Zhang Zichun

Zhang Zichun (2):
  dt-bindings: iio: imu: bmi323: Add Bosch BMI423
  iio: imu: Add initial support for Bosch BMI423

 .../bindings/iio/imu/bosch,bmi323.yaml        |   4 +-
 MAINTAINERS                                   |   5 +
 drivers/iio/imu/Kconfig                       |   1 +
 drivers/iio/imu/Makefile                      |   1 +
 drivers/iio/imu/bmi423/Kconfig                |  19 ++
 drivers/iio/imu/bmi423/Makefile               |   6 +
 drivers/iio/imu/bmi423/bmi423.h               |  14 +
 drivers/iio/imu/bmi423/bmi423_core.c          | 276 ++++++++++++++++++
 drivers/iio/imu/bmi423/bmi423_i2c.c           | 117 ++++++++
 9 files changed, 442 insertions(+), 1 deletion(-)
 create mode 100644 drivers/iio/imu/bmi423/Kconfig
 create mode 100644 drivers/iio/imu/bmi423/Makefile
 create mode 100644 drivers/iio/imu/bmi423/bmi423.h
 create mode 100644 drivers/iio/imu/bmi423/bmi423_core.c
 create mode 100644 drivers/iio/imu/bmi423/bmi423_i2c.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.34.1

