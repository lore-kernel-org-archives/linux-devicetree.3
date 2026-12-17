Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466185;
	b=LVcSv5CT4Cx2pvdW2kgxkoyfaq0e8m9Jx0+9tpjDV3D/bYAw1ivGE6gFCnKIKQ09epE1
	 H7dZ0Qqjrxa0l1ZDpPgIyl3+iP3ldFuZsR+91guZADKogUhTS1NQk8JCSi+XBuv4VH79V
	 K4ojSTCzEag6fTdEB4hnUycBwvWUnzaOx0q+qdEsrmYHSVAmvUG853tMInXMf49sZXwIk
	 20tGiaLpNy2t2kBVLJ8WMehB0/0DgWZr0bIk3uWsIfWvpr+5Hn0PzkrBsbqgZ4xldiMHT
	 x36jGxcHd7cMxZKtFCTzuNlmBEsFK+7wuXSr7o73AsI3mmn77uOJR6sQmKtaLI6o6aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
	b=d+7oSUaKPHkuFSzh5k0KUtHuvEyDKccIb3MusFz68Med8SCPB7oZ+rIGUUSqibM5gJpT
	 CiKuC4d/KVjROX2W6YMHJk+sjzq5NIE7SV0d39U+/gSmCZ9BsR66mcmy9AVtD4U2Tnn1o
	 OYOJ7SVBneLnm6Yh4cqq2LcqiXFM8qCU8f5Y6gZ3RgapcrB//JE4zSI8mnUVp6MMho0Sr
	 rS2If1VCAcmP9NvDUYZMXIy1twLV7UKCLJLUTNhmR611k+Ne0XRDzEf6a3Qhp4/zOZOqG
	 X39iHqHr4BaZR/Cf9YvsURLigTQkaPStF2Ko96WLRoroOygeaVpymOjC9oa+0byPwFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E9F60A262C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E9F60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so1306265e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466183; x=1798070983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=ebrqinVB+D3pR6bISKFRDzkCVsUBGelvQe/4FmpdDAL0HnsJ50XOpTZu1et0JER4Gy
         sMbMPFSgQ2YWqRtH588roQqRkr8/cMiPprzhFwnOBpUYgfqPAGt2Ne7dbuK7sA1/iETy
         EV11iwvnynDHq/8MPtUcxtNXHf6Ap1X5EEcChCzFV8+d0X65JNTbFBCpZhEHBOYk9ZqH
         XQhkCUFtxCUlymzy9zTY5D4luM47DT3ezwjJqOek8o5vRRWOk4rU/8HtxOKifnv1EK5I
         LfzccuI/7/ZnIqyAvtjJd7ZPrOcvIELZH0LoCd6Lc413oJXYRoH1pOydtesnEtj7/VQ1
         +wBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466183; x=1798070983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=1ctV+frOBLyXRWeHErgmT/kf7fspLhuN4u+llvVJDoaUDEogfSaZYiYCEm+Ktrg/Cv
         Qse2inRUM8cKamFdIqK0Yh6q1qoNMQ0R0ezHmFr7QzX4eikeSCAMSeh6gq2kFAJuDmiB
         mTlTnk4DPLBqvFP9hHSLVU9CPg84U7FYo6KKvZiue8UPO8sTn2LDi/3li4kyVCGV06OU
         JTTaJWPCef7ymy8V9PGgyHzYWEHKOM/5zs+nJbAigKFyBzACU0BIKG3zXlEAPspqtpc4
         RfOpoMnNAYavEHVXniYCCcUm+HWnVQbIPfIFChpgiE3XGOsq9/2rd4IVdWhipH1k/MNG
         VTDg==
X-Forwarded-Encrypted: i=1; AL+hErE+oeUQ90hk6C4+vZwXW+b2hppbzCiGy6smtlhRjMkdRdUrI6YcL7ZmjzrTJJKF3bFxCESYKjnz9MJY@vger.kernel.org
X-Gm-Message-State: AB4q+uHj0BU/aTZWCXz8yUfdHS6av9ScM0gMMUP8e9KRgHlxdcvJLwXB
	ktvMuhZ+rVEQYyi9Z74huFWZquPrbcxB1EdonJhgoSCgxYnFWwy9ssOJ
X-Gm-Gg: AZFdTZcSWvmJTmS6+1zoXnheCcAedZOGAYaP6pPgdWxoDEry4IWgQikhc1P35d58BrU
	zUoOpTe2nZ9vAUhy74X9v3LAW0mjC8EjuANhbr+GQJaX2/CBGWIQ5NiZ0OuirSONFwFSruaa9o4
	+iGlZJUUYwpQsMP6BBRlDyRcCyU4X5PzW95flnK4yFDxHel6bj0WTSTaUFeCz8Bw3SqV61XcUBz
	H4LQWpUNN5pen2DHqzzU9FSYxEr7WB6wskVlHfMiuF2ODE15VY8qdhEtfjfSB1jzGDcZP7Acuds
	mgB32OHZLtI8e16XSjcgCHj6bJmDfWY8QITivV42sXWysSRw2gkkQQWw3zph71wTPM0dmzx/dd+
	eo4IQ/zZ5Mu6pO0+q9nunkntHYm+seCjYo9H1x1k05u3hrEOUPTBrp7C7jJZp2w2Js0ggytKnZb
	/peMW9XxygW0sepv93w9ycRVKT1hDVkjjWyixuXteJ79xDud1+qANW+H/MSbWnLSQ5f2DTxFL9t
	R3N6Od5vVS74TMdVpg/YLdVoI+Y4d9gyObQKuOXMWrT41gz51T1tGV9LkOfOLAaJ/BRoQFPM9ky
	/GErApynGi3xrV7M38+DBe30BznqL1qCulp5mjlwJ9dDumgUNZ4qqA06OezMNf/PGOijemX1X3P
	l3wwmyR1QwXGr2t/k12UXVPrufnRRzGyyDLd3n+5liPil0mKOftS1Icc=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr2623555e9.3.1797466182747;
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd928130efsm69272545e9.0.2026.12.16.16.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:09:24 +0100
Message-ID: <20261217000926.2255516-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..f62e3ed82257 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -24,6 +24,9 @@ properties:
       - items:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
+      - items:
+          - const: samsung,exynos7885-dwusb3
+          - const: samsung,exynos850-dwusb3
       - items:
           - const: samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
-- 
2.56.1

