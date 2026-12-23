Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010483;
	b=VpVN/O9009SSYDojvpTwRKnWr1yyZAXyzKZNH0DrgTPZmgE8SCiO+A3lJnazCPf7bZuv
	 FSFppwTGvPVnep3yv26Y/ybH9j1n9fimkmni7LEMTQeTOd14fbmPWjC1ypvnREx+WZWQ1
	 o6/ZXXQz0i3hIXsUbysi/TUZVOLgAaPu3hk0ZX4N8sij+uQB1/SNfBNtuIsRx0JyL+tKb
	 7/JO05C7pRZztv5r15WeVDKesPsBd2gz6sTiMgGdeEH/0orSc4XqZdCMV9RHJWyT1pgcb
	 4l/UFesD3nOLq8Fls4TupicU142FjrCXyh3PbSV2VzGYUdGzTJH0Olwo14wu8jnbIBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
	b=bUTbLI37ZBh+yTIWfXMQM6NQaslodabNvZrNy/iYqXyZ3qGdjRg+yZQQd36yWtOHtNOz
	 Cuf4j9Uy9UMh+59+WjwqbY7BVGNhNqRDAMMrpvdsqdIP6R7Sg+VrONV87ialXojSOB7e1
	 wbRxExI3FWt9Vn1cfG2xSckNfqSLOfJlonBEdYGuEfjjImuJ5/EeT7xae+9MLtUnH967g
	 NFs+3nK6xdHVPfufLpJV4AG/utrpkOsZ5RvxSoWcUi0KI+N5OlL4Lm78jrYlaK0IFK8uw
	 HwHGQOqloJY7LcSTub0D35eyNrwQdGiP1LfuYDs+hfGr7g8S98PI8Q+xnKZkm+1xtWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVzTVCGx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246B7606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246B7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVzTVCGx
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1701681a12.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:21:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010481; cv=none;
        d=google.com; s=arc-20260327;
        b=IFB08fNWYNZS1cjbx63suuk+Fm7ITur3Pj5NfMhGoJkGOUy+BGlLDeYRSXlu+mvZEr
         s3P7YYWacHNjXGKbQGFJplIYt5m/hR99U8j7cgjWnRrnvE4Wvva1xSt/P2UVa7vlsfUb
         LPCcZ/764MAakXOh4WG6333G7+8DHLizI8CegnLjnqHeQ8cxKYmM6n7ojAYdtMhyX9zu
         f70aFCOb3Ab1v2MIfIFD16RIk1ipmZqE13yMyM0HvuZ+X04JjOnFginfDWn4U7/dhOXe
         kcAHAVw+Y9g9KMdU4EcFa0oYf3uvR34j+/cJQT4mKnkg7SrIOLFxqo2mMGvVch/1/u8K
         VgjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        fh=0vnhg9X9tNFvuJzJ05Fj+v80AHDVpz0sOCza4n5aGFk=;
        b=lkS+kimZ7YAyzuClnUn3VGHk+dTgfznllRZqQJFNamrFuGxpwhDW4Cq+44TNrDXGs/
         12WJTw3XoHEqsGTa6KK9dLCmMQrHB1eS9+ba/TqE0uvpJZxq393VLAAix1cO0DU9IoF+
         /jKfpDMGTZXj7owiqJzjIQkQ1McWQmlr1dOkE/esJoFa7VkSrlwtYpJ9Ba/AykMLvOnm
         kX4eZ2qbzpFc3+F4Jwh8vqo6uBxSO0ESWGE58k2Zdkwtq0uDb2mny6jJcHIAFULc/L2w
         jh9/nCtdUqyw3ALcowx39EUVQTgBhR8dugdbLIYnQ5uVL6nXLX9Um3eJlS86jsn1khLP
         JffA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010481; x=1798615281; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=qVzTVCGx5B+Hed6o4S9IklXRZJfML6llTvaQ51Vv987LwJpTMMCT+g06Exg0JpYCFZ
         YZahunxeAfDF1tUD9o0nLxfckz2g26+8GYUvpiPz9HKw80EyqptxjSXOAkmh2S41PpMP
         HlL22XFy/98XkDeZTGKJcPd2zoyMV4inhP4w4nqQntbZ4A25j4jwRtncqUQulzRZRsBe
         nw7HffAcSsAYAS9YQAi9KgCiu4QXM2+3uPC3SxiHGbRrqvQ41wVlhJTjLTRQi42v8TBl
         PdKOSEx0cQJhkUNWXvOG1K6sQyEWRe9KEDJ8bxuzzf6K3D/AGUDwVq+2BTQkdt9bkiIO
         j5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010481; x=1798615281;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=xVOLwNANX4GuMjr72LVwCENO0fX9NXU/HcCmB//8MkUQDj/TwV7nXXVUuFfL++idAS
         oP6UhhUChYacwSVyPOi70/IQVFL3OMVYTCjGKX3JqRq/Ulr+mA2P2g4ZQ2Ewe9owd/OP
         I82gV/w5fmMFrklSestDjFAhvK7KNnKUFMf6ikkaNva31kOChRbMlko2dg7xfCy06qy8
         EEwDh43y3Rlz1w1LfOthQ5Appel9Npw5xEKJNlLfManSYYeCUzv/yAw5GnjkYkQqx5do
         O0NRrO9KIB24uMosl15DO+BHTi3GeSbDPJo9LNVG5BFAqWa6TCoBSNiifZREEn8OSyHi
         GzSw==
X-Forwarded-Encrypted: i=1; AL+hErEc/yl3VBYCWmSA8DfKZs38rvIjfU6PP21TUVJiwrdud5wYHDiJ+ljMFznkZZXHI2QO8YQqmmyZenG6@vger.kernel.org
X-Gm-Message-State: AB4q+uF08BUxri+gHGBvBmdWX/AQpz+YWWw8lJaqeGEwoG8TdGLTDRZY
	ExUC5JsjO9VYTjwOayt00cgGkCAz4DVGgyJd6XMgYkwqpQlHYvfXV0luUPXloofjyl6JdSzCO82
	civLE1Csx636Xfh5ZCno7yaTR9SX36rE=
X-Gm-Gg: AZFdTZciSHMoR+ibhb9QEQjlGjf3Su90aRYMxAAz492+BFRloM/XKfOeBC03IBUeb3+
	7xZoeqPU9iBA7yx/RiC7abBSTdZH7wJ+ebDYYYu1qAIieT8hzv8JkPc5OEXXPCmjitniRhEEsmf
	7FVGPFmVxK8jxxU50CRspIaT5LqmYkKnRpDnu5fu9W8iuW3gGqL9+dcpIkVWCJeNNuT/T6c1i/b
	C4zu933e1DcJ7FifPNlHzPyNsWg96xm0QkLhfHmassnxI1TlB61VaGFmrPXlAOb0Q1sWv3iflpe
	3k1gpjc2QhqD8v5RL0Jx35B404N5oacyuhy4uo/cfCBlZ2LmShkkS5NEWuyll73dt80oR3V1TCZ
	O3fGlJV6b8AValq/enP9LGOWF72P+YwbH7/1DlHuNwdgmabdx7w2VLWAa7d2Rmkjy6Hj53R7kYD
	GDxCnazsYf75o4gpGjkaq1q0wqxjJL31+B7DqaSxrF464R2oL+7G5wQulBHFJkaU9VK+NGu29fr
	N1DP2KiuNd4a3EG/XN6jE+jcaRoGIrGWdz/pSEJGLOqoP/OU2SggdzCvKSmYNS4soSgHBgneahq
	BZav/g==
X-Received: by 2002:a05:6402:c4d5:20b0:6d2:bbaa:a75e with SMTP id
 4fb4d7f45d1cf-6d2fef259c9mr1936370a12.13.1798010481386; Tue, 22 Dec 2026
 23:21:21 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
In-Reply-To: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
From: Coldboot48 <fpestudios48@gmail.com>
Date: Wed, 23 Dec 2026 08:21:08 +0100
X-Gm-Features: Aa3M54pKsoWZxJH0HzIvMU3WVfECqV-z0zSYjf5y6QfTUDSNl3KIs4P-f-Zt-F4
Message-ID: <CAKtGcbnKB6QhkfOtwdnwqa6=TNjb3X--wDSJZg-Qtg3VpBUOwg@mail.gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1
