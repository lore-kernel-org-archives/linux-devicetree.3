Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133153;
	b=mz/iIzGzFKnP8OW59osd/yNY5g+DXRnoCqFTD+G3g/ilE4h6lPbE6Aomc6ClRQdCNW/7
	 IWtN4W93iEDQDN14PGTcWV1QooTxgzzGBrDc+ZhM24j6DTkr71VPq+1sLSICr/SVQ04wG
	 Xfg66aSKalg5nbzRX2q1ZzoPZsD7DM7x/60xfj/+H3f6gTAuifmzBBKiqk8ODSZx0XISs
	 il2C72wg6uYhrFi+iGEHY6KsUuD5odhZkUsDL/Dwlzt2w0ag9pburqe6vEVyk34kETUzu
	 YAOS6siw4a3ZIxlrFwART79j+FfjmgIychf654N9iuEY2ldxtXALd7P/wUbfcVFFc+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=mZ5yfKXBHpmplsI44fx0gaB1wM024P51D98ujp3mlYPJ82mAKdJd8QFllSQfRI7qgz3W
	 u+HAfOUude77BJUpuzWhbqAgtT/8hsR/TGmSsbTE37PkvKYReBDu2Lz6/0ZvEhy8G5Dic
	 GHEPkLWIt9xKWBQS44PYyZvBtgkMc9Ztua5vrCe6DF4CsIOsd1m6yY4KNpJZhwvo9Qt3j
	 mFCFb2a1IIyXUGm6yJclJfqvYGYRFCUWWPLg5zx1eAXEpGHmVhOKPnVc171mbQkFCkGRX
	 U+qazqMMgpOdYPDgPh/7eag2GQ6kQDHIddI2D6gsQTKNM3cb8Ibft8G9k2d9eNYgdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597B7606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 597B7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c71feeeaso9142291eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133151; x=1796737951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=Vnvbp2AEj6orw25hUTmJkb/STrs0UGFDiXQciSmVu/JoiDfPCtEoOtrXkJk1tanL5M
         HNRT0nUxv/7VhCV4in2zbMiXEXDiLzx6f6sFOhJAlHMQ1PLvEMkGi2v1fXqOi6oRLFRw
         HBkqx/EZ2U3dncbkpyuhzWyZ3eaUdOKTNk55PLq1Mkiio2nOtmRrZcGFC2nrVRnS9vFh
         okgjnNPdH/eYDKewLt7OjjW1OE1ibViE2Y9RnNBIjrY5m5y4RZf0tmvEW6LcxrwdXJ0T
         AxKvOJDQC7vAIoT9+r0L5RDmD7Cq7J0JP0l34RzTf2Iao1z6E7me98hdYlYoAgBzsbqf
         ke5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133151; x=1796737951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=yUcSE0YDve/XXfZsh1PuKd3MSTVPLOa316uo8KXJkjejIJPa+rQKxEYwkwhToxCpfz
         tkIsIb+7FtG9g4udpEhIR/y/qXAAYS4apCkp7p3/AZ17qfbTQbVLh50N1hhQHiwDI2zZ
         RPPT+ngF8oxc2pnEPPazUyFmnZrgiiVGJQpoNV1BlPbeNVkB/SluOh5P6WkmgCsKWyGO
         /Y5Sy/0kueVXB3SDGsom7Bv4On2gLCL07+8L0/e9bB7SOQJuRFuKEkXwMD3/B0ozWfTx
         L+FueUQZ9uBgeYru/YDnV5r7nHMR/kKzrig+sxQvoGCtf64hb8xMtGuSa+EO/uPdtBzV
         PU9w==
X-Forwarded-Encrypted: i=1; AL+hErFr9YN+IRIUHIvhsvniJr2AhIraKu21ki/rRXU1sjrKQZKNkrmzVtalZhS83TDjexXN4YMRzt0N81tT@vger.kernel.org
X-Gm-Message-State: APuU4Z80HdTy2IY989UwehgMrgHdCXstvXT+SUsScdHhMEjG9HjigKQr
	qEwMpcrYxdFQnBgS+D8QsrHrBcSOSjsJzu3vlLyo0b0vlABC5sCEj8EV
X-Gm-Gg: AZFdTZfpzn41H425+uJO90QU5WiNSnC98dwWFcUeiyJFIwxor6O2B1unbQ15lDdE436
	nRLSCnItQOY7T0hZ5vm+//kk3Pr2IwhLvp6hrLndDkoAZk8rq0FHTOLKZdmgF5qDYGGWrc5GFb3
	QnN8+RxSBzbV7ZYdTAAELkVNy+DB4ZWPMCS18LafV+ptI4auNvaYKcgpVYdlSQ3/e+K0wx+aLZY
	ocN4RKtxW4XVLDgWmaGTZ0jJNg9MP+rDOn7cew19E68nCIYMsF6EDCow2szfgZP5Bc2SLAtfa5i
	O8wM4hOeTw78vT+cKWfiL/bG1EWIqF8lY7JBH2j0Y8k7mObeOQEXQd2vrplQVFHHQGQZtsHFWN6
	Qc8UCI3JRRbMiADS9jC99m1GWE52mxEEwYWAhdG5cJQm2HyAbqWsgqSV23LLnJfW94wc87h/mf9
	YOVCH07YO1Pqopsxs43i934faFMNxQthNnB/P6VKhffmp1Nb+hiZ4t8350HK2b+Lnye2IPGG2XC
	p9nZ2jBosOG/0l4HoO4m0cy4ax+KrNK4kzAITLgFlevMfpzv51dDQ8eBuhNP7c3AwZh+VmaeQuf
	Tdi2bQh5ytJ/rrbt56qzVYtn6bebxMLRQyItBZ5xuBVHBDDp4gHWukFMBUD6azqULqY348uABex
	Me6dhDBc=
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr20902168eec.7.1796133151283;
        Tue, 01 Dec 2026 05:52:31 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:30 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:40 +0000
Subject: [PATCH v17 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v17-4-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=0Q7Q646gETKT01ILzcWM2Uge+HHw6MVA0SEzOzwwljFKhLXzUl99Vk/56gXtBk36f5/5Cz5VX
 TCGx6/wHJBbD/DmNfxzIPdUmWtygMAc8GHQeNOqKC/3e1gtF83oHvkY
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

