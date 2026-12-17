Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526374;
	b=sskiPnpVLuM/HkCc0HUHxKfq9WKIwVjOYoJwQwnuh4fhsMIm06g+TrKr2+N99P+4+Pi8
	 xAK1LDIM4Fx3uT/4wdaSnsN1+hgBBxa1xzKRrDFaTOYgPKUVA2uHKPmmQENyHVxF0P32C
	 kSmeuuaqUzrokulpn00lnrSXOYSqjxA8obhwlakfqR8cvZ3WpgKyRYhC/eFSGwMqrWqUn
	 u/cur3a0zBe4IIG4L3IajhRjbpsjAj5fSwynh+w0p2wg3UovnWkh4RGj4FvGOouEZwWNm
	 FavxacvTXJ1znai1lobEaMKCEVD+JkiOHbHfnjTZzaJpoF2c00izxK0AQYO/IdAJK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
	b=i8W7/1RIQiQmDl57E/pr9S40C5bH5wQuz2+c1EILio/gctXdaxvcgsrNgZXUyCSYiPti
	 Pfq7hj/hizeSfGZaK+OxgAlogESMWQyQL4wWclqzfcXG6spxj5AvGFVBcsB8lkL1HZ32H
	 5bAIDTKEeH2Ak0bmqPsg2iF3aqi056BVXKY7A+3BVr+nq8V8FM9d0cK3i6HxcbtmrXT7l
	 d17QNj2zKKyRxodJd0t13xfphCrzsdFDUgNebALYlD3wAZpGhaUQHL0Nn4LXuJGV+3/ir
	 /n6SkZ6PQaDaAu2iqAddBQQYDwFk7OERFJIW90PhcWThyy1Nzux57LMhG0FZ4uBrtkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEExdEBG;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CAD606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04CAD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEExdEBG
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so1609465eec.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526372; x=1798131172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
        b=IEExdEBGvTr7Q3GZQbywE/0CzSaUW7vAxplXoHw17s4fZStMt9WK5idgH+XZUSZA6O
         fubPbjme1fhalDVtGsXRLykehA8RQPEeFb49iQO43V30lw/BhQ+IUWhe9b5Fat9bWIlJ
         PLrFVWmUfW4heOA+1WiY1fHCEvb30GSpYX5+Nos13qoHC+fNaVieh3FGk2HYJIuuZCcs
         89hL3/cPPQlktgR8m7NsYfOFHZ/2Xbr3C33VWRNvutz5acG9rDcTeADaJclvfWejhTgN
         m810emDujHo01fn83lFCfvXO1XGrSCqj0qWd7KK1D10jC8Qw7FN/cCuYB7cSPpPBpGCp
         1G1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526372; x=1798131172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7X4+b2gI1qVa01p4Tuu3BoMcn8Cev9TpP8fPG/xYmA=;
        b=baVWnJZl/da5S+VV9ci5VhGMfGDx9g/2GptRpK80kGj1aPd82eEQ+KzeOexnZgpmnK
         61KCCFsyINWkZ5uD5bW9Qh/kqvARnU+FBjePzXFQYoI2NtieYR4spuPOLi6acyqa9E85
         liqdgidPYChVvqHbq5PW3lM/+xTxvqGE+au1sbkwTDlhjSXLZ1GH8tFGBW0V6TB4CFvi
         HVlsAtSacafwb4QQ+10jCWW2sFkND05mjW8q7Sp4A///BSEe311v1VwLdWQfOEm75Ih3
         SeIq1BlTaVpgAHVaKZXUDrAESnn90G+Phx9/d0onWGgj26TSbJCCTUQYCAfWQl5FKyk3
         ySzw==
X-Forwarded-Encrypted: i=1; AL+hErHEJc+fE3CKqjN9DBPdm+8d9hYqi3Xv4k2qiWyE5WkmnsxDfe6Pk41nye4rwVm9acovVrfYSzZrS2w1@vger.kernel.org
X-Gm-Message-State: AB4q+uFrJNQ2VjELoayjd3jToPWNpFgRM2fQEzbM741QAqqZclGXcK8X
	DbuqB51HTDPBW6uIPDMyYnbeYihUjpIDl7I75e9E/QXPYbAHPn0b/UJn
X-Gm-Gg: AZFdTZdPv9e5MZi6AESGU5AQIa54p+0WEUvzyJuzIkNl2grYV0631NpjhtpS8p8yKDm
	B5/vLxuLm6m9ugG9zGaP0+M/3Nl0xqsuic5F6TbQ2lMQxbrFjSuHZAE1/9nO97H4Bm6TxdB2MqI
	6MY3moNCK7/1tSNra3OtXMML2WWG/U0zNDcT8lq6viXOEKED2HabLpV93uPo5ME84lH+lcSTwVI
	gXJA6oJAqI5HaiAkKl8Pqw+G8ncGshgiD89YXnj9/IXMDSEuO0K/SocmoxiIb8wWEFSn0sGo85B
	52ukp1e6gSzeQfvLIBR5CcSeLZ66fKgBz+aJbHHNzkH4btU4F3fbCDHqPpai3mIn2kyyPhUU7fp
	llXcQmUporLYScAh9H8Qd6ELkrN8z0xSymeQcHH/wCCmfb+LQ8tM2jmndbpVNb5aEfWmQP9zkqu
	bCAnBOSF/lRpqeggtHQ631BYGO8t5Y8Vkwh0zZLh4jlxI6DaZyx6Gzgo9b89xkd8irTsN1eoabH
	1sa43PTEHSImXX4j1vACKwaWVa1SGroNr1zoDq0Anegxgjk+rPg/Q4DnaCVy5mKJ2nHD1xZfjeN
	/ixIuyivCWO+pqAvW1M9dycToZQ/lC8VI23r7dSwH365K+nTZuMnghhOMmk7bWUQSMpVfe/oYNe
	JgtzX14YYK7k6YIwBWD0LzQ==
X-Received: by 2002:a05:693c:a795:20b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38a725f689amr2186801eec.5.1797526371939;
        Thu, 17 Dec 2026 08:52:51 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm22600755eec.27.2026.12.17.08.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:51 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Gedu Information Technology
Date: Thu, 17 Dec 2026 16:52:42 +0000
Message-ID: <20261217165244.2284702-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217165244.2284702-1-weihong.guan@gmail.com>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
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

Gedu Information Technology (Shanghai) Ltd. (https://www.nanocode.cn)
makes the YourLand CodeBook, a laptop built around the Rockchip RK3588.
The prefix follows its website, as YourLand is a brand name.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- nanocode (the website) for Gedu Information Technology (Shanghai)
  Ltd., instead of yourland, a brand (Conor)

 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..8d3adc1dce 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1176,6 +1176,8 @@ patternProperties:
     description: Macronix International Co., Ltd.
   "^myir,.*":
     description: MYIR Tech Limited
+  "^nanocode,.*":
+    description: Gedu Information Technology (Shanghai) Ltd.
   "^national,.*":
     description: National Semiconductor
   "^neardi,.*":
-- 
2.47.3

