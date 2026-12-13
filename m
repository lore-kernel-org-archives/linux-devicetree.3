Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189416;
	b=hnsfywmtQ4u7GgasdAtX/QDteY4/PmSphCxHQeMprpOz4EVVEzxUIuPm9qB/2UlIeBsb
	 o4wBMjzjYLkwOBaG8TD5Bi87cbobczTDwUeh0Oj3WOSdUpLYhD8YAwkSjuGOBx4AcVGuL
	 uzXfCBDlH3kNGYN2oHJ0BRidQLG6h3YDF5Ff+eEPcX2UGhj4LUgqU12J9zF2QOazMYjKE
	 ZsgVHYZLzFqDAijm0QtDcPEHQATDm0PXsCWu+S2eCgXQwm5dYqdJ+nT7phxlU2nBrcQO9
	 ZPqjMSmh2Uc6we35ArAjlO3EKOdWZdOl7XaF7n9j88klzBOeN3h845YFSHlIBNCXUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
	b=hwwgpIpg6uT4tAf+6cpFgkRgnqGcoPaIz+Y2XKVEaGwgkuzqPn2wg6odkXaxL+z7NATk
	 sIg7+XpbHFJE7VZcsiHYXqS4D5Sr0CIHt3giYSKt3K7tIlfCH1u45tWIUbLZ1QozB9WxM
	 3NlhyZGqpvpFb2GKqniwj1ieGOTbiIOZDEcdMlBqx77Kf+cdtLdEA48PJSfHQcVl1PEHZ
	 Tm3yF/TGKIimXEYci08LT+53DqEzx3fHoSkOUXoIIjbAzkVOmVMOMcPtrVcJlN7FHvFWs
	 BRMobNP0PZvGjnWH5TEdVG33OaMKDyq9QHGux0ZP9J536tgqLrcwN/hjxt0Jjlf1Mdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8dEqKlS;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A65606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8dEqKlS
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bb5afa736so359778eec.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189416; x=1797794216; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
        b=o8dEqKlS9xMYOiwdLVnrxz58HkvyWwcHiMUjVQ+ALIOYa632RV8aPU51URNUo9erXN
         shpWxj56xQHqDY9Co2EAR1HIp6U7oud/ow5N08vQD/sfgwTbv28a6aoqAVUHDxiJ/sqW
         ln3HyoxLYzbreCW7P/qxwg4P9AUVzGunWRPP9sMlRvrTuA4YHCZwLQ8KVF7PNJWt67ZC
         ySoZ7XnGWPBUJr7dr7aBKUaNxIcWzuMROue9fl7jUWjmVdB7Smz17YpiXdaUYwxtKBB3
         K1Hux9hSERTyucUrmKTUnNDsfs8v5dAPyVa7DxhYw1RKV7egLS6yNy4wVSJka30xej+h
         7/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189416; x=1797794216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
        b=uyQET45ooZ2B0Upu0PQnEx51Ls1hNiCdp+TXyZZwZdVMWWqUakVO4BBjQzxeGbNqSN
         gOw4E32O9UgpuIvtpyXGmyr6g2IWftldJrCEFO56/+YsicaQ0CaDfTaVNeE8XzCMnFSG
         Fk8ZZEMNhgI9a8EwvyUYRcmxBFPEIWmipX5g0z8iCoZEDDNUIbiJB3CIm9gH275sMfXl
         jET1BWi+vJVUk21SA9cO0M1QDjP76zSJWi96a1kh8zKbOVTZ4tNLl12ceKIHK0ix+oze
         8FqXJE8DhgS+z1nK33rxQFgowLocAZ6gRjGmskNaYaw+Jps+nGT9LQ+Y5Be4l6ELmHpT
         aS3w==
X-Gm-Message-State: AB4q+uGsX8pcGAOHeaRlvShvxvVCJ/6kgGf9egO23brBT228mNWM6RGW
	rBt2Fq0UtTh5NlLwfFa1+A9Djq73Kmd0RYhFN9Q76c4JjYD7DJaKu2MP
X-Gm-Gg: AZFdTZc026dfm30aD3WYAsWrNOekoIWDwjKzRRISFtKdtwW/TEBm9+3tdWQBqzE6KMD
	Cf94F1dEw/afJ50ZsIG6iyA6QGK6vKotau9BfzUT+0hzrVvDi9PeFPqdghNZtpXU32JUp+urGaj
	2R+mpLiuTTeyZ1jCwy79Dwa+BHvNFU6U4Kg5XxVitT2VR/aNSVj51/ukx1cqXeAx/lfReniIkBe
	HqdAEXZml1tfP2Ra4hdqDK6E4Ql2OtzOK1rsJgAC+ezSoUgCfkl4k0Oumr9Fzm6w/x16PFXWJPq
	c8A+j+9tFiXdwvn6yaeAW7qAN4wsu1p5H0rJz0tK3Pmi6osxadogpzEhAZxQFRwnP9jajUbJi3J
	9Rz3T+h4QE5x1el3uskrvhgF/7Ut2TLcgPJixPaDlOyeNJ7GXd+izi57zAi7z+WbMARL/+vETqF
	Cf8EAE/OOdxkDOaoi/enByvpa6CVutQ5KWVSrLPC1fsJX4sRl70NyCUHvcVrB2b4nuUk9Tjqoid
	Z5jnUcXd3RPuu+0CODHd4t9lXf/J1ExXQ1FzrMMJiNQ42Xq28uTXKB36D7cMBF1gKgFt76V0f6t
	H67YxdI1fsHVopZWJxeUoXG0jTfnpBTfCBj8qccfpNLGwh1BwlHUdPna+U+VnBs=
X-Received: by 2002:a05:7301:f02:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389ea6230bdmr10526224eec.1.1797189415573;
        Sun, 13 Dec 2026 11:16:55 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:16:55 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:43 +0530
Subject: [PATCH v3 2/9] dt-bindings: arm: ti: omap: add EETS PDU001 and
 Newflow NanoBone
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
Message-Id: <20261214-ti-omap-dts-fix-v3-2-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1062;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=VAN6vS7MZ0ceMYxwuBjNgzGhJiDUPqgAWw8jmHdyQzI=;
 b=ybahgoFvfMM8Ex2ZFPNyr8moW0JKsg3HZaJZtJryqLddPUKCGTcN0yGCYDQ4TIhv2mkYcpjFh
 TCAJxy+SfYKBrGMkV552Rn6ZIwgS4DHEw1efIhgjhc/euBDTTLJq2fQ
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-pdu001.dts and am335x-nano.dts are in tree, but their root
compatible only lists the SoC compatible "ti,am33xx", so it does not
identify the board. Document "eets,pdu001" and
"newflow,am335x-nanobone".

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index f694dcbf23486..80fb9c3a95df5 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -105,7 +105,9 @@ properties:
         items:
           - enum:
               - compulab,cm-t335
+              - eets,pdu001
               - moxa,uc-8100-me-t
+              - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
               - ti,am335x-bone

-- 
2.56.1

