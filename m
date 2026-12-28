Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469691;
	b=cBvZPrL9PFJQaSHFNKgn09ho8/ipTPRqYzVK4nDubmDMWdrk/OiXUSATwjRy9nFLqdQ1
	 UzvHCrR3iDGdAaoAqDa/lGIf5LlIiIOMzDelSShuuF82ZTzWGFXr48/s6wnHsrx1wtYl6
	 nYmfZBy5Bmg/2SnHRfE4XsqkbRqn0HT1oUZoNQ4l4vc85321fWSqv5KmIo51CDF8V2jgg
	 8ncpNRrz7TNJeNUw8CcPmtqW/5BlL5rm23nn04AL7S0jvwf4bPU9pLotGFvwMCFgS2u99
	 cZeEUI1DbSGdjdcEabqa0O8KKg0NuiPXpFmaxVV2J6d3AKV5Ce50OfraWuxDb4MQsiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
	b=tQQ7C1DJkUVPfGd5hkmg8AU7fhKu/kvAWLIGxT0NPnlgRPvdAkSWpF7zit6DTZ84fHUo
	 L8qvpNqBN73c9UpBVFdhX3cFyHALuRG1TIE1SHBKutRlNHoYyE3Sp+pW94LWg00jmYJlg
	 JLC81gpZvdhH8hixgp9Mg9aoABh4TaV/L5q11brHR6lbYs1o1fR/np2cr2FOx1iTFa+kK
	 DHeAxPG2GLnWcmjv4TWgT4xER5zg/Q1QViCVuoxyeBABvG9ZlyZnrbRo7rIPHrqcWm43+
	 xmR1z4MZNMwQgiaLXzQVNsWQ6fhtw8V1o4Y/LEk1wBfbNwb4jUk9xS5GkLw9Sj0gY3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbiU2fYp;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63487606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63487606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbiU2fYp
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso2506102a91.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469691; x=1799074491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=mbiU2fYpS6EQZUvfbN8pCch4QEM3FFxF1qUMSAALyas9pGO8BxcC5IdqsE78BpiTy3
         4HOhx8iRggNQqTn6GVkwykNcmdKyPITYMVMPiKeIfG9XQlDN30Kzul56uPe/BGf0MwGK
         kbO0SgZAWayBeHArFN29Jys4sJJdheIzsBW+OvrjTCrNqz2/+j5LOWxjOxCT5BmYGLKy
         z2emAXHE7HV7ocVqbDCKKlNq/f/2ITPApWNL0BU7FFrCT8bQw/EQJ1UjfiFRn9NsX/YS
         2AbbgwJzVIhZiLxB6Fbz2Oa/glvi2SRCL+ARPC/308rsGekTBQIwzEREctJ1JlvQT/S7
         lpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469691; x=1799074491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=jT7G0u78pmWPE311ByzMNAmDEJFlYGsfzrP3gd1hyvryuWeX2d18Wd2xE6pnBM5+/g
         dzLPLnKYvtBnNozKviAGyy3hQl4eWCO4w4KQ28ibN2gHlyM0EFbi8MZOgjBjSCWWBMdV
         v36AHCojpUsFaemrcPgoHcFIwkU6uLviMbKyWF1DJ3WMJFRLn+o6KD8l0666nGFS1TlN
         JHht1HR8L8ajRlxTNKw8Vpri1eGGSl6YwBsPfahKNkk1kSWOs+xr7QlwidruiN3kxONy
         8ES67yOpmkpdCzZMe6kXFQfArqshgKEtybrtxT8aTXbYGHA8wH3y/1NAMdrNrG6iLG0H
         pKIA==
X-Forwarded-Encrypted: i=1; AL+hErGVbO/Aedt7+K2KRmAOXZMFlnyisW3gC2pjfOtI++T9NLVBthzKd9HEH5i3wbsMp/RrfN3H4Qh+GPex@vger.kernel.org
X-Gm-Message-State: AB4q+uFkRkDeali8Hlpe/MllKMRo7d+oKeD8QGqE+AXgr5R4C4B6Shw1
	G2PV6+usWiH83YHDWL4QEGwaDhrPOnbUVBSdFH/9DcRp29tAWV+k7UVE
X-Gm-Gg: AZFdTZdHHQ3vITfvChPH8g30xfpwlYbAtWMBe5IbMtb7cUG2/mvys7TNkORXfx8fVf0
	+wIrI9N4oy+yQfyD2yUgtLz3Y0fORBqHvrNXyUqPkYQjfietQ+XPrOHTZaGWkdxHVtuxUoZsQ9w
	WSf+r1mqDfRVNODqkgHLProApeevEzriih1cTy+Pg8RHwPHYA+oDpPYcKQRg9Y4M+IM90W6J7pd
	Fs+61YY2Rj+g66aoz9sX+x8ILUeRZ+lkiYUXzGLgXgo7fKOqOt/MaZYCW0jV/f0aN2cbwBQ1CJI
	xkhwqhn3XimcH3RjP8Ru7Hko/zWY/4PKwSzDkNiFhix5w1kqbjEolLYhuxbtOBHq5b/o3GXcknI
	1oNPOqP1AzzSRganlsaBvp+YqegY9jW/uxCU+3Q+cwfsYFtBVym8S2OZpv8fOL5PocTb6GKADJE
	e/qOe6EiiSI6XM0+mEdsEX1G0uGyy3q6qBWs2tgnZBTrFbKV7HOC3WQVudXokku7qBANK7vIsH5
	fhFp/Yk4Z2U/qE1qRQiy5Wb9+l0nG0hv8l6gFqOr+xjieRQHDcOFwUiE79C/695y+5M6O9DUV/G
	/I+ddM8JaQceqeBtEs0i2u+pOmCGl8VGEo5vcqSXfr05mtoolOLUXq9Lj/8e2CL3pVjcMR8=
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id 98e67ed59e1d1-3bbcdfa16d1mr15003933a91.43.1798469690575;
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
Date: Mon, 28 Dec 2026 22:54:31 +0800
Message-ID: <20261228145434.47765-1-duge1256@gmail.com>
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

This series adds polling temperature monitoring for the SpacemiT K3 SoC.
The thermal and hwmon interfaces report temperatures for the SoC, VPU,
GPU and four CPU clusters.

The series depends on the K3 eFuse v4 series [1] for the primary and
backup voltage reference calibration cells.

I tested this series on a K3 COM260 Kit with the SoC information
patches applied. Both trim cells read as zero, so the driver used the
default calibration. All seven channels reported temperatures through
thermal and hwmon. Temperatures rose under CPU load and fell after
the load stopped.

Changes since the RFC [2]:
- Enable auto-zero and select temperature output before enabling TSEN.
- Explain the interrupt mask polarity, how to clear pending interrupts
  and why the driver waits after switching channels.
- Specify the interrupt trigger type in the binding example.
- Match the binding property order to k3.dtsi.
- Inherit the interrupt parent from the SoC node in k3.dtsi.
- Carry over the RFC Tested-by tags for the DTS patch only, as the
  driver initialization sequence has changed.

[1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.com/
[2] https://lore.kernel.org/all/20261204142313.137015-1-duge1256@gmail.com/

Jiayu Du (3):
  dt-bindings: thermal: Add SpacemiT K3 temperature sensor
  thermal/drivers/spacemit/k3: Add temperature sensor support
  riscv: dts: spacemit: Describe K3 temperature monitoring

 .../bindings/thermal/spacemit,k3-tsensor.yaml |  83 +++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  50 ++++
 drivers/thermal/spacemit/Kconfig              |  11 +
 drivers/thermal/spacemit/Makefile             |   1 +
 drivers/thermal/spacemit/k3_tsensor.c         | 234 ++++++++++++++++++
 6 files changed, 385 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01
-- 
2.43.0

