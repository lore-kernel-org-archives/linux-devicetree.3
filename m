Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883616;
	b=CyfVPTRVDq5ojOw7kbgwMbQdjUiQITb1U3DuFK07wRDnN8DlhseZHm9hU7ftbpY5WYRN
	 T5ZOs/2beoTj6yGaMMtgPg66Jrs1BLT/KrrQTTOG4eeU+uL7Xrwx1b5SYWZGCC19WnfYq
	 c/VBZMMg1KepJQzOStxIPUw8fRwQPo0ShU79CDpq3GcD/H3Cumb+dayJOJyBc61uJfDn1
	 E+NouIk8jQKj1xRM4c9fY6fI+QEDoj3icP+okjohleKA4agT+KzX/bG1xM7SLJ+oRi/ZJ
	 ePtut0ODqa5Sb+CD+9/g1uEV8hrAU1BYnSLm23Gifx45XUV8er0X7r6+8xIO6YsNEow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
	b=jvKsPKBIZLRofsuliIzV2Hkqfayaye7dBZ4jzBpMCtaUyleeRqWIeco/kBiJ8JJXSSVD
	 BGsLKCewbAZINE6l3Af1+dwM38GcRflm8fwx8bTJNq8LKoKEyMjm/KDTuiUtQ0OfpNWVl
	 r7PfFIIAj916egmkTf0zxVyIZNFki+6EmVRLoVbE2XIdA8q1nqC4KZKHpBsi6J/jTN9Xq
	 lJSMuwfXwnP2G4sqQ2i2TeNYkwLi4DuvFSfcOCbtx0eWMCKddxmMEAE/Nl4X792K364To
	 tQqDC0X5w1ftMBO3ZS/7ISVu6K3x1BBLfcMVvKnluvdzVoNnXUfHexLaoqKvJW2othw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6byz2YJ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74D0606A687
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 09:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74D0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6byz2YJ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so58943675e9.3
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 01:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883614; x=1799488414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=q6byz2YJ1BGnDifQU7magA8Ttz0hwADXB/PokyCjhw5tMsh5AxkkJ+7qkeEQ6g6Otd
         44Tzkg/0GriduTYlXWFIVbey0el5e7xHtBmFMMvsVqFUYj/RF26EhdbkGlkNKKv9Te5f
         FELJYmKx1PvGgxFSOcdW/nv57hOZKd63r7xJgD+d6QlgKv8enQxXTqVwemK40Yx7xWel
         L6XJKiyYFjaT89a5zyAPEtJT5g6RLzv5RAvLA6zZShhTZTCXN1o0ROdvqTmwP/1Kjx7l
         Y9B5MBIzrEGkooe2Ynow1ZhbVPkRIetaouNY9TekTF+WTyMZbRtKQvOaj9LCx1ldpHqU
         UGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883614; x=1799488414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=DZOl90thki2sEkRuNvo7442VF0N99Vst8unw9mTWFj3+amuq8+j90BQ0R3DtgquMoH
         L4eGJg0TV1IPijI3E1s7lx6HN8q8TSEOyq/UiOU79uh7W+zzJmfr9Y3JROpEIsbwzW4b
         Iu2Mo6zGUegr5JIgd0onSnZvPjyxS2GPLxUwKgW4aHGgFZDxJYj9WX0J83aFt+vD1Amh
         raRzkvML/q5fLcMcdzmn1+ZgR+CqDfeiUFDWIoHasykauaXkK43mC2VwnMja36x7OFLE
         LiTC0l41N9JXJYDX6Sueid4Tzz4fI0J6b4lMBoJjJsxQ5szF/tBau+X/uPgOCB30sgir
         AdPw==
X-Forwarded-Encrypted: i=1; AL+hErFCaA3n+ZRuVnDhzc9S6G7J8WydO8Sm/0dGxBTEcpeOCyrOtiOF4c7TMhthjMIYFoAIl+DGUHwjwuIj@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ3PWii5PrRlkBWmP70OT7n77kvfgnPj1+S7B515CqNHBx+Ssv
	760rcIRsV2czyOwIFhwTE9MNax6rtsU7GVFD6WbkSga5A4kLWJi7l4QB
X-Gm-Gg: AZFdTZcTvo6rAo5xM0b3OJx3bDK3wvxTtx9K+wbcowKg2QJKTJ9Q3W8fBy1lK+QRVNw
	+opFtboeZlfc51+7MPutlwYePuxvzZYY9OsRPUtwtfSuIb4vq1NSeNRRek1MEvo7tc34TkUzYmW
	31MBB3oX3VICJsnaavcACQOl2czULc3A+d7ZZfQQZZKEbMOP5FvW9+aUFG/L51NM+ypCYSfjo3E
	rqCzwH3CiptSO7DqfEXLQF6WLyU5SqmDTr4n0wb45MQ58a+P5zLGSsWTIjrRAcs5nhY/bAhwI0b
	hb5b1AGvP7F3jQGldiN9eHV7k2cCl5H7MnEMOwi+7iAgjzqgbe2sT7QAANhFtKiWoHJqXTa9dTJ
	0KiMsFo5mCgM8cce90QaH/9BxymUqI8sUmcOOHL1p7XXXvs2tLMt6xyKR/XJhk+ZzOpUPzZmyIP
	x0HLyTa/bg/CArp21XpY7aUQkm3sYCN/EtRZRpN6ApuFMyFW9x8ZyuJIl3qW7OLErnDfNxzARR8
	i6u+URtn5M22J/j3NHtXdiBmIwwP8BHEs7nshYQDYMltf9Ch/cGdIu/OleNZIXE2LwhoLbrUMyH
	Opjx/5j2V943n+P8pgLP2eyc5N7lzDVEJ5MUDf+rMelRRxsPDK2dwQaD06v+hjdvCku0DgV8pIs
	/p0AazQ==
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr510822865e9.29.1798883614134;
        Sat, 02 Jan 2027 01:53:34 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:32 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:30 +0300
Subject: [PATCH v3 4/6] dt-bindings: usb: dwc2: Add ZTE zx297520v3 usb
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-4-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=955;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ptM41UVbKo881XxUHfD+HDMny3+TyrzzHp7I+G6xmeU=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1Xkut5c+HKUogSq4GOLRi06dystG/zGffC
 6BcrC+2aOuJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJHJBAAgiAus3YqaHI6rDldMj68etjiBnOA1M7
 N9Jby7xiugVJSfcaheKYJuaseKVe1YRkN8fHccOcVethcbyGi4bWdkxSAbxKRYEKxmwA440cL0z
 f197gDgL74V8iLMgtME92LCszDR2zClbrZjyLmgXSu7wxdbEk+pYuUj72NmVoepzyJ26TLZeb7N
 sd57HGJXGnEaY6wCgTxl0hzH47B+d2FXjJTeYP7r/E6Y9da/fgoJEj6VNuUb5GZJyFqn3hqQxKT
 +XZz0nFbS/YImkBfoF5xVSnNk28583NYZz1jUcTQiq2qyNU84lFxwNEWyzKPwBXERx8Fh2dX+xz
 bCX9/KDKCAZ3+xgRx8BEZTrrYJPTPYIKNTpaw4v4NSNPz8cue+Gyy9mix/kJrX3VFuaHV+Nk+/0
 zC/xGCCuORBFArZB6vpKcHMJ02STa4Xl8oZQY9DaXYrl2Z/WSJfHuwrkOjexlkpszoeQf/L/1uv
 PPF1prNjoflGYtn6KsFy/ml0ml2dXA1OmffMsb29Vx4uTCz3QNPZ/mnPWbVkqg0F4GGMYv0QkjD
 xjxfLPhq81o5w5/gcN7huBiPtupXgDntYM8UqLVII3lmTtTUwI2nqcTYbuvVm95SeYmeFzNRPKc
 pqBBmRvi5ociEG/myHw4IMk71SsBCFYUgGMhhu/Cn6d2iGl5/yn4=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

The zx297520v3 SoC uses a DWC2 USB controller. No particular quirks are
known at this point, so the fallback will match to the dwc2 driver. This
specific .compatible is added in line with the writing-bindings
guidelines for possible future quirks.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 Documentation/devicetree/bindings/usb/dwc2.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/dwc2.yaml b/Documentation/devicetree/bindings/usb/dwc2.yaml
index 3b4763f476ea..74ca53bdcf4b 100644
--- a/Documentation/devicetree/bindings/usb/dwc2.yaml
+++ b/Documentation/devicetree/bindings/usb/dwc2.yaml
@@ -70,6 +70,9 @@ properties:
           - const: snps,dwc2
       - const: samsung,s3c6400-hsotg
       - const: intel,socfpga-agilex-hsotg
+      - items:
+          - const: zte,zx297520v3-usb
+          - const: snps,dwc2
 
   reg:
     maxItems: 1

-- 
2.56.1

