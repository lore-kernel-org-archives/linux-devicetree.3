Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019545;
	b=qqRd7NHA6ARUS7sbEc7oKAio5Ri1vNaSzMSh/dpLR14qGuO+w/gT+FlOxADC/LeMET9K
	 NOeQ94PNbDX3XyeGdxbWzxYYlw6i51j/c2AFDxXB7OtpmdntA85tsjn30z8/YEkSdXoKc
	 Efe9/gHv7/A7nEu2co5HYEKhA4Ea+wYazDdfEej1DX/nZ4C8CiTvb1PfX6d5HJUfupMrE
	 ReQCi+4tsTWQTZyEgRbByv54YXtDTO63wa786RQLrAONY6PfL0WlD1H03Wnp735bCsnUt
	 SPVQeuvLC8Mxy4Fjy+qRZswvEhHHd0ebwMjaClmWSVOK0Ilr16wOESusPyaYUILGLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=;
	b=Hr6irZTMZDMF8s04VbojC5m65rpHEQ+IiiZmGFa7/entlksdn0CKGjn6QWagvv9sS0Ob
	 sQ3JV/DaI3fDjy7cqkX9pOQe0E7ZL8mMeH+mX3T56k6inHzQmlUlI4mADKM+e9OGFCmpI
	 bRTyBArpBT79iPcfTRKYQ9TQndv1HrwZf35vWjUEkGvyQ2frL4sqKMizv3W36PHZIeuM3
	 93M2OVLn0nMwNvefeqW63IArAktKyYzrcNnQAC/bhctw4/UpRScF3uZsg07/lM+NcM+Ju
	 GT0CtpR/Uf5gjhwenYwwK05K2Um8R11XYMclO1Ih+Ziaam9DdWXyKV8nLHXEEiXbmhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipuwSfaI;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5276D606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5276D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipuwSfaI
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c336eab8so7126282eec.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 22:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019544; x=1796624344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=;
        b=ipuwSfaIGbsREiNc8/bp892FmBHn6pzpZD7NLoIyCNOGEeyhbnv5+UyX/vJWr8KiRP
         Sax/4b2wrWjWDhU+O4t2HclwNFzQldsXrmyoFAUuYCWB57Aw92xf9rmhGC+2pXErOY23
         OsIHhviRt/aVfzDEOl0lLjaCwBgD8HQtvdcVC4ziQe4DbMh42oxiwWQWqINTl4j4/dua
         96Omnu6hy6F4tNld6pe9p7YIGQyFkNcF0rlJlt1GyiYyNq7GXU9bC3t28y6NF2Q21JTW
         JO3gsI9DyGoTs8Atgy67MMcrzk0hFjd3fC1ySyHu8hk0aq0XoFlP9gfSaqAmCN8+8BGu
         2hOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019544; x=1796624344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=;
        b=v7brRHrRFmOwzKj+EVrj/qNKQ8SWq6NNjHfNJiwlpj5LDUEjOpRReuYmjXfHQNIBiK
         KuJHrtr052okXVPu83X9uzoGd0EGtrS0a4bKbAqouZcSQDl/pLz5TO/ytDgEb8czFjHK
         UfQWi78CWUk+HFupZvXWPWREqJGK1rH3fFlzWSjY1sV5DxN2Axie9H9z+1S2bAE6KMgz
         a8JFg2wmNRr4PLoz0Ay7Ztt0TdqKQugmSWBFeO0ZMXrF5mqM/aVcQfKw+KeUhIybLZvk
         D7XVAnEERUEWpuzAgeW8JwKXx1Mq7AJOCEqACQmk5kjhnhvNZ5eJoFhMAd3M2QZ1vuwf
         cf1Q==
X-Forwarded-Encrypted: i=1; AL+hErHLr9WZ2T2JGvb4QTYczr/bPdGZ5b4DNPzZw9GLO6AEu0x/H8UXwoKkDbz81fPtHZJwN3ZF6iyoj0ri@vger.kernel.org
X-Gm-Message-State: APuU4Z8qdcr8wAxPRP8x7KKCHMnEjw2Br/a5ULPTWRs/GEO2n2UqaVB4
	ZjDmmPZibV9wCLCq81vJctLQCayrEHQw7UeKdcHtIPo3kf+PWlg5NTLG
X-Gm-Gg: AZFdTZfycJIDZ/vAAi/wlaF0kC4yloFxjm1rAjp1TQfCCaf4DsfW9QlMjNaQUGPSduQ
	2KR2LDpZEZkIS5kgbeK+A1BBLjRYSdW69gUTJIXJQT5x/I6g0AqEYBRHFoX911/4Dt+Zej+DP1I
	D2aQfvfoWZuGCpqksWsh0Lo0JDDWgL1VGPEgX/iOEeGBynW+hW/J7Iac6zApVjlqfvdi/IJMXfT
	VGwoN1S94qIHV3c2WrSEDCpJR2N+/f04rCZr1XHO0f0uymnJKL4OvZhNjsrw50iu9EYvVByJ0BK
	mvDeqsggR7T/5kp2FSCcEYVWZl/I0ERNz7h0180y8n3vpX2dj/OJ5CYn4LHSGslW1VL+YgbJ9hM
	SzQr8snV04tUs8i5h2/a0YsdOGS16WJn8OgM97FpBVGLnLd3kBchhnyflFf6YBisk45mtbJlbjf
	DJdSoY6HxYxnUkFtpjEYirUTlCJLlP2g8lospuYk2te1ZwKC+K2skI4QujPM9XUKtFZDZGDFNht
	peRQN8g9LLgmOW1/WIz1XeeFdQnpdgznlVboRX7Bwb2us8cUgaiGsm6r83vr3e510DxDb/UO99Q
	1kY6FeFIhqyAUHmVKUGyXQyLl27jaIOpdxBCgGjc8ZjR
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr29659547c88.4.1796019544186;
        Sun, 29 Nov 2026 22:19:04 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:19:03 -0800 (PST)
From: dineshkumarv85@gmail.com
To: Frank.Li@nxp.com,
	robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de
Cc: daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Dinesh kumar v <dineshkumarv85@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: Add ADLINK
Date: Mon, 30 Nov 2026 11:48:18 +0530
Message-Id: <20261130061820.66437-2-dineshkumarv85@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130061820.66437-1-dineshkumarv85@gmail.com>
References: <20261130061820.66437-1-dineshkumarv85@gmail.com>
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

From: Dinesh kumar v <dineshkumarv85@gmail.com>

Add the ADLINK Technology vendor prefix for device tree compatible strings.

Signed-off-by: Dinesh kumar v <dineshkumarv85@gmail.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index e467da45cd7a..162a4a9d8c18 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -68,6 +68,8 @@ patternProperties:
     description: Analog Devices, Inc.
   "^adieng,.*":
     description: ADI Engineering, Inc.
+  "^adlink,.*":
+    description: ADLINK Technology Inc.
   "^admatec,.*":
     description: admatec GmbH
   "^advantech,.*":
-- 
2.25.1

