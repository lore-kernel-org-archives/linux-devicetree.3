Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485082;
	b=al57ipSqH7jiG2llaR8OM2RkK0RgG7VhqndMkCniTkv8C8yhunrBF4s4A0SgCONmIoRL
	 bPjWBD5yUUU1smpzdBKXmANufb0FXGajjPSWmtMhEq+1KxeCjUrWabZ4j7OcbuoWMQVYN
	 fb8Ub7hMV5/u6E6bo09L7WurhYDUOj6oLNNgiSPxP1g+l+UYMU0+rvt0V4RRm20nvlB7o
	 75T09EUoDkZU44NuVVQYDsRazJMUV7i+seOLmoeNR+Ruqrn63gSBH5D0VTDb/O20REdof
	 O+Rzuy1ynljOSv/nvhCg6zJKFkUqn338ZPkf/2lwasZTOaJhJvq+zWE8aiy7bf22nYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VBOCikgCTXuR2Y9EOWDab73NeQnXxNNw0MBl2THUgtw=;
	b=yoxwOm17Q2wJdv1Wz6z6EkO5no8SrZH5plh21/aNqJ7wDHL4O4B9cKYDKt1St8+qfONe
	 zzltUiKXqTenyjkL6kn7lrKaG6GCYU7XhPylzm/gBz4pVlAoNOCL4zctVVxfG8qEAcvax
	 p2GtyXlhG6JRpGEkSKK373+8PfQ5lWIOO6U7M8v5GG3fM+bQ8TT0tbwgZejlVKVOCltZ/
	 ka0CT6ZV73SioIFNgtI6I75tfq+IYMcVjLCEEMlLq+9fE3c0V8RFAdqOWnbpAsU9dmHfG
	 Z198WxawQui2mJayGuroJT3mNgjvdYpzAHorCj2tujTf83X6Qhmfol9Mhr4CgYhWvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECwDvJ05;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0680C606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0680C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECwDvJ05
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d1f92f073so2702673eec.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485080; x=1799089880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBOCikgCTXuR2Y9EOWDab73NeQnXxNNw0MBl2THUgtw=;
        b=ECwDvJ05lWrqlfMLn5O84b57bQIDkoDqCmaQvqKpTOm14QDIe0LK1eAM2gGPbt3HlU
         43lyBB2kIDulll6UUsgxtUPW2H8zLUQGVihxKH4n4oxve5yOFGF5quWDsEbUI1J1rIk6
         r7W83rrdQ/qMYxOa3HGKDlM1gZNRIM7HCRRiLRXRU1+fngrPPg6JIpbIOzp9LTnOGpqt
         xmrD1DjIEAaPtS+Ynz5x0JSaZ0LMmr/IItQvcRL5I8WcPyiT9vhpysOFKCq9NcXxveSf
         hkKsTDW6E9uP/nl1UYvShq20nvuQ/H1dqZwemlLW/7zKN+/z+11Yn3EUk+/l4I1JzlNq
         pu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485080; x=1799089880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBOCikgCTXuR2Y9EOWDab73NeQnXxNNw0MBl2THUgtw=;
        b=YrC7HGbdPV1x1IgIl0kp7TdlM2kUpoug9rSPlBy9ywxVwzr8tOLwHD9c9bZWqTOpFt
         ITMIyIHpU67Ms57yn6ggjD4gb3iTXL+ytfmIzgZQcdDZvWwehDT6NEnXVXobfcdgu+zf
         fJ7PQ1y9Bd64QdhFNqJsVbtLrT5B9nrf4ac/Q6UdWLkwhc7uE8Oxw2ou7G8mJCGnUX8x
         CqxuhSdYNNmWsqPhO1GMNt372kkc/wWzqVxs7D3y3zOPUKLWXSoLV9FBNxJCKmxdFmoy
         WuWO7gEPNC8CVeDo/mIUhRbZXNDcoB9Jy0bVcBNTfhZ5tD1Hq54sRbGJ9PyJZuc96B2Q
         9Ykw==
X-Gm-Message-State: AB4q+uHIVociZa6+jP3lHjtmnxSbhdKw7UMY0+l5h74qN6REOLvgA7Fb
	3GK8r7ZE3nEabqDPXpai6NmKKPFgzjk/KS3liMUuBldicIQafaE05Y4n
X-Gm-Gg: AZFdTZeVRMb3G4tEideW58E3jHnHXIMcOEMLAr/DKdGkcivkCpBZ3vJJFZ0UbQOuttk
	5LGzA+onUZSs4ohtt8aGFFfpzRPBhYPtQcXHUAersWI/DdG4oQf8ibYi8AdT+BW1Tjp+7oUUrFc
	yd9F3LdkcJRdz+sLJ26ZgHzDLE561fHnSLCGqVqoerTNDy5oMmaqjHaj5qFBM2FluVUejZW0w3G
	4h2HYYS9/fKYvVX7tje7L8BKRvUq+XNQYyeLwK3HFFI2zFUEXeff2RQ/IP1sLzW9ncP4YN47SB8
	pCrCdc/OzyDFVhJJjVL0X4mjwUEVd5OuW46qvPuCWDwZZG7xottGTdQxrSrOwF4jeIveAMWLI53
	tM2ld8f6aRcEYXyOFM0rgKjAdCIa+EjenRys1AUQz5XVQ1GqzGl53adtZFy9RXsXn9f6+FovD9p
	KruJiq/4aRNixOfKNvKJ+JEdguCGTI8S+vCZce3ThHmA51PlciPL0gvDwNblHWOUIC7e5ykMq95
	w8itqPgni8G7dg+5lGcEV6ara0OQ4/WYmaHFrQxyuEstw9O2aNQFWjezTzrRjWm/HXVkT1ip9CK
	I4y5Kw1wkOXDgPuo8x/BAVzyYmdz0Cs0txyFmh+5gcXnsP0QeDgvyhkFaUPCkGCFZaogO9GhwiS
	p2/B6sQnQaThWa6KazKk8mrZDORXg7zg2YvTZdQpjZ+Jg5iw1oal0P6pEbRnwdv+2qV8y6iGmuJ
	kb2biOz6Dqbh3YRvvBdasp2l0wquxnRKN41PM0j6t/8xc9b0bc4FPPJoI3a3mWZficTAao
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr21191610eec.3.1798485079994;
        Mon, 28 Dec 2026 11:11:19 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:3509:9372:5047:63db:fde8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm109020719eec.24.2026.12.28.11.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:11:19 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add SmartSens Technology
Date: Tue, 29 Dec 2026 00:39:59 +0530
Message-Id: <20261228191001.19030-2-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228191001.19030-1-surajsonawane0215@gmail.com>
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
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

