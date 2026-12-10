Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914819;
	b=nYrYUgIgIr9dS/WesAE5RaBPhNc9bliZ2EfJFyQR0LxAdLpO5+PeKunpQvHpbiC06IPQ
	 LKjdYJ3eCtZYSKk4U7JZvUbnDQIz4PZaRWDtBddbJ7DmSnN+QroXITdBXuMOOZcaUnJDK
	 0P2Esqilsqq3q5Fx3Jv2vviLfKA7ulr2pmBmC+o41CcYRwLPEGqW28NehCawCFYK3CPzY
	 gVqfpVXqsOrZqc2tEI3LAgfO3TpRqUhPZYis9ysoxYXJvohuc7zu6wVWk6jCo+cTYCiJ+
	 iQXfP0ihsFhsNoRedFCxSdnW38OT/tw7I25h6Zc246BfePN60VnHKjDJVqdacH9Undg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
	b=W4cVQjV203TlfH9viuOqbGcmIzhO45W3K1wluhrhb7ChniWgdgL4WJ/guIvcixbiDRK5
	 HVrD3EyvQJ5+mJYz8R66ETgulM9p93HfrIIe6XG8E2FiM7/2LOaRQohoNhP/hLbJXkqlE
	 VRzGCAJmgYgyiY8eEY4CI4kQVPA/wX3GVn88c+/8mVeVCQ+ZmaLGYCqrIGUQq7FU3SZUy
	 hIBMC7qVa9O4xbAt54Wkv+V1ia3DQpRMqhbBmNW4IxFO8RR8k+dVdQLQ2FYkQ8xDWkfzD
	 Qmv9ba38sbqUnCJPzlfND4/ni4a6AcBjeKKnJeIcXuOkIIFDBz5OJNIxyUv/mcTZRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVEvDnTc;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A1360A381C
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A1360A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVEvDnTc
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so349351a91.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914818; x=1797519618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
        b=zVEvDnTcTZjlyUH5OGBhrxnCksrlMjH9AmUXRvKKQb2vFnK5h+cBj9v6WI0PYH0AnR
         QPTYGAWLTxWjXKouDE15kZo21JehVxmAcUrBf9qXxTdMjgQg3OH/3bXi6Vx2RG4QcMd2
         a4GKrVpwmGr/oWPEDapLVurvaT+KYxiNJOWMn17kc0XeZQsQSladUbn1RcU8ip8+OUI9
         y12UK065j7yLDgiZm6mvvAjAijrj+sLWSuF+Qi4aAUTZMCttC6LLGrclc8HH8xPYeTM5
         mybAelbwWhZE19V4T7nwRmlAe3/hNZnBHp0UYZq58ZmgYurW1au5x/204TrzEvDhm5Y5
         PNaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914818; x=1797519618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
        b=M0IrrYFXPc5lXYFwmf51ScWRymcQKyabsu4IvIICz3A7zAlp3ePj5OdzQ+3Izmcp2g
         kjSOVFF3OZ9O3C4K0awVabH1kep4SrcbbBAEEyuM7pNkEx+AFNheewcPklKezjqXeWzJ
         9HaRTgqc9lQJA+HTgL0HrwVOcac2gluiNphwUMuWdendtl0a1iQU3kMFPLvm2c7x6y78
         1plGUjkT0Q7brXEL/H9SnWVYbBrfBYkXu25CmQht7i+H5TOS/IEyMlSZ0Q5bd7WkxnD0
         ULweHyNlrsyRizLEIiSlyzxBuAoubcfiVbCdCgCEYV9vmDsCi1UbwNGCksFiPu8gMr47
         xOLw==
X-Forwarded-Encrypted: i=1; AL+hErHGSccNZFTV5sO21TN2i99xTdIbfzqJtv1426cRytz3eMzOBsDIzSfzjx0TrPAwGCOj7Y09wwiSBjm4@vger.kernel.org
X-Gm-Message-State: AB4q+uE/GsmZxEACagAXojk1CtvOggjKEDF7ouUcvWHlsV3XeM4bD5nd
	+CWnC+94gH0gVMcOeD/BbEKwpAAfn7goMS4+2JgNzaNOk786yfVeRbrA
X-Gm-Gg: AZFdTZckNabMmBRapx/SYs3Vdx3fhpIy4nbgGPp7A0/4ubR1Q7w9kVq44wNWvTNxFO7
	PpVrFZiTxrUpXaLS9gvRdkR7YT3yHGcr0bvqrunWr95WtXgRuyNa04WYmobGbw9zBeJrAE4p/Sv
	W2HEWHxbL/uUuW26AI60dhcm6eQ1qEo8a5/FmSFcSp9xss4fNsXUpSBSXNIh9e8JXSSlucHaqjy
	wMV7I8pRw4AvyP/zpvEk6S1XtO+E5fg75FysJpjCTRPwLyggQIpdeOa7lrG4Pc5mLn/8mmA6y2+
	1d8mP2BfXZr2AdHh8m09hulas8ZGUQ/TnP0DSdg6R5DoGNDpKjGIbmfM3e9CprbHrNXT2rtgHUV
	CQI7H7T3Xa/0jgAfeFMNWUz/6TEQcRJR3oMFLUgsV+YqEELqbaVurWwFqxAm9BwE3Kl2kpJ9SPu
	JtWMq0qMd4UlV90CzJU04tDW7QlDt08gdOq5r6cXZmrk21sa/keneOZXAwhMOn3NWVhGgTwr4DH
	BbVgZWY941rkRVuVdrNse5Fkd2bSziAGjA7VJu+AwoSpXY5+w69CMDhmMoFlmG6oXMd/sEPg0hv
	iR6A/fXM1qZQxH24nNz9NhcoUDnY6tgPC27iqNTqRcLyL2x0S3yVRqc7DKNPrtbo8nJODyZKrQt
	NIp08GCaLBRPXyVhaVlzMy9UaWatNPKwjep5zT/Be
X-Received: by 2002:a17:90b:5646:b0:3b0:99f8:eba8 with SMTP id 98e67ed59e1d1-3b86f3b71famr6790900a91.66.1796914816624;
        Thu, 10 Dec 2026 07:00:16 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:16 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Date: Thu, 10 Dec 2026 22:59:55 +0800
Message-ID: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S is register-compatible with the TI BQ25703A battery charger,
though some registers differ. Its charge voltage DAC is 12 bits at 8 mV
per LSB instead of 11 bits at 16 mV, and its OTG voltage DAC has a wider
range with an extra range-select bit.

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886S can be told apart from the BQ25703A. The last two patches add
platform device ID tables so the sub-devices are auto-loaded.

Changes in v2:
- Report the OTG output voltage through .get_voltage instead of mapping
  it to a regulator selector.
- Keep the current OTG voltage range where possible, and order the range
  and DAC writes so changing it cannot overshoot VBUS.
- Document that raising the shared maximum voltage does not affect the
  other devices, as each supported compatible defines its own range.
- Add the Acked-by tags from Conor Dooley to the dt-bindings patches.
- Add Fixes and Cc: stable tags to the platform device ID table patches.
- Link to v1: https://lore.kernel.org/all/20261208150146.591931-1-jerrysteve1101@gmail.com/

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886S
  mfd: bq257xx: Add SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886S support
  regulator: bq257xx: Add SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  31 ++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  42 ++++
 drivers/power/supply/bq257xx_charger.c        |  74 ++++++-
 drivers/regulator/bq257xx-regulator.c         | 183 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  23 +++
 6 files changed, 351 insertions(+), 4 deletions(-)

