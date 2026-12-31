Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683358;
	b=Wy012XBwNs1SqBfR0DiTrRrjd1F5Q07L6ioJwKPR7BfW3mSGtax7RvoHj+de/KUdxsl0
	 kGQTYPhtYj2tdO/zr7Pd2fciN+PMy3BJTYiTB9bfvmsVgiol0Raukfycv4PC8EMRd89nb
	 8JzZGHYqI34tenTuajxVINg1MexhlAovGCJUWsybyP3d0HpPiXFCi4XrhNz0uVbLLYmAy
	 0oTmZMpk6OsOjsizt0+LzAv9wx5/Hn/Rc6YklvRCa8GDtc8TYVR4pFrRpRBMouwNNnoZa
	 iheDjBZUnOR+9+H0dF5HNFB3aO2p00NyqwYQYMTjI6nXILlHBWqLYDR9CMWXCfxxaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
	b=JJnhB2DmEsrw79K9nPAkleDoHNkSxjkoDbA/BUklVRc5qdgvEO13WuXVWUvvNJan1G49
	 DhCGhjt4grOE2GrzgfP9MRf3dwq1gYw865+rwRQkilZE65uol7hMk2xKPqT+8CMYGj0Bs
	 48vKB5dOJhedld/8m2PZ3tAnHC/0wD330YLQqpSjT5/V+MdpsOV4kB+jlnyv0S/qIPbju
	 P4N14NV0ZQiV5KZBE50PJHV8Y1fId9aNJPoLdaRt4u/fcbbjCmsFT5ya6pIYiq/vkg4Tr
	 xEJIrJKSgZC58sLGLYFJ2HZ2iacDR+n59VF7Hr9w8NBVgxeCdxjK94iHEnj+L5D+klg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CC7606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CC7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5606ff21b94so114432651cf.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 18:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683356; x=1799288156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=O7T03W6bU8DRZ3ZrJhyv+cQdObwgskj/JEUKWiTZvFUMnYG09jd/yXAnieJwTl+7sp
         KqLhuRuzj/0UFKVEZJ32WlZfNiLUpe8wrdByvt4XI+z6BEhXH9u+HZqVClifQwKrT5eA
         t8c9UnwV7H3Xphw2iRlAjb4Asa90bc8tgjom37JsR+tp2/TwEr4Cx6MSgWKHC4sZwVWb
         4jWtcD4gPxTXep2c967iaAR+4l1U8mqJUuMDBAotaevutvPRke/UtRAWbOWhln56HQYT
         TWJlwc4n23lxLbJMl8dbw9hCuJB7MApaCUwpAv3CDW2Mi6tue9I3AMk4cJg+dGa6deFU
         NGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683356; x=1799288156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=D169Lu8NVCmpSk32enkRXE1rzuDh7XSTP8axXSDqjLy6+xszd9V8LgJ/hfbZbqI1Tt
         u7LZnkHYhViy9PAxleXaFE5+tE+G1jbfwEcLA+8iidzYiEfMCPU+gOxLK4hMjo/sbkl8
         o8CY3hovLyect7z/OITmX9dA7n0JNzlQeB59GhEAxsynsXl9bXgXsqRtgd9bcviSRCxO
         02RlPicsXJbB8elCf40ovuJcssiN2UzlF8P/zaJ1dLfPnrygIqO+gjOUomrIBcEMs8fB
         lYQ09vU3QIpYpSVPbQ2TZmQI1+Y1wWh9IVswB8I3AlBnKKbTpDAbfRL+c5eveemM4e9Y
         MErA==
X-Forwarded-Encrypted: i=1; AL+hErHb49siSAALtUWg3mACbYPLFdT/Q2H5Tqtpd/Zzz85f8DXGSifimc7LjrcJfo0SWw80w9aaTlDuJ6Il@vger.kernel.org
X-Gm-Message-State: AB4q+uHD22HFkA3+eCvVxLBKqEAVqt8KhZ84A8LQqkvNCuG/SJxLUlWp
	CJJYpgrO0dVJvlqu4doxnJgM7g6+HuuKw3FTJuFckCglc9i4VoxPdEsm
X-Gm-Gg: AZFdTZc+b/bKWZM2jVyHY+4P5uj0CJ2hTLD48Rdouoy13jz4EivZ2M2Ma2aBiK9rF8g
	Ki5ji8CyGEFD5GDowS0tjvc+Na0UC3AWK3pqhNJlMumUtreob17uehFpkSR9zhK4qh/RFHy6lZA
	VUqBDUIKPaxOZamg03gF3WH9jTgU5WoGf4SYqDWrUfeIu1xipGtS2Ph5b+qRDrrkDedo27Tn2cR
	zo/Wdsjoyvz4/kPmTdrILV/UvFBLNAAImnApPsC4A70sJNj4RgtjOmu+edq9U6lrd7BrGWsDE4U
	7rF8ybCCY+PGmv0lNbIcsljRSyAMlAFfgfQf3SCoXT8wU0nsGGEETrHsWNbACy5dGuybALGFDmJ
	97Pp6Hvj/+4r2sjxpVFrVqLx6PVEsHVtsV+2KAAj7DOQK0bOr4gxOi60dYecacSI12apuAFCDmW
	//nhtUxb+HAMSs1kSxwC8z6JksSy4A49SOYhZIEUaqZ+YyyngNJpeuEqeuhEFiU1Ej5Cd7iWZJN
	/3Uwt76atuyM+GDHz3Ot6UdPBd5WVX+dO6yw5fOMklAdkOMBoPYPRO2OIzgvwW7bSYJnLYvQBrT
	PkVYd1OqQhuqH42FYddH8qXnz4Qckmm1/95dkywZqvbSf5J74/k6wkF/j3UR5PrO4lRVLXV9tFh
	ItD+LZ3tMuKJh22i07+/q5MIOyAaPDVcQ8ubvNuV4L/XqqekKtWAmIpkSpDbV
X-Received: by 2002:a05:622a:14d0:b0:535:266e:f121 with SMTP id d75a77b69052e-5608f3bce3fmr512128451cf.1.1798683356583;
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] power: sequencing: Add the Samsung Exynos Modems 5300 and 5400
Date: Wed, 30 Dec 2026 21:15:46 -0500
Message-ID: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

This series adds a power sequencing driver for the Samsung Exynos Modems
5300 and 5400, which are PCIe devices in phones with Google Tensor SoCs.
It turns the modem on before the PCIe link is trained and provides its
two resets.

It builds on its own. The clock buffer of the modem is on the SPMI bus
from [1].

Testing: Pixel 8 with a Modem 5300 and Pixel 9 Pro XL with a Modem 5400,
on Linux 7.4.

[1] https://lore.kernel.org/all/20261231021325.365078-1-trijalsaha2012@gmail.com/

Trijal Saha (4):
  dt-bindings: clock: Describe the Samsung S5910 clock buffer
  dt-bindings: power: Describe the Exynos modem PMU
  power: sequencing: Add support for the Exynos Modems 5300 and 5400
  MAINTAINERS: Add an entry for the Exynos modem power sequencing driver

 .../bindings/clock/samsung,s5910.yaml         |  45 ++
 .../bindings/power/samsung,s5300-pmu.yaml     | 119 ++++
 MAINTAINERS                                   |  10 +
 drivers/power/sequencing/Kconfig              |  19 +
 drivers/power/sequencing/Makefile             |   1 +
 .../power/sequencing/pwrseq-samsung-s5300.c   | 523 ++++++++++++++++++
 6 files changed, 717 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml
 create mode 100644 Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
 create mode 100644 drivers/power/sequencing/pwrseq-samsung-s5300.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0

