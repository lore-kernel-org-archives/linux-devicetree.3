Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114396;
	b=FuqOXhefTYkIrS4VbJ83ljUSFpCjfr8O7/38DtCyJcIMICRjmkE4pa1e0l9gxyGg0Y+S
	 0M1OW5JqCn5JLv6kvV0UfhC9fww0ObhFIJp1ZIGWczOuduyFD/O7D3opNYi9g2lTDUUll
	 pC4tAuoFp/uHHaws+p/vUhaHJSclwle1bheRZfY3pm2sI+Ps6FLvRwaz/pt2iLEMbgEGU
	 qLHlhUXnZkx4Nj7iDcN0b+BZW5iK6zZHv+N1k8ySuUnC6/0L56Y3qeFgWVPD6HTQXGrMd
	 uZvhVDGURbmJt13T5nmbwIJFntzbTP83HyoP4UUC+n6nEc8aH0ZysE1j1+JZV+defOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
	b=xsh0h6taugzEXdzNR9HI3b7Q1Vnj52VF2Bo7CxnVs8BzAKKmCqHWVz8ABB+8amRGQpvP
	 P0HDaNVsY8KuZq7MIkG8K6kqRx6oDOgB0G2VJe+v21bU++SU1WNotg/oj2CCLvrpg0Lna
	 4GP34rWWiYV4lKw/2PbuSUyAnCO63Ji/c0P6h4xdTMBTunbn4YDN12Mdvn3nSAWnyR9+5
	 UetNgsq8TAvRMm0uukEo83J1kFVzeEgOycwjgLuRC7dNBfT7WHOjc9bp2zhrSS6R1/S8A
	 eqHRErmXkt7G2HWS5Iyt+hrpLbjpdOM5xdf4DNXd6mXT+QPxIaBXqVu1wh076/VVyhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch+bEt9O;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF0760A262E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF0760A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch+bEt9O
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so7254601f8f.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114394; x=1796719194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
        b=ch+bEt9OJyZpAJfnVlDPV4l1KR9hOIekVOfPZXxNnUzLfZFxONzMVI3I7qCaXBy/6I
         qSyeLG5OHsgLHR/gp8da8YqaCyVqBSOz2cOD1pHUg6BcuuRbQXpGG4/i/jmuhBZb+8wO
         wWM23kVhPIq6kPDZzn/uapQ4YhpmHZFQ+vO7vO0QuKljQYF3b04PQOAsZuU/2BSyKU1I
         Tz9QdVHSjF2tnqr1YIns+tFbRCtJgLkWGKiRElShyLhFG4JSaxj89lIh8Wct5jXseBDK
         PjStZER2dwNnqwvT2NrgJxBRnudaiJl8PBo7dPCrnorqlRjihT+sHmrUkG0QbRPCWvTy
         CiUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114394; x=1796719194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
        b=2rsBUfsxUAiKytEFxeNBua6Y1/9VddHA6CzGJzynPsNjbgzySKZm7+W0UqzY/HhVDN
         Maw1IEE4GYSwMR75FSyuYwZT6MXlr3ZCH2feURy5cRyKZqZQiPj5ck4KNV02cbTSO7Iq
         rj0QY/Tty67C5wDlb/+lAf7ZtIS+3xf+8phmTGS2N/yhEb6fajnwU3HnQpNJ4Zy7/ZGA
         zu6lrUCrcTpVka3cwMX1nFNdCSS+prhK1TtUY0ODPqmXrUQ4Lag/BcQEyRxX9SSj4MW7
         TDfHmBe2/Wyjtyieny8Rw0MqwDsibsJMQ2plRIW3Dfjn8kadKLAcakif/CB3dpR5Em0u
         LOUw==
X-Forwarded-Encrypted: i=1; AL+hErGlOgkylkBWoRe/6/EV2goBlw/ENhVwr5oDngIWTljBn6kxSE99LKReWZPfWLGOnolmXYbV/ZXLbIOQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+cbE9Y1e7R7VcQ16fkmZKA+lcs6Ku5l4oaLB2V0b5P9pUnYzFd
	C9/yLmTusfwWQF1G+0r/wYFV54moa6cyoS2W4nEv1tSCtb+bicWfZn596FGV7GHh2WU=
X-Gm-Gg: AZFdTZdvKegcd0DXORHBKCCThBrHM9dq3ata7L0U4qWRhR24TJlHoguGaJduBf6gUVY
	6yhb35DYS8+tjgibK0afUX+dqHmvdnPaR8hn2a+XNEYXIiEpN5LyeKwSUOwBYGwAu0b+pnp/76N
	MlgQuxQZIxaepCompnnjekPy6EhU8Po5nrefY/D6gU/Tx/460JL6CfqY8k9CHs6X4/2cczJ2uYV
	X1I3Z+XyDPgOTVI3OrADTnTT2MDd8g+b3jEtodhFaTATUocor61zkE1ERmLU2ANCVqe2eknqdPz
	FP2OrMTGphLYHQxhgGJIkLsxTw+/4JMCWCpBJCiqbmvw4tfZdTVilnhmRVeEGiTp9opq6/hsLlZ
	dNsDCwvBHnM9/6FfFko1+V9PezrTQww4FyhhIfr0iXdFqzwvPi+DMi4H84l54dvP1VOmwVZC9HJ
	zxz6YK1tqTFylGTMotoVMJwJxvAQ5HFuslbpsSKwJ6rUVjtsgSQ39NgETM5/U8uGxcwD1WnUwd7
	tQapQWAAHtcPwSxKzLAwFJj/N8OEUnRCmwMg0rkBd8D1WnNZtVTuQS47VHijWvEH7bnSCApy0us
	iRtLWaNVxA38c8q3B4Ug8ZaRk6q4TzF+2TLWRKr4xNrFjdYv9WvQ/xpdgHoDB10tMn2lmeIB9Ce
	ACuSkJ/JOTfCnp93LHjUl1cOOnlgeOxrOBogOCfVNoOhaCJZOujzDTkJX/jvmuW8c16pvLhIVn/
	Rmq0j82wMDPIiiQaWhv/fhbnSPHNulOuLcnuUVdBxkuSK5toMprT/Az3+I/OL42evEyw==
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4abb2910b8fmr67380398f8f.36.1796114394359;
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm55756220f8f.19.2026.12.01.00.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 06/12] dt-bindings: vendor-prefixes: add XRadio
Date: Tue,  1 Dec 2026 09:39:42 +0100
Message-ID: <20261201083948.2283803-7-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Add the vendor prefix for XRadio Wi-Fi chips.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..8311091bdfaa 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1959,6 +1959,8 @@ patternProperties:
     description: Xilinx
   "^xnano,.*":
     description: Xnano
+  "^xradio,.*":
+    description: Guangzhou Xradio Technology Co., Ltd.
   "^xunlong,.*":
     description: Shenzhen Xunlong Software CO.,Limited
   "^xylon,.*":
-- 
2.56.0

