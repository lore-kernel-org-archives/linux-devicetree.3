Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811505;
	b=v/cnC3FRjaIRHBydDyZZJ9KN7zAFOZoCyZumFoZd3pGpMBz+5o5Z/IQcOfokM6iC5PXl
	 M5fg0p5pX+l0ghKRhhqLv6/dN/Y4SfqUbfjK4pNCOwol+5Tk8IbWxuo0vbo25LJ9pQYCA
	 cpxi/eqlK1znfM+0K067ifk9sXYAAPT9ueNVfHV96oKZknGNYXIwh/BVvR3LCkU7uYG7D
	 MsoPwgbo7Uy7DzCGfq9CsUY03fgtswqsenoDv/lzoF42I4EnOXHrdao2YXBmv3g3KKq3U
	 mOvqv0TV/N1KU/wBZc+G5abI/Z2TbbGDRrk8i3Ve2TMkiq50SFUTNQLnuFc6SpQpsmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
	b=ptBk2jF+c8ytLtlEN9ccY6rGUmUh0Cb2HJTNHT+JtnL4L5baNttfOxojPuEtnHH/xn9U
	 5iN/q4qST/Wgr1JKZSNtFX81YcEoBocq6iWQTZZmH4ebFv/Q7IGQuAF8GhhwO5AqNvW6j
	 5SemHH1cBpGtFx5UdRz81paRAci5/Q8qNL4+RsJBtC7wUWgjTjYRfY1/kIdkUfaGwLUIa
	 h4a58/hUYTmx9WiNRO3/U9qN9eLwaGpRWUaW9rn569GzsRDFRdvc37c27NNzizIa3V1RM
	 3pcObB0QFzr6bKD5FYntYYdsraKeMxMvkfDIQuKoSr6E12W+q7LJDnjUqF3Lb36zT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grs80+wM;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F98D606A32F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F98D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grs80+wM
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so798491f8f.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811503; x=1798416303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
        b=grs80+wMH8m6+NQRZbuga+TO/E0Tgnh0UH3EPIBMI44mharNpGliP7UwAuK1gTWwT7
         9l1g7GKVN+cJsQXml+q8SrK6/Kf1NMdtn8CC1xu7g7Q5YKAiqiXJXcm5pU8sxQ6MUmVU
         9oyv4gSHPvwrQ9ggsikPPyXP8UmqeertjfS49e4elKa4woJhMLFGitCmjPnui4xZ5/SA
         JTKVQHPEgCehGKe3i9zSdhIW9J5XJFPwjPaUeICfQcNXzuxm6xc8wI230WJQxH3i/cMw
         KQ0b63Gh4QB8ENflo+wJA4xpqdHYYL3DldjTIS1H1ikd4q3S6FiXG9hBTh/ogyYddmBs
         pgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811503; x=1798416303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
        b=HbVRoU+16wyZeq3CWngXZhA3E5q00tHpyWnHWPPfBAqJ2QSXSoe/hnlDg6HZ/7oUYc
         p0lR/Lyx5bhxcNf6oXWoYvatZ2MTuos5pi0gyR+p+NnJraA6v6cXw7PxchfCWG/sNV22
         deCVPFnDBVJGjFzX0I8XY+/vLIAPYkAUAyEnEYhEABLpMU6g6swiEZGOlBsJKBcbwVsS
         EMyuM/UOsoctUFgw/8GAW1NQn6A1jG9WYBFEOFndGaFWVAjtqqSoutDZaw4b8GGEEhFP
         NHUTZEt6vvI6bT3bfpep6MosalS9NFJKak7AfxEpbzSbLTE8fRwXMzpDeK+wINYiJ25s
         2Dug==
X-Forwarded-Encrypted: i=1; AL+hErHTmRlp2f+WbyeyiCbpWAvtA7+X0Qec8t3YkeVtSOU4L0GBXPEw8z7C+Cf9GmzscErwsJoUEQlwJGUZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEYegLOL+8DvUBScdM73GVxcex34JAXc3iXvfn3rhmSREq6H5CX
	DLcH53+U1XN9GfvmHQo7NBJVnjHpm800ZoODItxRsW2do8BGISHJKPig
X-Gm-Gg: AZFdTZeQsGmv2jpoa5JAMTHpMnHjoNNKPU2dYg5HnR9nHYtOo0J1vDR6fDL6tPcemMm
	SqTilfxBSPcMSjFy0TAyG/sofL/3w2UfT/v6GSa1hEg4tO36dU8J9OpmVPaarnpPAaK16Fffcrx
	tw365QyCc8awry+mwadEmpWtBtuxLeVzLOK6Pdbrz59nteNPX3+024uCmqeVDvbT8RBcAt2jXit
	QLl6z0T9M2C2hVN4ENH0mF9+QUSwIMhNYGOtb7fToi5M1S37fXB1lDkuC+kCba/eIojJ5e0XcXV
	mJBD1QHCeeojTKuEwgRM1a1H6k8JnEVkTn+FgPj3lX0sU5K5YWDN1ofyMpl8ZGHFTIEVTBAmoyM
	0aprXFOrV+fowAUspBziARRFKC16LUH2xMGyXLT0wiNMbEjwHWcs1+NCaw/2fF7bwCq1dp84w4/
	4q7smYMAbSCp71ZbE8xEE1VUzYYNYX2tzJ+UuLN7UWjIZBDIpOVN7+IkdU7STL6z8mAiL61P1kG
	RL/zWMMiGtk7/6d8GfwT1pZZdo/Pb4FcuFojOyaOYCuC9TcfcqH+YJspP3fcmlqJod6nyo+u5M5
	HV25gsJACWePChNoU/J73hW32qeIE1qgrxMSZVZyRJJoLDPPTa5AK4zvak4/J1G7OO2ro/3t+zJ
	I4HgB3o7+4A==
X-Received: by 2002:a05:600c:64c8:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdc0997d87mr35660925e9.31.1797811503407;
        Sun, 20 Dec 2026 16:05:03 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm152628025e9.0.2026.12.20.16.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:02 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] rtc: rs5c372: add ROHM BU9873 support
Date: Mon, 21 Dec 2026 02:04:56 +0200
Message-ID: <20261221000500.765193-1-michail.tatas@gmail.com>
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

This series adds support for the ROHM BU9873 to the rtc-rs5c372 driver.
Its registers match the Ricoh RS5C372B, except that the XSL bit is
reserved and always reads 0.

Patch 1 adds the rohm,bu9873 compatible to trivial-rtc.
Patch 2 prints the client name in the probe message instead of using a switch.
Patch 3 adds BU9873 support to the driver.

Tested on a BeaglePlay with a MikroElektronika RTC 16 Click: probe from
DT, setting and reading the time in 24 h and 12 h mode, calendar
rollovers, the offset, and timekeeping on battery across a power cut.

Michail Tatas (3):
  dt-bindings: rtc: trivial-rtc: add rohm,bu9873
  rtc: rs5c372: use the client name in the probe message
  rtc: rs5c372: add support for ROHM BU9873

 .../devicetree/bindings/rtc/trivial-rtc.yaml  |  2 ++
 drivers/rtc/Kconfig                           |  5 ++--
 drivers/rtc/rtc-rs5c372.c                     | 29 +++++++++----------
 3 files changed, 19 insertions(+), 17 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0

