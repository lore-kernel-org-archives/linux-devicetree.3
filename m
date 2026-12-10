Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916591;
	b=cYr3AVogxIml+3Yq3Oz0Kl0dyqwebkPpGW7RL759bFRkigZ1NevYnii7Ra9qh50cv3Gs
	 njdkHlhKcJ/5Y6y9Rdxel9IU1tYtYtCBbNCHzFH4zRO6fZl+NRScGAWn5idtm7ZsxAgiN
	 640ovYbmqAIE5koPczw9mAUfIa/oRMgKcykntBwVlAb1aoijG700hqUD8kLZVSsZX0FlF
	 xri+vN5wYz55P3T7/zpFkEWxAVyE/cYBfSs4UN8m/dtiA4l6KLDkzcQsG8LlUxXYn5bo6
	 p2NAU8kNeQmfpdLmpUObPPKGh5CZ78NUQ2Qnizg88+nzmPsom8HKxIkHCsFBE9Eft9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
	b=tul6h+oqwfGQQ5JFD/MNbg34qXqOnZkHux8UPapxYLIJbXWq8nWASpFHF5JVkoiDzt9M
	 2dpySAC3hOq0eAF3iFkAm+Gx4D1FswcdmNipc7G919nhiHVfC7k2EneszZdosr7JidhGV
	 HggujfFq7SNCrFUUxNPkcNHGwzUO1usUMu9k1Paso1Y1b6iyocL/T/n70bHBoIT9NuKHI
	 YlUIuPkLy6vSWfKfQnjupQjAnKN+vh4G6dpbfZWNOKMmAceiFNcr4HGYYpIwnDeC4hLmF
	 M+YSyGDZkj5ccYSbF+Vw9OQQygHalYKS49usK1IAXUYUFArtVsVA5OtyWbCojDPAKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okqG5s5V;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AC1606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okqG5s5V
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso524289f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916589; x=1797521389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=okqG5s5V9oI1P476TQxZp2yLvWKHagtoeHa+eqYvl8RKIwbgKa8zzfp+OZNnS4Ag5A
         W8U91/QHJKBpkBZHfBszlRRvsl4RljvgYZlU9qcyS/Nlhs4gbbUhoCOVqcsOLtpvvsaL
         sbkVGU+yT3Ba2d+dmxsPQ2p5k/XhJlI/TAo1w6dUFyFxvWuq9lyBBmah8oc1lYK07uK/
         EZKsf/eifT9mPyxFEVEKPzLRcOE7L72v3mf3wRyVNsme5SxoGb0A4BglEktYKH/rWyGS
         Fkjq/1hFxs17cM7URzu+smHGF9aJFK4C2mfEbAkzKkqxC9Y6VzGvKNK8oEvwfoiHatRB
         Rrug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916589; x=1797521389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=zozfW9mDIR1PfnCzCYbzvX36K9VnWDU3KYg5iZmVwDYNIAHfLHugoP90YFEp2PZJfb
         8O0+2DA9q6HjfXrowFXYHCi5doNdnA7dqZCS5nv/0ijJLvORppH/AivSMkeK3RWhYNVe
         kCt4lXEoHGy2FxA8eZGuieVhGsx155ozTKCkVTPfRvG6vRCgoJJs2+3N4zN4CUtR9Z+c
         +VeJlSkha9x/P6AP38kuBj8nJ34TCj3WpDyNQAD3JfX4F8hqrZuQ+02qmcsgmiRje/Xc
         zRCNKEFpWUcSusmxKIlWoGijCH/IeyvTdm3H4CxDq7ehlAD6n7+PifmRJl81F8Ss9eAY
         AtMg==
X-Forwarded-Encrypted: i=1; AL+hErFnUVD7ImGbjkSuIQOkPCU3oWhBw2Cb6j+4WgH5oSNOdLSOrYYo9aYDYhOg9CUZNrgU3lNHQCqBFpba@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fs++74n55OsqjMGTKhSfvxNaLUPTkvDeCSRKfz2BS/bQ+a5F5
	Z7kRlEyHkyIOlzuzAhgPmvUeVpGokRLBF6Kbp8pT7vbHyDHUiVUisC6A
X-Gm-Gg: AZFdTZcN/mW9sKy227G+IArJqGSdc3U2RUTlQaPh+1HhENHN5d3ORrxv2aHmOqbvgEC
	5euY2K8/6GKmjkJsHdFLaWhMOXQO7b7MRX4rsGwuSQ3BP+wgxuKau0Q+qYJvMqkypltZZuWZyrv
	UKg+3RPqhaDAqfpq41vo47p/NX9vvr6C+D/L4j7SjyRFLMgbs797YggtKuzGJGP56hYuTwFHXqD
	Zzi4GNz+lwFLaHK7JDmNPd1RdKNm10kcnPw9eLYoAAoLUStuGr7JV2bIJA5pZood8O5aySHDUIv
	Zk1AW6nAll5+mIwI5SonkBZ4qFfMoei+wZEUa8Jlmg2l0cS7Hz3wF1X0fbC6gLzDMm2aeMpkgNC
	nZuiUDG+L09qiWycJhyJDMUKo+r31rCGOnRt+K4c7uqgMaTD7UhLyEHXG6f4u3MvrPGMFbC/aSJ
	HXdQ6SKnNZaGug8IORvWbykOq8O6ZIlrwwnEIYkticueY4KkyxHg+BNBFRgJem5wv4JdjjDtHCe
	e2EDH1Z/dBK6a/klfH2t1vwoJFmsPUn+rxNdOVmaDU8aE5tFclJ26uWs9tzcbhOgy0y31D5e/Li
	PGobkJ+rZFaJwgfzsaEYXAZsC5EqoWD1uuD/GdDLd6+nS4FldqythQ==
X-Received: by 2002:a05:600c:1390:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc0ecc486amr120985325e9.3.1796916589417;
        Thu, 10 Dec 2026 07:29:49 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:48 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 15:29:25 +0000
Message-ID: <20261210152926.355111-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index 40fd54af871f..651c11de1447 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -38,7 +38,7 @@ properties:
 
   interrupts:
     minItems: 1
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -65,7 +65,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 1
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -135,8 +135,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
         input-debounce:
           minItems: 2
 
-- 
2.53.1

