Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697304;
	b=M182zmkJ/lcQJFt5RoE4ye9Xd4ot6VnEUzdtlYHf2jusL+HMwzivVipc8+HJ53Ych74N
	 qSgIpKQQLSFxbT/dqelTP8hdwBgCoM+jkLll9xsyeJXpH6Y474zOjB4edmAoHF7D02HLf
	 /p2hKnH/pJRL6v8QB7jqmMtxpYniajcv+czD1tdmy+E1rLO68WMSk2ElgOlODs3z86ORR
	 7k2YISinQa7l9s423VE894VlKM1welmanUkYMCiySbjvMcW9Dp3y3vPjAB4nR9t5TsnLP
	 ZuBV64Qdg9NLxd9Cbr7s5+gstMFVXjSAxYb4tp/8RoZQYA6t6zsU3DkfysjGhV5OWqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
	b=lqUFTScXT1IywD6GPWLVX0njHPkcO+nGkmqhQqaNUqPX9V2D3KZtFpgTk5/Q04ODmTJK
	 WDgFW1qu0bP5TsT1KdutsgspTlIDIzXnVaCTklEEJ9rXrIIMFpl4C0XZnkw3Ul/J8P8qD
	 Az63KWr/L44x2e6tJ9HgGrg4ls8y5q6b7WfEAptQbEll4tiYMNrtKAo5Ai9S7nYBfXur+
	 syda1GLxo9b0FnjjOuxjxNLiuf8dSTSyWd9Vj8GcCCTmQXEG7mCizc+/lZdSH7oOak6HN
	 53zdGuEJUh9+HiONX+rXu0z3xAPRrJpRc+yYev+PBTrjE+WuaUz0pyJwlJmb2RG2adQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D97606A33B
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D97606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949dcf80821so301811085a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 08:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697303; x=1798302103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=J4YhzvfMuFgrjjRlP1KsNHb+fyF98BVef2gh8vJob71Rxg9N0b4GNVP8rPpZr9eqiv
         n7MictlTZdhGjCaY8+NbqT9GTx5TQN/IZf67iMwAMNQXliybO3MFzN90MjS1Vlx1MeK2
         Kq/fgyCItlOFXWl0/nffBuTyuiv0LL0CG1INM9WS/WfMibhWZIkby9ZAESXZtGKOlWEH
         IPjIaITonQy9ZmkZLfpjqi19pjIQDW43iYHEdLZCD9EXb/03Y/HfK1jcEm4YHOeO23v1
         r+GnbaBIOrXCub74Xtd65b/9iqjwcOTXQfy84pSagy/PWr6Zz59cnpDUXu5dUzhREkpJ
         qhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697303; x=1798302103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=m/ZXxlPLd73iuHVfSVU5ZSHrHulMxRyZTInyo3xMXwOh0057ShvZPOzrPC7LqA849j
         zvrrzLodICqPctHpDhwau4lRZN6B0g3AB/5flGTR8WSAOcrWuOf2HI7BsGMKOQgVa1FB
         QOxxJGLWJXMmif2nuUgTRZahoAqPpw6i3DJlzXh2NdWZE9VFmbKwLwvOigl4rInKRgC1
         Bffnjf8ffRTEpW5PkmHb42xKwod21B3yoy/bTVVptEwV7h8erJz2/XkhgI75n+LPv07F
         cycRgPu/WDAgu+TQN21Hiuy14llVgtx+ofiINAlH+0bZF+AjJCe+Cl0fbkoEQ8fb14CV
         k9Yw==
X-Forwarded-Encrypted: i=1; AL+hErHRy9sX0Y5Be25pn5S7VlbnW8t6TWBIEuVlfxeEyDQ97R+z4H6C5OJMZIuT6LtfFgf2zd+Hm5KLcAre@vger.kernel.org
X-Gm-Message-State: AB4q+uHqi6qB7PcfF/xt31XHBLIaX4C8aAhyrjShBoqyTyeAO70hgPw4
	sPsVFBLuM0fGhnImimKSP8Gpf9Yn+4WjFFntdxv6BpFoFfZQ3h4rHnrR
X-Gm-Gg: AZFdTZe+XlZRnLroS7411W4QrPWidWQxE+6keiGWcUUhd84BVRNPe9mFh1yH4n2RidU
	/fXpdlMGLPQv5jV0aiiKTd4Bge19w97FdcrVx5Sf5m00isz+PPc4w4pX7ShDKIsMqVfU6orCCSZ
	SXr3oQwXrATeBFjrHqW/8hnA+2quikWckxa6gofIDsCuMRB/hjwCAhy0TXaWvm4yDLOInpmM8AW
	XPczHhJMw3FCsO4CFAwdWOPEBHsvX1+Fv4B4NzGmXEx0OkU1NL0baEKXiTAy9jbRfR9hwvt2wfS
	A293fHGI8jOsviARx+kZOe+qkQ/uEXLaEb8V8bRghA4Mozqqum89jRnDj7+k2UZEcWV2KBz5bEY
	qT4cSxgv2EKCHQxxV7RcjnZ1OkZs9ELDJMy4IIa58WBmmt1SnQJa3P/3RWGCauGq1PPduasbQOQ
	WbtiymzdXGt/AdV0mQICCKX5LMdPrsRaksDpUWZitUaIsLQu7ncP0XXkUJiSPQCSFNXOoc/JRNe
	wgA7umi/40j/qWPvbvs0LM/s4ia4QVpvIldhjnVpSTW/Ibr85UOqGpxS78tWzZ1GwKELsxLs3YK
	Rwrl/ifcNyH/zZQq7mbL/XlT7On06wBY0iICLFqsmQMzMwaWgQ/bnilG48eogrRGNXYaDjcamni
	9
X-Received: by 2002:a05:620a:2309:10b0:93f:6c76:215 with SMTP id af79cd13be357-951de3721e4mr260774585a.50.1797697302618;
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] dt-bindings: regulator: move silergy,sy7636a from mfd
Date: Sat, 19 Dec 2026 16:21:00 +0000
Message-ID: <20261219162102.25791-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A is bound by its regulator driver now, like the TPS65185 and
FP9931, whose bindings are under regulator.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree.

 .../devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (96%)

diff --git a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
similarity index 96%
rename from Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
rename to Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 4f829fe75d41..06164d6191cd 100644
--- a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/mfd/silergy,sy7636a.yaml#
+$id: http://devicetree.org/schemas/regulator/silergy,sy7636a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: silergy sy7636a PMIC
-- 
2.53.1

