Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200258;
	b=Ji5GVyAYLGxXNtsVyGb3V64Ejy/OYWjROK20MI+VymuO6yfS2aZkr0gaEg7VIbrwlfsU
	 p0mRlLt9D5HEC7XN1sDgWu6vqHkFBMwPI2V7up7kVTOGA7Y55qhHCbuW2NiiFUmfirrGI
	 BZcOT4H8XFqrjcdLN6citT5w69JvjQuCnGmFKc86qNCY94XP+v/UQfkdQMs5MDkWQ/BY6
	 1ox1izU5CObQnDShnTniLKTUc3xZj8m688BfATJho6WAKOkXCGpr+D3JYrR/odxaMaDEN
	 zmOreU+xHF1Rke+saarG/Xl1/DYbNMgkbZNHUhXRrbFoIGX88B97svSov2rDKxKgQJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
	b=Ws9PEIknG3kRq0nxhdR7dq5IbUA1kQHjNUrz2cY8sx7F2BQvYfT2bGUZdkG3duGz1Huf
	 lGhFTN+XKJylOkyhH8EllKMMFMZggcxzBCMOYE07n3Im6Qa+6OB1v/0iGHTuiWRBeLa9Y
	 t0sTyxTPk/LN3P30pD+u9Dxfmiyg9N3+hBaE7Xm1dsiN/D76H90g8OfOlipRodeINPrFN
	 ZpmZPpnCl7o0KNIWM7Qs8cwCxe9jDKMbIXNYpBTR1j4fwcfjrKRlAYdYo5J5zn7SFLVqU
	 M5ttoI620vEPUjT+pOI/tHH97NZrGnPA1sTHOnts4brvgR0BWsPC2N2SKWvk+hdjQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2J98Udg;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65A6606A33C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65A6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2J98Udg
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc751eddf25so7837817a12.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200257; x=1796805057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
        b=n2J98UdgLDgzJIGVS9EqnAurtCa+3Nlr9rYJ7z/Cq4PuemRatfCzhT/KivOcvTfqqk
         mXHTRofirPm2avkPjm92ePKbKiKz8bNS9p79qgLwyv4lOXvloOXgaMe+rmb/Hdh1NveX
         +Xrsw399xBWzgdRfhHVdWAck83dq7UFP1vmS3L4w3MFhyaLB1alCvMSypsCZBGYJt9Z8
         b0rIVQccqHg2U/wvwiK8AROatpA916LjT2np9yqB249GUFiPmKSP83hHaQPeuFihqWdT
         7Tv+6ajZA+/WzrUw/7t92p/W6elQNBs5XKCfipErrml15Lr0xNRVRbfyWkJ/3PkD9aBG
         Hj9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200257; x=1796805057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
        b=HvDzWQk+dO7egLfUdIDpA3XAwxio4YL+KWkY7+2mxkfHWJbm067P8wo9zKfJOkD+j2
         iDQZ6zLuPBRI2W4h5qjDprjJdjEZ5rB6ABMQ5rOB2u0lZSXvFivKFnPDghUGtpI03ku1
         qIUR+MWirA8V2N4S6sD9QrYwxCni9y0dljkKtaFLe76fBqndxZTW9MHLuFKcdDrLw+5l
         0F28OnGuS/2Jl25xEPAOlzSmLTfv0NrLoiAystbSdq0r9BPHtXTkk76x6cdJgSrMK6EY
         fYk4/NUBdk67jz3qhnvY6oa0OH9oRt3SB1t0juq2/KGYQAV/wfGU+qUFHCUtXs7FRCXW
         9dhg==
X-Forwarded-Encrypted: i=1; AL+hErEKdLje/ja9qdkVFtuYU/O+3Z4CO9PvhyjuaA7gQTfjkvNHARtXuYKcNn6YLJeQZBmiDJUSclcXh5Yh@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z77V+oAidDK1OKmXMkKp+79KkjYeIKVrdL+ZgRFd+HPqibeeY
	3ICd3G6lOv+jHl2wgql5wEK4os0BWhzQXWM3f43XeEZzuHUXdHNwPqpnwC7j/6ySKP9OaQ==
X-Gm-Gg: AZFdTZdJKc9G4lwfvyWBNJoedywWdbiZWo/JzM0jwTXBVLFaKs0HI6FZqYx2hdfKmK2
	WKGN6S/sbrrqXN6RSahB09k8VNgVseBtkfcJNN9OoK1oK3Bx+TpNDnP+VHNR56nV9Aik3v9Pi2e
	91Lwhr686afSlM+xfLDcWEjQbCth8Jh/+Vqc3+QnPscsInFSDlQsA8MFN57X9LFcNm0ULsRHgvv
	8zIKJz8sTIfhceAbpKiP34cDL+LvwcKnf9GjGfNGUWLt5+dPE7stFS7i7KiXtLuqlAsSXS89HD4
	XBk4r86zjVNLzrXPIyhk2e/FfElsH2LUTI9QBOIcWPHXTTjlkUHMI6yGH5J+1mEvx4/pe6wPOEq
	zeBF5io5QYimhv2UJRHxX1x61rScZGJ69Z99IYkq+hg0uYMpy8WIoKdWlIgWP/KHK+YQH9+yU/K
	2j63wCuHjEZR+BBYvZT6mEBVmP4r1xSlb2WUPO4lSJKeMdvkGPlkLWcWdeTIqiBcUkIv9VTrfmG
	KFjP2upHvpzOg2HDXgxS/tJ0oDMa0MYij9yAfxmQlAQgdcZ2/AqIczfvnyN2d26i9cgYfV7k+od
	b0lahMFYiQBI2ZzJVUKEuZ+q6Y5fOwcPIw+2Fg==
X-Received: by 2002:a17:90b:5546:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b41c935639mr43255947a91.46.1796200256870;
        Wed, 02 Dec 2026 00:30:56 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:30:56 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: add phytium
Date: Wed,  2 Dec 2026 16:30:44 +0800
Message-ID: <20261202083046.13304-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.54.0
