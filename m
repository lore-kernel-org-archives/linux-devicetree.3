Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062768;
	b=lFlbEv5kExZ/uIiFs2e7ySU+Vbxorj/MmoWfkuS5ehyNAgBdcmKrGk3EzwcpYraRile6
	 RH9HTYFWku5hCvvwd7MztoE3Yh7h1Rp/cYft8yPMB3S9ZQl/+/9xyNnMradFlK26f0kuG
	 Wz9t2PKKrCjEs04hkTsmpxyYI/gTJW3ekgvTMZNfmM3X/zDnyFw8QF0wswwNdd5m6nKr4
	 VN5SsHDwkAx0iD1fb3PvyL9paS6u1vNovz6F2/KQ5Quk4QkDA0JrfaC0IiCuirZ4TbiSz
	 cGB450hSpVSJyZjvEm6HA8e2/MyJcosfD71nY56MrdmnvCc7d1XKcWxBzDM+PgHfNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
	b=kyr4GOdi7zDBKCPC52WiJdeHTwC8E6q3ZzUAjkO7YWrKtd4HzBz8Fxg92Jsheaai/oNV
	 rOOCGvy6Lyl2eS8JsqslrWg+nImsSBfkUcRcme8jQXvLah3Cru+HgKzgdF19piVTB5G6k
	 IZen+dMwC193Fd9j6PV2lQl55fyWLX0DmV6g2BurXMwuaN7TgFokvocFALumxIVW3eLDI
	 woTcplEIwNm2j4eTOVtTJDZNFtXEEyV9+udVZ/5hoDH+8/0AeC/K+01mL1cHwjKV72YQx
	 QuSeemOdXjMp7+U6vqJpUNdp34OmpPKJpuLY0hDjWlzkiYI775ljoqaAkQa5kjirAyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=KxZx9pgI;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ADA606A32D
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49ADA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=KxZx9pgI
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 1485C3F5E4
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062767;
	bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=KxZx9pgI8ny6Ycv+2aBVAhhOdxu0al5lXD5rv9qmfnTAu27tnbgeVA4cf1NfVeTzi
	 FpvI53YBMDo+cv3fMwug4ffjqEmFJT9uPrqyA4IJERSS2GNsiartDtwzv2A8EjFK+y
	 /OY9Hh/RhuACBzPN79h9DMe7Oic2qSSTk0YuKmaYuKRmfxA5R4jXanZS8sKOR9ggVg
	 TkmpatdZAMbDx8vm0YX8A/Yf2RYiXGpdVOi8rI+ER+1TxlGEwtW/qrb72yWF7db9jY
	 tYIj54njZOupzJxlw9huJFi4MF83EzIhVS2R0DccP+0p9GCo2vedARtP6su6mxNw8A
	 Fq+WVF9TIYqHEpU4pz0qbQ/6Ec8QUQeOpNoQBMDny778mmPzHD+KPlzOCxeq6r7lyp
	 aAJSoXjBXuqyMwtA1/4oNoN4FhSXbPT7MalJ7SoNVPLW/lZlDPwVDSqv4ff82jR0xc
	 6BSnxZbFIJdyEr+fhIuwV60xFZcM2XddqvOdybhT2zibI7tmIXv0kHH0XPlwwVRgu/
	 SNXD/oYmbSDkiLbvdd8M76MsQqNKj7BfX/+1FwCoeLqHjMXRyT6yLgx5U2bgYVh5ZE
	 PhwdPHmGzWTZfnnAdeIBwSnxCcGhVnKlsUsWbIk2BKzkO6LHVu9SY8eIITSkgrtuG7
	 r8ZZJFZKh1jKIS7CHjCS7vck=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so88219245e9.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:19:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062766; x=1796667566;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
        b=ch83a+P7QGv4CjSvnqD5M1Nig8NNWZ9FMx6UjfldRhcRz/oJYnnfvuMLv8nngfJwyI
         zRaRQ1jSWUmP+/qvV93qD5EUvNo7FRF4F+9AFA8G9HIz7cNobGXAxsNXuvXpRRMISH8p
         m+dg0rKn3PgtqHN2ZaDyLuG7rR9VobKaYofFUK+ZILfzh+L0QIXI672ZpTJ1Y1f0+coe
         o8Tv6qz7Ey/ULxiYSdryDLP/vP3E2Sk2CG8GEOx/KEB16D+4yRnhRLC/uW2v/kX2Jpw3
         wXgFQf6vfCVxOLZ9DVkLVZdOzbc9aL2QQ9UaefUNF7bjtSKLrUUnMzEobxxLANrQo1YL
         mPNg==
X-Forwarded-Encrypted: i=1; AL+hErHG0vbsovr6YIFJc349y81i2vLQ+mvsj4boEX7nj0HKgDdzH4ueAPw4FVE8K+Qb8i4LfjycqNzXZVIv@vger.kernel.org
X-Gm-Message-State: APuU4Z+g5R0/7owCwuOzNImn/NesMJ3mq/14F9jiK0gf9QLsvIcuma7I
	mosgvzJypIHF2NlcLds5+D+4DQWxjJw4RAa+xu3ICB2YWbmWV26GD8sVypla7dhvaBG2fDpy0Sz
	8KqQ5ERcBx8/97BC1eqV8o/jx49pSKOpp5vCVXLvIUgfeFlJWkr12NDERNQmN+9KIxfmgsL/9uA
	M+OsI=
X-Gm-Gg: AZFdTZc3e/VchFVY/V/Em0hlT6X1VsvNO1DqGLcUy6azxWVLyQEUFneWHAaHoB9zSXG
	GNF9FgkuSceH+CYnAirCo0XFi5NkLC89SpKKrxQHTR9WGbGQmdgfi8pRZofBASyO6JAQZ+yipd/
	qNvLG0jR3MsdmNf0Nldy9FXMZwDifbcI7+UAQM0Rrpwrnxhr32ZQj+Xo9xoR79WlW5ZXOppVrsS
	tJKUCJ4RGw+wb57GLNyyKtqEQrHDWRl+qZJgBprMNjCei4oV/zs0RWVDdwtByh0kPqqSt8HaM+t
	mEB1/21KEDLGPxRiR6fCQxw0utxCgmUEY1GtIG+f9f2to2AkvQ6wB41055yFuMv9/hvulkfl1X5
	zI89OG03gUmJCeGu6Sphpy8wROtN9+4tkV9k7YS9bkx/dUb5ifprYMZacSoG2SX8bE2duW1iSk8
	mwi8XrTp6UL1lw3oyJw9wO0Y3Q
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr642265605e9.26.1796062766199;
        Mon, 30 Nov 2026 10:19:26 -0800 (PST)
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr642265225e9.26.1796062765801;
        Mon, 30 Nov 2026 10:19:25 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:25 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:11 +0100
Subject: [PATCH 2/5] dt-bindings: arm: qcom: rename the HP EliteBook X G2q
 Glymur compatible
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-hp-elitebook-split-v1-2-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1437;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=Ypg0tC3npM69PDKAM9NbaCDadYZcG3+2F8g/QAclkVM=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4p3BaMLlu+8AzMpGyhQix7zJZF6Sn+VmKAB
 FL8oktiGVeJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KQAKCRATSY8DLM/p
 2iZlD/91I1TgYbEXs5VsA/UGx3akcrqk/DXy71/V1JiNICoWmFKliiGqvDFs3YodlGos9W/cHEo
 JkqIV1UAdBdhb0WPMkdiu6PCeAfPlEASS16C+c4EyYsERS+/gUsynm3eYeTmb+Q5DTeo5MTBWba
 RAvV2qAJPm0yk19wlSjK251pyb8qJ8VQ462N5q9mLzCPVXAOxmf13/HtiIItW7ZJZVHCZ69ZCPh
 hHjiEi6ZAUTZjRohn7Ekcall4oe5jR9UXqvzWHM0iENdmXCLbUbh9KGFudqZCtCgvwF4IhyMgzc
 rE0onUUhzSJH9NgIdW7e2lZpjBARmiiNogPK5XiHIu+m3tlEQ94Q1RiAA4N2MdYFQtM/eVQpDsA
 Js7EEw06wgWo6QE1h2Buo/TBmOt2mb1ycWrC3V9wN6T9WsCSW55pFmyzSJM7R3J9iPspRt1E/NB
 ns+DkQeD1D72MFWLm3e7m8ECI6qdIfM5QWGstLFEFUe3Uy7YzjFxjMkuBP/UhnU3bQPxh13u+xu
 vOTlGR0uVFSaVDTr5mLxEr6tHgdus33gyfYdN5PhOKoDmKgkZlSHDjmlYhcULN+Hwb2ThDJ5aLK
 Q2G24MtrGfFPt0LUqiKhXll7WjItw8C5B1uYvQ8PWtFr0EWo+GTRGtaZOIcQD8Xag8/+rxEKlk6
 IKjHXkai/SFssmg==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

The HP EliteBook X G2q 14 AI is available with different panels
and SoCs: There are both Glymur and Kalambo models with either OLED
or LCD panel.
Rename hp,elitebook-x-g2q to hp,glymur-elitebook-x-g2q-oled and keep
the existing compatible as a documented fallback so existing userspace
continues to identify the machine.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870cd..2c436b4cd9cb9 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -99,7 +99,6 @@ properties:
               - asus,ascent-qn10
               - asus,zenbook-a14-ux3407na
               - asus,zenbook-a16-ux3607oa
-              - hp,elitebook-x-g2q
               - hp,omnibook-ultra-kg0xxx
               - lenovo,yoga-slim7x-gen11
               - qcom,glymur-crd
@@ -107,6 +106,12 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - hp,glymur-elitebook-x-g2q-oled
+          - const: hp,elitebook-x-g2q
+          - const: qcom,glymur
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.55.0

