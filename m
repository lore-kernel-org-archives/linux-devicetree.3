Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304332;
	b=XBNcMD0uXK5QQo409/Kj6bH+bWhGexWJVCCSZkvBuJhyKwvMpoHcOsenS092d4hwjvCV
	 seTMafef/sfETDbqqFws7oz0JO0hQtK4qJ2lC14OKpDSYe0D3q6gfe/Kqp9HpQX4WcRQM
	 B19ghctytR+vJbtRzWM4f3/94yr+GQglE8LY4m2AV7O+NoQqzRZ+M6ZE9TosIrNbkqtkm
	 gVsO7D+upjXJsILRg48/DwG8A8+ID+KMC3/yJ42EeYELwKWGvUJ8EENHPQ04nDk0S6fwG
	 lASAu1lSoxf6rv8c5s3LQvHiu6D9p2ef0IAQfnjmZx94+Xf2qykBZr7k2hlj4rYAd6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
	b=Fe8vMVksdqFaVv90+cMxMMlwYqm4bT2J+DdMYizzIadJ+qNZsC7FTZP+7CEp2e9bzh+3
	 ttyTAY17gsmuL2Bdz58qquLNZqtPL02hPYHFijv7HGDGNw9rA7jUhkaAgWeLYvPl66z9Z
	 x3ywO+w4cfzvsSfBvzkgeG/018I4F7WrTNOX89W3doSeEhyBpUPkcR2KzTU5gq+fl/QoY
	 ys9whaivSlQQWSd/f3MV+SMbbC1cYQmsxoCvOUJQ+cC6VJ211IUfjWWFpS4q72NyA9nJB
	 GsLj1f7dphfNkm2v7ZOBMQcrpxr0eRMoUKiCGaJI5iazBnBmZUhFt02953NEXNxoINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVlUFnhp;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E90606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 16:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVlUFnhp
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9265cc57429so19534556d6.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304331; x=1798909131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=GVlUFnhpdLWh9a2gT519qV6ygBytgsHiGJkoNsWvPhfmlXHxltmviijreXhOJZfWWR
         lUkzV71dE5nUxDdFNx29SrWBrthu6g/AoDSt1u7ztg5uXP2Fi6n3Kxc2eb1lgQ0MKh8V
         9xEYOz85Dxq7cU7cGo+gyIP53c4u/Q7BXkhPylBfklr8mkjq3Q1O7GUATb8Mx5Y8q0Ah
         oziTu26M9+ZH5c5BTVADP09f5sT2sq6Q/MtSZ9hSnN/zmHOOE7qSMaJQWMkiZz5wd1b1
         DT8HfxCxEK+oq5HAZRzVmeYXs55cQG5cOm+Zy6NrAd6Za+tLHO3cdEBYuJowXKjij3Do
         d7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304331; x=1798909131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=qipLw4YMeTwfEUud7GSbDMrnup2WdtvYDVXYWAtY26r/STTekZmWEwezSQs+AMSdjs
         7MSvCfaOls09iWSohhQse9iE4FU+ZVzEp5xWBnVfHI57lUsHojl9wuMhPpta9Hrc4IpW
         +p1DTjqTN85twIL0L4LkUaAAsHCPsYufttizJXDxx+0YddONEs+iq0G3VxEekqyuUE8z
         Bu/zq665OJ8IjGIZhk14XsYTpOzgZ6GxPrQGNNYQailQ11gfz2RywckE3TEZySssjoaP
         Js/vXHNIu3yZEam4okEqdeW4PciUE/Y5s7DYW4dJgB8rOAA0exAI1CXYmZKHEzGorQay
         S1Wg==
X-Forwarded-Encrypted: i=1; AL+hErEObRyEzcY+uxhG//vsqcux3OJy0Nz0DeOwlJKO0URxVj27hnuwTnmXYt7End3n1BPdxCvaxBispKQa@vger.kernel.org
X-Gm-Message-State: AB4q+uFg2nGjxaTRJVoMCr2NKBLH0E4FebCh36ICNUDPMq3Za5ApfX40
	x21c+8vYt6YWgRJ4XmTzR+MOms1uiXVHCbKu9WLVCmKfMxHqvjsJdZP+
X-Gm-Gg: AZFdTZe/BWkMm+bGs3nDKkwgNjyiibTgzeH+E7BrV3tnFixeHveHOXa7LZSSy2cIH+7
	4Gna6N5yU6gNPdezsZfQrc4zJBIscFm4Uag9iQ+Q4T5aFpLck6SCDQgZG+y9M+n9R4VFff/fXK4
	H5/xvKIhww4L/pKcmyExpD3jlpYvYAe0Em55drF3ZrR5kd6V6OeVKN3q/GgOyJY6XNZgcFBIcj+
	WpT3mJxv0MWfZQbi5krgiCSeN7QYwuT/3R6yB2ovyrp1dsSrwbgZydbovj4x1OKOYizLIm7i/kI
	JwSkNcghEX89uUFX0/KWHry//ZF5tJa2/Ge8f1t9E6qL4QprfIkQw5HgwHxc92Bn+0r/hu8npSR
	iWjIimYyjL4TZP+KEKm4+JTSQFyc3KdOWjVTofeM65dbgLDAcjbWv/y8V/pSKft+Z3qTFnAs4VY
	hP/HEAxQBG9OUnk5uUEBZfzLO0xeztKLk8xDk0OVKymHaGc+WjJkL5poKn72obYi6zZqR0S8JJ/
	6im0hQnD8JbbgUZb5KZf6rVhFsTPzhwNDZEmMJwnd5LmhdKznAC4QTERWLBFhrQ1yJd/eC67dhV
	I0kjWoawOaIQreYWmKR0Bf63wJhnvtC9CB9O+uBEMDG69bOsfHu0H5gK/49nkW+F3dWL6vLFP6N
	R0J0nnPPhgnmO/BDUDbDIPX4hyLNav4XpAkEyF1OOMFqAwRdvEAdHCzieQQE/a29aHSyBB0hauB
	r+dM6cslCv4l8ilvXjhCZ3KT+cfNEPXqmGMAU8VM4/zs39aq20VEd0YsEZRjD09X/T1fofUfXyN
	E8=
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr274138966d6.12.1798304331012;
        Sat, 26 Dec 2026 08:58:51 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:50 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] pinctrl: samsung: Add zumapro SoC support
Date: Sat, 26 Dec 2026 11:58:36 -0500
Message-ID: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

This series adds pin controller support for zumapro, the Google Tensor G4
SoC of the Pixel 9 phones, and compatibles for zuma, the Google Tensor G3
of the Pixel 8, which has the same pin banks. It was tested on a Pixel 9
Pro XL, including system sleep, and on a Pixel 8 without system sleep.

Trijal Saha (5):
  dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl
    compatibles
  dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
  pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Add zumapro SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 +++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 197 ++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  38 +++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |  12 ++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  43 ++++
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  13 +-
 7 files changed, 340 insertions(+), 33 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

