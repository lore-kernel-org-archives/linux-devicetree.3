Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673111;
	b=n+tmoqUsv0IqXiEuv/bw7m6/29PmFLTq3SZ8DgipGL4Dpus3vuUPWA3QbNGdxF5T4C0m
	 Kq6kmhss1OhI2gEsVeOYO3Dxpifs61YvmhT/jDjKQ+OOjjXOAKA8GML/ZLRtEnfr8Uic2
	 VnZj6Az4Kr9L3FYcuPCt7Jdm9anXdb2tkWP6ix53c4SiWeNt0iIQ/Dcs451AwvVCtDdql
	 26AEEhu+hMwUiyFfTfYYYl0B1LeK762XODMjDjMiYNdIYaS1uNWXr5mGhgrsR87SE/rJA
	 beaFT0b1XUemF6PqKDen/J6kvdygQbJR/UhgEF6x7vyDjav2fPCeqVxMgK/745F6o/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673111;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=faZR8uDMU/d2jtyBejT2DRAeGuxU8QX8Of9T60UEErk=;
	b=owZn8Wfv003sfzCfsY1x+o+3YVC0UL2t6VCYOHSDRYyPesRDIyTzyU8U3Npp4QAKvIaT
	 l6s8RJ1KNryEPIgXgRoxo3RvP1lr2we3sjCpF/pHCD0PWr7kF1YakC706nxkIlEhA7HBj
	 6Iw3WXl2AKATMkt3WkwTiwpDqMBKhUZxeh2iqkyN2GWkWWgrj+LXqXrRueWUt7YcxYHM1
	 ytct/Hc3Aq2QVHMwWIGM6Z+NOfeo6xNdjwwdhx/xhWuSW4EXPCPm5A872nh9xzJg0l/So
	 98rMD7LPaBYUacnQeCfcu4SFXPxrXIJPts9KSNc/QujgN7LH4lYAqDDQpNSZK/zovGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFD6606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFD6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1457296f8f.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:38:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673109; x=1798277909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=faZR8uDMU/d2jtyBejT2DRAeGuxU8QX8Of9T60UEErk=;
        b=J2KAavIQfOJ2L9l5q5OTbN/370QlvNfgKlUMQk1YGjvqNac7v9tjjLzdbvmvzsmDoP
         uwyvjRJ5+Ya5xuM0xKWp4SGbj8MRDpihOkNfz3zPlZ0Idqcz7cmO2qjexHPNCnFtnkr7
         xcP46vtmcWdhxBxWJG4AA1+BhhNlvDmDJtX6ht58yvnGZHE90jxO0PlOPgXWuRby0jQ7
         nc67qDo0PxdirHCq3b0stIcpCGqDLakj50rvqdccRK1BPLaTvsCgs+arlh9Keval/gRZ
         MvWDChqZ2xhgGnJ6c3lVn2uuy9yl0SIaZpJrk5TI6i77kRbrzUN27gkMs6oUP3vWi168
         4yiA==
X-Forwarded-Encrypted: i=1; AL+hErEoiYdkHR9a2GOmjg/4lu6dUhPQeF0HlQGAGZFrpklMLZoywPgufNxUK/nvdBC4CmFgzWdHgBnQJ+/z@vger.kernel.org
X-Gm-Message-State: AB4q+uHPWw3s+qQIy8qbBXztGNO6GbrdmjjK26IIxt7PUoPfW7eKSBD/
	DDiCtouEOxoiYNfZ2RtvVLRWMkNkEQox5WF/7ABSNZkYNy2VGgrKt6NO
X-Gm-Gg: AZFdTZf3V9BJiuDpXdFI/QnOajhaf1bCERNW2ZzQ2fyAJXj29uJiSv7Hm4/2lQrSZRB
	GeqacYMvmPhMSLSk3EoZOutvatbadU9HnXS3JSN8PtKSAr6OBtPpn2vps0K/7juF9bvfuXcBPND
	TwS1ICkkURjtDh60tLqw8bhrDxm+aHq9pYc5oZXEuS3lFOziL+J9kznO28NKHLIa3NklkPkepLf
	+rDjWWgmt+mCdvIDEbb+BcayLUfAY4J+ZUoi/ChSfbGPDaglzJ8tbSDQmywdICVGivCS3jFALYq
	+gpzY5l+7XM2dkR+++HRHOhS6R+UYC9S4gRYWP5B2NLgp9iYecQz9kU0/lf2oqnjBC073g3Pumf
	iULx4jHmMnbBT2+/hgPVYq1DrIJA7UjQfxECso9D4MFw+I6dFaHDswNTnUa1W5Vf6aWRxSLbPyX
	oyWYuP+73Tn9eRm/sYixruO23gUnDf8qFoCp49vimtxgQXkx1KT3su4ZWrYwM+O2pu6TA475DD+
	6qEwnlK9yUK5tcRrHDKtWqrCFG/s+ls4Zq2oYuOnKRRw5qAilNeVBOzCi6tIt0+ojlrMWzEPCdo
	gq3d5WNd1MZki1OR8ATjolkx3z12chfZjyV4+B6sZqhf/4LlMzD/SBjINnE9u5fumyVg85orujt
	5Fw6qMqIbMEzkrh/FK4nW8YRM/q4nVcuiCC6azIxnRhipvA==
X-Received: by 2002:a05:6000:2504:b0:4df:487:a850 with SMTP id ffacd0b85a97d-4eef52965c0mr1421003f8f.16.1797673109147;
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 0/3] soc: amlogic: clk-measure: make the T7 measurer work
Date: Sat, 19 Dec 2026 09:38:24 +0000
Message-ID: <20261219093827.1038690-1-tanure@linux.com>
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

On the T7, every clock in /sys/kernel/debug/meson-clk-msr reads 0 Hz.
The clock measurer registers sit behind a bus clock gate (bit 30 of
SYS_CLK_EN0_REG0). No driver claims that gate, so it is switched off
at the end of boot as an unused clock.

This series lets the binding give the measurer its bus clock, enables
the clock in the driver when the device tree gives one, and adds it to
the T7 node. C3, S7 and A9 have the same gate without a flag that keeps
it on, so they likely have the same problem. I cannot test them, so
their device trees are not changed here.

Tested on the Khadas VIM4: the measurer reads the system clock at
166.66 MHz and the Mali clock at 799.94 MHz.

Changes in v2:
- Binding: require the clock on the T7 (Conor), and allow it on the
  other compatibles instead of forbidding it there. C3, S7 and A9 have
  the same gate (sashiko).
- Patch 1 subject and message updated to match.
- Patches 2 and 3: add Neil's Reviewed-by.
- Link to v1: https://lore.kernel.org/all/20261216161258.1715473-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: soc: amlogic: clk-measure: add the bus clock
  soc: amlogic: clk-measure: enable the bus clock
  arm64: dts: amlogic: t7: add the clock measurer bus clock

 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        |  1 +
 drivers/soc/amlogic/meson-clk-measure.c            |  7 +++++++
 3 files changed, 22 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

