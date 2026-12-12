Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115815;
	b=njkggLUx7pgfzVwWJ1ummHnlvxRfEgcNBP4Ss5MaumGwz8/i5OWdFwnNKWLybkOyrh5d
	 i3x3LOtpi3reJbirvjXO2auOFt21AgvgAjqrfiP3j2v2rovGa+nT5ZHRpF5Ekyy7A4yqu
	 qYD9yDgkzfgIrXP5BysA4qszyv+xZEUQRggKF/SFZlGTlnJhiU9+84uKdxP3gSBncfOR8
	 3tJ8K/zAz5SEgLC0mr4zSslF+E2VN1MdXQv7GjXCvOcL/MUXNq6RAs48tMxVvQx96daHh
	 zyRVkyJOAVlOjtKL2iB3ooVf7jVGvOQaYVVtw3kr/WgpCjkPPA+YL4igWpY1yG+AHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=48VZ04a08PWfLnMTPT/BI7JAgnKJ0+B4WJ+fBQPDefw=;
	b=Utiit/n63XpFz9AfG8YoE8jSa0jOhuywoKEUgCaJt/tPnpzjbshOMnR+Kjolqew3/ULT
	 ABfwAUcifitPZJPFS2M6FX0hB7fzZMoXAQj68P+Kcy+Nl9sVqmPWHQx8J21wC/WQXJMS+
	 DgzRrY2x7iWqaBANNK3TFZA4rm0axt6KoWZ5kjmB8C6uz0nntfHdutfRxFbyxOu2tGGQj
	 /liQtpaS0jF+K5Ik4THLDIw6h+MYue18dj5HjRFKcK2y/LrNIJ/8PPT4RaWL1Xtx16krt
	 7LGRwYhGV/w6WpvTRh0xGtI0iyHcUMWH6ZQv++Os4WmVHAarE52SYFkX8paJrYSC0lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVc3+5c1;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1F0606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVc3+5c1
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so1320805e9.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 14:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797115813; x=1797720613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48VZ04a08PWfLnMTPT/BI7JAgnKJ0+B4WJ+fBQPDefw=;
        b=oVc3+5c1cAQrJjZGcfa+s16d+pkGHJ6QjZmWJv7f+Db40USY+XCQ+RkzU99GrNn8jt
         TEr+Kr+k7zOHEIpiKSiDgPrtm49vilg4MIaC66T8/Xe94BTn58MZiHPACNnfwLICpcBo
         iOrQaK4pMKhXa7ETg00uIAPguhxzFoXDgC0rJATky52nVhG5pFK38xfIm8c7HaWCQAYp
         KqEb8L4VqVgw4CpditE3XEz12iMl73mUlJwbfqCnSga5fyr/VUez/rG21K2wpsN24gg+
         dvSZqY0XxDmZkeL6xCqtj2F71BcXAbz6JRmvNAIW6ueza0cFbu6rHRmGBdpRJNo8J9fs
         WETg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115813; x=1797720613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=48VZ04a08PWfLnMTPT/BI7JAgnKJ0+B4WJ+fBQPDefw=;
        b=AO9k2DHF4Z5+3356yifVemQKlkGudPh/4MrlMkQkRf035W4PEUWgTgUIoxSq7wLZZ9
         J8ho/j92l24suAiCMpH5uv9LT2wDmxrXbcYH61joblg5YMHQqDjliiN/jhb2fwMx1aHf
         5cylWn+3PaAwER3DhJnIt8OILD+Pq4rSQvyY/vMohtsHi18d6F4LmLRXNaMGVbMVrFPH
         pSLD80s60YMBWeTawThMHvnGRpOQTCfjnv3lw9aP6pCabeGRh0LZhR5vRstzYk5SJopQ
         cd6t+TXkRSqKARW+wRdVcBbZNVbRfnd3rxmZia+JTOYegXNSqWX9PWDzLniU+hcznI6v
         RKrQ==
X-Forwarded-Encrypted: i=1; AL+hErEtQbueFyEgsM7JvhL3p0mI3NrqFh0pD234o7ejYnGTbCp8YWc9kXTrFe7CZAO2FMaa/7sgkSlch7k6@vger.kernel.org
X-Gm-Message-State: APuU4Z8BKJ7QyoU5CMBYLnSyI4jHyxkkOeB87e0GhpxTqcIzK1iwzzgz
	b5KkiGKmsgpoeDqxQEzvqVC9m0HOCxKz2ssdh7YqGXY3S4eSsNdlseRM
X-Gm-Gg: AZFdTZeVhqN7ufwEsOZmbwhbd0An6HZmHZEbgpitcSlqnTZkTqC5kJ5yVZs0eS+5fC2
	05EwHiOkzKx9VbQRZajLV5RsxjwhC6f5aCB599pL4o4FdH6CQSBnTMazz3q5dRzqKqVlYiyjlIS
	blAiMSF6x02xNihECN3nVO2PWEEgNLAROedB6aRHPvRctb5tc4wfCyqcFF61fkVIw/hNuSGzQDP
	c7WL02dJ7Clu0iOOuVvea6LpbvR8oEq/Mr/ISOo5dR83OzksdgNHiMnlgRzlbkVTVN4swz+It+P
	eF31gAuks/aszHFDvN3vbg7caughZnJdEK1sS+K5Jj22fZ/diKcpPVgXGFxcF71aSqbLsQS/VVP
	+NjpMrX/efHqujkWKqISLPAA8MeygCgYXwlkmufb7jkGjs7aNCCF5DaiLMLgRZVaTCD5fqMCzEN
	j/k458STcrArXO/OFof+LkbSYejWyCPBSuYDdW2uiHX+X8T245W6UyrBIU3HVqwEViO1pL7/YPP
	LH/LW2aP99AGHDPD4L5HQX9isml46oiFqMgzv8Ue43QasP270HA8v4LmSwXdwZs02rIndoGoVWC
	TIuiLwrwBg5zFqpkExDAzZiQMEtXmdLDekcxZNxIEVRHTKwqb7WnupB1a7iWoq/8PO9oH2ZGpgw
	6
X-Received: by 2002:a05:600c:4594:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc31c39515mr72635485e9.14.1797115812823;
        Sat, 12 Dec 2026 14:50:12 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:50:12 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: javierm@redhat.com,
	devarsht@ti.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Dalian Good Display Co., Ltd.
Date: Sat, 12 Dec 2026 22:48:13 +0000
Message-ID: <20261212224815.548589-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212224815.548589-1-pmazzini@gmail.com>
References: <20261212224815.548589-1-pmazzini@gmail.com>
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

Good Display makes e-paper display modules.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 71c4fecc30a3..c0f19ab85915 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -698,6 +698,8 @@ patternProperties:
     description: GOcontroll Modular Embedded Electronics B.V.
   "^goldelico,.*":
     description: Golden Delicious Computers GmbH & Co. KG
+  "^gooddisplay,.*":
+    description: Dalian Good Display Co., Ltd.
   "^goodix,.*":
     description: Shenzhen Huiding Technology Co., Ltd.
   "^google,.*":
-- 
2.53.1

