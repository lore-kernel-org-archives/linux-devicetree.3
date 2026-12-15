Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374340;
	b=3/uwsqyFp+UhSn5xS81B9QuZX//sD+D/koVzK/JBVmBtXGPIHqIvxk5QvdU9kpftjTQK
	 7bg1J1Va6/TLr7wt6LVdyrGlWR1DsbKYcxyuqBkYjQVeprxwXfess63pD3XzYECYuGDNC
	 utsnT8Wr2pQ5Upjhkf5K1RDEUlxULDfQqC1YQQHTpU2I3xlxJif0+SkxKiq0+RJNxTpcq
	 J6vnINVKb1fBY40e7cbsorpJpwqz+2LM9akKkxXUJ3G5ocUCf+MuvdVjy5QkAreZtXcJ8
	 TN8qNXmgO3m5s3reTmd+58RZi6pVvfT/liKF1SAwkNn48TYGMJmJDq6b0yqcBwRSfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
	b=j9enIwaO+BHWrTufaiB2OUES1Qv2bfw/GxMP5UjszUsexgZst05mthKsnbP8cUIykisi
	 XMtzoufAUB2H4/LM/61TBIMm05MRNWMZInz4b7dCgLxQCAjzTYlbZpz71OHvm7lv3CZSd
	 rSvi5WsZiAKLMZL0LjGt3EORhnknpT07U51/wpYXlbTpLuHKRNp25hdCrqIQefpP4xzLE
	 ghJ4Mjn5bdFFU6LDsd/wNabnFPMGIM3tehUOILP4LPUZQMY6EitK9PpuzLZchd9feBknp
	 fudK9vmz3KambbPXIna2PA+GCAtoJFd4o1AvkazoXXCyMbmmV7Vz6mTCrWBbJ0UExrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=By86fEUK;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CDA606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=By86fEUK
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa5103so833853f8f.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374338; x=1797979138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
        b=By86fEUK70vyWnRmKOeJG6KTPi6HaeqcdusXgZhJpBWVA4+ijaoRE20fkwoE5JUKdx
         TPWZdFFcm4xYmEToU4WOXerQ6LAc9u021lundcqVzorzf0Y7Rsi6jN3pdi+4L+GMX730
         havma9DWDGk5iC+KPrp4os3kFZ1YX9Ktf4zqirmItrDwZ7VdqPaEmXetW7bcLkQLBCvu
         TaOV5tTJ/r+YsrdHGBs3SPsDWP9ZIxVZJi6T/vOx1BwsI9Qwafcf7Gl253BORc2lvlhr
         05BAXR6ghdsGDB/AI9zmBxc1pgvMbWo6pMZHhrqONOlgVG4MgCAktGlkxd49lY6EMTn/
         WQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374338; x=1797979138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
        b=GVpCRlRIXsVdKrGcihPItYBodJ4lLDc/7W8uXXyoNKHQxFdXXWHvttiSXldTkoaSVG
         0H0gXzePdxoRzsdW1dI+y31deHwH/ym8cO9vuD990kQgGZ7iWQNI19jDEWM3sjwAzSfq
         qPxa7nja18yzjQ3pdNH7Vgx89uzFN0XgWUXyrnnRe4YC2bS71ltCsOQUA+EWqCMl5P3U
         gfuN2++E/aXiMOQeImDp547cDPKIKHCT4C8TEiM36MTkF4w+m1b5R/DWcyWYwdLsS1NG
         jsmscBxaxolgL8zNbeALrbB3arZb0PavJ14i1ieq9Fut2JWjwMbxX0zQIF6yyhC9JR7m
         VdKg==
X-Forwarded-Encrypted: i=1; AL+hErFGwFNLUzM1ZKX3tFBBfzOsUOQiJZ5pbje2178pMnmzoTtg+Ydl4SzRWVEW+i6Vei03WJGZ10MKJ+rJ@vger.kernel.org
X-Gm-Message-State: AB4q+uG3RxZ5BX+Oxv/piIDpEwRUr6RrWLlT2N/+gvvRAkPraGnZdY6C
	k5Nwd5wr/W9wb4Rz/IXyIFK955rBTC7/fg9VIptf9l22pTmtU2rybBJs
X-Gm-Gg: AZFdTZc6CvFykPHNXlc6TcPnhDl824mkgKG7tspOdx9vEMWRtu38olIda0DLw3hK8bv
	2yvUH5iDstsjdkOKZaZMbz3Uche8afs4fDrkR7daK8OMlUhW04ILQ55e0IgzEs+zDYKcVvY0lo0
	Rvzp1KSDiHKGVlrItRqhxeFBBTR1/vgAfXvS8kT4vyiikFxNtKG/z27ZUnKvg+kDyxJfWdK5fLL
	PUy0iTn7iNBtc9nvQm/LrXNTcIScBQ7ZOQR+qYt9MZr2bbDjQmAIr7XYo17iC5LRnGTrfxn0tNs
	OPqwtpx1CcbjfZJPiS1iDf0ePqDNOyCgrQ/PToXTEC2Dq/Ra3D5vD7EvYl0MRhMoBL/aLMNmKH1
	z4ccgeAgzJvp7fkXd0QWktW5O2yEMh7azPF3pYeU3MeNXV5e+z9y4pHJQQ+MYVTb3RhuSvMP/Mc
	7bTh12I3059Yy/aa/5esumtbGLusnKuxZYutvnVJZy1yIqVWl/kN2O4bMKaR0rw2yqKjS2B/nEk
	03Fetewru6rByWUio43KP9NoxxWz4o8nl+QmUffGzUo2BMjYgYyMTmQ2X3ZKGOUqwiY/SA1V8EW
	K5Rnw5ml0XXCE9579BsTRkCQcLs=
X-Received: by 2002:a05:600c:1d2a:b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bd936aa02dmr6723025e9.14.1797374337771;
        Tue, 15 Dec 2026 14:38:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm1230157f8f.37.2026.12.15.14.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:38:57 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 0/3] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Tue, 15 Dec 2026 23:38:53 +0100
Message-ID: <20261215223856.177803-1-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices, each needs its power zones on before
the bus can be read. The PMB there is reached through the PMC3 keyhole
registers, not like on BCM4908. This series moves the SoC specific
data into a struct and adds the two WLAN domains. They are always-on
for now, because a power-off needs the PMC firmware.

I tested it on the ASUS RT-AX56U (BCM6755): both slices power up and
bcma finds the cores, unbind/bind of the WLAN driver works.

v1 was part of the RFC "wifi: brcmax: Add driver for the BCM47622
802.11ax MAC". Jie asked to split it, so the PMB part is alone now.

Changes in v2:
- check the pm_genpd_init() return value and unwind on all errors
- poll the keyhole with 1 us delay instead of a busy loop
- split out of the WLAN RFC

v1: https://lore.kernel.org/r/20261213113411.2139181-1-wafgo01@gmail.com

Wadim Mueller (3):
  pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
  dt-bindings: power: brcm,bcm-pmb: Add BCM47622
  pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains

 .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
 drivers/pmdomain/bcm/bcm-pmb.c                | 278 ++++++++++++++++--
 include/dt-bindings/soc/bcm-pmb.h             |   2 +
 3 files changed, 259 insertions(+), 32 deletions(-)


base-commit: c27fbf5a02c3b0fb7834cc0561a9764e283b67e9
-- 
2.56.1

