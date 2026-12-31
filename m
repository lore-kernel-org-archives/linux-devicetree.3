Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683213;
	b=UFbt6a5lZC/nMaeeDEb3gvANk1SEC8Wk8/swPHDnEuG7TeCjvJcahlv1yEUpuMBqs1pY
	 wLUXTEtihZopB+06Mt1s/pR+DNylNdr1DzrRPpW1g6wcwxYl8AXimJmLuPn07mgsDihCL
	 ZHkJPPWO4uxgXpKW9E0bi2ac6jZRlpPI3BARhTw8y0f87yfHqPXBBfAMu6svZ4bU02KuA
	 9ntn3Rem9dsShw+97g+wbD+dNsCnPdk0aQBZwKwvT9zXd8Vk/zt42czOPOUfK+7hg0VVl
	 btrWKiEsMgOU6n/JapykngQB1xsa04kVFdLFRNrUf3+sHLoJJoY2UcLMOFtiuZ1Wu8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+1QbYs4kXJvMe94CJ7fFzNZb7rECWVNzD8oIWbLR8b0=;
	b=IZ4TZ3KBs/f8U1J6/QD7CHOm2RQuYfTUyWYfSKEivwEwbzZFM4filiWXi5BHfNF0CHhm
	 L4ta5ihXWalo/TNlKhMMzZG6ymXvzbFItGKK8JLJ3g2RWUgS0Bapppe7O4+k0nRRKj8VV
	 swuAQDCirWLatFUKZYqMNXWeVmg52okArYlEWJ7qu4STCmhnc+0P/N26HnYUiderMxYwl
	 IzpIpyz5drqrcFNiuXxejY+47xjISlaUDqmgPQAvPf2u5982FSS6FqDAhy19kubOZrfns
	 9gsFxDiYQ6D9XB7/3CPVd9J9zr8ms+/JZ5RZ6a3hGV3QOIWmy6ZWQJylUg57JE52B5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qrBtfD/S";
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BEB606A697
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BEB606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrBtfD/S
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c9138f7edso966246885a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 18:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683210; x=1799288010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+1QbYs4kXJvMe94CJ7fFzNZb7rECWVNzD8oIWbLR8b0=;
        b=qrBtfD/SPCLUB+ipsLdgV2YvU2mjAVjbHRu3Wp4MpK4dsbk27DBNCYIqYp7Zzl/0Zq
         b+KxMjBtJJxppn+uzVDnWZpIn48813te0DD8Qrhuumk4gnRwMr8C79IOqKA8LHo2j3Ai
         f7WuDECkJI94SAKT0pAvShN1EXYDutyZB8h5DPRZaxZq4BjRrBwXHWnFeqzbAcgLXjoe
         2GoW+9QU8ueanpYa1apIRxN5oPy1JermsP1vpbMX3Y5upZ1aHuc9s+myAGzg8wHzKuhF
         QsKR+CKztfvsqqmibXcP5h+ueSoosEFOFR6nAK2iu6wCX7JIDzfe3/vwtT8dxo4X3iIp
         dzxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683210; x=1799288010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1QbYs4kXJvMe94CJ7fFzNZb7rECWVNzD8oIWbLR8b0=;
        b=O/uQRYoSk7Jbs37f/be4Bx2ikA23CkrpO05wvBvjOsqqYjPKfhojTPpE8eeuEmw4hv
         bJVIaNCyNHhcJKaRNrr2mYGfnZbmv+leuv1olBJBPfz8dQxglXL/TaMGDGlw0Oyt5B9U
         8pU3zb5b3wYwtkFt9AfKm25wEDK+mkiEaV87gBOPvYeKV/RQYYyF+Rwn2rqqxtJv3eHg
         9qj3mOlAhDz8sFUlq34zKsYKsas6YNADSZtz+7gON/mLeayWpcDJQ1qfwB2s1in7hgwD
         aikLqxOb654reCAXV0GKpGfROcJLYgKmrard7HoY5iH3h+KeyjwzjBMjfoVYCUd2xT2m
         MdKw==
X-Forwarded-Encrypted: i=1; AL+hErH0qa5Vx+psFVPCoMuGZXB6G59Aw0jOQDZuJTkBL9Nl3UWIc87O9/rrWFaLel8hg+iqqv5SRXoD4IW3@vger.kernel.org
X-Gm-Message-State: AB4q+uHMm3UJYR62IKpWzHOAR9IZ2lS4o0gLcfcTYMQVoVRQMFl8rWOr
	9iHHaWW+D96V2Y8vQKSY0dXUzWMkkQqo3MKiDXQWxrDMp1DP7wUFwiVhFK2DC7Dy8uE=
X-Gm-Gg: AZFdTZd2rpZAeHBIB/yqmLP/JRIdijs/52qBbIZVi0UqhPb848yZqa0nDnT+uU36+WT
	5DeYXu3KUaVV2s5lZqHFj1ReY2+SvMTW14yigUvcDGfutzVavxz6meIkDOyAfG+uUFSeNopfDf2
	lI4O13zFXWl+7LL0mN7XGCQK9Y9+wtZeikLpWmiekEEicZ51DVx7dNAar07tmbeFxk5Ro6ycNvV
	iXLym7/JLwVdkre8SC26AE5KF+BG7YASz/wO9QDiHh+U5j+nA+udqxvsrKfwsbhO6XLrZSCMQhO
	gra4NNrQiLngtmNlhbWM/ZA2frilTWbqHn+oEx42XRjj5Bz6P9XfTqg0Q3Hti9I4i9ebttnUuBX
	tjBOStO9H8sni1FBdCQ+BiYbVn39akqWLo2Nil1LdKxIpOSvYRBIDhuYeA2aFUgr4kPt7Pw+T21
	XAhQaSEQYI/3FjHbvK56IT2efHM82exbgQ4H4n1Kf3+7z2M45DaRlDKZXqkiW/ir9La4RAZZl+2
	73teRU5BCwcxpn3WrxLnjfpmXMbLJP1AX8MMcq6jGynKkNaH+on4xzIu5lW16rcGd5Qvawr/4sX
	fEfneNYccTPJIp1vHSlbmJR/nXFBEserrDrqIM7xvg5FU/51ySit2G23jGmR/UwLH8iGbKAQ++J
	lTuA9DROr+WQUsSnjzyKa1m+LkfojCDrQ3hLLg0BTuqIukig5yrHITndVdnkZ8eE7xKWbH3So2l
	GfgLv7ow==
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr5074279485a.14.1798683209685;
        Wed, 30 Dec 2026 18:13:29 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2681632085a.20.2026.12.30.18.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:13:29 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: sboyd@kernel.org,
	abelvesa@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	luka.gejak@linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/3] spmi: Add a GPIO bus controller
Date: Wed, 30 Dec 2026 21:13:22 -0500
Message-ID: <20261231021325.365078-1-trijalsaha2012@gmail.com>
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

This series adds an SPMI controller that drives its two lines through
GPIOs. The Google Pixel 8 and Pixel 9 use such a bus for the clock
buffer of the cellular modem, and the power sequencing driver of the
modem will use it.

Testing: Pixel 8 and Pixel 9 Pro XL, with the clock buffer of the modem.

Trijal Saha (3):
  dt-bindings: spmi: Describe an SPMI bus on GPIOs
  spmi: Add a GPIO bus controller
  MAINTAINERS: Add an entry for the SPMI GPIO bus driver

 .../devicetree/bindings/spmi/spmi-gpio.yaml   |  76 ++++
 MAINTAINERS                                   |   8 +
 drivers/spmi/Kconfig                          |  16 +
 drivers/spmi/Makefile                         |   1 +
 drivers/spmi/spmi-gpio.c                      | 368 ++++++++++++++++++
 5 files changed, 469 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
 create mode 100644 drivers/spmi/spmi-gpio.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0

