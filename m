Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865980;
	b=rr1ClXxfVfcKiYu+mxoYmNsee+n5A0ved3M6NGpo0GluCFNgRiuQiH5/Mamb2nMAhhzZ
	 vKLELuux0SWNIH0o36vbRnEfjgtygSgHL2oWY4O3P8k3cMZ8dHxtTitKNj/nM1kcHX27M
	 5lzqhSPgLZ1a4ROW7ZxNb6vd+5h4kQHmuBdMWovWjld0hNEPehoYFY6i6pLtiHx8OGz1T
	 fDDXn5juOrLHDLiai4dVCMdLLy7SbPvp83LiJMsjHVMHn9HQWKTDR2aUROt67q7g0uJ7C
	 2yfCjY7506++ecJFnFBlf1XDq5faC7V3BoPj2F8txmhvpyCyKS9PUowOqNRpJUAbHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
	b=E2Q+2Hk9T+xVhB5aMOaHfur3uxYEeRcmyGFO1wmRqd8tSGqJTzeVeNSgKiVmA+tpTrby
	 MyDwz+JBtydcLAzyCkOAJYW8gB1mPVj4TUxibW0fExtYcn3VEEGCIweZ8ELSBinEKR+hA
	 Lg2ipwdQpiQ8g/ZaVA817n6ei6GOm8rRoID1NFzxZ6BtCnbuVpkQpGRGRUxSVV5TaRIMd
	 8n4ffe8rct9ImTzRatI5NZMB9XRfevH7h3INiGSGowkoPxbX8tnpFVlUq82eDJfAFFLH5
	 lBU3gy5H2whBDDvwQ4skQ7FYPIYshaplbYvCASHOvYe3lIVc24U0RTySBrp6acg0s8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyaTOQqd;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4B6606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 15:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4B6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyaTOQqd
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso144978a91.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865979; x=1798470779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=fyaTOQqdgOxxYYEk4r+WbHw9M4i5JrO/xDKi2Dy0EIa1pzyPriueHw8WqfdG+mamhB
         wXsI16ipa75m/FY4LM3hntvmv5jztdZOagwmcrYfyx6lBZtX6ufbeGvScbt3mtLbtnsC
         mTB0Su5rEQ7muRtvZGINmXAkvyfwX0uvv6BEJVOFtpQKKopRqVSDHuyTyxCvwWp07TTq
         ut8nnIz/LPlATArQh5lIoEmBkn4lTR3teX+pLFdmpw+ia3CLZu+ohMCADp/SpdfQgGp2
         mx3v7NByX68j04qk95WBlnGTB0BJE6UTv6WEi1z0krlEAxFMVolFjV8DnD+/wlmO5bm+
         8Frw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865979; x=1798470779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=o1BCjTu1wcHbT7znZo6uac6mhqN/axwub3j/9vjPi+/JuS2zBb09Y5BIG98y9YIgM+
         1vnIrdzRhbjEXxTvqLpGSsD84akX746aTNKngcIHrRX0GAwNcJuPEXn/VaM7GrkBy9ed
         W53030jw6S2qYLplWkn3kVmnTR20fsplxuFi8borVKlsVZYkkU6gO0xI/PUiCCEHGuKw
         qYm7DuWjA6bmaqHZe+F4KA+RNqbW380X2LgUtqDi4xUKA0gGWnd5agGA0JcT2hU7/s1M
         Io5Mu9pyRShlAl25avGW8JeGXxYM9dO40zBbSsoc4qL48llrxwQsIutK5xUdFOtvC7Md
         jKiQ==
X-Gm-Message-State: AB4q+uFd7hxrpD+KzJ9CEjv1wFKwgdFHwhN+XFatJEJWffOQIz5/UjnZ
	2Qa5nYq78ko2e/4YhU5O5/l7st5E45PcGsNhD85ahaa8NYnipDE+ZPB8
X-Gm-Gg: AZFdTZfW0OwmGtP5o8XJULJ8kDNnVczfIrth9dsCP6q+q2XrO+TS9QRkPj54uAn1S98
	1Pvpj3KuMzvuEePAYQd9qmzZDND2ESIwzuyMs4sa6xkIUy9D+d1SFa+Pos/cwQBA7Y32ouLkRbi
	PU33KWtqW8cN1l2SquR4sF0MlKQdjrLYIfkQMsNTNj/JG+uuobabWP14aNwjlCj1h0/eCqOGTlj
	FuIyCdtIsyDwsGz7EX7GfhpgxpF3kGU+FWtYK7hg1tF4vhQDZofTCbLzUJIzCXhBfynSJqBENcd
	JX5NhS3o4gIK3LEOJ8z5A0BDqFSoB4h5voMvgKLXWtTKVg8RTjLvG4hZec1PDfUF0QWUU6dDGgY
	5LIW4vWzEDrmPaD0s9frji8kzqsNG8gOBqFU47DUzDvcU+50HUioxvEsBRDykTpCKRgi6jKFe0H
	HFJB6RIrSQhmT/K0vZXnWYCF2becLX9OLoVYyuus294J7WPIy1aC+3r/h7/TaFgklOsOZoS+6O3
	VqwaLYx13aZCMyYIpJl5BUpRDigcMzrKZU6Q14AP6biDsEDPBgYxROaKg4hCjaVXHJR3WexRes9
	xE59OCUF0HEBJzxUL4I07HUnwyo24fQgemBMgs0FyI6DOfodgGbAz+t+rjyTbzWHY2mNAQkHDLU
	wvhFgKSLI8Yy1dBacYW6ReHKKV32FOr46Vs+OR3HIc9FH2pFtqmah5ffhFARmB2lwv00QzEVUxr
	4RIE4=
X-Received: by 2002:a17:90a:1057:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbada0457emr122532a91.29.1797865979399;
        Mon, 21 Dec 2026 07:12:59 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:12:58 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Mon, 21 Dec 2026 23:12:45 +0800
Message-ID: <20261221151247.245950-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221151247.245950-1-jerrysteve1101@gmail.com>
References: <20261221151247.245950-1-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
