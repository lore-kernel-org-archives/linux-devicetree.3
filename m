Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221016;
	b=3w7nCNI3zNT19lv1Qa3OpIxyx2hfthQdfbkYxiL2N9UPsmak9P1HjRmMOOan3GCcSr5/
	 7MXUH3huCPjx1d4eDb8NCcTWTuA0Gd/22F5iBA6yMOjzHFsYZ4hTv0Djre2qyye5o8fpb
	 qcsj1QqNPROD1Cd9JaVzI8vHXBbxGmrFRR+xuMLemLNzbSbhPtnQc1n8QUqaKzL/DEBOU
	 h5uo8kNh3Eprp5OKmNIRPNteOxfHqXSRiMKR5Pa57s/g+mViceNSTdbao3GgOwYBMbeId
	 8SdURaAHjKvcR+pEAbMYF69tfvA2CWsbHpC8O5oy5M0ZpbkthQSwYIDcMn4KKXly4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221016;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=NGcgXEGvnfcRQBDL4Bp3Zr9jDQGjwTIAZvProHsD2m0=;
	b=nETKQfq/X/bXxWI9p+O8WobfUNk1CAr9uGpOA3USu1bRTW6m1DkK4lb8eAji0tKC9y2w
	 p3qokngjlM2E6P06RTdsjot4vMEFrYXnYhWc1UZZPBBOpzERX+RfHzM28ea+lX7EsIyLx
	 VkpNCKh93x/jkMRa2077h9Yf/M5oOQkqoB7C6ZU+oGl9MjZ4v2KgdMhTkCjBHi61BWBPE
	 ufvoK+ObomRa85zZ3V9Jl7B8hMwPjy2TQUwiyZbQHISj5RLsIcLN8sg/QYuQQpHqNNxbg
	 ERiFRSSNPfB4dkEHwy2Ni6XueyNuUWQridKYf5W2m1M1VXAuU3kMxykG9YlFlxN+YKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=k8SYgvDP;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E57E606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 17:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E57E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=k8SYgvDP
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jwtY86wHbzMls0;
	Fri, 25 Dec 2026 18:50:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798221005;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=NGcgXEGvnfcRQBDL4Bp3Zr9jDQGjwTIAZvProHsD2m0=;
	b=k8SYgvDPT395wGakcApmJ4CesM+6BA1PTCL/HaumbJywpaJhktOYtHAeoxUWHoezDcTirj
	heXI0rG9EIRL18mQ9r+6rj+qQY9znW437UUFfZBHeKD3elwX3OBXsmAltmkAN4XtRukLf9
	Yk8wi7w601O9vVgIinK3pFSd36n1R4haziOY9fQzKd775vU+jNjXptcl5zVMR+MthV+8yO
	UGwBaGqbWEgBKPaSD28pledfMo6xBXv29F/Nkg+C7ilfWuw/6jOCj8uRLYBH3PRddRG19W
	j2D3fi+/g67j2WIqSDSyQVwNqZjPUeb+FEKLjIWiCYaNUTVf6cXYJVBGleaqAQ==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Subject: [PATCH 0/2] Fix Milk-V Duo S pin power-source voltages
Date: Sat, 26 Dec 2026 01:49:39 +0800
Message-Id: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALOsLmsC/yXMQQ6CMBBA0auQWTtJGYtSr2JcQDvFcQGkQ40J4
 e4WWL7F/ysoJ2GFR7VC4q+oTGNBfanAv7txYJRQDGToVhNdsbeoAxljMORJMXdpsRjbxjobfXD
 uDiWdE0f5Hdvn67Tm/sN+2V+wbX+iIs34eAAAAA==
X-Change-ID: 20261223-b4-sg2000-duos-uart4-f85494fcd997
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220997; l=1874;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=oSQh17mNAXs9M1UlJb50EzMovigW0Zi/zXvJEkHNOV8=;
 b=CLct2pAYpQvNZBG8UDmVb3o9wFanKeGmVu7DacsKLipCSvY+bhFjtOk7k/qW9sLdzNcH7kKpN
 IskXSyvpVdMAtAK0deqVsovQS5TcSisFXWSCC2lfiiRIFcCQDUsxrZD
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: bq4nbms5pgzrs3addew5kgcbbi49ndc1
X-MBO-RS-ID: 685e9c8c043aecadd48

Update the power-source values for emmc_cfg, i2c4_cfg, and uart4_cfg
in both the riscv and arm64 Milk-V Duo S devicetrees based on the
Milk-V Duo S v1.1 schematic [1], where VDDIO_EMMC and VDDIO_VIVO are
supplied at 3.3 V and VDDIO_RTC is a 1.8 V-only domain.

Tested on a Milk-V Duo S running Linux v7.4.

Before the fix, 4300000.mmc fails to bind to sdhci-dwcmshc and
pinconf-pins reports 1800 on the i2c4 pins and 3300 on the uart4 pins:

  # ls /sys/class/mmc_host
  mmc0  mmc2
  # dmesg | grep mmc
  [    1.753380] mmc0: SDHCI controller on 4310000.mmc [4310000.mmc] using ADMA 64-bit
  [    2.209364] mmc2: SDHCI controller on 4320000.mmc [4320000.mmc] using ADMA 64-bit

After the fix, 4300000.mmc binds and registers mmc1, and pinconf-pins
reports 3300 on the eMMC and i2c4 pins and 1800 on the uart4 pins:

  # ls /sys/class/mmc_host
  mmc0  mmc1  mmc2
  # dmesg | grep mmc
  [    1.750284] mmc0: SDHCI controller on 4310000.mmc [4310000.mmc] using ADMA 64-bit
  [    1.752003] mmc1: SDHCI controller on 4300000.mmc [4300000.mmc] using ADMA 64-bit
  [    1.878043] mmc1: Failed to initialize a non-removable card
  [    2.226762] mmc2: SDHCI controller on 4320000.mmc [4320000.mmc] using ADMA 64-bit

[1] https://github.com/milkv-duo/duo-files/blob/main/duo-s/hardware/duo_s_SCH_v1.1.pdf

---
Shuwei Wu (2):
      riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin power-source voltages
      arm64: dts: sophgo: sg2000-milkv-duo-s: Fix pin power-source voltages

 arch/arm64/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 2 files changed, 14 insertions(+), 14 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261223-b4-sg2000-duos-uart4-f85494fcd997

Best regards,
--  
Shuwei Wu <shuwei.wu@mailbox.org>

