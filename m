Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640105;
	b=3Zcxj7vzT8rGVNCSVzh0pf7M42JSNc8kRGG5LgziiW04w+h0v65W8Si42gJrshS/kPIr
	 O3GF+X4DG6wMrja/RqC4OdezQE7hkKXeA9dRHmuI3/8FN+g42B6RXF1/MCNApGZ7J/oh7
	 tPQQALp8u0Mn5eS3bVkrIdkL9b1maRF5xLwzQd0T7VkcWrmv4BprZysxZYd4PZgPJdxDl
	 4wF1qHk/bj2rx3SCVBOAvJmPXf3t5sF0HBQgdwp/czG8Ooe16Z5rfyKvSB+vwaYDKopDA
	 hk8MDY2XQWlBksJqq3sDPqjLLL+Nb3vDJRp3vjzlU5TCi1mMcicu1mSov5gsHz1Tekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
	b=ODSHcX7P1SFMVIjffRY/zuD9pzhK5KK/hBzf1LTIFqXIzIHhrxm9DMsXWh/6Eeic3g1+
	 8I4na/cJQi4hIbEMKCQ5d50pwEwvkGB+zWBF24ODNgUlzjaKuIBOH0ZAl8UK7DKKJDT2T
	 12m+Kja9p9IHXaMZtL68mR/nwguN+iWJCg7RM7r8M/bKIAdLMg5g3ADjE/1qt+eewXZTg
	 wJusWxFWAWnMk8hJoA9U5kgs6eWWykTMWy8E+8vHYGDlQAiiyKEdv5xDOOqQgikHVezd+
	 KjsaClNjJwT0uLwcuJdQJ7N6pxDvJdqvDNA7PMzTfCycle9QA/XYQCMvz0NeHubcw4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4H8HCjz;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8320D606A687
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8320D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4H8HCjz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so11023657eec.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640105; x=1799244905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
        b=a4H8HCjzLUKToRA3spZqLSZYYCbSzYOWoSjNkr6drabWn4aolJWdno7R9aqTsuX/Ni
         QhaUXj2hvXnd7uvsIakPI1+bgb/cSelDs6e88FaWwzonCxBlGdoVo6tBmyKcmD18151s
         enWfX4OiAg+GUnz8LhphsnimJmWS/6sY7E2WQdVIXD1BgrjeM3vlk3QhOBW6kx497rFM
         LxqZAqfnG4MJbYUwSVH7+fw4x9MrqjT8q5tuu4uDmi5BGvP4UUOw6Zlw/t96HkMWtTnC
         Jh72iNRJTggaL6T93oxtK/Bp52UZDOuyqOY0x+rMBRTlBUNmDYdl71ZPiVBkZ0cEvwrp
         6x+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640105; x=1799244905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ubR3r2B62tpWirSRyfggmzUrJjx8cIzFa/23NhxvHPA=;
        b=gJjM1r5doKMEAPHIiwNAz99dBR3gsHv3e2dG25XLR0zgnGqHGUEeR/W6DANucVPKf+
         wFQxBUzEPXZKiHXLn8V5u+4uXlb6qCqUzaF0Z5YIVefXpgOFXioKy5UmBfEq3gKVpBuM
         F+5Nf2CJi+rk15yY7rv9/Wd/mEUFFK2DqZhUaJ4CXn0ZgeADd3JaIkwFyZji2RSc0s6C
         6aV2dHMpx3/zESIXOGTxBUA4fFwEOZNyOH+0vMZMtSU+kS3mBgA7bJpzVLQZrU8x1asB
         lWqhcl5mh3js7QCsIH2XRCnXSAky1SEjTBknovCmN9opSNDGb1huqDIL38ifgrKzCXMZ
         XL7g==
X-Forwarded-Encrypted: i=1; AL+hErGk7qTj2C+SVO3oSHdXlAVBtkCNIsW08FdPzFP9SF7Zfc89yD3gI6/02Jif1ZmtlxTAIwQ/+AnabQON@vger.kernel.org
X-Gm-Message-State: AB4q+uHdCkT+CkZgdBa2HfurgMN/5pK0FODc8i/XUsIKqV5HvkEnK9n/
	XqnZd1a6Xc5CItgMzypY4fUBEwPDi3M+dznjTDuPtT++4kadB5+EJrGq
X-Gm-Gg: AZFdTZeke3USGtQNQXHzfiEVK9qVdM0WYBS7Y+lbxxG7RVhzk4Dp0ms1u5fIN1fnYU7
	VtB7AyzWQPZ3N8o4LhmItpfRVvg079vLwqd8RI4+khdiNAMoK+qDUj02bLTvVPvysQ0hbL1B7v2
	Nwy+x6j3LSb/BFNM9xDsEiRfP7NwyXE/m3IvHynz7k+9ZYonayUvyBpj9ysZVu9DtrRL5JeQ06f
	xxFEtDGrqKZ6q/wsbA8zvzOKod+/h42+amMpaoja6uiPa0f6TNBAycGvz9uuPQnJ3mGZMAlYHVl
	RudRsStDmynQiwLzwKqJqk8qA9LF7lO1JCVtxiC9LZMjJHWn0IihMAv9S/SiuFVymxbo245qhwr
	96Xy+Ful90BDyBGATmoQ44qY7Wee0NyNCxslQJPRf9MYg0BBD8pkAgkJeo61QISy8eNVgLf2w76
	B53wv7MH1IiCjRvvOOVx+px5y8RiMZVPLHmrAhO8cA1K4Jn/CWV3IKyjcYKV38HwQtCZK0K85Xo
	N//ysQ0p6xxJ1q74uvdU5pTyJmvP+afxJ2REtIwAsmKbSiSWtmgNpgmuFWmiUqNxYy5BFhyAMmg
	IMiQwPqoDiedJZytQYMQYgAZe60e/hJycFpnuJbqYiiW3h+oLysQ1hOtIgM=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr39703640eec.3.1798640104528;
        Wed, 30 Dec 2026 06:15:04 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:04 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 1/5] dt-bindings: media: dongwoon,dw9719: Constrain sac-mode for DW9800K
Date: Wed, 30 Dec 2026 19:43:59 +0530
Message-ID: <20261230141404.155589-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

DW9800K stores a 2-bit SAC mode field at bit 6 of the MODE register
with default 1. Constrain dongwoon,sac-mode to values 0..3 with
default 1 for dongwoon,dw9800k and move default 4 into the else branch
for the remaining compatibles.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/dongwoon,dw9719.yaml   | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..c87eae9ae22c 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -43,7 +43,6 @@ properties:
       - 5   # SAC4 mode (operation time# 1.20 x Tvib)
       - 6   # SAC5 mode (operation time# 1.64 x Tvib)
       - 7   # SAC6 mode (operation time# 1.88 x Tvib)
-    default: 4
 
   dongwoon,vcm-prescale:
     description:
@@ -69,6 +68,25 @@ allOf:
           maximum: 15
           default: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: dongwoon,dw9800k
+    then:
+      properties:
+        dongwoon,sac-mode:
+          enum:
+            - 0   # Direct mode
+            - 1   # LSC mode
+            - 2   # SAC1 mode
+            - 3   # SAC2 mode
+          default: 1
+    else:
+      properties:
+        dongwoon,sac-mode:
+          default: 4
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

