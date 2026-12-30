Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620254;
	b=vxWnTMUBr8Su1o2s/l2sPXwVLeOLcqFk6s81K+/sed54ziS5KCPBLf45goDDuSt3/Yky
	 8BDsiGOpplPgmc51QNEJVlRcuicxnaMV3JntXX01LfiT5xH5TOStllwslH/sgzwfYaKIW
	 CGiXqoAvvpINLm1Kq1DzsgxPUYLqN+Ww2fpZXwOyNhsunwfu1MiE1eC9Qvru06bDv6b8K
	 YHDeBb4Zx8Z6H5F5D+hkIsc01fyUvP9mmfjuYwfmw1WCUBQexvR8L+ZtYzH0NqtJVDfPr
	 sgIzr1TP2yiZeI1BwC/mPRgKRBp9d6Kc6cA8qy1B5nBOJteL+4XpXoZjB3EftZOhRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
	b=lXv2gQZPVSZC9fGLSwwPM6EztL78N1kcTOIJ0pRoKJPAXRrUg7k0VPRDyEJYYY3LBmsz
	 WD4dFv7SFyhJuSVAosOYJyFJY+RqUXFpO1aKVD49FWR3UwRsYe7clKsPgzZawtHkPA/0Y
	 WSEQT9vB/p3lny6+ShYgwol+5GMYiGFUdnoxNhJMio8X4RMcEjXKjtFtRiv9Q+mE0h5mW
	 g3fOwWhSteP1Rt0IybAhK4gj4vosvarf3mTQr2JGedF1tS4BGKBWV5pZnjWk027P4TwHd
	 rS/Jr0QFbG6Vyclgmo8wTXcjL2y11v3SGyoKqCsiqMQAmCiFoJB/Ss2SEy62MwplwsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJwcLhia;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DB8606A688
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75DB8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJwcLhia
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so36538915e9.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620251; x=1799225051; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=CJwcLhia17UvnZcx6aBUKv5fIYQGumEx7ix6jvr+5MV7LgPL/GRvDGf2rKW7iSVjf+
         d3+uh24Je+rrUKscNVt1Ckisy3/uL67nIKBdyLbPW8n4XL2/CkEqlGfEIOAQ7dk7TdDX
         7DjwsQtyHhTlkLsRXV2gx38q/k/SZzh7WOoPQJVVY/MQLeGFG2wsBqGgcROKtd+ebv5d
         cE49z4bdXliEC1dIqs6uP3PhSxNxtByq/D5vL7MW4oYDz4IZ/vlkk8S/U3BJb9ooW5bJ
         CFiiFZHRTTITAAI91g57NDDX25tF9+LXbiuluM602VpTQw/K3Y5yq7/fKe8ip6q7OcSZ
         fm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620251; x=1799225051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=pPXC4d83bZX3I0ldrEHhqqQFf/lKykUZhh6mMVa7d8WWwVGVdOxD54KoI0ypaPxhwo
         AIsjeQs4A/jFiNKCK+dMGiVbK4NZn2BqRjfxhnKts40HvpfEg8uAKpNZVI/oUOYftpd4
         aERkipv+xPT5yovYbS6mgfMaTL97e0rN3LSXaXZRcHf5HuJdEEKCTSauPp7ssqkmTRR7
         9DVLt0QDywhy1YOu2nelsjcg8IG8X/COttNEjlNK9ecJyBGe1floQXbRkxgaoHNWkuZC
         Zqtrmm/MuWKVyA4w+K08MByRP3X2ZkKfiSXfuSLt3aK5u2cjedjRHRSoRNhYWmit3BJC
         syOw==
X-Forwarded-Encrypted: i=1; AL+hErE9rsYcOX87lpOarGmKYJdEBRmpCtVgugiHdCCmm3e64bBBDdB120QMKwPEc/p1fu0Y03pt4YQAyn1M@vger.kernel.org
X-Gm-Message-State: AB4q+uGmwx9YbjXcC8KqRjiSGW3UpR7kdMRmhYyTNYYKf/dqmzO6Asu0
	n1MfMVYxr/lHpDfkU2R7ZCoc4sXkd5n4gwStomxNj2N3+3m+reDBAaZp
X-Gm-Gg: AZFdTZclKHUq13sNfBZZujrHlIT8YUAx5bzfJx/1rqI+IrqEsMgzD2GugkuxbliY1id
	mhZotkvHZ5Xak15/+BCJvdfq7JYJ4x+ScE6TUfKmCjGXGYU+yHZtm+CrpNcNefb85aJCMOgYT11
	fNBE/n02BuCtMjC6uIdk2ZKFWbAe7AOxLMPA7ZYCbC7YiWjizdgBJRjnkNV43d3du4FOKy1WmXV
	MhOf9Ru+pUlcZ78XhO6uWLm6i9M3EhFxudnX/mpYX8fIUzyeKOyBdZ/fVUHWqw0qr9nXqgAzZVR
	RX24rdReqd35eSCLFtKdFWNNv9Y++cZEV/IY6Nv1WnGaUia6HO9K5qqfQ+UcMVzlj4zn8gHQ+3d
	G9UcnZ2yygKKZ1aLwXvYme4k0kYso0H0fuU74q2HXlZUkwrvpUlG7S0VELZnWkFYu0ya7GKdQSf
	8mOIUdKT1N/A0rOJcOpk9N7D3jcCB3KTBxBqWnocc/FIbHyVR5mbFqR301sCGAhjFP73KLZwG5i
	u8ZTO8VBxMYjLHlj5l6D1T3CPnKgzeLb1FyyTbRj3Mb16bkAtxZCFzmAQ4WtcdPS8UwQVQvXMsm
	dZI3HjE4vHe58zWHDJmg+ANuWEuab9AYQcbhFaNBuFPxJgpx8bpMmQ==
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr464689045e9.8.1798620250835;
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:04 +0100
Subject: [PATCH v2 1/3] ASoC: dt-bindings: mediatek,mt8188-mt6359: add
 WM8962 sound card
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=aGs+wLG1P9+0vQTirJslXFrdF+tz02F8OS45Iog6+OWkySVgylr32he1ggnY2I3M8iYceMIqr
 0piszllzf80BAmp/J86H9cgKSpiZrSydliFOMWhHswMBIDJYPJrs/MU
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
Tungsten700 SMARC modules.

A separate compatible is needed as the machine driver has to expose a
different set of card controls for this codec.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
index 539de75eb20d..9e1da39dd03c 100644
--- a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
@@ -20,6 +20,7 @@ properties:
           - mediatek,mt8188-mt6359-evb
           - mediatek,mt8188-nau8825
           - mediatek,mt8188-rt5682s
+          - mediatek,mt8188-wm8962
       - items:
           - const: mediatek,mt8390-mt6359-evk
           - const: mediatek,mt8188-mt6359-evb

-- 
2.43.0

