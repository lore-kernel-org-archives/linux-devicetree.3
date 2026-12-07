Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634473;
	b=2pkbXrfwl/4R5XgTvdsRZOmmSpVZBceWlyptiIvwBiG0OhKs21kQXGjgQMdtQJew1jZm
	 dayonzLwo5gJWEk2uIavmx1g328oP17OqF+niGt2URC+LdXwjODaqwVIYQ87u9oQ733se
	 MykojkdSFSe3kv34SRmLPrLLJGCWIvHtmi7b/ur1V27VXDu0HhzHHuwCFoSW0OdbVoG2+
	 fjvR6WAQhLP3pd6kCHk1ee9SitcA2EeeSiAYXdLhvY9bsmrgmuQ4IzbiU3rSlxApL/gKS
	 9hMLls8qF1JyRWFjr03JHpKgNn4ddOlOEpaIU+sAW4lsMwJxdqkCW4JytbCYHWRHdpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634473;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Ltf/7XLywLcCwemFS719hxuAT9w0FKYT7jpLckVYjc=;
	b=PK6TfXCGNd+qC5H1EGDlsykC/58tsWyz+ddIDMhwiyaA7oTTHoLYTBcgjkdgbgFN7+3l
	 1/fKbVf64BLUEh5LgPx78iBun9Qib0PZNzzeX3PHdfBrR7VA+LON+WN2Hjuwlk4NEwuS5
	 xldZIBdpZGOdgli7WterE5VH2aBafQflDkV8SMoDlj0Tgv72yYqX8TrQ3i0SaIPTongbt
	 3yfLMSByp63RYQHNZ4f6HijvYdNhf10/7h7mFwTDTBaTOduH4w59RFp4+Cu6kEqL+piND
	 E8A0pV8+eX1mlB09MVXhs1UONJX/BJj0nLZEUcmO8V6QkC/3Lf0LCNtC0LBDvaqcwJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=VLrg18bO;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA126606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA126606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=VLrg18bO
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zk/gB3kK99ZzsjSkmEEM3ybchYVvrGCdblDOTcGvN34=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634471; v=1; x=1797239271;
 b=VLrg18bO+FHzjRDswrKR/RIht4diWhW/FiR8OzlfsVu5Jlxiuw+P4oSussrFPOTShnElhGat
 c77BFCfpyhcxUypBNcyP/u9qK6RaaEQ6mbIabuZxtOCBfVygA1WGW2eROP23wA+zYsJ6/Es/x3N
 Xt9cqevqWcRfHFNpw0tYopb4Rd5eDYqFzrMw6tZ1x4E7FGDhbDub1i+Ji6GqWVjrZfpab5WFhqM
 sZOTeQtBYKJJmyWqZVxR9w9a8uNCFImLf651kUV8RqlAFdWQCj0Gq5z9g4ypvfPLvdndGWK19L7
 AaaIRzlxjGpGlSk67iwYdeX/CPPigODQ4jbMHTLG8LZlQ==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f3d0722d6f1d6f48;
	Mon, 07 Dec 2026 09:07:50 +0000
X-Mizu-Trace-ID: f3d0722d6f1d6f48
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
Subject: [PATCH 1/3] dt-bindings: interconnect: qcom,msm8998-bwmon: Document SM8150/SC8180X BWMON compatibles
Date: Mon,  7 Dec 2026 06:06:50 -0300
Message-ID: <20261207090656.158494-2-val@packett.cool>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207090656.158494-1-val@packett.cool>
References: <20261207090656.158494-1-val@packett.cool>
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

