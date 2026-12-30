Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604813;
	b=YVzmul7y6ofQ3VAQRxvAifNRH3wK7SQ9eW+73aBEzdxqKqwSwpUvyayEwcPIet0+2zCF
	 aPou7fsugbbGdAjtn52KP/dgJBPjqvDMe+TTWm+5oD1Ix7Dvu0lIrv70iJIOJM5vB5RHn
	 m01kNPYOMxVGag0SdO6fTHT+cvLTltz6W0ENXjEb0nwWJXx3TQfwYp18Aig6gFgNKV6kZ
	 mMPcIEGk8w0vMh7E2Cw+/kJBnMfK28b6FbLQLHAV+U7HbV7M4v9OaDzoYFcPr4gAhGTgc
	 F67vgrNxnkV151onH+kpJbqUz93fOSKPEwUjAPJLE9CZ5TZtISbEYfeguSTb1fGO5TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MHTb2PqQi6jvb+nVYvSJV/E6ffoFnh6S7kLHx9OJ/5M=;
	b=e3osMRATZFEwyKpzygioTLnCpCc6zT/9EjiQl0elZVQflQTCxFWf3sIECK9/9S/UEmrX
	 iqS+ynUQOt0zx+HlhOuDaTXgCy9C1xu8Fkl54b63FaBn6HqDpo8FKSCC8gacphKDMwf7k
	 HMWyypcE910RKBnWDjWjpwRYCMyoljXG78EkoU+sRVe+SnWZTOT4UN1J1/EQFy2JvLoRU
	 m4tLmmmKoL/a+qF7F/MPOGWwgElP3wudUy1zYQPMy1s960HEWgQbQiXCwnlasOlO2F1dn
	 C7UXcuKpdPjuEvU3yb6o4HACU+Ua2kXiAtvkUH0VNszsU+BKYhEJASvmpORm6O4D9wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/V3o3SO";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6CA606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/V3o3SO
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1666503a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604811; x=1799209611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHTb2PqQi6jvb+nVYvSJV/E6ffoFnh6S7kLHx9OJ/5M=;
        b=L/V3o3SOht13dhT0ypgFqFT/mGtfToq4c2+jmf5/gfmvbNJYzHAxxlADn2qc0GFpnW
         WzLDBo/Y3NVUyUllnCvieNZc1DOccE/p+f82yKl3DvnmV3PW4H5A5qJVS0EBsJhQ2Ytn
         r7DpFIgZ5HkgZeI/ojV/a5sjofjAB8m7yfB1TQ0xN3JTy5wi6knZzFV/5tgVIulpMS8Q
         KfjtUKX+IhBwpwBnQXENfJTiCNRcRz57PFWjA/qdDAFTSjPr3/+KwK1qyZuZgTYBv1Jo
         W3gVQtvJOHQv1afGdRvYu7Oh7WbBhf46ueoLBQsJqGCkERQguWvzylD0T6UisQtbC2MC
         U8iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604811; x=1799209611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHTb2PqQi6jvb+nVYvSJV/E6ffoFnh6S7kLHx9OJ/5M=;
        b=U/S7pX2k+uNkTBiBrDqXfnBG0raQIkYVxtiuEX1gdmP3EGlcqXgu2bgByPBfysKW81
         YxVi3ZgPmziYjjD3aLBfiOdxoCaymL0nEYzES+4bRuaUY12h1Bp0uyKygbUVAYNgajdo
         7H6qiTjQcbmpSZmdP/tcQZ371CqJAVhAqGmy2W2T2Mr3yOg4ERc7QIndhFM7IlvvjCD+
         XiC+li0zIqUzmoby/DGfNk8lBpM1G/gbT1noC3f4S5HXfuhkJPcSlL9WKKLoGAb9TmJ0
         Ti1+G1S+sUSW36XpIl3gP0inTSwtpwDymfi/xBSFa1IDM4b3PtkexHCkSYAvEM56rU2i
         KWkA==
X-Forwarded-Encrypted: i=1; AL+hErFc09E1Bn8ULVDgc82k26wBg7t+bVa/dHIIhfOK0Anh4uM2edGCQSt2Yi89g8ygT2exK+JBFZ38Jjll@vger.kernel.org
X-Gm-Message-State: AB4q+uEP2brjQpLj4R4Y6++kJZOA6sumTeF/QTT6lN8LNskAQ59dU88x
	UBFtECYZ/ixqVRZ0Q7ToBbUdlZKuSDcuefHQHKO1GROxYO8epmYlXZGw
X-Gm-Gg: AZFdTZfuryUuvNSmuxzRSqbs8t2MkAgujWfKQZ+odR7S9wlY2CQzeVv/3qQ+ARtQc2m
	oiLAxrUCbEtuOEmMlQtnxGao9gKZLuvx3d20C42pkFTV9NauAupA4HK34L0lHMG6xRUeBMmkG7O
	6WEY8nQwBQYCIvcZ9WhqMYeLtaTASqhZe6QJwVr17xOgEdmTtztuXxv85MnzR2+bAHzLE2+b5e/
	c/E7BhNfy/MX0zbTjDZFhGaJhXJeShboJsQswkAoWEBjcXIffCquwAXVLO9ruSrp2nQQHluCAio
	SqdQtVIYlQhEUF0/Fxem/pWr8DCMNXZ4Uh9s0qgNRsdzvBgsMvBzDAdglvXrRAzrCdNq2YE8RcQ
	FaldmVaGwTpNBSXmUy79PhTHQC6xzsNE2d0ocfRWNEF3/strsJlaahEcBu/mJ1sCR0zK1bzL/u6
	dzlQjAOVAt4zhJSIKLJ0jPbelydllWG+Lk/H+3I8H8kRR+FEGFdcGjMxgAyMOf5nyzP/ci++GVm
	KaGDtPh6HTA8dnMMqH07oLUCAgkp3Q3pKf+ZM+DP9/k/Pu9eb+aIdvYKYu3lFj4ILdWB/LyHKrG
	tAaoPZIg4PzLx4FL0d0QXL+Jvaa4uDNiVviII5OhLAeAWch5N+OAzFtfYbmYDoiJY7Qp0MF5nqz
	TnLET6MFD+NYpNxSS/9v6Yfcl1YyrZp1iMv9lQR0+VKMt0Z120251EMbLDwLNmhqBnodveuziHW
	2Iel8z3Ek7kZz+
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr8807219a91.12.1798604811161;
        Tue, 29 Dec 2026 20:26:51 -0800 (PST)
Received: from localhost.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm57114051a91.10.2026.12.29.20.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:26:50 -0800 (PST)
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
Subject: [PATCH v2 0/2] iio: imu: Add support for Bosch BMI423
Date: Wed, 30 Dec 2026 12:26:32 +0800
Message-Id: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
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

This series adds the Devicetree binding and initial I2C support for
the Bosch BMI423 6-axis IMU.

Tested on a Raspberry Pi 4B over I2C with an always-on supply.

Changes in v2:
- Rewrap the binding commit message and collect Krzysztof's Acked-by.
- Enable both regulators and allow time for power-on reset before
  accessing the device (Sashiko, Jonathan Cameron).
- Remove the redundant sign extension and document the sample format
  (Sashiko, Jonathan Cameron).
- Improve error reporting for boot and configuration failures.
- Check for the required I2C adapter functionality.
- Add a 2 us delay after successful I2C writes, as required by the
  datasheet.
- Report soft reset failures during cleanup.
- Reorder register definitions, simplify error handling and remove
  an unused header.

Link to v1:
https://lore.kernel.org/all/20261225121641.64137-1-zichun.zhang.dev@gmail.com/

References:
https://www.bosch-sensortec.com/products/motion-sensors/imus/bmi423/

I wrote most of the driver code myself and used OpenAI Codex and
Google Antigravity for implementation suggestions, code review,
test scripts and help with the patch descriptions.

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
 drivers/iio/imu/bmi423/bmi423.h               |  13 +
 drivers/iio/imu/bmi423/bmi423_core.c          | 311 ++++++++++++++++++
 drivers/iio/imu/bmi423/bmi423_i2c.c           | 132 ++++++++
 9 files changed, 491 insertions(+), 1 deletion(-)
 create mode 100644 drivers/iio/imu/bmi423/Kconfig
 create mode 100644 drivers/iio/imu/bmi423/Makefile
 create mode 100644 drivers/iio/imu/bmi423/bmi423.h
 create mode 100644 drivers/iio/imu/bmi423/bmi423_core.c
 create mode 100644 drivers/iio/imu/bmi423/bmi423_i2c.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.34.1

