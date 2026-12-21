Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813964;
	b=gDcHqMdpZ6kCkucik0KnKoczPMAWUi1cit07hFQfNpm03hsSqCbxE72W8vLKgzdxEhf/
	 nakj+oM9ke6cmG5wS98yqfq8aGjT9W0JCa7B1gao3VRopIXOvFMJyNggGF181Mgm2R9xp
	 bbfYFigXlq0ClXDIP1Lgf5kLLRyYURtNXWdyTt/F9Kd3K1GtoWmtReuPF+QH8viXOw/Xu
	 +IYwS1crzezHFcUimjAGBoFUoogye030JFBUdBHlkEtSZ/VAjq4nGMG4IbM5FwmwwrB+Z
	 7IFFdbxEEniEnQUf4jOpaLup9djqTJW/Av67Yc4401rBpCFsAFTtS5TG0glzLFBfRsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
	b=5iEio/E54/1FYwjDxXzCPv5wyMPQQwljBNJdnPodJsO/9DRiTjTVsPnhQMDgmVFE0TWf
	 g9ujOTssTShCMsExao/Gj48sA0vG0HnjETsxAv29aZk4u/KxzpnBGsQJvFWInoG1En2bV
	 v7jxrNVVoDMfQvlDbKwTT6a2JcM+TzKzojwHmb/l1DO459DkYMcEgbA+TiyPVd26g5SyO
	 vAw7xsuBvpekym9r26VpxP0ehloxv3nzxEaY5Aw9PWyloQy7QWUkr2cS4piRNaslipB07
	 Mt1yPspA9o9+/0zvu7UxE82JhF+oaaWrQA9BloGFWQ+eAMBmaqf/f5ad+myPHHefdaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BxXog2j9;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DA3606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DA3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BxXog2j9
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2488473b3a.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813964; x=1798418764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
        b=BxXog2j9fMTCUfM+ESsAMhF1jrDDT4C+qqWcn84cu8CUM8hOwOCXVGcuKY+IKQCchG
         +LCF1rQHR1naDUn/e3e2n0PgCZUz5BOzMyC8SbSQK2LZ4t2RbUyXObIoJsvxll368Kus
         gM8am02f484wIgtk4GMqekIvBhyJ/eD4OyJxqRNUO22slL5GErJLDjgB1itiZBcqO9GM
         vVQHGM4K5AK/Txp+4eRY5klNtSj3KjCeeanGdhybFLtuE7zZH2gjqANVo5Wsxp7CobLT
         ZcSmxTINoPORena5dKsNJ9nJagvPTsanI2oMR7MYI6U9PmgWARXFBW3GRvZj1Nil60Sg
         IFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813964; x=1798418764;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
        b=y9mY5vHsZe7saevPYVZRlEQZHkpVxQLgLPbSI/Ybg43tXKTM4BDAGsSbRju++2pRht
         P1ZGpqrMHafMgcniQchOtbKwcxBFCsnl1EzoZ7Pysb0SkQ66sQCLQG9tIp2HgIBLyDhf
         3vwlDWpvbtD5VcUoF5HZGjKT5n3kz8MkHDMdR/PdWWIFiRlYWR0fWwhgOlKIsrS0+IkJ
         LNPJqmPge+a7uJwE8Jg9cFhZcVVTcka0okLl8AjJfEUgFupEQZi6dJQ95U6gLl01+Y9f
         e4/i2jIx43xXxOPSZkelZLBzbDzU6kKmXxAvg4U4SLjGeqWWQDD/5psvkK9ZrvdiktjT
         RXGw==
X-Forwarded-Encrypted: i=1; AL+hErEH9n4Qs1W5cw4nga4K9ikTGtQro5py+pwiLdRgizrawEPaYBSnHRY/j8ggA2ii2QwX/cQSMAzAQ0dp@vger.kernel.org
X-Gm-Message-State: AB4q+uG5AyW+e+ImkcOWhiMSQxQyyg4A7zrmsKwJc5bZoW7rmhMbRhkm
	GIJgj4PEl/pVlMxrdZ0FqZbWdcRNPj95jgz8Jmhd1X9unWlTTMfroS5A
X-Gm-Gg: AZFdTZdrNJAooXHFzNzja1QqLIMcYwXMDvkno3NgmPZ6H6ZN64ha2f+AWESk9nJ62Ix
	QYfhsywbko9ZoUiHPm6lsAWpK4H0KUYz3BEPWZIrhjOdNxoiQYcLW6CW8hiazZnWL+ePCrR9w39
	/pYjpzLF+SWVyD5jcu6ucJMfL/mao8dzagFhTSphtthXUYA8oB3fGLQ4EE8g/h6IQTrnhv9Z8r3
	pHuHj+v96xEKqaQ0mE1Fs5+AXYAIvKhMbv+jGUrsDq8utBfgwAPfl0cPbS25OYFXLjiRD/dXlYn
	1aaDomW1cfq6I/4y96rPKCtxbPETPnGEefCThfn0LjCw8NPZzs5yFod/UEl5BmiwAmnrzOiTw/y
	sbIvBDNW3TlTLU9UhztOvTF/hg78rHSVQ12/t/pFL5Hvwi79o0KDBaLY8YZMYaBNND7v+NbmSju
	2MSVgGPV3MprCBiDwQL0cfethBOpNO+ulv371tyVc2vnrn2jU2QNRkD70p8EDhQ1XF1wjVosQaL
	A4t6YPL4c/EvOR8Q7YlS2satr2RLc6ufxQgk3lZ2B7bBXGmK2hochbk4zs0N94OvRoZj60mIDeE
	MwjpQ+avtYdmTIttLlE/WL+/XK9ngcZUIC/OlIIXwA==
X-Received: by 2002:a05:6a00:1701:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8f246de0a20mr3956632b3a.51.1797813963761;
        Sun, 20 Dec 2026 16:46:03 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:03 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for WalnutPi
Date: Mon, 21 Dec 2026 08:45:31 +0800
Message-ID: <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
Technology Co., Ltd. Another English name is Shenzhen Zero One
Electronic Technology Co., Ltd. Add its vendor prefix so that board
compatible strings can use it.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..f1d53eaf9f 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1887,6 +1887,8 @@ patternProperties:
     description: VXT Ltd
   "^wacom,.*":
     description: Wacom
+  "^walnutpi,.*":
+    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
   "^wanchanglong,.*":
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
-- 
2.56.1

