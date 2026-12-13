Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189402;
	b=ukZv3fqIMDNjfiOqOUTim5pfhVMEi7dRNTixtQnt8LlsFBgS/09VX+ojCY5nopGb1nv/
	 VX+9N+Z1ysMfDkec+LyqZweKBvxVxtTUqW3hW9wgksTOX7fbV6j7J6M9W9WI2AY6XpVmA
	 Q24k0LFV2Zysu/V4rxmNUJk0mBh5CcYE5QmPqeIX1JcY/RjZTHdjeBEaJB2eDgg8LpQSy
	 MFtMiIRRwWpXOHLNtr+FdBxbirXPR5QxfDQDupbcYGSU24/Kj9DxDEIhIEmSRealPeKI1
	 w6g0G6tHeB/bUH6B3ROnS7DZEiyAqXC0vGp1M+YopAUeJphROywNv7p6wGnfRrlCvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
	b=YPYtP3XLIQkuWififWBbmz86x5F3UTt7+LXx+HFL+9d+cE1yebKDYjVeoaWNJ8+ZnC9L
	 8g6M6Pq+a0DAZ8mVbd3pQstURnetlYeSOEQeJiCO+FiUPm0p72PzwmqXcwwPVcAolmdLa
	 hUvTGZNexqWMoYKHuPNTX6NUOS25Bll6cz0EvFGtCtUJRSvIbT90YY4Uo/xQ2QaWde+Ig
	 PHfrItkSAXQL9tqCLB54OAfGseYIITt4OywqMsrXmKi1mNlg+MUiCHmeDwuErgr4s12pk
	 QwEyTGXk52gZ0gTKpgFlM7WWpT+6Cpksv9Eukv0VpQDJrU9HMP/u+fI5h9Dcc0iPZVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGZts9SG;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4679C606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4679C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGZts9SG
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874781f6easo198796eec.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189401; x=1797794201; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
        b=kGZts9SG78xAQ8zju14+Xc297Lj7aebmxxhGcYwH1mptBTj/UicHRcqlNKAXQV2+m/
         U0a2JoN5vwxGkpky2+DoB4HPlp2QEpuZ1fdf3LdlLBv0KjYnKrhj53l3qBKL60cirIRk
         KT16ET+5+XHYD6hwdB1bWJ6vDBZp/5suqtcUiBmksym6RdaTq+YIedvb4Pxv8hsZQIt3
         3w0AoE09EAY89kYtZcjENG7HnQ29gUx3byjcDKmDTBFMeWJCabVN+JwfljGbEIschx1D
         5ekvQh+hUMi0kZ6zn/ijZazMmb96k5PG0GlgUhLYN1302L0r6IevxZ3o/owvDfE8AqOJ
         ycFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189401; x=1797794201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
        b=xGttuBCH46cXMVjNX8mGRwzCTK/dptHOoW8CB0jIHKeUimWZBEvdXHAZsQHCxFiaBe
         5xVGpxBBCl/chwHzkqQiIMT+44ygNRWOxoTsBXo7qm9rK7nSG3LWaNu1rgLlso9uN9cY
         0oJqCaiyTsQmc6bcFWO3NLLmHdWFkEjZLn+bzQ0RTqSjLuGIDjxJQG1c96Vjtr5Y9LOS
         HMqOXt8DqeI9ZY6HqXKKGXlr9EHUAxDGXYVr6hSw+nvmkDQczbQTyUh+7rg0R5Y9kHhJ
         IPLZlsftY93YU6KSD8sYcxrGk5DPaGFt1bE1AujHJHQubfn4YKNjK1ENKe3UyGnthD+U
         jkSA==
X-Gm-Message-State: AB4q+uGmUQiLRStxVSFnSqA7e/3XduhJnzKiN4MpLeqFYwPShE9taWXW
	T6ewfnN5CWBTBzXFCNqIf5MXL7tiqPY5Me1N6iyjYwhjcrO3OpSNSTwP
X-Gm-Gg: AZFdTZcovi2laLysEVd9Fs+qh+atfQBIq6LEEyhRTQHdDPIrApeBh9j1qiANABr9kiB
	dNAyOCsUQOtBVHLi1UNqfSFrDKXHRolCcH2B8N1T8VgAeDBx1o1tQApoF6Ff7b8t/HDIHt8PzFG
	J0rSXu6S/FXYue1RpmO4GRP4Hid0yf6oFDKOlN0IOmTGHVDD305ZrWS6woejmb4+fY2QEWDbrTY
	gTpFrVvt0T7Gap5uAS4/5noPkNp7sSyRTLqmSYISeA41RyJp8dOebJndU0Z+4LKANcwZhiYzb31
	ObN8VFTQdC57NmtB30d2vd3sLPBTt8/nR4PmCduw7BVlvwmvf05g+iVHuoD0xIDXdWyVtTEC3b2
	o4P3CGcuhxeGovl+14m+4p8oKOc0+Q47e4bgNHxo5++yksGjdJgT7lQQyiBsgNEYVXALIdOdGFJ
	4Lwpn71ozCOwrf+SfLSMWxuR6dksVtKlHhJZoZBmu06rsf8H3/dvE2lEWK05m45diAiyX/D/5Co
	vR93jmCVcLr7r/88/CMsSDBVCp+pKB93M7ZciYHsAyf0Qqzd8tw2iEZ+bkOlEac2/LOEZri7ZqX
	iR9JI6KybFsr6/B9zOKD0iigJdyossLrjKj3dWLhSQ==
X-Received: by 2002:a05:7301:4281:b0:389:9ecb:135c with SMTP id 5a478bee46e88-389f4550378mr7648263eec.0.1797189401181;
        Sun, 13 Dec 2026 11:16:41 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:16:40 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:42 +0530
Subject: [PATCH v3 1/9] dt-bindings: vendor-prefixes: add eets and newflow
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
Message-Id: <20261214-ti-omap-dts-fix-v3-1-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1408;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=rlrWg+G9NmfzwjVkihAcUXloNEFQ9b87PirQCvy7XHA=;
 b=8/csW1KcYXYjtWc+eRJqx3TO9j+l3GSQYUrJBezGNUclpXWEKz1UWE77v55adIi96+AQNzjse
 zJGm/Sg7Xa+DbkG+7OSoaBixLvzR8lItz2dlCxtHxW1pFvQ7iMJW4SS
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Add vendor prefixes for EETS GmbH ("eets") and Newflow Ltd ("newflow").
Both vendors have boards in tree but neither has a board specific
compatible only a SoC fallback. These prefixes are needed to document
the compatibles for the in-tree AM335x PDU001 and AM335x NanoBone
boards.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..447f1424bf9c8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -505,6 +505,8 @@ patternProperties:
     description: Emtop Embedded Solutions
   "^eeti,.*":
     description: eGalax_eMPIA Technology Inc
+  "^eets,.*":
+    description: EETS GmbH
   "^efinix,.*":
     description: Efinix, Inc.
   "^egnite,.*":
@@ -1198,6 +1200,8 @@ patternProperties:
     description: Shenzhen Netxeon Technology CO., LTD
   "^neweast,.*":
     description: Guangdong Neweast Optoelectronics CO., LTD
+  "^newflow,.*":
+    description: Newflow Ltd
   "^newhaven,.*":
     description: Newhaven Display International
   "^newvision,.*":

-- 
2.56.1

