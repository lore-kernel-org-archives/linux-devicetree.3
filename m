Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619055;
	b=xsxzvxcO+9Wk3vW+ycA+8JpqKrH8LWwmUuxWCq4hcCe8ZolzwfNkQxtUtF8yweMyxFE+
	 iBhHoR2PLcFRWCYnG5o0NZIK5zCz9I8Y64OSMWoYXgH4yym3If5htwMPHmrZQ2tV0E6J9
	 pmASffEufbR5jJTpoIFysZoC8sgg2/1kHtlWts2PSm4TmLwsDVBPi9DmvyUr4LxEHqx1n
	 rBw/EHQWwCHekc6CDIn9wuJ4PLuQcs+loAwJcQimltVp4JHxaNi7r36lDNGev+X/q8cEW
	 gAdZQmybbUig+8UbTs9V8EbBL0e+yKY0+XGDkMQC3N2dA8a16o5Jj/056iyv63fm0Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
	b=enyoR3c0cziAXWFLhQ+InluFzUDpxxtaH7cYFp384/effjSurO4DunPI2PmHknUXoGdo
	 7IL9BFhn9EXn52LVz6+fI6Q3ncd3/TUIT6JHYnnp0PwKftp0bjRCoEvXcAcDNyTzjFjVM
	 lbNPHxPuU2PKZ2E9ERFb1JAMKZcYBFaaEvz+WyOkSiwH53gmc0HIJMK5xGgNnujzC8cnM
	 JK9nM3Hrjiztbjgdz8fyKT5M3CxoRoBeZnm+sek4kXdVB1MFE3Cc1j4T2iVdt0BY+8mNr
	 D4+udKQxUk4WXJ1Yec8UQAG5887+Sy/beDaY9BNpViVtEWt9HK6KF3w/bbi98tPs3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P59Rf5yF;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E672606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E672606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P59Rf5yF
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7656669f6so40465585ad.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619055; x=1799223855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
        b=P59Rf5yF+moYcYM4vT2Wz9pqC5SUA/2e/61id4YUMGSFCarOxerHwHuy2c6h4bLRR2
         W+qy+UcLdLMqETBfa0/s11ajmxyTA+RTldnpzwZFhnQtILzKoZsoH6l4X1bSOkqbu25F
         jgQzkR5vylocSShJNhrLj0nrdPr0J05ryCpP3JaqWy+qF0f6nP88vOU0PDmd5oDDhJfd
         LiMHdpSfCI89XCffifV+KuvkwDr1QoqFNLSACQpOqBRsU5/nph7Va41auPQN5sH/Ls09
         yKKle0VBsIa6m0aSZoMPGZeXfhCCscQLbAIKIc+JfigmWVgUtAYpWQPYqSjBtPs18aMQ
         y5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619055; x=1799223855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
        b=Og92LCMDJ4rrfpDZRIS7U7f7k5Gs7C9/qSySbtitKxpkGWXrlPlGniSXpSUpLFFPwN
         vFHYDGJkBfxKJVjyTWSMzpLB5cb3scti5hid3NzArDn/HN1ea/Ev/JdMtdhYZwc3WKzV
         CB6yAhvmnNoOUsQwx4iBo19Rghbjnza7e784psq5vBoq/U9QzNeTaahyRL3CyMpRJ5s4
         YxobAFY+8WJbILrp6St+DY0Ix+5ncGI7eD3Lt11bl66x6Mj0KOpRgA90gL1fQH1tHGEO
         wvLcGEMwCU51hozOI8ZiJCFMvls7HzqjqGTAmT2BSqHOPFk9Zye1hsCwQxnmggZvhuML
         0/Dw==
X-Forwarded-Encrypted: i=1; AL+hErFcbimkj2tQ3Ffdv5Vc8Cjb9wiFXDK7miSrMaRuhp0HOj3/rUVJCPBO2DDg3gxGuXM8l0yv1ZbcNX6L@vger.kernel.org
X-Gm-Message-State: AB4q+uEQHbVVIHwSxKO9UHvIvgaZqWvsZ3d2lUImxXK1NTdFi6H6RuDx
	PufWApg7XGomGwBMtPZ0m9h0U6Ppf2IgLxIqtNWhuc3l6Kim1hb/1p9n
X-Gm-Gg: AZFdTZeIM/RGDx0XAP1DNAdcRyoU72r9L/rIbzMNjeIsx5UZqKqHJbksgE/xIK495j+
	tJSs7LozpateH1WqKCJGP4DfrzMt+jKAkO1jVxG7Onm+dHcJFRc4DZBoGDBr4gIGDVG7luy4Wes
	FHW9P5RbnXbsr8a4t2xyrwLXQBJ3p6hv9nHmTnZcpDiuTSsNkmKYsl3kTWJ9LbROVmbGiaPg+JB
	QXRleC+RQ2ytHX1YY1NpzZhpyBnJdAwIevsbnSeVbeWcAwVOgXKY+NrHSLx7UX1yEE+BcJy5k83
	CpQPm74vX0yo3nhgH/AoiHPjzxmGxCgvIQho+Oobq697lgTEQPpo5pcLrqi9WbrB3huM00n38RM
	QnK8reOGWrA5WPsJwaMHj1pfZ+XawM/Tz9Eg3mLrVRAJW5ECA8BHVGkCwvomQmfkPobjq4NTnMd
	uVsqnghHBk7zEQtEgHYmqClruhokW/THbFrQEDTCn1ipvXLYh/amk93ZvETSIlvA0lhoGYunM6J
	56Q9fyiv0GO2UG6zBwt9FUztz5Qm3Oj/rwTX83rrQSDXYy1X362qHAcPVhOov6oq4P95v2UT3oI
	1aqFehiavtVLxfcGfPp84fZi8WROVy0ra0WAdPcpORZlSUDTp1ww4Myx6eeJf0lCQAMQ2YhP4oG
	451XXrGckobviCOZAgDtvNA==
X-Received: by 2002:a17:902:f687:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f77237ad7emr184088425ad.17.1798619054489;
        Wed, 30 Dec 2026 00:24:14 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/12] iio: bmi088/bmg160: add trigger support and configure interrupt pins
Date: Wed, 30 Dec 2026 16:23:21 +0800
Message-ID: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

This series adds triggered buffer support to the BMI088 accelerometer and
extends both the BMI088 accelerometer and BMG160 gyroscope drivers to
support either interrupt pin, configurable active-high/active-low
polarity, and open-drain output.

For BMI088, patches 1-2 update the DT binding for edge-triggered
interrupts and document drive-open-drain.  Patches 3-6 clean up runtime PM
on probe failure, add data-ready trigger and triggered buffer support, and
handle INT1/INT2 selection, trigger polarity and open-drain configuration.

For BMG160, patches 7-9 update the DT binding for falling-edge interrupts,
interrupt-names and drive-open-drain.  Patches 10-12 factor out trigger
setup, add INT1/INT2 selection, and parse trigger polarity and open-drain
configuration.

The drivers keep the existing behavior when interrupt-names is absent
(INT1).  Both drivers were compile-tested for arm64 with W=1, the series
passes checkpatch --strict, and dt_binding_check passes for both bindings.

Jun Yan (12):
  dt-bindings: iio: accel: bosch,bmi088: fix interrupt trigger type
  dt-bindings: iio: accel: bosch,bmi088: document drive-open-drain
  iio: accel: bmi088: clean up runtime PM on probe failure
  iio: accel: bmi088: add data-ready trigger support
  iio: accel: bmi088: support INT1/INT2 interrupt pins
  iio: accel: bmi088: support interrupt trigger type and open-drain
  dt-bindings: iio: gyroscope: bosch,bmg160: allow falling-edge
    interrupts
  dt-bindings: iio: gyroscope: bosch,bmg160: document interrupt-names
  dt-bindings: iio: gyroscope: bosch,bmg160: document drive-open-drain
  iio: gyro: bmg160: move trigger setup into a helper
  iio: gyro: bmg160: add INT1/INT2 interrupt pin support
  iio: gyro: bmg160: support interrupt trigger type and open-drain

 .../bindings/iio/accel/bosch,bmi088.yaml      |  13 +-
 .../bindings/iio/gyroscope/bosch,bmg160.yaml  |  20 +-
 drivers/iio/accel/bmi088-accel-core.c         | 267 +++++++++++++++++-
 drivers/iio/gyro/bmg160_core.c                | 234 +++++++++++----
 4 files changed, 466 insertions(+), 68 deletions(-)

-- 
2.56.1

