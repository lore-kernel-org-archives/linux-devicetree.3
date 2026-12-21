Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865985;
	b=EIdYd4ZF62YRhcJ7LwI0b4uXUbv2YpNKh2owXaJRVMreWvCo7b+Ml0Kt8+W1H2nzK4zo
	 8iPpjHmfLtdwR+3/Sm+c3MuZNL52JttwiPDwevMzV5z9F+/vsyEX8hFKGXpJIBRvSXuev
	 uYGUqbmqqZqq+4vIAMg/ycXBKupWNi/bLjFO9dQcOlf5zh+4RbNtdnUOubbv+5/0f4m7V
	 QfWKtM+B5FjApyEHFyKOLzKgRWhKgRlheLS0MTLhR98g8rzxAvDJRKi8Q2OB2IAVT5r7I
	 JbCwIW8AWBNvcnKdtAjwVF8oz/2D8ERfPu+eZaV+JTu+sUfmZ1/3FAW5r9Fc574LJ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
	b=g7bIZAs5o86w/DWTXQ5M/NsfR78DOOHAHPtkaPMVU0naTqBc1WELOOukPCAJWyG9SgQC
	 7auJ3UOWq9zuh2jYRzd6BjbNpt8cvY6CuTgPYG4aeYUtxuPOMBaE7cRXcpMfvUjRCIth9
	 OhVpb1XfdDjvXV1qFwUCKiHMwcIuTqZ9SWQ1GNYKFdVA3duaSKqIUa4rpaHu2sGr9pihD
	 qoDpndtJ85WAR3SOzwhHDkuJKS252CuuFeK6bc9cIKB1I4OWF+MFObzfxMfhs/9mJNgFs
	 4QNRcGLDMzYb6zWbPCgKGiKM7j2aTkWydp/baLo5MXyXMIRGerSJi25DfDN9HI5p91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzKA5wis;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FC0606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 15:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66FC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzKA5wis
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso837970a91.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865984; x=1798470784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=uzKA5wiswMReO4Yjc0ryI5mKyWmrcudGrStPaoeYCr/AP6ebwH2ljf08nuhKOHL0wF
         KJ2vr7MIrOeDLTlFG8zuTljbVwcx/5sVkp1nUdtUij/MEF69jzvB5UToXoV5tezWe4bS
         hjyegFs8FTOf2iQ4V9AJiluO7d2Gs266rnsUj8GslLfP8Kxhlz6776RA6ug+46l3SMXq
         RGape9IkLqY/IbqmzSN/KldggEPLdFfs9Z0JwTL2VhiK+1HWutoA4xT+WJjVk/oynFVr
         QVuwxx9Y4tUmDCPHiLi3jxaI8pptzl5kRr8Nd703qJV0B4rYjh/N498cbm3KN3ySvl4p
         SYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865984; x=1798470784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=c5rL/xeSEi1mRGde3xf7+4VZ1wx2aiyMIMBVWZ5PJ78GKvdQ8uoNC4pVtAa6GowINi
         JtmmduT+Hy48W9JgAZ58YgPufubxwKXoOR1P50o6AReXIfuN4yKqubBlvjrR+C0/6Gsh
         q1LuNiCxU9bmuTLsF1AlpkQQJNHwSzgFaw2JMZlmSw4nPvhU6rCBmJSVEZ7bELDEBGKn
         1rLKtH1HNa4a4tFR6htqubvjcfdLZpLnAlXbBhTcCkhS8ovYYfVQcSH88aptMLBKMmO1
         57M5Ggh0zaaN4eLUg1/lmjFg40nplWnKe/1oWBQK/HZ9PTa0LdDJ62ZmV0EboLlZhjmC
         +r+w==
X-Gm-Message-State: AB4q+uGbEtTSFqRB/ealo2Pc6UbPU0ZSBqDEBCj12m5Gcv3bzn9FsW1C
	Hf52mhX/6Uzirb4WUX3ug/MHuZsB2MI7C7n9VYFVLndAXwKZLqU1HtdI
X-Gm-Gg: AZFdTZf1v/+tMa4Af+BViheIqX47KF8QMwS3jDWwC/qCygcXx4nDLLLxvhbVaNBiFsI
	cXiquP/PaXmFhpdgeHHoAQh+NCbeyzGp8fZQ6zOvzVUkOFtlIvhsdIcvonAWtHrjjcTG3uUcst4
	q6In2XlyaL1lARk3aa+4HuWP5Lr6CrsiKBM5corjM1zp3rr0f/gjoqUaLewB4EamTiABJ7/4i88
	7qRgl0c1b2B2MsTNmzTL2QPPbbrRwD51PqYvgRtVtjXhZD6vcwASBDwXzKqVb2XpA7m1HbB60m1
	DusI8NBemPgNJ/72jmfHLIHqo6ZvqsH1D9JQOYzcHCe1PWT6KUUhiu+gFIWtEDQlYrYjNKrhLGj
	67FmCUsT8RfOzcTW+1EKUxZ3EZZpDKVCT7CIXXz4PCXLEuRv3HsjfXFpvZCN72cz823O0dB/P/b
	HBUUlgR/uSw1JIG/9m3+GhNzyRoqq2qcSg9BYyBXy9riNw4qYlqBJkQYnz7eOhDhrUnYS0xPPWl
	+lX+2x43R7S8jAgeboA/Uo/lqK3EF0J4l9sM4+2W792tvmsv95xMCZL1jRcQ4LwdiCrbJq1NhgF
	jlQYeddKfqsNPbg0w2rOPGlItAUbeqTwXply6KZvCyVICrrtGQsowiNx/cac2SMp/UOTtdZ3nai
	ErXcRZNjgsByZ0ruRsA+GNCfPmGUlkuSIyIR60Ibl8QE+zkIdDNTuJqqUcl2pz70OsJ4VwdqsQX
	lmFUM=
X-Received: by 2002:a17:90b:4cca:b0:3bb:71fd:ccf7 with SMTP id 98e67ed59e1d1-3bb71fdd1a3mr3463579a91.12.1797865983648;
        Mon, 21 Dec 2026 07:13:03 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:13:03 -0800 (PST)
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
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Mon, 21 Dec 2026 23:12:46 +0800
Message-ID: <20261221151247.245950-3-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f34..5bffb090cfb5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -904,6 +904,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
