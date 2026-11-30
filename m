Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046398;
	b=OKWmb9x3V+bEe5ZysNLBKJ0PUF6sQkEasO46FOr8lCGM+Gz+WhWrYEcSGGdVPwfhU8p5
	 Z6MmkfBayy2mLSTwYoIif3A4IaQ7MgxeJJw5Pd+9HzHMVYEtMT0vI8dlSrBAamqeJO/MT
	 THJwn50mz6XeiYw1rX8sQkXT13a0Savizgxk+/d+s52PCPBOj+0zufQVh9Hy7fkbGlpkq
	 BbWFqwX46oBLeShuC0dvTUH90FrRUodiw2ixQFuZeLvZxYyNmyedmmxJp0CkMjilu0jo3
	 91LGnK+vIsJt2y+5deHdWCt7qAC1DiovauAQ7Sraw2F9ZjWG35DKYZ+x7FMZYkemKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
	b=ZvwlOpzyMNTP6n+vCOcloPgNC/DRsZdxpWGTkIU5ipmjGyqrI1hAY+wd/CvD966qJRa6
	 3z2fl7vODxLYTX8hSnzbgcUh/Xq4NnYFdbsKMezxUHD6Fj8qiGwyY/2J+S3cco1fj1Drk
	 Pi9KXQCRSQCLhwm38g/EqrhpyUX5XRkuQ5evK5XRS9MXIunmoCG7lZRUvB7JlslWXYXkv
	 YY0LLXZtv4q839k4jW33OFZsGKRQtqLuviqEzVexJYoXZgVuJyfXHcxOKI9Vtmm+c+x7J
	 cg3Xm2wNox18ytFXw/0I+OJfELovZlJRlrB49bMcixGzbDLzMYvYD5XICSmGt3MWVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na2HDCPm;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5513E606A33F
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5513E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na2HDCPm
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so7009715f8f.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046397; x=1796651197; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=na2HDCPm8Z/WQgyR0fQKTy5GIMbOiDEkmfddaXAEw2letzklHGNEoWKiBk62rrPdzx
         fSuFR+okJfZxjdbBjUXriLisOTH7eTcyI5I8sFORIU+p/J1giwP0F7qsClo8Xxw9No7Z
         1xdnRMAQ9Ebjzrhb8MK/vkNMlSv2nBny6Ha6N+nhEFImvDJxK9pbSHwumjEnNGVCB7ig
         TWoLDgnJ0rL0/zcYvXexGpfkZfSuWIr9RR+Dn2uf/iNCvJH6uAXML1VhmU61wH6ZwBDP
         TDVLwiGJcGUJlSfWVrMwI7WLEXBVgIIIq8FOfqmidQZcSvi7yDU7rkE367gznvAsry+D
         oWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046397; x=1796651197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=uvO2b4vG3A5CSewFrhxcGmvp+evFMT9/Wl+4lIzu04u84cY3bCo3HfyZrwtAhJ+znY
         DBpYuHcLQZtlZJwiEenn3yIfj08q40niZoKMGJ1HMPr4pZCqmjP2U2yZNkd4Oslp+AR6
         ei3PVs2Mg7JIdijH9EW+ia56+FWDYlWCagdCWEJDNh/xxaMpTy/QCaLWETbfm5mIDK3g
         7NK0B/MWyQYoNKe3/cMDkW2/qQcggagobj1BXDG+2A8Q2v8xQSM/pZQQ7zANEeTJmUGV
         0UIYh9TjAS9VKM4ySXL/GIhGS1/4HNEJgW515n0xBNv+WYVDsHPDw0CmOMiDSOSzAav2
         ZGNQ==
X-Forwarded-Encrypted: i=1; AL+hErH25eBcLAw1TUjRvgNLG8Xh9OtvGUoyGgauUfiNqg+PODRezTTjNNk2YmK7k+910+ZXxG+XgKeVd6/4@vger.kernel.org
X-Gm-Message-State: APuU4Z/xi+uvmVXJrPT0Esf4qLfPktbvpNuK3BPqJn9ivAQAeCqp7WXy
	TGUzUdMeQ4Zut4VnAJXMMkqVMCMqfvjlsxyl6fYbqLOq6DoZG+bHGP/L
X-Gm-Gg: AZFdTZeM74YKpheMWw5Iju7cHcLGrSlsQita7QoA1a1LUDHyExvF1qwP5XzeUSZmGtt
	UbOmLuIChIyrZAgE0DAa5nrNb0PEv1XXb4j+j6ISEQRgQkX38hg9ojzueM+UqToLva4DIYjXo5q
	MeERYuSpGDmDApzHE3kk/MqtM65DgspLee3jKYioRWJm/tFy67uwTk9umgb/kaZHiHL5Hv8O3Kr
	n8maqClzFlGqeu1INicOXJsyGJMFHNvK54XDIUCPQ7qbPAdNIWAhNRDCzqFtWBMZj956B4F62wt
	sF+ejYm3YvC+HTgn2ExM7RTi8PRPZ80MfJuI0Mf1zacow+l4KsCdE9zoEEEsertQ7Wv7oo8z78t
	nddbRR8aKrHYR6zG9m/T/jKl5GqtXgCbcifzNbqPhZvQongP6Xq0fI6EM19yQKGO7wJwkPTLWeX
	5wW90TObfRYnPSOmQrnlaVOOjZbrObIaZcBbmdMtXSTOHapkLXmPOQXwcJCpIswpyFZ+avW1Fmf
	pNtPMRe2WoGdHGr4RBq0PpzgDNVgTvyysd8REvU6lyOenevIDcmieA+jrLwsjR6jq29RyFzdMCy
	a8LjhI9h2U6UAJu8tz4dpGN9Ws8hm0t2B8iQvg==
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44969395f8f.27.1796046396728;
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:17 +0000
Subject: [PATCH v4 03/12] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-3-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=rZ5xhc0Wj0SK9I/jsxkVVRd7EbEiuk5dcQZat95a7Og=;
 b=63RGW54oqAghAAcp++wpsuBx7AaMm2YFPKPJTtHulb1XqrYelvCChi0GVkk63ze1jj7up8xh8
 1TDb0wZAjkPCqLmF1W/5bM7WLbGBFdSDTZu41nxtM/+MpyGcvWqoVlS
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index b77c02c64d45..7a8b72d2929d 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -209,6 +210,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -570,6 +572,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.55.0

