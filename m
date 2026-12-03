Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326036;
	b=lmAstnHr6G7k2b9MRgr3xwk2+Z6kCVLm747MCNZxkIp/7Kla6Iy8XSavY+9dcALY1M0O
	 QKMHHnYqLCNoBjfon6bN/WB+TfdO2qMX4aMuFRC/uACLxP7fBS1JC+dwR1t59BRwXW/zA
	 NcZwlSg3H9MQY9gjCllr1wSse7iXC9/31Js37aPIBuF68MgugKTEN/vyv/NS8WDWHGYZk
	 fsx1jKb/jwgld8SEl8oJ+PB6ZBHAwsOgnY150q3jYuROoHBqGTLze+eIdImXrgfwvfkax
	 CQKQzMjrEsfvZfZ+JNFzGenkInvhxdklVBo6N6Jii77lssXgkfuvKuhzdRZzo4dhLVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
	b=jAP5KXVjNfG47Sqx0x2nYnqBPhA29Yn8dxpsDgOLSOuXsM/ANO/JyOEyHxEUckyn7x/Z
	 L+koAQ0VLyJM2Ouze9wbmb43LYwrIH6AX0sRYfsiX6EecVBJQg6PkxZeGLkiOpW9OfSGg
	 ZImj4JFQvIev8DnpUoFYKuMVEZkwDSbeCS96uvbA+6b2O5gDz/2jdinu2ckMGm3PVhw/t
	 1HyD6eGobRvUWFCDHHgUCOOJ2gua9ESH5zvlw84XxRtz0MioSoTjCBrObNi8460qTY72+
	 CVZX8BwWSjF11L8MHbvIZThMNm3lAhj0zsg0z6GZl4yplptlb6aLufMLoxhsJFz1Lbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sBSZZo/A";
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203C2606A698
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 19:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203C2606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBSZZo/A
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4b28d7c729fso154995b6e.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 11:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326033; x=1796930833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=sBSZZo/A2xGyVNklEA+fYke7U8g5Sxjw3F7HvEQj4tocHZeQlmW249tWfUxHnOL7kE
         yFmno92fTUZ93CFJJihoyhuQm7WxqYaOhGRkZS+NibKGkBpJX2o0jHvp7/4RTn/eeG3D
         w8DGdO4hc8jyV7ec8IKg+T1vHWtEX2eiP5rdlqRaky4Rl3Hm5npBosAQ6CY1o1Ng8xqM
         bqZkK7n5+a4AwO4RCIlLiOgn9ns1NRax+CD7AsxxoYVJSoHBTAvzCyKhHpYsmNpKWAdH
         XkoS3Fp1GiB8qKp8zJFKyT6AChMBIlQYUF/AQKpKaVzNRBWTXuWifhhRbsGok/UjgCms
         v2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326033; x=1796930833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=1tCqXcNq2AmAU1WPSDk3MC5beG7aCisSM/+nv+2zY4lWUt0p8LmE3HqAo57JfwK9C3
         LfBKarFmEyV6f4fMjhIxzSCSxYwik4ehLH5peVQWs7SRvJ+NjQ2cI6XD+QCguwFxVPfP
         07oYbOnhQbHKd2NqhGj6enUwMqkGgIAnEBBwu840ze8ckQeICsMbxWbVacG+7ybAeLuX
         GFfMmJJwlHZjeGNCnu49HLuj/kJUMonJ4G83hAVoW2KqF/tN9ym9xUlkG7vprBhy2Rbk
         BswNaJOF+GAYYusmJPcY/hQnzTkEuLlCoOWxAN3IHmuKt0h4jVLRf2/uwvL91dcItSwf
         RvdQ==
X-Forwarded-Encrypted: i=1; AL+hErHGq8bj6dEwpL0k9A/NZrX0AddnBJQe/E/FheI3J/Q203Pr2PHOyy3Go9l39EeZRggF3qZEiQd8ge/E@vger.kernel.org
X-Gm-Message-State: APuU4Z8PGr+nd/hF9bDhbDL8Yvunyzw5IqbIv7Zob2UfZtwHYsh3zEQ7
	8bqk8Jfc7/AIAVgLgXTlH2y7rusYNte0IaiEdBKwu+0PiVSTlGyvWuahC69dg4rV
X-Gm-Gg: AZFdTZdrs4nAmZkagrmsJV4Zu4OesKX2AiZmRAjET8/SGbvY+FbT7wJrefvLTkbjCDk
	9g0nIodPw5A+h1xBU/z+V+0Hs0p3s+6E9jrMZkt5u6wuUmBoqrpymCh27w3I8QY/v4KB7ZgOEX3
	zthgNYC1Vf8LTsn00TBWXCnoUmebDFeO5EFajzlUrYAt2lj44EolEXmukPIwzQak7k92+LU1VTi
	ZPRCbQYeD9vzLIlNOz8B+8M+ST2kAV15Aeell00xGgjxpQhG9l+yEtgpbTTtEUgQTulqOcJDFvB
	8bxlxJ5qgx+ePkFl+YUOo/akg+gpzukxTmfYvG5ZJMqjrmlLQCmS2JGD1m/VBLirhWvETdNMo80
	uB67z5V0gLlRiJO+IqxyJInIy7tu4vyV09hkNU0h1b+qeAmKKlgoGOggtLL62d/p9PNSMUqrAP9
	i/UBcwXN2mjEMOs9aXbsEpJSUjNXKvrBJI55+qP26RH+Hk45Z7GdVtQbtZc7/6qiYZzNH1GLTpR
	mzuVkV92ungnXCXpbeWc1sB3FplfB0eaKl5lOr4NGxvYdfQT51gzGsAViTbrcY83rp9lmeBJFSK
	aI4KIkIzH8P0omgDqZUFoOhmsA==
X-Received: by 2002:a05:6808:4f23:b0:4d6:9153:2965 with SMTP id 5614622812f47-57a0a50d421mr45850533b6e.54.1796326033155;
        Thu, 03 Dec 2026 11:27:13 -0800 (PST)
Received: from jeffmr ([173.31.177.155])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31928e6dsm33062828b6e.2.2026.12.03.11.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:27:12 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/2] dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
Date: Thu,  3 Dec 2026 13:25:49 -0600
Message-ID: <20261203192550.1426401-2-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203192550.1426401-1-jeff.roach0@gmail.com>
References: <20261203192550.1426401-1-jeff.roach0@gmail.com>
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

Document the HP OmniBook X 16-cp1 laptop, based on the Qualcomm Mahua
(Snapdragon X2 Elite, 12 cores) SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jeff Roach <jeff.roach0@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92d..ca13205022 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-x16-cp1
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.55.0

