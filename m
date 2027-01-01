Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811008;
	b=ipAPQBonmqcW6LfamBuOYxl6tPzZti5bT7UQ01B0y5336n2qHG9dH74EJDVg9rwkup5R
	 hYe3fbYYVlZfxkAtaWMQamCs+Ibhz+zVRIUuTHuum/6PaSkGq2FAkiSZs/yjh+UODD+jw
	 XqkE2Ph6W67h6wyGeDzBQlWlnQKKBz+JdiYu4qXG6yx4slJwaCs9YNk3i9effODu95B4c
	 7Qm+rydKE19FRabGMMvpawWwRJ06nb7nf1A4RyZODBAi658uOWzS6VsKU38BCDLCkXRzp
	 u0elPUR66V4pFGUd2WvyJduKnWSibp6CAnRQDnsraJAIuvu4fxcanUB403d/j3OQnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FG7IFKk+jeW5KHlVtYqaneDoxv8ANYGqRnPL125YAzI=;
	b=0xr03mvPBySMwZaJshI7aob43vopFejmHo2+XgL3Nqba3lokCAc67mkXJbH+0UODWmU4
	 NZnFztP2Wmeq3odm8cdsV5vdDKLQwTgI1+UzBAqiSq5/Xe9CtxTu4SemuQlHPTRz2R4d4
	 ZAGBsx1tvZBqjdB0iGusjfKKLqafPIfzV5BTAC3tT37HpSVF77iymzbmoHhnHvFWXXbba
	 QBTEXBxiXHy91lxWejzYvigYvLdBdvqitcPsJuzZKobv1voPqOhIWnmQv/IqHwqeolaD/
	 PnCHVig0CpEsm48kEtCPMgC+Y42QgngteYIf8XQ5DsJYaFmL3HKBtDUTFiSa4OnO6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="niks/9Z8";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E65606A683
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 13:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E65606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niks/9Z8
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso15051783eec.1
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 05:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811007; x=1799415807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FG7IFKk+jeW5KHlVtYqaneDoxv8ANYGqRnPL125YAzI=;
        b=niks/9Z8LeLQb/+Bnzt4BPGDwr62jS+O9j+GI8aMYaHQmpb0sNopPZ+vIpwU1hhjWR
         ERQ5xX06X0mzMF6xoVV9deNd7Am1gGXrg9d093UNJ3XhAlOzGxKyNvgL6T/ZLiIup53m
         /fCuZ9Six8Qd6qu1Ce1Jh71guol1wq5gDb6ZHaglOlOS1ffDF2kFpR3UxSYtgKqrpx7h
         dEt9CzjfiaPuIvHnvF2Qd19XL63nNUMjpmZ9I36FOGXWuHRPd2JthDf340vI8xlu21sQ
         Y3a959gLgHBQHyxDKx5kgans5KFRi2KLy27SlslN9TOmeW3lX3xsIuhI8FVaK/7HEQmB
         ZXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811007; x=1799415807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FG7IFKk+jeW5KHlVtYqaneDoxv8ANYGqRnPL125YAzI=;
        b=214KyI0MQZwI3xmPyGaMzeEyw9y2hyZVKZzlHMkUhI8JXP7RkBeeeNXt0WOK5GQRSs
         eO5Xi0iaooJl65IpcUDfz555yb1G+Qp5hvYBbh8gVzVuLjX9bD2+PTXSIEVxnkdtixSg
         9TdO/aw6CMaqnW/tyPiIbZTllCj/GSQF9lRTehqJAYF3+I+IRnX8K/RcMXDwf0tz2bbU
         hjw6kGc0JQvj5psKTUIv3GkbLElY6io6je48JpQErUzrvimoypn6F3BS3RI1YeTr2pgR
         GeG5R0FcjxKDRGKL3NVCv6cfU4/wwBZcXUbA121HgF+t7TjnGYnAzXanUT8wdcfMfPoP
         A44g==
X-Gm-Message-State: AB4q+uFm1kidcSGMXabdGV1rPBFOl1VR28Gz45W5+huC06MmdDbfCg22
	KoojHqZDf3g3ESoj6gJt0xkl5JYzJYWkYngvqBbncdoxOcdWvKpKDKSI
X-Gm-Gg: AZFdTZckfNoXwRHuFqK7fjm6+QdtmEkLi07zJQnotP8R324uyBslP+Gw0uC43x2UXa8
	75lim5EiAeT6go0bQQBWknInvmAL4r8BWLa9VghywLIXgyPeXewYmT4fi4t8RJe2dLFyRdaDngJ
	J+Rxhme9HtbxcEAeiIt9KE64ZdDstSuweMpzzKEUqwNphnyQn5R+vwzUiUOG2Shg+q6HWxeQlEG
	tqHn6+t3iy7LjbUZhKbtTWo6cUWY6N2W9P7OZNjJvxPlqsfwokrq45zXeC5VyZ5uShcGoblET1B
	Fx1JaNgGM9B/KfVLFEcO8O46yhrSuGT/otpKkAlotFHZFjAVgRBpaoCpQGx4ZfhimMe4Xzplh8r
	5BAQNvN2/Ft4PyPbu0PlQxCO7HymOEgnPQO7dLFoGsqZf8epzZFya7OfbDZnhvrxEkYuHQ1GbL8
	gVLEMUcNHzXCQ+X2N8WOHifNJR4bakQ1IN3xkOtKZyC93Cn+2973WpdBEA62Tqq99eWhR2FdLk7
	4aG0IPWFyHwJ5Gf7udjMBEKjyU5MFPrx5friEQym+EYGThGGClyn6eZPQoQkoAE37WnppQxfp2j
	Cciytp4CHV6dDVOLhic6OKIJrKJQ6QB8u+QPvTze2WTkE4HJt4oXEEUs579LZUh+pJS6iT9gwFM
	4uFK8JygjmjlE71hTCWtVFadzri+MzSoviR0G/qJFFI7uO8RAu51d/tSxyD2tr+Ey14Pey4eh3/
	IXHX3WMtkzbojBofSflVh9rGXjTQcgHwdTDGK/JhazAp0FSS8=
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21e5 with SMTP id 5a478bee46e88-38d013b264cmr45753886eec.1.1798811006969;
        Fri, 01 Jan 2027 05:43:26 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:2ce9:a125:ebdb:8813:f044])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm67957928eec.21.2027.01.01.05.43.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:26 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add SmartSens Technology
Date: Fri,  1 Jan 2027 19:12:35 +0530
Message-Id: <20270101134237.167203-2-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101134237.167203-1-surajsonawane0215@gmail.com>
References: <20270101134237.167203-1-surajsonawane0215@gmail.com>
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

Add vendor prefix for SmartSens Technology (Shanghai) Co., Ltd., a
manufacturer of CMOS image sensors.

Link: https://www.smartsenstech.com/
Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..434ba01333e0 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1593,6 +1593,8 @@ patternProperties:
     description: SmartLabs LLC
   "^smartrg,.*":
     description: SmartRG, Inc.
+  "^smartsens,.*":
+    description: SmartSens Technology (Shanghai) Co., Ltd.
   "^smi,.*":
     description: Silicon Motion Technology Corporation
   "^smsc,.*":
-- 
2.34.1

