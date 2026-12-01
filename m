Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128737;
	b=Dq00HnLlj09S7OInynResDQMhmIYEroJgYVbUC24eJpR/wQZOM3pR592ZdlrjXQFTTjf
	 4SVeJoQEY7SUfPjf6hL85uFBGUvISfjuZzo4zTi1pKZdhDWoG24+Yi7g/on3inriQSx3r
	 2h9zzGxGMKg30GQjt5fu+q3WoWbUhX1p88Od5G58c4uYEMrhT4OXiP/EfN5+tWfD5+KjY
	 u2pS/r4JEEEGwmKroZn/F6CQWHKmx+inD7/sNoRnhet+lkZOMG26MmtwjkblJuaEXhwS8
	 rGQTriN0KV3WsM2zrBiXMAl0T6dwYhVaO7RPNidsZvDpt3oPEVemVLk0mfcFv+yiwOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=KexDHvNanmC9S/wltxG5gaDj4ZSm2zkMkOa2B67QroHU//82cqP4qzRVljEDkt+TiQ4I
	 iQfhCvCXAcRwF5vzoixe0LL75w9lf51do/jHgasolpUg6Pw7+GnHPvYWvthGT1Ousrp7K
	 bl5LTcmOjXGp9csFPlBD0lcPCHET2IqJOHVQ+HOHT/yd2aWPBWktbGocq6B7Ew1/9GxHy
	 YdSB4YRcLfxRDaB731a3UjgewGu25GPe8CC3S4Kk7dDV3Mzv3FHDWXJxERBX5/DVzOB+1
	 /x+EixtrrMgCAmzfu+O5JrWqw7BjpQGNE3ZewoQjANFcWvjNTipp7SOVDyt/TdIcu8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411EA606A680
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411EA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso5708491eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128736; x=1796733536; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=H35hgXoxoqCyT9zyIXZ2U3ghxSKyWDNFxR48TAbNY3gtu+JxJS4Ow41yjhPvM4PE8V
         Ia81MGGW5tJ7MWueU5mGgHsmkFJqMZZ9l7SlbMrllzCc7Q90TxScjZnmohliMPRtTlVT
         vxLbVJu+crGQQFQl/FM1nvXABGiwt8ENZ3Qnbm3ajIuGGJ1j/JHGK+h/gAvxjpFfWcTM
         ceaH14zuLX+aW2PWqg7ZlSQ3AOnzfoUqmMxKmm0zsW5M9rlGlQA6sI1DL3mVFp59Onia
         JK7Ooe+HLMpE8kUu3yFesKTjaUKyPm2smJpSjepIJMK6wVK+2sz7V3vgxwLnM/r0t4uy
         2nTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128736; x=1796733536;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=et3e6cKUi/dBDK+9bVChKSpEC4cND1NHEnyBP3vKVP2Q4HlD8crk5ilqLUV7Zjx82A
         8qs1M67Omw9b4ReiiSXmONzpJRJuOXUQsUEuIGWJHEeTJ/Gks8qosFty6u+1A6/MZ8Ga
         qAM1TWYUcS5LYE72O4MZWgWLcBzCSGYqw27L8ObAeTqpOnYakF9SRn/jNgwZFtrWBtkw
         2ev+RMvtuSKz2cA0gIw+5WeWksG/XeS7VrirxYRWKilDHlIswojnS57gcmELQCE0REAR
         252sNojcFaj1BT6ju1WUo41h0RPAyDjVllo6wQFKjv0dpgCe+6IEp8Rg1yXUpSCLgG+O
         KRrw==
X-Forwarded-Encrypted: i=1; AL+hErFM+SCv5f8AfeG9488mrKgYAiAH0wF37WINyfoCXJSRXggchYQgEWVBsI2xadILE1Yul4rmAGIxVpw1@vger.kernel.org
X-Gm-Message-State: APuU4Z9JYrJfpZMbOBIno6PRrqoy4I1Y+BeYniPE9WUfESplH6n36NHE
	dE30HPSydpLECS2mm3Ob0Uc8iy64+iNtfSWoKqoqv2PenOdz7K0828Gx
X-Gm-Gg: AZFdTZcTSiQfmv36ePLx+hEJyzRB/fFrRVYpPhk0Fz8BabHaRt1EhTKZMgaJAX2Zw+9
	0RoJ5Tem2b09e2rBnRmjhxaX0fuG4uWA43lMoSH1YaFmIiuQRK/i8fQqEgkFFrwM4EbXRhlJUKL
	l2BufrUpa3wHrwZdit5pW47SjtAgOeQOxKw77e+f3e0x2BJRSuwIX35QcmZqHuZhGDGzXpVdA0e
	51z8T6cdHtWqKnIFn7zxY4K8FRz4whZsPPpMiSYJl470LOKQouDJwlnrWAof3zOMAUIcHjsDSx6
	jndQD7sVrNJ9WqtQGGryzsh8wIfactSriQMqUiYurlUXqIVueVg2hA1rGV4jfqrDtBkjwmAitvl
	6RvVdQpfcaEEM3ii+YBzT0GDo4CMnKPIKooYDHD6B+O7XDhvjsJKA+lEIfejk02TBpRSJEhdJnv
	UQyrbRJv1ooKmYSqZQhf9Jt/RBs9OPKbzGydLq1UliwVLrnQLIEsTIKJnUFmMQxL6dAb2/OVPXN
	w1YyTw0AQTBSepWH79ez8/PEncnrZx+M82iej9wW8Wq7atWIrbijIDw0EPjpuajuRWXZ5oIdHTj
	2KBQ8sZeYlIbsoG/s0u+wYJp6QhHzKPwGqNzVkClcr5X3V+PcuZIgkw6oIQ7of9NNduPJ7s1boN
	UNf3LOFw=
X-Received: by 2002:a05:7300:d589:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-3869ff18213mr33476035eec.4.1796128736444;
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:56 +0000
Subject: [PATCH v16 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v16-4-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=iTaxikAA4zrZVKlrv0ckxnUhERlvh8AtEaz767wp+qg1UYRmfqZrK8yaWqgtlzn3S0V6cU0W1
 7O5Zj/b0FkxDba2jNEhL5dlH5B3EVoIMX3JoqoVeGMRenm70JeEyobb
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

