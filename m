Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843939;
	b=wSTzO+ES9WWzvKFJ7aTEFa4usVJRH7GcwZKdfjY3Yk78vnfipLvcMQM3pb6KExpcJoOz
	 3ha0M+/sQPgYB/XVIxC93qICaPa5nhsc7DCBo6wL+fuwvU7752hb0q1Q+6xtmlszv2RsU
	 XrCpbkpSgIvflDUhwKFbe/xGWaRJfl6WSypUnKsnOse/cerP4cN04m3L2VE0+zRaVA5HI
	 96DUxiYglymPNJAELHIsZzPpqoyQ1xGJrwXNpieT4D0V+KhDJQyqnHH9Efcj+S4XwNSSK
	 tW6FWL4iEv/fo/OTR6geE1/UYDV4UwlwPeNtvD5yw9Lmni9W/0d93wbJHPez7YNrSaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
	b=G4bCwovMtUUdc/dCqOAwdQ0wwjMK4SHZ8m2JvbixJIYztYZimf0vuut96lAkdBlUf/HB
	 8bn9+P7KKvAko/JWE787JmYUm3VPHN7WjeKDOq/X+fUm82xx+IwljbYGa84dy9pxCY3+V
	 mikhT9tEXcCr5BQDfc+/fa2b5CqoJh7TjiUIr/yAM4pgvugiFvUcuS7iMXrnjM1yU8Q8Q
	 5Hbaf2pI7regbDF6PiiTVY5b0T3vKvZSed2GI0Q5jUI+NyxuNmRu7K4wWidsJjg2pZgFC
	 OhX7JUH09+xjGYLWEhqYAq/SlzT39wy+wUjPVBrvYBV06FwxGI86BTIuKsD/AuCL+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTEK01Iy;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE7C606A68D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE7C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wTEK01Iy
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b049886bb1so7769601fa.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843937; x=1797448737; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
        b=wTEK01IySOtN2D1yd2fqAKzIevJpPgVbGA/oZtmKE9S6F/NNI9NoM3RjiXj/Lr8zMI
         Uj5mVapAHZSzVBG1/YIWDKW79ACzsOiaB0cJoDpYvr0zDjmhy1Za45y3or/VRkndisc8
         AnA/mvfOi0BS+iHrhPQsAcl2ZTPEIFe3c8IjOuVPtf3Iw50K3+t3d9n3PhnpZZsw90hR
         S+MnlZDMViCE9DVXDcVNa6Wwlz6vB6/3joamMjREZjjgLDf6mNtVFRS5JoavHNNOgstV
         NXBg6Y+T6Y/46EgLnpnDECjrqGNTh4DKu5EkKY8NH/MFlK0pM2JeQ189GesBU/rE4F1V
         vLEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843937; x=1797448737;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
        b=kJ7oRYBm3sU9qTpRqceEZYAHK/RTqvSA3t3nWCqIIOVxb5lLed0QG8UTp6kiY5tInL
         8Ysp23bzhQo0l1U+fNtUKO3Aha7AbmRk+/1Lj10Dd7EjIC4JKUDd07YMpXEOMGGNoIyE
         yJoq4+630cl3zpsDxSyFzFxjmD3FEQKtJscWNAip3Wlw7ye8xWtumhXE8X0wtEMZHV8B
         zF/iF0Qz7MnLi8/P7E57y7kxoKo0Ne6jGfHX5SbL0ZPf1GeC68SZVUMhuA0aCxQiiCY+
         6g81HmtP+p3TWry73AFJ2dC2fUYgbe1Vrv7YsGoFGm8svtKyjv4qWpyszbs7Qa6iLYsZ
         p1LA==
X-Forwarded-Encrypted: i=1; AL+hErFKzPqPDDdQTYWz8BIWfGiBeFHnIrlHj2l0gF9BSSQLWWeTWhHqXwxr9ztj5IUBSSnZzjr5XxvpHI1q@vger.kernel.org
X-Gm-Message-State: AB4q+uHDOO2386xfPqJWaLPxlKM/06JdRMXgYcSZvbGUhn/eP251HKvX
	X/oeYiaFlu7FER9dknrTjjUaJovRWpr6YnNzVv8TJpGGFsxVhwfns2W6
X-Gm-Gg: AZFdTZe9TjZivAebZmNqPg9hEwQWsTr6whQIBJXnkyw6W5rw0kxaCfTJADmut+KB9nS
	RDgOb9qUdSWhSLmLpb+gCyZDf6pC07YqsOxlB0+QfShaXEuj2o+zfHERV71w/XhDbM7uFOADJT3
	bLpNWXLXydIfZY9s9ESjnXpjm1WEn/43KG7bQUdB7m+rG7mTqpeVM08xN9aq5ezbnPgswJQqV8m
	hZjLKOnKQSMdMtRcTzmeK2ocJPAhuiMI1xhnmxBSB68s55e+uIvsw6wRARp1zEKSMxsEQlu+R/R
	EhT15Jv1zU8dhAkRPgpEBo5Hk5SEVqK1a1HvPbWAMyyme+9TSwoGcZWBTIaPrE5bG31NNPtfYJa
	X7YtmE9qGpqiD1M4YhYEzcHuf46oz8B+aX7YxVTp3ZCytcRr69TdA54bHtjdtpo5Ugi8Zk1Ka40
	WZ+F7bH++OuDkJudBYX+9BVSGW7IwwEo5+iKUSZu3tYzEww7IKsAvXXooV+jmy4RWT1Amrogkfg
	Q2gr6Va4M03IIHiG6tsNPOMpV2q72EHGgZyphC8Ws4e0ke44VZ6t93LZLj/PRjZuriLIAwU6VVc
	VWvfHRmb4KOUxkxZuhR2kcqMOFWmIdT96wguRDfM1Cw36WFHuFVmnlSY
X-Received: by 2002:a05:6512:6ca:b0:5bf:f5a3:9a1d with SMTP id 2adb3069b0e04-5c3b4a208b3mr942417e87.7.1796843937401;
        Wed, 09 Dec 2026 11:18:57 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583a0a5sm6765541fa.12.2026.12.09.11.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:57 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 0/3] hwrng: Add Cortina Systems CS7542 TRNG support
Message-ID: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The CS7542 A1 has an Elliptic random number generator that returns four
words per request. This series describes the block in DT and registers a
polling driver with the hwrng core.

Since v2 the driver acknowledges DONE only after observing it. If a
blocking read times out, the next caller can complete the outstanding
request. A read that already copied a block returns that byte count. The
binding is unchanged and carries Rob Herring's Reviewed-by.

A register model exercised blocking and nonblocking reads, a completion
arriving immediately after the final poll, and a partial read. The
driver compiled for ARM in the Linux and OpenWrt 6.18.66 environments.
The timing tests used a model of status and write-one-to-clear behavior.
Codex assisted with the review, fix and tests.

Based on Linux v7.4-rc4. The series applies independently of the CS75xx
platform and clock patches.

Previous revision: https://lore.kernel.org/all/20261124-b4-cs7542-trng-v2-0-0192937b44be@gmail.com/

---
Fil Dunsky (3):
      dt-bindings: rng: Add Cortina Systems CS7542 TRNG
      hwrng: Add Cortina Systems CS7542 TRNG driver
      MAINTAINERS: Add Cortina Systems CS7542 TRNG support

 .../bindings/rng/cortina,cs7542-trng.yaml          |  43 +++++
 MAINTAINERS                                        |   7 +
 drivers/char/hw_random/Kconfig                     |  11 ++
 drivers/char/hw_random/Makefile                    |   1 +
 drivers/char/hw_random/cs75xx-trng.c               | 188 +++++++++++++++++++++
 5 files changed, 250 insertions(+)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261123-b4-cs7542-trng-1a1b9f1cd392
