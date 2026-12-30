Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619092;
	b=4IUsvL8LRe9uPQoZnSwX7NZFVks+M8TrOpAGqZvmcJ5rz1DRZL8ob7mYL6Fjg8ziisV6
	 bkgVlL2rOpD6DGuw9g9Y8NWAZguOvJ2NJTXgCzm1nB9Z/jpQR+eHkxsyp3cABCflrGnWG
	 V350fxxcCOcEJLKmv9Hhn2LKxfeLC/iCTAgZAe6CWI030QyKWt7ZlhrYIqXND8SQ86cpK
	 dR1oewX6/W2W9BITg8IKFKxP370t2pCdh7wM2WdGJhUgDpxGYjB3bcYPsJ1mnGKR8pQcX
	 UTSkFQ89YsdeMlNVV8OZPdoBk8YoxwKrKYDfh0WuaLqj16zLPAjkHQFYJi7PUDrgSXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
	b=ilPWRQiNsFdfg3wAttKBq30zkOYegXXlxqz2dcIBG6I0gE94iReqkEq9TPjW/hjhVXOR
	 hCANhJMHjgvvm/D2DIf3w4CDxS37g5nuDfP8qISFSu7lq/oMbmeRngi5fZXpcPVyl+LGY
	 /n3/6eIieLZeGUN6YwBFUeA7waJieYp82beZIGoeXAHn3i0sAHtfir6DGO8ILI6qCuAxH
	 EgRDKITUbJV8TA9u7585nusDGD4xwRM3tgnWP/0E+Gkv7YX/D/frIDcW0sLmfYsyRvaLh
	 Uvg3DoPVfsYuM1NT3BR+8mxjYv3eH9puZ/ooj2qTXmN4nXWe6KISqRqIu3D7VCEI0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGT5q+QB;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23F0606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGT5q+QB
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f8418cf993so14991925ad.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619091; x=1799223891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
        b=JGT5q+QBPIyuzbXEGs3h97l4noIVQ+QuUivk4D8BWB38fKApNGAyzlrQv28rTkW70D
         QKsgeQzrmA4bslO7Luei9jlB1HCtbBApwzF+5A4sRhNXOLyQzxFtgUiQOs5thacNMakG
         16lr8stX56Eg9WbT6xMvWpNJvybkhBuRYIsa57ld5v/EpMDnUE4TCjZ/EmoEFd1Fax5M
         P7CLrWU8G8iIgqmqbAXLPx3IoKH+H439nhSgVjUvRhU7UxLGMWjhikjhg4FWPDKX7xou
         hj538TtsiHiq0rUk+HjTmiMDnnSO5/2sA6Ptk7I7eVxqZC8xCI4IPG5PbAHih9LKmo7v
         IE2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619091; x=1799223891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
        b=LLE6QkK5cpJmclUbZZnLYXZhYtv9nm8aZNm/pBPwySIEA2nECkoJOldAmFA5NkrOJ1
         +cClnLVRvDTpxtiAaK6sziyXv2PFU3q0/Cg9wkCrXnuH9XBH5yZYUkSAAkBZqyGNeBRC
         qPaAYaywB7L0rukMaPQ7yK8k+NS6nbD/4CIs1GTa7ZHqM7Q2WsP5Svov8GObVkaWXXgu
         fqqAxrQghzVw02ltjFpQO0beh1l67VwFRulrx8eKxbH3TgeddvNZw224wG9hwmJYdy0N
         GS3vm9WBEvVA1V4DOvnC/ft51jaHDim9R+EDtBxfOoKWSaomrfu71FeRpxGgBbK2FzTF
         JzTA==
X-Forwarded-Encrypted: i=1; AL+hErEOyoKMTOtSQOIaDYET8Sg/ufkyNYjFMs0d3eUgl/ikpTd0hUcHuOxqP6mU8Lh+lD4YiawKNkyfUZRs@vger.kernel.org
X-Gm-Message-State: AB4q+uHYUltSP+0nd+pCN09GMI25p5KG/MRn3HJ4CjGZF8AwCB9Lm5gd
	8rr1yrbGclikxGsf74hjcs6RS+jJfDRBtdPuXGwRUboAFrfgo1YMu7xh
X-Gm-Gg: AZFdTZdcBq1TgUvuRO86Ri3HMdzqA/ZKFJgCXhJ/qha4ilHbpIU68SoJkFf68yKBvLR
	J7TTpclS2kIp47aCQS9JFTW/9Pc7Fd2s8SuMkT/PwTLBL9fzLw2zwOaEGAm3rIWmyAP+WYYVsj+
	rvfF4kkOoA4++iDyIZbgojf+Nknxx1TonX1TPRXE1KvTAqwDjq3mPDOzAelIk5tozUNs6uaQoVn
	WMsGJjW0DHGhlKTWGJYYGI5vML4O0aPA4bhtI0S8ITSvhc97uucDKnYe6SsTr6anGm5gspHwIFE
	TeWRzhBKqZOFXqqB27JYuZVZOwH5ax78zgSv8xJULgeutDXOe610wG7FyEJozLRrJNRBbTnP1Wz
	zxX3gf5wchdqGyfzcrUTQTVtc9L9h2F0PAkoeyctx2fbenCz8ac6JM0yhuYi/UnHFhGRywuFRG7
	03GXYyC+g7Oi+HXZIncqCjmKuVcXRHT0zoTtXFGb8y4gJuurRn5yECIxJNPfX2+V2Z+U6xDWJEX
	0w6lAeJc+No0fxirfpW2lcr6ZjXyrZrQyrECoao+vZMXOKMAf9QXfPRkpSDxDHQjzjIyplJMZ5Z
	sKXsBr3aFGgsOVO3p/nIKhdbKmON0Bq2k72lQ3PJVxzy84aoSxyf1PTqkBnQ3IlyobAH+R1Z2gg
	VsSFkTz1v8BSOR50TmEutwQ==
X-Received: by 2002:a17:903:2284:b0:2f7:653a:5d29 with SMTP id d9443c01a7336-2f77210dd16mr211376485ad.3.1798619091055;
        Wed, 30 Dec 2026 00:24:51 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:50 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 07/12] dt-bindings: iio: gyroscope: bosch,bmg160: allow falling-edge interrupts
Date: Wed, 30 Dec 2026 16:23:28 +0800
Message-ID: <20261230082334.1664618-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pin polarity is selected by the LVL bits in
INT_EN_1: active high corresponds to a rising edge on the interrupt
controller, and active low corresponds to a falling edge.  The binding
only allowed IRQ_TYPE_EDGE_RISING, so active-low wiring could not be
described.

Update the interrupt description to allow IRQ_TYPE_EDGE_FALLING.

Fixes: 1f22b1319a86 ("dt-bindings:iio:gyro:bosch,bmg180: txt to yaml format conversion.")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index 8e094651381c..e298443de933 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -36,7 +36,8 @@ properties:
     minItems: 1
     maxItems: 2
     description:
-      Should be configured with type IRQ_TYPE_EDGE_RISING.
+      Should be configured with type IRQ_TYPE_EDGE_RISING or
+      IRQ_TYPE_EDGE_FALLING.
       If two interrupts are provided, expected order is INT1 and INT2.
 
 required:
-- 
2.56.1

