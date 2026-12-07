Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633497;
	b=1ylKMcpzIQv7mceCot/pRsU/yXHVLvl0ciQPOF+tXutc+9lbXtYBo/NU5QrRx58JpHf/
	 I3QFk4J//gxJma6DKYNyqcIBG+Dv32QY9qpEJie7BqNLA1oExREpWpwPfutub8ExrONDs
	 dYhwXTqH3B2Ko3tU19zYHG4Osts5AF13lx1w6w3tvO+SXJDhtspVrp7PpH4JVBEx4Sq8h
	 OspF79XbryBCSnn7RfPikja8q21sUc4iLfJBoMs9nHqJO0BW25axtiYsVXEpuXlkSylZI
	 txDlTMV0Bdb6+jFZI/qqQXlhyGCyaL5YJlOf8TPDDDgJOiY1kn4YHN3Y2KzA/8/ym9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633497;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=782mm+HZSwAk1LEyNIgyhCAgumVx2E+e8HXNZ5tm+FM=;
	b=tOXMul5HiTVo9P6JCZ/erwpYoRgJLa7dMX5hvIGb563DJoeG5EIqDX4fkfPdsu8/guWU
	 vOAYKgE34X4mRsOI9eHZB1Lrw2YY6hz6TBz25IQVFgeGoeydLr+mgnjqZtnPTTwdr39cg
	 r6PwrPzdYk25Cd2tK05juNeRRo3zsSeof/UEjzd/VPnWjB5Pt1SQeQI+wJ68FqW0lFa0n
	 J6xcDGdwCjry+EchyaWhyMNvpoaXYBQWHxGAsRo1Yr56jmw2GFdfoiYL+1VqE2yyQrgta
	 4d4DmY62uWApr471u1E1vmW6UYhIHck8cSoaqVNZt+tHwq4CUdJwiEi4lDUJChYxpyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=cy8ykpV3;
	arc=none smtp.remote-ip=91.218.175.25
Received: from mta0.migadu.com (out-25.mta0.migadu.com [91.218.175.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EF2606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EF2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=cy8ykpV3
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8VN2jossKUIvBcHtxw66iaTyr3hC9TxOAZ2hyx15UfA=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633495; v=1; x=1797238295;
 b=cy8ykpV3HXAatpX5l8gjsoFyhQ+lyOmkjTtYmLghzN+ldphRBwtqTXKCCKsu4BOZr9efzu74
 67YDwwPUJcUsdswF6wmQ7MFWBAarv/A6hDcY1cKo3V0yshIM4XXARH5toy8runMpe8bDoGeHF/w
 XE/+5MNuxeDcXi0+eKY5IdMs0JpsK0mNidLPBAxo4eVFhU4w5llqL6yVQyjlOndqCeaunUzVsiN
 Rd4UgFT7Z9Wh7oxfz+NoNZ4Otp/9B1rY+3fdYlpTfvnLwjuxUHVtbUSHyC3ZaCIfqSL1/DpcKfO
 vA6mj4TOx0wa+yvyvi89sBwMbhNQSZgaZWgj/Sg26Qsnw==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d04a1d27ab218487;
	Mon, 07 Dec 2026 08:51:34 +0000
X-Mizu-Trace-ID: d04a1d27ab218487
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Val Packett <val@packett.cool>,
	Lee Jones <lee@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: describe SCM download mode register
Date: Mon,  7 Dec 2026 05:50:37 -0300
Message-ID: <20261207085040.152124-2-val@packett.cool>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207085040.152124-1-val@packett.cool>
References: <20261207085040.152124-1-val@packett.cool>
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

The SC8180X SCM node did not describe the TCSR download-mode register.
Without it, the SCM driver falls back to a firmware call and the
mode cookie may remain set across a warm reset.

Describe the TCSR window and point qcom,dload-mode at offset 0x13000,
matching the layout used by the similar SM8150 SoC since commit
ab6a07a8de6f ("arm64: dts: qcom: sm8150: describe download mode register").

Signed-off-by: Val Packett <val@packett.cool>
---

I never had the reboot-to-crashdump issue on Surface Pro X so I might just
be cargo-culting things here but this seems potentially more correct and
doesn't harm anything (remoteprocs work etc.)

BTW: sc8280xp also describes a crypto interconnect for SCM. I don't seem to
be having any issues without it?? but would that also be correct here?

Thanks,
~val

---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index 45d09d658d8d..66d6ca01fa25 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -526,6 +526,7 @@ opp-3148800000 {
 	firmware {
 		scm: scm {
 			compatible = "qcom,scm-sc8180x", "qcom,scm";
+			qcom,dload-mode = <&tcsr 0x13000>;
 		};
 	};
 
@@ -2282,6 +2283,11 @@ tcsr_mutex: hwlock@1f40000 {
 			#hwlock-cells = <1>;
 		};
 
+		tcsr: syscon@1fc0000 {
+			compatible = "qcom,sc8180x-tcsr", "syscon";
+			reg = <0x0 0x01fc0000 0x0 0x30000>;
+		};
+
 		remoteproc_slpi: remoteproc@2400000 {
 			compatible = "qcom,sc8180x-slpi-pas";
 			reg = <0x0 0x02400000 0x0 0x4040>;
-- 
2.56.1

