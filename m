Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128769;
	b=sv0gV685P7ae9d/D5Gue+VWx8l7qkWkQOAvsDtrn7gU9oaBhRF7OBomEzd9DhfttLmab
	 0SG8/clNkdw/N6cXmMlfiqWLCkYPKW3N/WWrpO1vV27tGRRpvqAEeLOBT0TlAjq42rP+J
	 uOCW3UlgZPTWYzkqsXjQqALtFcSCDF36a0y7sXkOcB+I7jYgg6bjRPGmjDIeC2EUvnAgf
	 qCCkmGNlaL/afORV1zNesCUI1SRkVi0QMULsEVuG/ydJ4M3UISVkaW1znuzheN+BYJlkL
	 QR3nYhMlLRlPRscKKcjjgeVawElBnabC6Sp+Tt0Ff3s/nkuTOGVyxm+pGX98hSx2tjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=h8DcItQW5u6NoUPFT5KC4HfOsmNStznkfWVyMYgFvuo6u+FBVUQI+c5+F0I46R3DCgcs
	 jkoqoiWRr79wlGGcitj3Pq8PzsU8JbGFQInZQm6whZHuGm3e6NSFhKZ2CaZQVn8CW4Kn8
	 JrmOaC7P1HDafJTwkkFIqJDZTAV3tQduJnKNRs5B3XLBDC+2D5i7HXTFt//9j4LGRn1aj
	 Kqt7aI1qjJTLzu6CV36jVanZCf5KfRAvUGT14AFK6o6PHeXOeclr+vVARkRWqzXeZ2OqM
	 eY4khg3IWdDqRRz0XE9wP474XQPl26wwoKnoLfHr4cQV2AaZGba+iufajWIJ4Pj9m9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfHHy1Qh;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F07606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F07606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfHHy1Qh
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-170135e43c7so4667373c88.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128768; x=1796733568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=zfHHy1Qhuw72uVD1WqEXG1qIu2rMPhetll/BYcOiQm4AgNfd+emUmFuj46ZWL/3v1k
         CimO8NSA0k1dyHmGy/F8flY0L3u/+aNq/Ye29ggNSynFJa6AoWYV7SZllyoDwddzjHCl
         3PQmrRr6cloSt/MUtQ4iDYCF2LjST3nDOVjoUCsjFPcR/ox3okhzhW+FLbbANu2LEaX/
         weTWGMujFoi37vTBgtBzARj7TwbQ/aCIYo3GImU0ZN8+SvnzO1QO8ZURbSOpyelqff6F
         54sLMDAoDjG4QUvwnUIC/NexsbI073oIx5TobK2Az3Z426fYlNr/yQiRZg1j1c4+K6QW
         oldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128768; x=1796733568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=F+145DVzgzfUwBp3EAU9uDDILGZApM/wMeLLELs/sikdiqkOFs+GW6LBfLNeIB5Xq4
         HPLXVCJOWUiGaSZ6VafZg5FDDG5O/z5lTnPmq9k14xxB5cnTRpxVtY1IAc2P5PIZvG5m
         /YVvfjxCuI4VHIEWdvlOvaVl542m6P269lE2MFCB9CcCeNyr2BupJpMa+AqrLhLT2wq6
         GEn0+h8aHig6Y8SyCCFQDxERU0HawkoT6kT3Gj0V54nqnWX2DYYxc9me/28GcSQjaeHa
         AbahsEV4dTFmwh0QdqPkM8vZAZIbxDHVpCPXQmYf75sbePKLjGqW6Dzaahbq3ZIJf+oW
         WX8Q==
X-Forwarded-Encrypted: i=1; AL+hErGj9FamIxTxF73EOxCFNydn7ePUwlHbXXUfK2eo/biB3yik8VzV6+6iYs2Bo/3m37Mw11ax2+1BTNb4@vger.kernel.org
X-Gm-Message-State: APuU4Z/Jc43SOByXPkEvVEtmm8HfrNenuiftdAGRcYWB7qUalc/Hg4ZR
	7WZSVQGKJXJtMnwCGjSK28RbHevzhmFPHw4WtJ3czxdCpBOMDUkySPo5
X-Gm-Gg: AZFdTZew4CqR8lpiMsFqVbVgfD3W0p62oCrdXj4w1kQfo4eR5ibmKy6CGl5Iace/2ft
	vloiL6e1x/nKlq9/lft/xMuWvYTSg/kj4E3g34/XTj7mgbukjcGO0Y45cuK3/owGBUyEzRO2ALx
	m2h3PzBTVOxGWb8FH+4oyFjDqOZKpzyD7Wy6lA6qIeHzMVd6RRud6Yxfr4gmq2euS541kkHp8GU
	HrDV6SKl2Rbs3dMJ7Ec1Moco78mGcJEzFWqLZ0OFmFVlNBj4yGzTuN43Aee0Pz6u02BmbR4oZoZ
	NvTjvLDvx5Cui0erJO9nfpqLpTAzk9meQBl7A1zDm0sCxu0iOKSzVtsoO/njQEtBqibmWTTtVhp
	gkC85aEA/uYVx58uWdJyvnR/GAMbQBB266Q2bvZwR5YMOlcd6oDNEmUNQOOaWWWEBBt8wa52imF
	7rMZ7v3+QVmVnlZwYoHGmDgbcxXQNbxaQl11IaJkKusEJEk4L5Ir67cO09leyByAI6Bbk6Jl5XB
	s0U7nlXgE0ICGx04YcwWio3xvAJx5qO5WKGVOQNtJIzIEIUJaYnOHaO7mVPWgS6bJRTzIbhNpfx
	GL64CPuFNsdwU0je6vA2JWiK9BBWQxEX9Hzj05u9LGN8WUsfaACo4DQlkVr28poNcFpY0DjWq35
	/y5t2WO4=
X-Received: by 2002:a05:693c:41cf:20b0:386:dfea:4434 with SMTP id 5a478bee46e88-386dfea468bmr17542953eec.2.1796128767783;
        Tue, 01 Dec 2026 04:39:27 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:27 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:59 +0000
Subject: [PATCH v16 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261201-sm7250-v16-7-ff2a373e16d3@gmail.com>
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
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=iWFxWIsaA3EM9fXJQOb3uX8EcLq9YH6UD9usl3OiPJgGljFOF3vWhbyo5+q9+qtl8h2MdWrKc
 OI9M3jLLj3LAT+s+LxELs69OvwKoFJ++c/+pMi9aYVtJ5PfxNdSYR3r
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

