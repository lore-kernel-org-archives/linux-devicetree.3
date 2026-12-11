Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984194;
	b=khZXnnJJ4j3kEuhg3HFbHTaJlux+y9uqkoqy5/u8ypGCTgNacMu7F7YEKp/xucQ1IRNb
	 zvwuJxSswPHxdjppijFReCzrzf16MVg16HaVKpdrjoCVOAxJ4OgrgaRZZ+449bdE/QjVB
	 kzi4qsgKBvgu+KtkxGXiGet8l6N7rxV8jDYVnNF0RJ43/Cx7PyYRmIQJz5PNQOWqYDbqx
	 sMlvN3uw706Wkxl3t6WY3of1+t6hY8wcFj3+n7Juo+VhLnvwgUbYCT5BASW1qMGxYP2yg
	 bfTEWP9V4fPvbzv/1mYYU7m0dZ/7PsKvT2gwNYoRzGZi7v7F4LJ9mMqmmmwxNdprRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
	b=iG6KBRJpfDclVR69+Ux9rC4oPGOxBJ/u6SNykDxHF2oDAul1duRGjOeQhHcloTexr3eD
	 2gN4ELiA8xjUGcUuo/6tJF6xkXf1bdDI+fLiYNrOMO+ExBq7zN8dmqS9oOkYChDxDmFYS
	 eRFzub85hnKsG7J+73VbNnPNlhGCRfCHw65nGJ8dQSpPxxiLCwR+vs6yY4aDtI/kKZZm7
	 /ucpGp9uExQntZRfBZkqjHT04oqLZkiENI5DIAsHFPmTSw/yPUF08FBW+li4yAQVJqOiH
	 g1mklyxna4QCXRnUUpAISNDRSIAXP9K7rzOObWd+3apg8qeeQVKPqQ8EtMHNWSEiPnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aTDuW5dX;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED83606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aTDuW5dX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso6418265e9.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984192; x=1797588992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
        b=aTDuW5dX/DI95QyuRbx7he96tqUcwbJY983Xs8tNrVi9dy9HU3M3sm2THQTNhpKJMC
         F5ONDRGZ9BXA7rHZtuqt3xc7MOz98s12aAm9pIsd/QUvPVZGmY9DRaHsS4ti9RSvrJJ9
         MapIUFHOGgXm1rIDEWuIPdgF5aDHO2yEq/thU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984192; x=1797588992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
        b=ta6dnQEjxy7N0GGgegFfCVphjaagmRd89/zYYu7erTaOQh4wHryf+Yn/hm3xNL4OZn
         FnMZIlbIkL70ZtO/vgy7aS9N1tMBXQfNR+tH45eXabofD6R5h4k91RWmwHzcWuVc3+/6
         OLzw62wd8TE24cGx9KByJcpYOwQwEA/lK+5zgZU7icq2QOUHEwBwpuURCpfn8qQc8uGf
         G8HfQ2bzoy5R9jL/rD2+41ecpf4/IAMtJ00Mda3IIiIfvpRsspAKMRxGwOSA0IKfenEG
         QiJ7fRWcQjQjltpbrj+izXG4XFNXdRD1pc8wh8jGKOdMWrmKO0HOICsoWDGBRt2G9bOT
         3lGA==
X-Forwarded-Encrypted: i=1; AL+hErFdWd+RwUMFBS0nySrsjDcyTLuGUBs3vy3h42hjYf012DGHa1y1dcyZokU4YyPnBDKNYgCoTkixH/a4@vger.kernel.org
X-Gm-Message-State: APuU4Z955p9UBzM+JMVGzM2ieIX4bWVyFmw4rL+H/b1zytUZ9R8o8h5A
	LkhceFe4pdZQVZNYyxcgForXFb+UqB80vBPAkiKTFN8C8ghIdC39J83OsT90a5tp9lA=
X-Gm-Gg: AZFdTZdW90ynGeT/L2uoCTaXEQ/i6BjChtXaTDAKIRZN/DRBiqM9aLyXBYCwBbClShi
	9ymEaz6UpbjoajC72bLFK030QMT4w7I1IRgn4FCBs1w9BbOLgdOZUpfxPNTRXkLZEYL4Qa10zxA
	p+BXubzKSFw1v+CBtC/aKzZZDylEkdLaGFiFxMX2BTW/jcKq1m1q7DI062NFbG2wDH4UWsJ/RAJ
	AzeXSrLCkJZJ3oNTRlQ5lu+jcFLh2xaEMLHjVtmOuMXGTzrmd6389Fraz56myjxurm7sZQFg7rt
	pxAxnE5BjDiatlZP8TUVrLDN/SSut5wpjxATc3Fju1gJBh47hQxaYL7g5wDtjoS8AIKAIj9GBBi
	tUfBtIaj97ZDIFb61ANuXdmTT3Jk2I23pVV+E1h2VpczQPdhhLK38BIa6NOQnGZSt8QPqCHuxxw
	5T0rBvByCt+DQEihXEw+12RXvKiB9th0dohooqn2f0QJxPItm10sBOItouBjJMQGv32bTehdhZs
	KJCKncZ7FrjOZlAY732W789Rd/jtg3NFqufT2iow+CObJ/rJY6769yIGfh05I7P3KZjuN0vsAnk
	MkJbxN9KrYFBidkE3psIh18PPseeq+LFvsi9V5p+a8yV5pCkE1fWI7S9hBm6AVfHLTUD1HM4kCr
	5Q7UOka0q/y7H8VeCYZC8sEK3GyL3D8+5NClNldDF3ct3vVypvQw=
X-Received: by 2002:a05:600c:3f18:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc27b7486dmr33876785e9.16.1796984192029;
        Fri, 11 Dec 2026 02:16:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 11:16:13 +0100
Message-ID: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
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

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The two patches depend on each other, since the panel stays
in reset when only one of them is applied. The board is the only user
of the driver in mainline.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/


Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity-misc

-- 
2.43.0

