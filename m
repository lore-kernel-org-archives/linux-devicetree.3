Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898553;
	b=kCcRanmNqyWS2herX/Qu56jas4HGVxtc63xPTitv4Vxnyj0hUkSiIMU9ien4OE8kEP09
	 sbeHpiCDZY1yAhI+kdu1bD1rY4Wv8+9jYVAATmhFCBbcdkAmkVjNHCMjbdDC9TKYuS1BF
	 y0VpxJNhKfnIMBqTyUsfTvV/PmII5MoSmC4IY+gS2u/UEKCtKT03Pj0lUI9dmVydzrGS7
	 VHBpR9RAzu2HGjn9oXnM3DmW6hszk2EJT1vCcF6Tq7eObz4ZPYbP5eYJN8U0opC8J1JtG
	 pRPbSAKzSqjitheVGRPVnY8rvrCBR4fvBUD5PASOyWpCWpODPy41ml3lsxc7K3e8DKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
	b=P3gks99eUaJQtCO49+boRT1Jr8a5ER1jxMwL56vPd2RjchFfkrkslQX0wFwCEO2CaCEC
	 H+GdXQxMn8w3oCwHMQweZ/K+3szmbSVSaOEeNpTXRwNOY5SSxBB0q1CNfF1fhjpAyN55a
	 /HfwgdvSDE7Oc2V9rnjwZH/Rvrd8UzjcGHoBnhIv/iL7ZonY+/odO/cOTVBBQZYAYxrl9
	 Oo7I7dN3664LfDacMQT/oSsBuJ7fu165Lb5J7pDe4sV5NUZFWt2G8ZD3Xiw3rUcu1mZsT
	 RO3x7IO1fumHiSxGQxRHMtZxwYbLQy2qG1+Tf7xuFDs05y0PBy80bY+7x87tFdtukqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pjdHT/OR";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30467606A687
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30467606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjdHT/OR
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so17514922eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898552; x=1799503352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
        b=pjdHT/ORF5r2rbpYKft/ro7WfUlu6EMYNKI79+inOUyYnNMgPm4wvFugMJNdEgFrMt
         DadzlHoazsjDW4Ljeqm/qUqLrpRl/CLRNRc7cvjga4wSTaru8MYrNC14yfcP3kayAnre
         a1fUCbCgcVlWBiEb3r/nTrr/PqtjiYmkzLfYHmEA61YQh6Ojol5HwlXUVPwuy5UnusEk
         B9Je//FknxqjaX1EeGZwpDJIolW/N2u3TYy4uWL19LxmDHBL7ydIYHSExlgSMZ5tVWZj
         wpBTM7nppk1o97rj3eXjhGob9bs8pXV6lJa6Bu+p3E3OwJyj6ZR+fu79q9+p0lJgTV/S
         S8FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898552; x=1799503352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
        b=qiC8Z0xd133qq/k0mCIW/dehAQqbhfpzWDBg/6jNGpshRyZ2NO2qaugru2+F4dj1bs
         QLSEx3z/rGtCVQk5H8b4C2b93SNZqxZtvkdwbStV17nHpA6wYLoZcJw9+wYWk/ETJC+I
         07VZ0L5byIlorBoAdLsC17MXdI2YJKi0igIXwAI02podjLYBf50bBHJ5Gohvkjm6Nj2r
         7ua/x/XUOgvq5NI2VgF7JMA7mfjhzZZNidJEycutpvKtWjZilgdjHt7bNQAiJu66Y9Gu
         1X3veEiZu5j7KCcNJW78p7ViAn6lNH3GKaDC2123EDwcb16OqS//gnLqDMd8TxbIUjvD
         9rZw==
X-Forwarded-Encrypted: i=1; AL+hErEro2NMGyVgCNThii9ychOzmoSqlofDytQo8+Rrs1Ve8G9qQUI6wEy5Uf/tFWrQVN6iiT02ungwsQWp@vger.kernel.org
X-Gm-Message-State: AB4q+uGTgStkp3Y0b8Yp0mFWs2fU+qMv+wtacXBjVE24Oq8RzlqWyx5u
	m9uVJs2gwrlbZEo0HU3B94CbpAbOHiedJhPqA3dPP71fip0jCVERgzDm
X-Gm-Gg: AZFdTZdO1WsJjvy5heHIwKx2DAjmk0cWGSO1gmPeH3iRmXTjapB42wJZs5Y8V1ExaX2
	PK/LQt10Q7tgZiXQZw4zVe2aUISCTNhqStKZmq8ZeQOZnimCLlL2wtDmO289zNG6U4rwfkYkkfC
	vMflCAgAxlUjo2uSHIyGYI4GRgEF77uLxFhFd2VwTh8qRLLIEPSa/kgiBJsfUxh1t89RizrDw2C
	VSFo43yjzGqIu311OzZCzqhyBjDEeATT/b7rz9gzYMkHD+7OxfmK+R9l1DmigBHtcgJaQYIJNec
	krudTy9lEy3FCyNSSBn/ZCuUCIl0LVtEvlFKjRbQcgftrbimRvirpgT37jJRelpF64xegxx5Ejy
	Yp7WhL+uMcElvbJVNHXUi1bXjc6Trx1lAjx1angrc5M2zoVxvQP9SHKlhARyeV9/MDiR05ZnNiZ
	g9nW8CNTWpsSKAW9UxPbUHod8TYc8tLewol2kkEdjjn8C3GT9EnsNDW3QnCUiARf8mLI685D1Lx
	suI7h7I5WvDJ/ftyQ+/QH5PHe5RKjII0Dl6esBz7EokOszpGaYCRJGBHyZd1GyDsJBFJyN75CMU
	hkU2tq5fzq/bO/8oMlREC0fQ8T787qYWZPp1gWzZvOFX02KbsfCxybbiWQ9oZ5sG8mYA2I8J3Tc
	GDkCb62+GFCokPKZx
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr53223271eec.5.1798898552079;
        Sat, 02 Jan 2027 06:02:32 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:31 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/4] dt-bindings: vendor-prefixes: Add Xinglight
Date: Sat,  2 Jan 2027 19:32:11 +0530
Message-ID: <20270102140204.17c4ebb369d935b9@lapis-mainline>
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

Shenzhen Chengxing Electronic Technology Co., Ltd. sells LEDs under
the Xinglight brand, including addressable RGB LEDs with a built-in
controller.

Link: https://www.xinglight.cn/index.php?c=category&id=88
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 07a1fb35e1b4..a458854173a8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1985,6 +1985,8 @@ patternProperties:
     description: Xillybus Ltd.
   "^xingbangda,.*":
     description: Shenzhen Xingbangda Display Technology Co., Ltd
+  "^xinglight,.*":
+    description: Shenzhen Chengxing Electronic Technology Co., Ltd.
   "^xinpeng,.*":
     description: Shenzhen Xinpeng Technology Co., Ltd
   "^xiphera,.*":
-- 
2.98.0

