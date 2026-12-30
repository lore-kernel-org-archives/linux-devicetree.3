Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639470;
	b=R6cA2V3jgarMCEToW+3q+t8uNV/JF6m4w84jIj9aF5H8NC8ctzFM2qQ2rEiz1QTEVQNl
	 ECxny/p7cypFgNfb1kzAVMmdjbJxon5ZRMvYiG1DDW5i4qgMtsjKPw4qhVyubnz6Ldd8Q
	 TG/8Tvl2bFZkaV+LICzFjbw52yYYC4PJXjL7DwftlsTz44xxNVNwUxt1WUGFsJAcPLtUp
	 A3+NqJYoSOj+Mjpex5t5tP/tgPEgyHH/wiC6ZVSC/3pSrcuWiCwRrZZmnZqJx+dFqXMoj
	 iuJxAuYkUEDZdY/oHtpRLW0s7dNbFZ5nAXhX3idOhetvQzTGsi57xnsej8+XJN8ELig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
	b=IRt4o0et3/qyXrstDL8vyFnbo9X940g6VOWkjUD24245Vj8xvqDahi6Tm2oVQdM0KAfB
	 IdsTRvyeq74kBU8/eBfGN8a5uAOcbuk5gVF12DgjbtrOaxPe8Jna32UFdbOX5lkhS/WQg
	 Vjc+EiI5aj7o5SP2el9FTQvSDfOgCUCYb0A/dmcmXWtcsFcEPWl/BAnB75ZfzVAtYalbS
	 fmatkCLZc5WA6NTHyCQD8jefJHMaSAgXRgHp2KKYaQA8yhYCYIFDeIwYklGHWLGa+ZxbL
	 GeIzV3QdNgKW69YFpoRpBIKarVpe0Zq8+F03jDo0w6WubR+xbg+DLgzGL9vwHwUY8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjvag8Ku;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D566C606A686
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D566C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjvag8Ku
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso56144265e9.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639468; x=1799244268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
        b=Zjvag8KuczIo3NxdxpMlcNEFRsy/sFhPwT0bll8rLddTglpD1kSo452ZcKyjnAgZyt
         00le/dCaTDBkMZQrnQOfmuIYZvBr4OtgM0oAssCrtRaEa01wzgmsldrOP31AvbcMm34s
         O2GN0d7rfIXqj9AS9MmUYfGufvUzijjIh0m6tVVYVvieEyP2ZceHACYqq91fp9FZ0oAA
         rV7EzOZsMRtHBzSEtPwgravkTPYt1Izcd3CpEJTAaVVZsagrDgtlE6EOZsB5IbeFpGVJ
         CjPLu70Xp3SxRP6F4fUp3HPTcjY7PEJh0/oIsRZDl04kCWEf1gP2EYlWgQZExVpmwJTQ
         FaKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639468; x=1799244268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
        b=2b+w2HLgGj+tMk2tofMpGwPi+88fH1yI6PlESdgRBVOiDGUTSkrvnvO6PpibgLkYnJ
         nZnryYJJVxRlvt4YO+pwozD7UOZ89AetIm1AKcuAetamzcwo90RdRksmzhEYgHJFvDTh
         0Qe/+8Xdh2sin8nSoZsDYMQl8s2susYiNBdQPLT7iLq0ZjcYS1kFc2oXCf0B/bTrEyXl
         QROd3li6J+cRUZt6qc7i9XxQDXJigcn28kvwn1cOUhBr9hVI+JxUQJyEmgTbMJot1GNp
         V2Jl7XODd301XtcpJKLBnQ0fEjazKvSYdOHGrSHgxZ2MwXOturryaMg8Q9IUba53Ot1g
         NcgA==
X-Forwarded-Encrypted: i=1; AL+hErF9Lia8SbtG8vMer/GWYprehymFHZvl9ijS4uhHV92ZfqJxVKeFH7dQ7Og3WuNmEx6mvp0uL0pN320n@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ5w4rvNPGJXXnQJJ37Yytgk0+OS2fr5y5HtPWlfWjcD6ifMnJ
	rdpgfdd2UV/HLKcGlKwA3wTkpMEHTWClCnJfNZTvNHZRF/4iqKpblbN2
X-Gm-Gg: AZFdTZdn0dARvamLnVWA+tEQBWdPFzGWu/XKB8QgZiHZt9oOgktTrl5kFGp38pWVHoM
	E2kLOz54hUHpw8sLTz9gSPLUN8NbkHxMX+kfVbag3G3ocKkGKa5pPzdqmrR6ELJIGNd9aJ7RxTA
	fqKuYP5jhlNoZK8cvLDusnm7gXZR+RtBY23tS+z8VfLvdiTN93WDnKupTFVNf+Uxv0x5UicqUb8
	JKkCy3sW2fh0cVXlfLL5w/YaM+t6Yyl8oZepXl6YjQQomntGS/l9A6KhEqUZ+7h4F1baL3ITJnZ
	OQjPEVRecPRrBWgowpEIYJXR0xHat/7QbhshSpMyPRkN0WBSdAzYn3VlwKvUJZNPRUCXmab3nXz
	AjJx2hOp0Jm1C2ljtQVarZTlN8iigNGPRw3okSzho5Wst3SWizQXjf9qBS0cuEy+o+QyvjaRweh
	qclJ/Q29I1JdYHoZu6jp9OASxENLdEiHvyMMEnP1df/F8gSmDH68e6i/KXy6xDpxku/tWbAgYs6
	dAgDBLiAkKiFEM4LB92EAbN9CCFsD8Ab8/Fetshy6IYGZ6YyXur2qr//hSw8CyYdWzPgJ9fEptU
	dNzy45TPgfK5/KsfXSFwj/V5lf+jcnM9iuKk4x2ETA==
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr408194755e9.20.1798639468070;
        Wed, 30 Dec 2026 06:04:28 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:27 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 0/3] media: ov13b10: Add DT support and enable on Xiaomi Pad 6
Date: Wed, 30 Dec 2026 14:04:04 +0000
Message-ID: <20261230140407.72041-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds DT bindings and OF match support for the OmniVision
OV13B10 sensor and enables it on the Xiaomi Pad 6 (sm8250-xiaomi-pipa).

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).
Tested on Xiaomi Pad 6.

Illia Novikov (3):
  media: dt-bindings: Add OmniVision OV13B10 sensor
  media: i2c: ov13b10: add OF match support
  arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node

 .../bindings/media/i2c/ovti,ov13b10.yaml      | 125 ++++++++++++++++++
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      |  86 +++++++++++-
 drivers/media/i2c/ov13b10.c                   |   9 ++
 3 files changed, 219 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml

-- 
2.98.0

