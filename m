Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619096;
	b=Er2Q3DfJhjfv/NqgHBSqtMbTeBcZZs0OS9znTPok60uJk9N9z3iPiacpicfX3efbiGJQ
	 oVEC9OWsE/xgFEOva/7QDjAimxj6ZgrBYye6Xcdzh7ZbT3t8hE/RK4g3SebuNgnOu71LE
	 yyvQIDtuZcXw8Y4bzzK/QG9BfrKVzZJ5ToyFgSgh9AhqDEBzQO8lwUWP7A2hjZx1zMciq
	 +IUKdGneiIixXxbQh/Lp3uCU2SqsJ7st1QHYypcYfDjdKt2Qx7cIN/+n3zjoqMnVRoKVt
	 Q42okugyGPxZUcbIU5hfwmwUPPOwf5ojTRXIFyk5wpGU3d1KaPUD9o1QHxb9MXFJS6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
	b=2hW2beDIx5RwJKP3rp2NkvP0WBW6+Xih3tpWzxAgBZ4nJ4AeSeSzckK1Tt3Y0VdPhLUe
	 aQthalrkZZbSz1y3Y+hYwIxtZWpWqIWSLzVuTsKxZGtEwqBdiaTtNj0UEm+g027E7iDpl
	 sCekn/WbD7gD6EHmjFQlY6wBg0NCoj6swyfbYNzYK+HO0CA6JapBqdsdfe5DGjcbTG5o0
	 GtrDA5UHCZLGdjgUUolKK8YT4dYw08042U58jtqCi0lvOStfpb3ELE6cIMsBSkdwK+9wo
	 2tDbZzXkh3nE9MNrEh2LeyLLvdRtIBMzOF/Pi0pjbchcU01xCOePWDBNJk/TndTgrGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULSr1kVM;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F3D606A688
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F3D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULSr1kVM
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f776e574d7so67977985ad.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619096; x=1799223896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
        b=ULSr1kVMoBj89acKd7Sxg3jqT7K4jyaR/wJ08GAG3Vbbzl9SRlhxfMIlkjWncKLLyC
         Te5Prox7oaGpG709byFlinq3D7Mcs6K5ge5ptglB/s7ySFvF0FycjPYoG1RNvE6sY1cC
         w8MwAGbj4iBzpoyqpjsanlZgrH5Rxeqb20QgVNYcDesBBmjIGGwR18kGFXE6oRSUT1ib
         z2vSsDNFAUGgzIUIHTZON3pagurUJi1q2Z+z9/pCsJ9H0pHDGXUPY1TLFiiX895VIHGp
         unlAolA8aE4odvyCVpmqj8wlfCFs5XHOtkpwmhfFidm4hKaVQ/NbCLL9HIahfrvW7taq
         A1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619096; x=1799223896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
        b=bmh9fAb4LdVnUfgqME0upd/kwSuxwc+y+CUVrb4NGkVLMgCszxLN7yuK+A0y7oNxSR
         ZlxKPl1L+T3upyzz9keoutaEgAj/ktbJA5MEZnNHUAtJarT80XhVGL1TygFxwwClwqvx
         fX53AwIb+ygZkAjd/v3SZtCxG9CO3MSNBCkjFFCzZPMwUKlRNoblD2S/Eo3+YXPrqlpS
         NfU5IAJudXuoENNr5V+FjwXzcWbUMVTuuD21+0sr3+XQJYrHo4TNflsRqQ4X3bHr5w9O
         tvyykw6pROvzTTkUEyw3JjYCrnrdhMrhJtIEu0FNZGC08m/Cd7UAcjUsQ91PIKZoAHFv
         depQ==
X-Forwarded-Encrypted: i=1; AL+hErEHXFKu392An3cBKyVOI4bQWbEfgnP+WRFBTQ9Q/pVhHmRDVoUFJi/6LLSfESiUu3NNrowKWKoYpD9l@vger.kernel.org
X-Gm-Message-State: AB4q+uGyLoPg6v24vyndHQ4bi1IRj5rBj2lTeMNkEv9EAOt8cwu42hyf
	6bKCJ6OAMVzU2UP1ZVNo5c+3ZS727N37taeKwMU++speWGxBr0Igp5tuMqiHD9+j4g+Uxg==
X-Gm-Gg: AZFdTZdMX0TBgU6N3W+ClEDrooPwSuXIJ5DcJjp1CuA6iFwSAHHmT1V2mOdImsLxlh7
	KeFlbRN2RUVjc+FFwXdn3DlOd7A3999t2WOn/n8kmaS4QwMSm9qTyykBhyguwncuNYkQsee1aCP
	ulWtxLD3HBQm4sHHx43E4WxiXrpzlkQ8BaA7YE4R9q+WklVPljsaTcwGVsLzc8QuPMppodFiUkh
	nOPTB6hMEftdPDyty1Q63gMNkJTXuusehK4znXJYjbpHM7+i88yqQ8U4LnOhL5t6yBILnvQDxzi
	ArFqWv0dHMy6FHJLFw6+FAVh0y4Z6gFM4OEoH5PtdSSqkM56AmlUJ5+i8l+i91jdNFoXkVNi8eO
	K0T/aJVPijCpfnWbdPRe+GQ2sK5YZPAGXbrFOwuT1pwn0kUiNJWlUprvbDNHq0Uwby+jVnFc/gD
	5Uv7uBIlDSAxKzIaOkrpYRKwY+L6rG7lCssjV1RAZytVS4rpY99OnI8kIlizQtCfJ32It+ZX50a
	bFQliiDr7GBcJFRFDeip9u2+4y/kOkL/eJN4MY20MZUQ5IEzdwJcSxxmAPMImCQSxUgFICTkdND
	j2THQF/p1Ehmz22OKo8cyQHBW0lvMDzu0Lmp8DvWvpCYkFkc/B+MoVWJ5BHWUKf39XKyTlVlnBM
	ws0YWMllQSJlDudc1EmuNUA==
X-Received: by 2002:a17:902:d2c5:b0:2f7:16ab:1256 with SMTP id d9443c01a7336-2f772148a41mr218334965ad.44.1798619095933;
        Wed, 30 Dec 2026 00:24:55 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:55 -0800 (PST)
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
Subject: [PATCH 08/12] dt-bindings: iio: gyroscope: bosch,bmg160: document interrupt-names
Date: Wed, 30 Dec 2026 16:23:29 +0800
Message-ID: <20261230082334.1664618-9-jerrysteve1101@gmail.com>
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

The BMG160 routes its interrupt sources to either INT1 or INT2, and
boards may wire either pin.  Without interrupt-names the driver cannot
identify the wired pin when only INT2 is described.

Document interrupt-names with the INT1 and INT2 values so the wired pin
can be selected.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../bindings/iio/gyroscope/bosch,bmg160.yaml          | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index e298443de933..d044ba06f0ba 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -38,7 +38,16 @@ properties:
     description:
       Should be configured with type IRQ_TYPE_EDGE_RISING or
       IRQ_TYPE_EDGE_FALLING.
-      If two interrupts are provided, expected order is INT1 and INT2.
+      Without interrupt-names, the first interrupt is assumed to be INT1
+      and the second (if present) INT2.
+
+  interrupt-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - INT1
+        - INT2
 
 required:
   - compatible
-- 
2.56.1

