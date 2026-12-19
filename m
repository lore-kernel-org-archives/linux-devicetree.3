Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695674;
	b=SukMO8eS+o/viit3n9v0AnTepD4rXXN/2KciSWwjVJcPzTX9KDaQO++pEPFif6CEpAc1
	 AItbaE5+Zjb9CUdDFM47cpcbltYwOmKG0DJiUew+G3kz5QVShRioC6OxIU9VwBOQXYeCD
	 iV0PKEVbO/3U4PnwsZ6XmW+4zvqtDDCWZ2eRD1Mie2zxLR7eSzivB1h0xJ/IHViu5ZGNz
	 LN1TChuFHsZqbSq11/d248EL8trC/n39w5W4TF6EVtm68WywQS3OrVts2ZYX/wBPIUqcX
	 Fhv/aiyZzGwCAR0LAUvzUX0Kg8dfwCUpRpTOlWScTHBeje1HeKP8kCKIE50ftwmpdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
	b=tjAQCbl4Ni4eOyuvLJi0gqPL+OnY9zBq/wyW2xl3x3kwT1J77+X4iBdvo9ciehNOlN+F
	 EmrFa4gpLc/GRJnQJ/eHwNzrf8bx9m5vr6nsxWU680oRpCfbi6O2qgziq5y+hNNoea4hA
	 2RQwmBilprAl5KcTdLtoEu5NOX8uvJJkRcqZRffFGW+5cJEHHihe86Ax7S1HUWShzYFpx
	 34S0ES/CeAoqlVjM0xrf73U9vDcx2q3zdNkw9lFwKbL0z/s83ZDaL+GjAzh2/GZxGUmnO
	 nKclofeanpEqwBIX9wvt7PtkhduSsQGDZ7PFZ+OEsIfa2qLYafRoOUH444ABoVuRQ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oIIvsBC/";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C580E606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C580E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIIvsBC/
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso111192a91.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695673; x=1798300473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
        b=oIIvsBC/uQzU7aue0y3Sxqz0qEponWCBvzkESYLNkda1KjzW4uA8be/EpQV8xHeGqo
         QEvUnHdyX2MAW7P11od/nbjUTL+Y8bX127os4NRJzsWIazMlnNDqr1eyx61Lw1Qphwf6
         fIdORf9TMNdtiYAEc/hdhYY8pB7MF43lxkXdOXEEefSIzjG5bBq35XcX6VJPV4erbJai
         2sxFsiBPAor63GaZX6BsRzq7GobWpy1bvLYVWvoxw6XcFYDzIxLsXiOF1nw4tJg2icIK
         pzlt0JkG8hh5AarxS7GmN5SjDFwRHCF/xB+GBxlxXebxKkpBptms89eY4ZEgRfN9mjpF
         Tk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695673; x=1798300473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
        b=quG5Gup30DQj8B8yd0hr1sCFHIdh2qy+ym7s3+JaxTUYqgNO0iUfE7JfdLRP32B3cY
         EAw7CrjON/Pewwp738y7Ex8zui5ExiLE70ZvgpwoXNGWTQBOjVlW19tvptYp6onf3Uvq
         Jv9R+7lCL3V5yN/WkrR3wPpFBInR74sHdodeGkZEFqq3xZ+iDUx6vpUdT3r8PT0A6vU0
         0Yc2LRLeW3SOkILX5Fnjm5eRfPRyjC9Sc7R/8JAhiN7Nm599B+xAk1ZQmuegEJq87V+k
         Ae6tLiWO4j4pJSYaSR7vwVEWLd0EsVlGxV95nt0yPWy8vP6rDaO5zu1i8sO0rpl0dn+E
         hPog==
X-Forwarded-Encrypted: i=1; AL+hErF6hgNiTiQh6puyV3AIp6VWmPXvk7datb6LLslsMA5oE9i4lfu5Q3pZd310k5Mw82JQDMEZcBRiU+Kw@vger.kernel.org
X-Gm-Message-State: AB4q+uH3taLZBhg4WTiS+x0x8Qh1VPJI42uenSsy39Q4viQZ/kA2FpEy
	9ZI4jWqsXqRfK0+Cr7tJKPVUSD243156UB5bLXxH5McfvbmPKR7xWIiZ
X-Gm-Gg: AZFdTZf2D284C3y1HjGFh+eT22hbvkPC2q21tgiy+dmaqq/gQABX3zs8B8IK+rwBkbA
	Z8V3dZulahQn6xBmfao+bEjESKWbVOy7y5KmpOCyuUcVGRmg2RMm+tuiwJr02/aO/8sB7xFfm5d
	wwAQFGaLyvWupY9SF6/Din3yCBZzRPvrTAO560uti2NUsgclLSxQmYK4S+G0g4ulFSqFkLE/80m
	7NTmGj5hrzF1anYzWQeeuuhb85jEOh+rI7qHhNCZfQDsbXTSV7/oazGMwGg/u8WqC1YseY5yTgS
	/BqlCCscWgUpLaMWljXQjGZWT/jk7LmraiSGEfbGLqD2yi5GWwwfB5n5UafFU8KD9gQTT6Hvtaf
	nYIIOoU6U3izok6UiNBtOLgmmFfEJm0O1D8jJPK+J+LR7hhBU8fjC4eBHphdbm6jzRLF/hd4rG7
	D6GzOhYFU6NGj0DYtNpwZ96InuZevW0Sx1M5XE+iffzOEkGnm1Sdl2oC3GbOJonb9hVO2YGJ4U5
	7amRXcY+pF9JPog/A1wBlhejVzsNhFyxbQClnfFZeahT8NoEcfdeoYKifUW6HXWeAD5nD5ymyK5
	bH9YqkZuYbzKG9ZGl1WbRJSZmjGUGY3c76Sz5aGmICYaC/95WOHnmAzavXM=
X-Received: by 2002:a17:90b:510c:b0:3b9:b5cf:2ce0 with SMTP id 98e67ed59e1d1-3b9b690ee01mr1696259a91.36.1797695673189;
        Sat, 19 Dec 2026 07:54:33 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:32 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/7] dt-bindings: vendor-prefixes: add phytium
Date: Sat, 19 Dec 2026 23:53:59 +0800
Message-ID: <20261219155405.37268-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..374568acb2c7 100644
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
2.54.0 (Apple Git-157)

