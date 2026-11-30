Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078011;
	b=IkqFX1uTqJK15OuNnNK/z2qgaiF9hln/758dIfN2G+V+MpP9X+ezPsFfrdlgAL6uQe3O
	 LIfZtQouAC3S2i5w70Mov35VgJ0RphmUjvWSzd4Jb0eNAn1VfVFGks5ly5g3W7GSy0QGG
	 uTun7SdMBQqhyW6xNwEKHQfggChcWmd27dZF9+eIzyCSy/IeaRa8TIQI/1FOzoijQlr84
	 vJ7HZ6eWNcGNhx/GE48F61gFSL/bYwaiPIggWtscnkIES3UZp5K0mp+ma9kyRs3JcFk9x
	 pMfQePFOX4K9S1J3RoBDYd5S0VK8/Xlc5B3uBYmdSPUcgWBVfpXfAykPyPvhd5KHcMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078011;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
	b=mL5qeKXEzgYEQKBiamrmhnvzhspdNsPCgC60kWaZB/b2Dy6aDbjbXcYTZAQNf8QHutD8
	 uJ3TVtp6nu8JVeZmq/dsYirLPyzlqgyITnd+w9EvGbyXFhQOqtBEHwMznK9hYk01Lz4ID
	 5bVGH37EgmuA0liytVsYQxBKtdDa1Vi1e5iDME4GMtPrFRfNKYbXAyS4WMCXSagKC2ZxZ
	 4Ukq3sURxqY9jCMyeY5oYUzmjvA6/ht6I0BIAWtSdb9rZxhKK/6oetAMk1fz8splRkSy0
	 xdkRbRNI40gnvJVOCRpjE0MBVmmXji/+BXFuUglRsJ0/rafuwVMB4ttBKsvc8WNe37Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WM9wGVmt;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E937606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E937606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WM9wGVmt
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so1418945a91.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:33:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078010; x=1796682810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
        b=M0WIRfgrP0BcOrxr2sZblO5StMx7hZWzYfAnQ2ainPmZFD3tKDLdzdLn8mtVz1qnHq
         I/KCYgIz7Aa+6KPjYdEC5YNrEsOMKj16Z9H5O2uo5RzM/VilNzCifA+VWGxk28AdqYP9
         LMR0/+mBEERDMpSkqTf4GcFzQqZeijYdR2/LdGbuNMOwNxD54JAHaK4k871TMfip2PNu
         W+DzbPGKaSVqGvt90Ceb8O2DdAqYKMJ/01fv+t+f5lapmYbqX0+3v+aLMe67yA2TSZFw
         d2MFTnOT8oXYDlZnGKcbpJuo8UPfnrGH2Gtd+i7msgme+0lPKKjjuPqmub4BS2qEl7uy
         CTLg==
X-Forwarded-Encrypted: i=1; AL+hErGeZWRN0BBy3/KUuW0fTXSzcaj1DRmahKMDaN2H7kO+abE4Hsmwu3DXGsIYlXxDPyUMjFCtQO9BE6TV@vger.kernel.org
X-Gm-Message-State: APuU4Z/RADFh8/hNAxBUvxs8U4onOxn10Nzok8aa093Tdn3wHCUfSh8F
	WcT7r0D4A5EXJUo5Pd32sPCd7DJ9NGYkHyWHzWioT2PfsZy/fZYXIhZ0MyIfqkpBPkNjCfgC4cM
	2qtpVMFwJ7fRTmArDdy7eKzzxGQYbIYYGoY3rR4LugMvlBbsywI//9+gaRUxD360qFunziIUIbk
	c3dftBcqwDgSb31sIc29BZ3naIK+dNeXEwH/t5I/E6P6MHWHZ6G4lEf6Jzk/pJA7m/lawwbOy03
	rR3SOCTm/zwjpu4ICGxGA==
X-Gm-Gg: AZFdTZcmo8RoRnMFpbCY3bKwZNoVVupfTO2DyNQUr8Q6q3hrqmFUczZrd05YEIQ26CT
	210hpzAQC/qq4x484BoCbdddu5s1Whqf0G8oY+Qv+fc3+Npe1PLNZVf9D2ziAL+kaW6uOWNOi8m
	gisSYoExnDGvR0BqIhhKoTy9KQNjtQu5hcXGzUFDjpw7hDyLaGfN6jb/kQFyV2q018vAkwjSMb8
	i8IrwcCAghuhUWBM6aeQN0QeJcrpYPTe5dFRFhrhWhZ35dn+vcN4gIxKcd0mOrZicyP2s9iU69k
	jGiOg30vggQwPPx2syZLN+Nk3HN95A+X4VOOS4vdOZn3li6zEZ3xK45OJjn9haw+dzldRS4rCQh
	6eGI6tbiAAtQmW4E7zRYVPEviQngl7Pll/D/zpYe9VdOKtpIN4vCkVnUFdIy5gCNu6qFmZg7wba
	mBq1rFUsYldf+0H1TbdHxirEufOI6b
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b5532aefe8mr9677617a91.59.1796078009564;
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae12863sm22813021a91.6.2026.11.30.14.33.28
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:33:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3854627c1c8so14192381eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796078007; x=1796682807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8BjBpE//+IofHvJOl3DVhcedoqsgRvV9DYKkBoYvn4=;
        b=WM9wGVmty8OokhRwbY7MjuUZTp4iP/R2vw5OlrTI12v4NT1ZIBr1RXwvwOzy1ln3ah
         J1GJAzMwtP6PRXxHyB1AtoxypNV2vUkd5dz6mWkpXlug7BYxL/UIxMji6U4YAaWKS+T1
         ToCtfhoEk9O2GHZ7OhiX+/9YmReoL/XFpO4nY=
X-Forwarded-Encrypted: i=1; AL+hErE7n6A1D7vgL8Rdk5u8ms9by9ItLhdRrLfMTTm2D3QvLBAzlAwHwYpRss0ArFEbi9e3DulRIqhF1qAQ@vger.kernel.org
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr31943302eec.5.1796078007313;
        Mon, 30 Nov 2026 14:33:27 -0800 (PST)
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr31943269eec.5.1796078006479;
        Mon, 30 Nov 2026 14:33:26 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm110023215eec.14.2026.11.30.14.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:25 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-kernel@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-hwmon@vger.kernel.org (open list:HARDWARE MONITORING),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH 0/2] hwmon: TI INA236 support
Date: Mon, 30 Nov 2026 14:33:08 -0800
Message-Id: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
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

This patch series adds support for the TI INA236 power monitor which is
virtually identical to the existing TI INA232.

Yuval Raviv (2):
  dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
  hwmon: ina2xx: add support for TI INA236 power monitor

 .../devicetree/bindings/hwmon/ti,ina2xx.yaml  |  3 +++
 drivers/hwmon/ina2xx.c                        | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)

-- 
2.34.1

