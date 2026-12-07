Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668896;
	b=wyZ24vjc0gwd/PmL0XpsrqXBesILJ3KcUICL3Iw0WmUarlg8clZY7J+pl2Af+0lWMxBe
	 MTMMomiD71cY7ajygIVhNZDPD+g8pMgH6QVhiXKQGYIfnNe2M48hA7dqI9+/l9j03IBj3
	 M/n3MrKEnvnNpsg5F4RYwvnacM+XJg4vxpJJMhu0FkXYN2pBdmvHLwwMT0NpmSEwLaTh8
	 8ro/i0JpJzfu5kQxE7/ukQYis3IjZbySTNbU/Vk97HB83DX1Swhv9dMfqBIBU1WASPnUX
	 /j367rlvYmw544ufloEDyHNbRuT3WOgG4DgMklSuOHY7261rK1UUa798SJombKRFOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668896;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Ltf/7XLywLcCwemFS719hxuAT9w0FKYT7jpLckVYjc=;
	b=3L25FMTKi38SD8Zw8gO0tWdZ2vQbpVXKyVR3/KeSzPAEDkjBnpI2WE4tr+qjvUFUYZi/
	 q/ywZkUhvk+Qf3Lg3CrgM8fIUkNQlV/d+DtczYKYEwIhCS1Hrm88os1LYzGjbl0cUi26q
	 QS0jatSKQU4PWSXjwPbp/jDqjjedDouXTWljGTGXneSNmOosNb8DLr1hoEyi4GUFt6ry6
	 ufuoyrttU9LuHCKAHIdK8dAtaoD7JKncvoDl6j/bkdCcK+KvEH0XL7lM9HLSAb0wAzMYV
	 e6K//bekJlh8r0cFUWSwlsAOuHiRsbMQ9vuUPJKYrYYGTerF+XkWNzH2aLHGAAjJKQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=lZ0y9bgF;
	arc=none smtp.remote-ip=91.218.175.232
Received: from mta0.migadu.com (out-232.mta0.migadu.com [91.218.175.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034BE606A334
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034BE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=lZ0y9bgF
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zk/gB3kK99ZzsjSkmEEM3ybchYVvrGCdblDOTcGvN34=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796668894; v=1; x=1797273694;
 b=lZ0y9bgFssy9Uei54EQiy92lkND7ZlLk5MQXPYPUBVElML88EXnvz51NDL3+RUFTLb9HtY2R
 NtjLSEiNtd30b7iy8Whodnr4wRpKBVw+qiwSflyDms2a5Fy5HTe2MN9DulYCK64jkagKio2c+QU
 F+i84s6awg+YB37KV5tOL8mHZE882nhpr9HCUEuCUwpMdAL4yqRr2nl+xtExfppjKLY0mE4bRpd
 xOdo8DatcAp+7rFG7f7rEXC37B4jhuJYyq8Vi4JgbZCnqPTwQUGsVzE0Ef3GvVOls+ZtlraQycM
 ORcDsTTUW3dgUZ/LabkZ6vxu8cKNSdwwA78yLY6tGd67w==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9d212b0c6a8f6cf8;
	Mon, 07 Dec 2026 18:41:33 +0000
X-Mizu-Trace-ID: 9d212b0c6a8f6cf8
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Val Packett <val@packett.cool>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 1/3] dt-bindings: interconnect: qcom,msm8998-bwmon: Document SM8150/SC8180X BWMON compatibles
Date: Mon,  7 Dec 2026 15:39:12 -0300
Message-ID: <20261207183918.284220-2-val@packett.cool>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207183918.284220-1-val@packett.cool>
References: <20261207183918.284220-1-val@packett.cool>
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

Document the SM8150/SC8180X CPU BWMON, compatible with the SDM845 one
(v4), and the LLCC BWMON, compatible with the SC7280 one (v5).

Signed-off-by: Val Packett <val@packett.cool>
---
 .../devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
index 0f7f512fd66d..88648fb8847c 100644
--- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
@@ -37,10 +37,12 @@ properties:
               - qcom,sa8775p-cpu-bwmon
               - qcom,sc7180-cpu-bwmon
               - qcom,sc7280-cpu-bwmon
+              - qcom,sc8180x-cpu-bwmon
               - qcom,sc8280xp-cpu-bwmon
               - qcom,sdm845-cpu-bwmon
               - qcom,sm6115-cpu-bwmon
               - qcom,sm6350-llcc-bwmon
+              - qcom,sm8150-cpu-bwmon
               - qcom,sm8250-cpu-bwmon
               - qcom,sm8350-cpu-bwmon
               - qcom,sm8550-cpu-bwmon
@@ -57,9 +59,11 @@ properties:
               - qcom,qcs8300-llcc-bwmon
               - qcom,sa8775p-llcc-bwmon
               - qcom,sc7180-llcc-bwmon
+              - qcom,sc8180x-llcc-bwmon
               - qcom,sc8280xp-llcc-bwmon
               - qcom,shikra-cpu-bwmon
               - qcom,sm6350-cpu-bwmon
+              - qcom,sm8150-llcc-bwmon
               - qcom,sm8250-llcc-bwmon
               - qcom,sm8350-llcc-bwmon
               - qcom,sm8550-llcc-bwmon
-- 
2.56.1

