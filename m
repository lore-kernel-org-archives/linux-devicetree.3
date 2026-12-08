Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742120;
	b=iee/O1JtjKaySZnwWwstwD03GNoTxOYf83O3ty071Tq0hl0LkeTOjUu37R2tS6vyyGNP
	 cuNkeSIdWH4y1+PH+eHbQVoXBzNmCPWNLRAGRiQyTx7qiC6kMDMX9hCWZftz4AzBYJ3dm
	 LcGxY8PF0Ic+otDSZmZOw9P9WP2biuj0ZtaJCWCVh3ymF6zTJn1Fmhnu9OCN6h3SM4t1l
	 H2d1O8TWRKypu9b4krL1YMEmd/fbJy8evTD6V0+vxgQ5+KLE6jJUKi/63t/qsPf0REn3Z
	 4ZfrrwOpqlY7G5YeXWOMmwAoPRDjro4hkXC3N/NN1j1HT00V+rnBhtN8WUt3tid4APg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
	b=kiXryGCwqACQKm23BAoROxI2NQQ3TlwAzvuc7J4aeiXKMohjaoVyfn6sLUYkZqvr0Hru
	 6UcHBYg1hwiL1nodktq93IqYyt7oEgpqju1g/CaiSVEXUbtKqcwHdWzAt3Ek82d6belGL
	 WxZVqO3jqYH9Nrrxisrvb/DX4+2WAfysKq6RO5/hC7rMMaW0TOUk/X7igHqPw+sXtjGTs
	 1SPdW1byS+UnDi8ZEOm5Sf4q9kp6lBwthisYOzx8MV89JMrZyiUcQ9Y9CY2db+PsvXYdH
	 q3+5tZ10F27K7CON9LxzTGKqqFCR2GNvyxNlo7sc+fJ940YgMawfktfCEfupoA0GLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8ib9gw+;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D04606A339
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D04606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8ib9gw+
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so3105770b3a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 07:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742120; x=1797346920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
        b=m8ib9gw+w7YLhlkc7UwCM1Y4rC59yenU/7ws8hQWJiHSaXePDE+OLFCY6FDhcnGU8q
         x065WwRoirl3RMP57x59E8GGnMEJT4AWNKCRShrtIUV7VB2pgkw5uSRyggFW5OzcxpMd
         c2Ones+k9i2e8gbrRUWlWH8V7lciGUMbCz5f4PXPKDC9/4gcePnr9fjyjHJolcyaU/G+
         F0VW4fX6VBzYeIxFex70mFNhyF/Hjw0t57XfgowrWBLCrACcJXRWoYWXZPgAc5TYn33u
         G5oDHgt34Gh2+/vPeb15QYPHeak2gkGeAo4MgjoxvMlu6NNsheAKdwbeBgDDGSfF6NxX
         w+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742120; x=1797346920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
        b=dzygO4vcx9yNQO4G+erQEI5jGG4hACKluhmOdj+u+Dc6e9sSA0kQn2jooJrF5rj9oM
         3oSNoZx1B3EM8bTq4uUvs8YiRbpPvUkzoKM9jQAqfQ5AWBOzPmw901xkiSRCirqbyh4d
         L9Q3P+lC7mi4UklLKB5Vr6zCGlwGl4ykQiboqKHTrt1ZnpnbtLpSv/KptgSaRWvTxcFT
         1mY6yP0J7VvRhhqYVhHt8Bm2C80vdN50EdXWLLt1YarKFpryE6dinLkeF19vvhe0z1aS
         Q611AYwKz6an62dJvY7P7WGxMM7bo6kczrz/Nv/yLn/9CKdHirf8wg2UpPQDvp+R7R0i
         N4zQ==
X-Forwarded-Encrypted: i=1; AL+hErErzR7z+OGclNgbAw7aB3Mq0XUM2kuaf3FZ0FozKGb/xWFsIbZ9bCqQxheQ90Od9b+owa9kWY2wTchv@vger.kernel.org
X-Gm-Message-State: APuU4Z9tPQB6P/IdYg37QknNZVcQhPMxLyPpxk1MkqnLqitqLYoFnj9T
	V3jyijOSSYrPO9jWxJMnsL1qr79SZWEKWok2R3WtNivJmzFFm6khry+d
X-Gm-Gg: AZFdTZcThTe3lICl/d//GYIlXu0awqCobuF/wPY68VUP3EI/uJgRHCfPHzSqh8Vqbp0
	Rq6YOR7d/k9t+abUXVJsW8YGG95xHwVccqOk+39PgL+FJz4PPVhOFuoLlQs2hYXVwAX+UZaPwR7
	4blSzYReBfiFQOBgsMfMtblxWuWhhF1BGj8vCHGSNlw71JqWS73LAFreQ3dK+Uxx1Wb7Krn4DWD
	aSACm84VwpdDZ8uK8k0Bkw1fVrTnEBh9YjY0rhpkYbtmBbLbQnA2osroQOm3GwN9rQSN/Ckd2ca
	4BlOk7pobYVkEEQavYIuXf0/wn5WGRv/Lw7ItkdAv4B6Tk7w6Wz7LMLpUehw8nD0jbIwKnpYI+s
	kg99j+fic8zZbF54qGgK41Xy/BoRllDYAM99lrhRaph2ehuzYUr8pc5P5Y+okbC6ndB8AQG5ARB
	Tx5tqjj905SDvblushWjoWqzee/utl8TPh88wktzSsrpdOlT8OnVU0t2STQf5fRtTD/Ww7ULmw1
	PzHKXq26WTVz8wzcaKLa1wY05rDDNYWWx6Dhq0auYTFVDb/c9SfR5Hxp5wv5CGHzlpdDf5ubxua
	GuG24IGWpYnQye2p6Kk6PJ5OZFXF7S1WkHzdLFlkpHx2Y5brYpuSGBOILFpQPVmbNHrse7XlW3H
	cryqL33/3syJbEjiPAq32DRuoxAfxVbw2llbPUc4=
X-Received: by 2002:a05:6a00:420c:b0:8e2:b392:2e30 with SMTP id d2e1a72fcca58-8e2b3923191mr5470559b3a.16.1796742118332;
        Tue, 08 Dec 2026 07:01:58 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:01:57 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Tue,  8 Dec 2026 23:01:39 +0800
Message-ID: <20261208150146.591931-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..a0193e01486b 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1617,6 +1617,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
