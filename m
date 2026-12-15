Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308853;
	b=11rAMw0gRFYUZY0BTEguV0Q/jDG5ssuliieW8eIw/mx2EH2oBYb2jkyOtOXLYM2E7QH+
	 s5oMmUF0cNZJGURuWGaw/fdKRurpnpuLIBQ4zD+1GWezVFX0IY24jDLJMJ8SONsVtPn/c
	 48GXuM3Nip9Ar+LEryYlsrDCws6CSDu4gxEN9GaqucnNG69pJgMoXqrnoJ7/Og3eOf8S5
	 69As8T9i9fx30ksQb9gnqfS2F/rkZndGmZef0JnS6ad/nM+EaXzolJV4EmqyfykoIcd2w
	 cvELWBeB/+Uu52KgYkmZLFIdE4siCs1B2O8G3G9t6vNmoa0RM6D9DtXRX1mVesFvxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=SLagi3fzmL4kH2iO8yw47gnoJZxabwg33y2G+QsxapIIDdUg/d3wt2fwbX401dEuTRM+
	 uY80nY1L7Ejww9BDfYfpz9TkLw5TIqwrRU9YaIkPUt+dEWs01Y5SbIGML526r24AlJ7FK
	 GJMS2U1+aW25Z/C3luhb7SZaaWhu7fXy0IFYS5N24GiW8MD3Bxie8YrLyuRWFi60MfDDj
	 9Yz0WwXwBipUlvDTds1zW/0oLWimGwvZ/3ZP66IbBYMbOHXJ6oXoXEdnPjlqwjlxACc5g
	 taaGDPCsnwO2JVTsmkUTvIXOFGUEZf9VU8hD65/3wGBK3jZXXh18O3GqvgPfSykjErA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7sjG1os;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3442F606A32D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3442F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7sjG1os
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so158914f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308850; x=1797913650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=x7sjG1os4irsdkpgRyxZcuGxKX1bCeYEUpExlrUFB+TEp/UQra97/eb47KngVQzWX9
         EcHAhglQv3A5hLsR3vZK/6x5pHIYRHVw5kvZzanT2HY9lCxAY9JDEqyabPN9qNaIgwvN
         vNJhTP+R11IcwJuK3FuHeVT3bYKGmV03+8OX3pIDFFJokiri/SBftnVgDXUzDpW2xMLC
         TT+aTjEUpvBV11QyJeAsA91IWVos8enEtqvnAmWjvC5urkQQkQekQji482tY7cXWx5Jb
         nFVpARI6sxmXMnuelhXoiQAWwE4/l2I/WsxXBkscr/2KpeQGUzX2jRJOBruuY5svwIwU
         3mBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308850; x=1797913650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=QoLPEQIUnN1QM5OKjGh106AYvOORXqx6rsmCj31CXSFCeqHRhZhiUWWCM0xDRO6ENS
         4rNVj8VrEuLu8L4t4I+Z+xjAJ0FMxR0ZOXDyeA2mujal+j4L5IPECWJynF4EHrIMEmBS
         r8xWtzF4J3p/pFK9yxfmShLPweR+o6EEosO2Eyl/wiporVP/q98f7gZB+QlVHXeJ588e
         kjhZWHuT+IAwcTwQMSNXU4Nk4uEbSCd8rlRs4LkU6agAI+8SFFhEOda169H97TtHkcHx
         +aL1Q9Z7xERtt7P/xF1X4xNTMSdPzgKkyFs/DAm4nXeDY7l9holiin9wYcb0qdaXU6sl
         6XnA==
X-Gm-Message-State: AB4q+uEhPdK7cuy0MWMjcH/KbVHChzLXGpfgfi0C4ekEOrQA7FdtH/yj
	cyz3EI4BBwyhHEikpoXoCzm88KVLuXKzcfwn4+CJS79VvcZqHrpchL89
X-Gm-Gg: AZFdTZduxLMS2zqf6nifhgeby8UCWOB9usMY9eU2Jhu6okb1Bu43b+vcZIvayxFVWYR
	Gqebd6aTlk95G54eVv8Ub/iiNiikyn9ENGnT8ng+pYI9iy2JPGN9YrH/rAYD7RJBDYuym7r4KNu
	BEfr+3vX7A3YeAbsYkj1WQ1enxCoKQjHrypZyVmAaGTvrLTZuv3zC7FTzhY9l5y5mdU5gx725fZ
	un+kAGv2km7F7+JKBs0q5X505u8TEur4gifEZi9NYfYFs5XX/OiJD4FA1OFVvycLdMNHJFAXs0x
	8nN4/2LmE9t0RlvzMvhNRSSdyCPdphioXDYc+6KV5j4O20M0S7JdoRsjx2fvE/3lQGDjQyemH3e
	vyc8NHe0lNs4GSa0g84OnYuS2x+E9p7xDAxrKOA/+u/Kv8zpsN47KoKFB0HYvlNSQmGf6BzvWPC
	sWm1gOittckZt9J1M4r4erK6efegbQ6nML/7DBN+Z0Uz/4NJnlqOpO4qXJeXNpJWOfzeiqpzph3
	LBXLdrke26k+AJWqNV48XQaBNzn5qOjKw9dztdKb3mh+aoAERxrNpymGdhwg16cvgqLHLmvoDSl
	cXs7eZYXkx309J9m/3u3+GQWOUW2H6els/ZKrlVWp2GgtdkHwZzyt2EUwiPrqG0dvqs1FAneqmX
	oFj7vjPzC75WcrsBSNftnJlw=
X-Received: by 2002:a05:6000:1a8b:b0:4e4:a3dd:f5df with SMTP id ffacd0b85a97d-4e555145bccmr13504845f8f.6.1797308850501;
        Mon, 14 Dec 2026 20:27:30 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:30 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v8 1/6] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Tue, 15 Dec 2026 05:27:21 +0100
Message-Id: <20261215042726.73674-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

