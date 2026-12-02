Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223867;
	b=sWhP/n+WrvoKp8cLkKvEchj3eGHxQl/HH/a2ZeiZ9C0DIznniyVNczN9tzEHmV3ELxp7
	 x/Itc3nDqNIFZDxVFJPnt3fRSx4UtArcgbacaQJAaPScG0Xxb2KneSoWN6k20j24PfrJB
	 pZKW4Ju/5Etkv7nv8hOhQaItXGFuAp3YN81pTcIgaaSYd7WTZBgw9EW1XuZC41r8hNs99
	 YbvJ8a+tlzEMDsfXG31RKceDQeD4cVQkvAiqFFv4eSxqwDOPeytCqV1MZx7LCms/PIGJP
	 wUGstIHR282ZkZOTgrAOM3Egm6rDDYQFNsUTWMGMqmPpJT2TL44QRzGfa5GYR0RrQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
	b=BxEibz3P8lPZOl0rUSOTD4F3VHK51JTls8t45ydXMnUD19JO4mvpzJ8lPQ8E5eNNXNTL
	 Bfi2gJMylVkxtD73twxLBm2hVvKAitPpkgTDaKbtrE5Xxj38vRbUds3Rw0Lm42kSBxCtW
	 d1nukQnvDt1NSuAO2JvOCO6rOgaTRbvF/22uqlxEbXdv+tt8u/UPZKWFJjiJp4vOSB1FR
	 36yadIKCRZVwAxB5Y1gKeCbCJ1EMiMdQqmedIvtJBRlk5phPw6ohYe7qItSlMC6Tzm5Fe
	 FFCLorRbDxvnDLbBPpwIOhbBWpyhx9dA5oDqxTiZhj+SBgxJ/ITQd9UQ4FPAOHF3MwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=i+UVijAE;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D984606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D984606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=i+UVijAE
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd69954c755so9536813a12.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223866; x=1796828666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
        b=i+UVijAEVQRAu54Kb0KAox6iVah/hZVtReWXLWmw7ftpU8Td6zEsQ/y2jKQKw6gpTT
         vAa+GptaoEwFNzxOkFpiEy2YmaYRhd52iMf7j4kkesmbczTLrnp7DdgyhNUE2mJSlxCW
         b+CsZHCODdlhtZToVw9B+JSVPW7wM9DH5Cw4zUDaTEgFGIQda3d2FPY0K+1PJPKqleUf
         VDws09yFOVgpkDYLXG0F/puEkPib67ZmDFjakW4MLK26mSSESb3s81K4Z2VbijJfTQmL
         pbLnJ0YAesqzlj9UvfGE00oZQ+bjbzsFkw7PcTrhGCeqDtQPJ+xgTqKJbgtdN8rgeElQ
         Qm3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223866; x=1796828666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I4WQeu1sGBa8MeRWfnDPD1fpxV2vNugB9dcF4yKeXBo=;
        b=qRi++Oo1vOrwaIrcpnYPH50Pk1vHFE/U/YPlJbgZs+5QW4smX52BLQl22KRI0u/YdB
         SyVVtUdtxj7r+0azbJVM3qxcrId+B2yVvsMDuHFG+4FOtWKNJlvLnKc2xKqXOpH4ecfF
         9QPaX0oRJsX7Vjrcuq0rdYyQ57rgA1o6AGuWJTb4hr1BwHEqI0W977Y3VkIJ9fKuY5Lo
         MJbZ2uooufUHrmmhJ4z75R3Z3KuGm6KLr0/t8YQvejZvHQt6IVp48OTInmB/nUJ3pXWb
         Kbc/YpUeigtGYjMIqPgn0AUuF7pJCfVSZz72avnpPhfc8QFjAw/qsxnM8Q611irMJ0no
         Gvqg==
X-Forwarded-Encrypted: i=1; AL+hErFTCWLykheeREg3hut2gJNxMWGFyT/rWVC7wfsigQyOn5LenuTffE+KaMmYdz0RxGZbb7JrbsWAN2ce@vger.kernel.org
X-Gm-Message-State: APuU4Z/io5MkwoxslzrvkXwiVD8da0TnnJKQdlgxQAojCbyQyq4amyQa
	ORem0VF4Q48MkKIxo79MpcIDiWw/lJQ6PqbiFWRYcUHM0eTJd3bQZzZX1UYTt7JXYZlo
X-Gm-Gg: AZFdTZeq1jbGtd94ILUvp5cD+oChkjKoqaLKF+EAxqJBNOpQvvg/7iKtm/wmhazyc9J
	TzoMNca2BVuxMcztI+7SvPrwIcwqYOE7nyChrDlkhChDt3GdzILlTbJoLaccMrBr0NpBEo5qRUN
	EzBgeJQTUtEddVb1Y1iqOuBTuBmUs5f/c+PnUePMnXNNTGo95hVoVlGibBu2V2yAnooVx8cj6rh
	Ox9n6w8c48cCnfsOz5FvIonaqZUyE1oYF8zulIqeJDJtkyR2MM9Srv6VcOIGz5BF6xcTqAYUJdk
	jOMlnAurvJFNhG6VaznS+d3HViurz/HMO1+lvFcikxiC9HuFGQ+Qac9m9kV8dNOlDf/3s5uvgdn
	5SyR0hoSZOhzONcYuMxMG2waex0yfTd5C/3U9/kh6pu+auimj9CDTOacqu3ng2bVdOZ1lTEptWP
	IK47ZFUhuak1DHJ5UX5e8UohzCOSrwodoHXEhNP32q8NY1PLhl77AF1CWSpHSbN1izxDOOqdVhu
	59YS86dDt0UO4w9zvn6hfmVYLUcnAd2yVwoJBKdNs1+dVUoe04Pe5VKsYncKYGUkIXNiEILCJvv
	GCugAxDjAb9a4CDH85Mmgrw7fMtFFI5d/pR3Fkw=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr42309434a91.28.1796223866314;
        Wed, 02 Dec 2026 07:04:26 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm62687492a91.9.2026.12.02.07.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:25 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: sound: sun4i-i2s: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:16 +0700
Message-Id: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 I2S controller shares the D1 register interface supported by
the R329 variant. Add its compatible with the R329 fallback, retaining
the existing clock, DMA and reset requirements.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
index ae86cb5f0..2391d1cb8 100644
--- a/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun4i-a10-i2s.yaml
@@ -36,6 +36,7 @@ properties:
           - enum:
               - allwinner,sun20i-d1-i2s
               - allwinner,sun55i-a523-i2s
+              - allwinner,sun60i-a733-i2s
           - const: allwinner,sun50i-r329-i2s
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

