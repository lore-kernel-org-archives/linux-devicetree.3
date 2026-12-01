Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133172;
	b=S1dBVOwljhxaE8WRMN91oHwzpkiLI4d+Hn1BClvu6I5fAJD57o0cZyvTm5LlFmf0L1d7
	 /vCvckCvkD7vKm42z6QgLWZwgQb54/k5QpubIt0dWOeD3axRXyT92CH0Y6Uu2tCGrxJGW
	 tLKD+15GvXGN2AcYQ/DYtmnDrLmtd8uXKEQZ/k/M4m9VCY8Yov91b4hoA2gR8ISl9z6wy
	 HjjTsVhiXU21dAIsuIo6nA/BWlCV6f6gjWnT038IF19ac1UqcIE6tOkiGsyJ5H1LMUwsJ
	 ++EzEz1QFKSGdGCxVdjSJST/Kw6CB0GzUSNGWmb/xbtW/1vPevlmIIhTmg+SwD8XfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=Gr+XozdkB9QxHoB5dH464H74GCuEZ7HvUweznByB8GxROkXM+Deko6JXk0foiWnQb8Um
	 RlLxRBg7Sodwacwxw3TKtYDyk4Hfc3wmJ8psEMNqw6FB/puDFv2vj8NPW6cfvuN1plSyn
	 a1ZfsnNbhXVTKB8foR9V82801KWF+/5eK6yFK22qe2FhRVR+F8QOWbvDdRgwVdWsjWtla
	 dCZF4AqBkY0HBs2LyVtjjowpwhUfsk9yl/GNtapIyxf5vCk3tMz7wMlX9PFbbJLlwDVgo
	 98KLtM4CvHC4mrR5xfGwsDEF0H763740aQ8O2BwALY0nbHsKG6olSfu4k+WSXqM7elA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C727606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C727606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3863db981d4so16272923eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133172; x=1796737972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=yclKopP7HAGSvGLUENIVjIZYFhpuE8xH4giUM3Qf6/kcq0jqBENokhPIHu5dXJUOoO
         b7ZSQH6wTTgiPAnkm+SoX2XmnENjTDZdEvVvfIIU1HEGKQHD1M7TlrQvifje/345zNeM
         FXmev2UNOHlG8UZ18JYHe48z8aem6rj+Uio+9qvUk9WhT9f1u2ux7J/wpGHuYOOeUNOh
         UXzAj002XXkIpyEVayRaUZkV2sr1vAXo99S/1lSLNc3I4dWbQe8LkutvGYJpFSTC0kL0
         4nWkxac0W64isDhqBa+ClN6U57plgS/2inhMUv6aWb2AKNUBqsev7EJxSYWvGwBKMsre
         UBhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133172; x=1796737972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=tJmeNFk797vbFgPytw8MX3urPDF3Lsdhi+P69PG5q1//miZUiN2mdNGcOvQOvEzlvI
         hKZol9kfuJfcoyLTcbaY+Sv+ti1NHBxNIv/GO4nirwW/Zk0RA2vrUKulJK0lhH8/eO7R
         2/y6xKjdn5/QEtkAkFNRvZsECKIsyFWwOgINUseF25+ucz2NkV02Ufg8hk4ajktvfG95
         d6c5jEBd5tNNGkYw+G8X+1akOy8IwmLHkAT9GpiIQGGGmPfYO4kl6mXUHkJGLUUAHjNV
         03AncOhMRQIQlcaPsh+nK4Yb8RIOlzoWiObK+cBRDouzurG6xTAjDmipcwX6zqbeTewO
         AaMQ==
X-Forwarded-Encrypted: i=1; AL+hErGsF15UuiVWxdo1pwTjrI5mHBH/1R4EQsi9mmACMssCc59fi5KG7CAssOtjZB+8tzV5hiwLEEVv1ppB@vger.kernel.org
X-Gm-Message-State: APuU4Z/RtAyvvwoPtqL9+88u+JvygT7U/ANpIAIQ+Dwm/7FrfTXsAKaT
	U6GfJdLAWBQdRPKbtJudAgHNtNOA+kVNNSDhvxX9OzRYQt7RsE9vvHY9
X-Gm-Gg: AZFdTZd349TsfLbjXG3YqgO9xyb6fJwX9C2RIvflbYanbbn8Hn4aa1I/OSQmU+YQE1v
	Pm49OhBVgSEP0lqkYy1JbpIewa4PFj2zov/1xMwoFrLLWZZUrpT4j1B5PsxFlKrvwLpfG/f9AkA
	MPGHAzjAzOf/vqSnv4IkSUZ9fGC99wX3MKL7KpS14tqZpQO+NqzfGvkaNxz64hF0l6iqDCmASqG
	29yJIGRmhcKUpVTrcxBaM8RSaX4Knss1bxERBparjIjN2mTbS1q/yqE3MKG8u3YwSv/2EUPq/XR
	5u+QVEEkkEK9JzG8jM2oNjhF4WLPCNPAVi6wc9co/x2d8vL5nucWJkcgJWT6X8dQ8RshAkNuKYe
	8klarJgAwU6/gUEK4nXIuWdE0+zkH7wnXep8Z6B+8YVduAwy4CtKxtVHdQ3PnIeM2LFqrw8jBVv
	tuTRyZAXhgctgYOy4AJea5FSGX+InnQf25z3zjjUFhCugs/GPgeYbAgOOIi2ZcjOgzs9xRzh9hy
	yLW7WF4umkdSJufJNfXtqcyhlivmeg2k18Ll/85VTv24xIjRS2NARzhoblfQfr7IZPzfABFGwa0
	Nr3sXIZhHVS4on3xZQkOyLdtUHKCEGYoxDXtGQecVBjqiDL11HHfP611uwCfkxXGeBeDQnb0qPy
	LVAVCj/U=
X-Received: by 2002:a05:7300:ff48:b0:385:3595:5e87 with SMTP id 5a478bee46e88-3856fd5b5damr35292671eec.16.1796133171304;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:50 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:42 +0000
Subject: [PATCH v17 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261201-sm7250-v17-6-1477c54422e1@gmail.com>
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
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=2KIlC3jiBagKT7OnNRO1qXmud4KqVk6inp8fIRYWnVGMzyZEi0h18vw7BwKZozctn8k4cMWtz
 u1f7EFs5ih1C/baePRIxuj71xJHIKawec3YIM1Djtqr4V+bww0oxlv8
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

