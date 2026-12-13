Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157560;
	b=niKWWzuHqlJ+V5jA8HkhdKvbb1myis4F2ERf4PYuJko+pNpQUqLbMUpuwl1oKYrEIWgx
	 8V9xOdlb426Pw0tmpJCjD/qR1OycuVv+vb9F4635EVUcRv0K9vNDhtQgaVQF+rsbgG+HE
	 kWt+FHxSMhoBO/lrGWE+QWe6+BwLp8R15DpYWKDwuksNSyPLv+DK6Yn0LxVLPzTCxUvUZ
	 GMeinffknvqjSqbqOb4zV8W+ETTdDjdOby2SliC/7QBThB7wFk4KV26SfVpHu+tiyPIab
	 dT+N0Jf54VRBUeKQ4IYNwi7My+gbTxIujPS/9xtwqk0gru13IuPWMuJuJaoap1hrClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
	b=w9tLzwyS5+p6MHrLGkl9lvQK2ZtAghNdrg5nbckWgrw0gSb4vJFvA6YJtxoBEEQCCIqY
	 /TcuAHk0hrSsdNfsTexL/dEcEuReiQI+4s5+Vfu5Gvgujq1qNF9ymF0OJ7bKoTaE70tLG
	 vzpkCNxp/WP7sKCFpz8MkYl9MM+68GKLWXZcSVulPo73Ky+3QbncM0HqyNX5K/IQ4o7kY
	 duVMCJqmztfX53+ddWMGXZPiCVqCT9K5YJe2KHt4env+TA4HJ5CQt8QiDPX5rCk7mTDen
	 DLQ33KeTo3ool35RyQ6GyAMfy4mDbdzwjQ2B5J8kLVSz5q0s5PFSd2hTI0i0alTHHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tfzwcPsY;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB22E606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB22E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tfzwcPsY
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55ca0025c1so439651566b.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157558; x=1797762358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
        b=tfzwcPsY4uJoT8WCRUoQgkKh9aYdoHcOhHXKrB4oRC/UbdEvH8pxU//AJhssTqo6Je
         iFLNI9G9RdIvrmsy3fgEtaJ3LTYtkCJq3+aRsj1niHn1650emanUN6gB5qI9S0akb496
         yoL3BXWsOQwgOV2qrKz5N1iitChRHRW/l8uH6zQ52cqFv7dIJlVNdUnzqKdY5hVHc59R
         qDqR7By4Ohjz8dlGJiu33MQBzORZpqscfgIj3ucFjZ0Njkcu+38hiUBFvPW/gh1eugIo
         1MhPDLAoMGbypisgBfBXpkzTUovRZVWknvGAspU1PVCEDaWRUpisZtY5qCRCkjlYnGs/
         gv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157558; x=1797762358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
        b=psEkB9xSVyEdAZOHiSYr+2wRaVcSjDWzNatfwdsoAyOeH5Qdqmu/hRc5teGwbwRfYM
         9KLWwXso25Upz0HWu3u3ekldBOZBrjJ93jVuF23AuRsquWxnu3OLJTuvnS7UzNe6X9nN
         PrVHNTjJ5kTjz+Ar1pDTtV2SRDdoRiSmo/69sux/8LgJjacAm7tUM1AdDeG/glkvq8M5
         LwKbbwwwDqCckWdQWgK8AbVVhTER0f1gmfBKaV11v7vhajpp1eIhgnM2c1u3jru8k/9B
         ZvOIjNA+e75pS4KtsPSzNxhEXUnG4qXAolOYnVa9aLHZYmbD+ek3pUh/z1gRTh6jLFQy
         YKNw==
X-Forwarded-Encrypted: i=1; AL+hErELXAL1hYIs5NoWG7iGPVJyAaOCvDihhAik+vuAuNiTU1d6gCJKon1mL096e1adwXsV+sjU93KL1iri@vger.kernel.org
X-Gm-Message-State: AB4q+uFdqwsdRRwufwdYv9USO+KY2pCciYQhGQphYptliU88PDs7Dsz6
	91U5naRzN2TS4rMX7/2/7qHzmBRzjpzagq/ATAVU3Xft9RQhOQC6QP/BF0TCWRAm6bY=
X-Gm-Gg: AZFdTZf1D6RzAIi/mCQ/ZCI+dhcVxiW/vjk86g+6NbIZaP+V93RRYOb/HVnfZ5mXP9d
	mXQgpmHwuwhfzV+m3hW+XNS0Iz4yJ2FYHzcMJR9r4ymmL32SjbcuSXVUgwjPwwHcNIw4BzBCJ9P
	pGYjHaZd+oiCoLBbD7i3FpiINuWYRgDxGjBtqYrA8fUYMRDct79VvVw6nfe1ly2ruTW6C5V7EKE
	6lmGLdCdBQaNE3l0sT+f/Xle3wEkLuXg2NCNFT8dPx6ljjNpO1Mm+mX5rOz+QGrTw87x0/8TrUs
	itymZC/s8imeD8XNH5xaRAKCo6kIEcUR9rnNoAk70gDSbluHpOmYhUQnc/DjZErKdHZ3NKtV/aI
	+hAjwF2ylNXh2+rvJrtFlKDnKSLKhiS5uGMc+UgFix8cqQFRXULQ0EMxlon6hv1y/H1SFNo85oo
	cGD4oYrFcio60pzRy4FWi8Uzo0V6Wlnxc+ZpdKACD/Ko6l7oZJddZA+Go35MLF4tiBLS2Pvgxqh
	359NpsjKWxcvBXo/+OF3m/OPOJN56H7Elpws2lpJRBbxJUYPDXIySfhvRBAOPF51KWdt5keF/rD
	Y6XzHyhJi38t2I893eVh5cxo
X-Received: by 2002:a17:906:730f:b0:c55:78a0:cf5 with SMTP id a640c23a62f3a-c55f39aef10mr195321666b.36.1797157557909;
        Sun, 13 Dec 2026 02:25:57 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:25:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH 0/2] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Sun, 13 Dec 2026 13:25:47 +0300
Message-ID: <20261213102549.870390-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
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

On the Huawei MateBook E Go 2022 LTE, both DSI hosts bound but the
panel displayed noise. Selecting the v4.0 PHY configuration restored
readable 1600x2560 scanout at 60 Hz. A probe-time PLL warning remained.

The generic PHY binding already covers this configuration, but the
SC8180X MDSS binding restricts both PHYs to the v4.1 compatible.
Patch 1 updates that binding and its example while keeping the old
value as deprecated. Patch 2 switches both PHY nodes to v4.0 without
enabling them. Can both patches go through the Qualcomm tree after
DT and display review?

The visual comparison used local overlays on Ubuntu mainline v7.4-rc3.
A separate RAM boot on linux-qclaptops b46f2b89ca3d used patch 2
unchanged, with both board PHY overrides removed. The live DT showed
the v4.0 compatible on both PHYs. DRM reported DSI-1 connected and
enabled with an active 1600x2560 mode at 60 Hz. This second run had
no independent visual check.

Host checks covered the binding and the Primus and Flex 5G DTBs.
Neither board enables these DSI paths.

An OpenAI coding assistant compared the sources and hardware records,
prepared these changes and messages, and ran the host checks and
the automated RAM boot.

base-commit: 90a44fb36062b767370792952417b1bf5ba729dd
