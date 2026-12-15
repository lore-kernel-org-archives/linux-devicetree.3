Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337793;
	b=nTttuPI9gKIw8819P1H2OI3yf4sDs/fxC11+wF2I2L8PXclRd+Dtw8MQxI7A0jPD1Kej
	 Ck6aRvcVF+e3n5I7KJTQtUoFkWpwyEQsNnK8edNGxiKE6WNe2PEIelZGqnfueUX9hhEU8
	 YrHY3eH58A8FlXl8Y3kK8D8QZvMxvQIaDbOIlQWfhHl4gvCWqvpePishw/QUfvZgcjSmq
	 lf/sIkAgnVsC45MW0MIZWuQ/Vh087iBjHpm+a1D6T2BCopQI7+IfIAvnVMOAI7MjPAiVy
	 ocTTz8bDMmkFodOPudNVjg29h2PNr9ltyI1dw0Zf+OrO12k/ovsrX6jGemSiEs9fBMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mwnKEWcpb94eYKHj83eHeHJPrRd11zhmreNyq/oQMuk=;
	b=3dZOg9a0AIpkZatNMqiBzS/hyigoVs/M2TxXXffh3ihJTVbuZojzZAzgxC0lVujQnDvN
	 QkaWl34QMIabg/c0439gW3o5uq1FZNcj3H9+k+vNv6qVRmwbYI6OIFP63uEbyxENDQhXs
	 W4XWeAeSMpCCzWzhttLyAbWt1IZKqtpzIwaayDspQOHjzWTLAtRmLQAmPemqsfThv1YPC
	 Tbrtr3q1aRyWcMfwJTSYFDtMDgVU0NHap/btqMU+9PtrLlcr7mOBA2IL7FrTgMOM9TCad
	 6AYrXwTnbcORxVO+O1ydlZ5uJLbhuIJ0WP1SSBWzPt4RcYHXvltgcY9Bff09hgD317g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z9r5BdUF;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B74606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z9r5BdUF
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a32576da88so469281f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797337791; x=1797942591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mwnKEWcpb94eYKHj83eHeHJPrRd11zhmreNyq/oQMuk=;
        b=Z9r5BdUFX5UpBJdQ4+UQEOBgpxyPke68IKJgQHV20VapY+r/1GaINU4DoKtE68sYS1
         WRHonDqLJwMaUYo9VYkemzWdUUrbK72EVwik4yGcpJ12o09M8m/OUuQLQCtpD+CLwkgN
         CpDYm89cVUUYmZ0haOEfzfoklrIFzkWQyg2z1EKz5fWS8kjRAUIZV/bupxm2i8HpyY8h
         o2NxI4g/Z5mnbD73FrWTxWn4/lyESjLDpjOPmWGo1gl0bX2JVvwifJ2VLZgDQ26rxkEh
         TFc6zMvDBk8GEc03KtgwtVWmvcBKeF3oXUPu9HLfE3ZmpU8uuYHcH4apQGhF3ooCDUvN
         831A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337791; x=1797942591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwnKEWcpb94eYKHj83eHeHJPrRd11zhmreNyq/oQMuk=;
        b=jp4PJDNNj4+scKedLihQgapPBq4LHaaK9LATGWuR46qSliL/TfMoS0gJECGrkv4uaK
         hM81pZ0xUUle42ulewny0iz2fYpEvVdPBM60ee0YMyKBGcSSrJ54a8Bo3R+7G/fjzCNO
         psHCzfTJuRHHy05/8rPQhdVVh26+MW2SFpLNKklhzNrXc+LNJmLtzvG+ialOKrYLoN0C
         AjW0dYf8q3O12GjYlsdZdqf+cKIkiOhgD4XOgnPPR4Lpk5zI04B6QiK9siNn0GMz7Z+/
         uGrC5Gtq4F7AtuauRtr2T1EWHiUOnaA9tQxjw5xOCP07PllZ5WgpcwnLVgJYvcR9MpRV
         4OSQ==
X-Forwarded-Encrypted: i=1; AL+hErEVmDLdqgDpW7Ykx2oAaPP+TL/Q+BjsWkgnSzyBOXKzIvBkMfDE3vlwq8Dvpx6LG/ZEpzvu1VZOrCDz@vger.kernel.org
X-Gm-Message-State: AB4q+uFQe0qspRu7Sb9DnMAIuftYM2XWNiZoxqClqcu6XTtQQzNCyfbO
	exQpe3HrtTXqTQ+GWam9yPpQ2+vJemHCFs+lYTzYN1Yle5fvvIzN/III2bYn94m+g7w=
X-Gm-Gg: AZFdTZfzORoFdRIGjeyCwUuCK9IgieimAHd3NQeRFnmvJixp++DZyGWFss1hFKJKkKT
	i3RKx98fUWtTkMTy1fpZ8pcv5hiaQ2fF8XSvQ1dYyc49jLkymRHnXbbzdmjp+wGWkzEeGpZNCF+
	EE2O8VoKw1+TQIxy5d1C08cjYdMn/1rVVylocEVQOFhobcW2vrm1cdvTtazCIopskn2rCbyn1h9
	GL35L7ZhxqI/H9QWlaMiCaaKvzHsSEJj9tG5u2Io5nO4Y43xcZJ2iOiVbMqJ+ivPUkn7Tu2Mx9t
	VzsKCz6yx8cSwHNgTuYTmlMyy/CBa9uY3+KCuSOHPtLBm+6GIrYHtgipaajKcUTbX2Wg+8Q2s+L
	Iar2jD2VYUrVJrwvUthqqqRthtDYRXPYFfvr9HU9fmZo0abKKD13gsJ8jHssOZYlZcnq0Il4txM
	BI1agw3CqQ4Ibs9oBRmsPvq6q8uRP1VOPl3LXjvOn60H+E+Abtja7OlE6xg7lpHuRE3MFONQJzn
	4DBan3WT9Y9EFxvMMT56JAfBis68xHZleJiPSju8DQNsHYIM3xoi1xfosudLOYAopqWQQqoEyDn
	zhnS8WN1i5NOL8Z7CT1gzB/yMCe9n/eoVdVJa+9vPli08ohgH6fBwt7EQG9PitOi5agCp86FMBD
	9u4D9nazDQXJdTeXWzzvfWzj+1uAo66c=
X-Received: by 2002:a5d:5c05:0:b0:4e7:365e:2819 with SMTP id ffacd0b85a97d-4e7365e28ffmr11007531f8f.26.1797337790484;
        Tue, 15 Dec 2026 04:29:50 -0800 (PST)
Received: from localhost.localdomain ([139.47.122.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e97176e7b5sm2344923f8f.20.2026.12.15.04.29.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:29:50 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/2] iio: magnetometer: mag3110: Mount matrix
Date: Tue, 15 Dec 2026 13:29:46 +0100
Message-ID: <20261215122948.81882-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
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

Boards may mount the MAG3110 rotated with respect to the device it is
in. Patch 1 allows the mount-matrix property in its binding, which is
also used by PebbleOS, where the need came from. Patch 2 reads the
matrix in the driver and exposes it to user space.

I have no board running Linux with this sensor, so patch 2 is only
compile tested (W=1); feel free to take only patch 1 if you prefer.

Gerard Marull-Paretas (2):
  dt-bindings: iio: magnetometer: fsl,mag3110: Add mount-matrix
  iio: magnetometer: mag3110: Add mount matrix support

 .../iio/magnetometer/fsl,mag3110.yaml         |  3 +++
 drivers/iio/magnetometer/mag3110.c            | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)

-- 
2.45.2

