Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813975;
	b=Kb+jo+Zn4GcGT+JqGWn/vWVKW1neqh3RAVt+PzAy+I3RSrqDu7hy0kxqa5Pea5RRvMRa
	 Yj1tFxsVXN0Ck0VSTaiHPLgMwS66fnhBhGHLBY2OjVdfHx+KtowcilkEbl46j6k02Lnn5
	 dzI//ySb520dnLcM4jiCbhyjaUhSeJI90dleGbbv3RLscCZJeZpz0tenZkejHblcwtO/9
	 o0QQGKXdDn4BZgJ3KMrh68mUYUy3KvawvdwNpABebATXApSOWTh0hMVvuLXna7V33qi6D
	 wqB4c51AzfCdX7T2DeFCDrXE4gsinC8f+v5M2AHm5pDeanK0YaYIuuWrWCYPL/1GnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
	b=ztcOrC6mmb/7VY3jmAD4Zh3htmfn/5qvBd5JO4Aki1KFgwJMyucsi0VwG9eFaPnQc1Rw
	 0l356GmfU2R2blwlRXzIJ/dSqDLXv2udM45WmYDBrHfxPAF7ElLZjVSRi2pzR9GZOPf8D
	 S8Ve0spMpFWIjBw86EYNVrkkJojJSuownrNyf2eqMj/9YNBm+09PKcCGePwe+J2VOIoNn
	 AgnV3bUZMIwYP09Q3LS+P38356r2lWSzTrxwOHCOmSQntPNM6tOe3oJOGVApLmf1TepVQ
	 qgHLmFouSJIg7LagtVPIQaiB7Ga/gNwMJTLi4KHc6QqhMWA+uQqDBgu0HM9Nz3gmnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0O94nhV;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2362606A32F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2362606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0O94nhV
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1421257b3a.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813974; x=1798418774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
        b=b0O94nhVWmBuLVWcSvYjOmVOHaZKgxdqie6rrU6mERLOJZuSVzvHQ5iookoHqXQXWz
         6umKaTEUdZD/MDuvvJJWhrCnJXLnE2lPGtfzjcVhVW3H+OVZLQE+W7Q5UCs7sPIxSNR9
         IyKsCstMYhM2HckirB1jFnbOQZM/ypazXlGn1DYUH48udnGMUWjp5C2EhePCYVawXDbT
         PQtiBfvqDcTV9U4KJFr2zRxQ7fID/nxt2Q8TEejSsZbszz1utlM7vRH7jrkUrN52ifag
         xdZ5Z7a3sYWZlLKq7LwdI6FirPACiZWJ508UVVkuky2MMK9BRGqxZLyrDkDSTnZHgf73
         UKhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813974; x=1798418774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFf42BVAdsYSC8be0j+FgxNDqx45z9AJ6f35uIWhZI8=;
        b=FauTjwqpGPKPdWQDu/N4/9GkZg0x4CLpStOvNOp7nj3DKR1VH9JfPoKzgvNRAVd2O1
         JvK/dW1i+FvCcGFqK87qRrzy3vxwzYKh9nzAOMzNJKcHeQfNxq96X9gt01r/FIuvY0h7
         0cJm0inzzIOfvQ9ShZGcBjz20nKywje9QHRCSgdbVZ3Q8g7h8dIiAK1EiWDq49fewjLd
         kqmf5u/R0lgInrAJ5CJkaJLOFCw8zsaQzw4zO+unoWLZzhXHtiIzeVIBiBCAG0Hvubjs
         gR68QlriX0/HqaPH5/dkWwIjRtOq/ps3b/3SW7jZeOtsVWva5qM/2ecVngUdWaRK/2+H
         y2uQ==
X-Forwarded-Encrypted: i=1; AL+hErE7odVJB9E0C39ciDDVEQ/I1kL4LP7HkoqVmQd+kYi/mRJicVvSuYrPBrXhrilkrUovuEg/uwL9Dhvm@vger.kernel.org
X-Gm-Message-State: AB4q+uH1NdbH9HSUV+w3UQLpQ8bUZaikD27MctAK2joWFSX5oX7N9/7l
	JYME1vN7MV/EylY/QhHMVpKHfnxfcxru6TYG3NeMDSbT9uBfrXay9Pfx
X-Gm-Gg: AZFdTZcwqkFXhRKnr8ZFQVX7Wx7Pd1SgrEsp7aIwEicGdEyUACAJKFJ1/GJOFOZMv6s
	hYEQZj9WvlPMi9tXY1a7U3448kFiKECyT/aBor/IR8XbOmdLig5JgCvTuoYLuR4FfI5m/yHY4Ye
	/ko06+F1+yncVChkzp2sHvqoBi0OyZf/qVQp/YKgsjbc795fWnYwySQg/uRDFgQ+vu6Hrygc9js
	wOFbWzAazKDPBaJkcqH/FbDy3IVcRXpx26mP7W1EZoWeT0E2MzDDcB0npQLuw4b1r4VfjyDhAxR
	b7fr4Tm6BbtKcVgTBHVNcTV7X1Gq+nxNnZlP4g6uHfIU4vzoRVp9VwZ2jeoFs5oTyuQxI5mUlse
	xTDAT7ey33lN+ZpARM7XUo4iopQ7Zq3loxCEVg2V1KixxXeLi4xL7pxMhzL6qjQjJZ4XDDxSVFW
	YOX9oHISOFI6I1Gu3MOOQLcYeaM7hwOEd1R5oPVxMzMcoY+9iHSGOC68VYl+l5QWrTdKplXOD8a
	TYbw9CQ8PrFs8tFi2UbN8q6aM7MC7wvXeiJimxPgbdd3cAAxQsDiCWnQV2YpPu0IYSkDnPW0BeH
	AIudB/+6eM4d3kxfAxG5Pql32gcYjnYNTeMAnhujBGpvTi96aYyZsJ8BijYc7q3F
X-Received: by 2002:a05:6a00:138b:b0:8e1:4e60:edb3 with SMTP id d2e1a72fcca58-8f2460f875cmr3729013b3a.47.1797813974082;
        Sun, 20 Dec 2026 16:46:14 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:13 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: arm: sunxi: Add WalnutPi 2B board
Date: Mon, 21 Dec 2026 08:45:32 +0800
Message-ID: <4cf8c81c4eaf17a4b0ac9b71d485ee3b6be91e65.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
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

Document the compatible for the WalnutPi 2B board, which is based on
the Allwinner T527 SoC.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 28437c47ac..31bf943596 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -958,6 +958,11 @@ properties:
           - const: utoo,p66
           - const: allwinner,sun5i-a13
 
+      - description: WalnutPi 2B
+        items:
+          - const: walnutpi,walnutpi-2b
+          - const: allwinner,sun55i-t527
+
       - description: Wexler TAB7200
         items:
           - const: wexler,tab7200
-- 
2.56.1

