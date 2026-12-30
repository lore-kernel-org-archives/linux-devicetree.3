Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624729;
	b=a7bBLWJ3z1kWLmcdzgdEPXAUR0fSsIgvXuUxGF+TZNtKp6skdQgTjDLVIv4mZSyq3HLv
	 1bU5bU0KjuDRAue+FLieqGToRPAi3+NXVndwYvZqvsVjrp4sbTZF9F+JcrvlWf7JGKvVn
	 vvohKTn2L1ksIn5FhI10lpqhHgSO04QyLpt0qaNS119A3oghlb47ihZKh1jJ8HHVVKw2v
	 FVUY4xcKauEr5IMBfbrQVUTxkbKkTxg4VMpZ/JzCi2HGBDM5PLNktbGciMzxeG6lHMZyJ
	 iXUa9X4Mxjxz5XZlqKwfC1Ta5f6S1LaSIr/QawLkJwB2bd8x9ZpLUc4DMX6zF2bUyWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624729;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=1h0UzKSd+eRhgGgV7fxKtd+xYLxo0+CJxr4/n2oTVdg=;
	b=b+nodFLVOmzDqW8L3aoW6dEe1S4EbZ3EJYDSCtiN9nB9P7sI495feOcQYnVHfylKqW5B
	 mieY7yP9cl21ucdw/vs5g7gGBb31l+ftEd4lMN5c9qVRx0yfuGRbentlBlpwupjAPjmf7
	 1YOzPXXfcbL54Ps9zAucJLqIRxwYPeLeF74Eq8MCyHkvTH/Zx3xc7agixwiW9ji8Zs9EA
	 LBhXJL/9SqQE1usiju9+973UNHAbQCWvtkCi3CamXnTpxJd57UAq6VUgtX5cLfHV3kmt9
	 TvTy4ENfd1SA17g62ozJMmka5AQjjVTaAWSL6TENiHvvWz5RUBPVC3OX0iMKXbkPHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B568B606A335;
	Wed, 30 Dec 2026 09:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B568B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip4t1798624712t61932548
X-QQ-Originating-IP: iNcpg5Hd4xIsO6hJe+kxtoXncwFMCgS6tBpIsH+8uak=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 17:58:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 749468882174272572
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 17:58:24 +0800
Subject: [PATCH] arm64: dts: qcom: sc8280xp: reserve the Audio PD remote
 heap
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
Message-Id: <20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnBdoIkjdq4wdahs1O2hppgjiu
 6/bjt/h/08wKSoG9+aEIruarksF3RqIc1gmQU3VwI474tahRc/eHRnDlnTNCWcJGYWGnmlsOx8
 IapuLjHr8vo/n37YNL4nv7wyu6wPRQiC2eQAAAA==
X-Change-ID: 20261230-sc8280xp-audiopd-heap-e1b921f368a1
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jianping Li <jianping.li@oss.qualcomm.com>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1708; i=sophon@radxa.com;
 h=from:subject:message-id; bh=yHrxKNN+uIAgtbaeTs3MXEA7ZXxzzgDxBE48YTByZhk=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmVw99k1u0W+LntOl3sgWDp+ZYVhvFvdHX5TIIOLJxY
 dbx4q79HaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACaySIORYUfLWR4vwedvNH0V
 ZH8vqJY7//mtqYfYl8llpyXjDfz//2VkOH484l88192ga0aTnz3xEz+RN9VsHUNHYfVs+9m/Vgl
 N5gcA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: N+gRuBp2eEM1lEFiMqIY4JJFiikQmJA/g5oV9zfVW84Iucww+7ESiVpL
	rrys9oidAvnKFs7pNlTlC0Kfw7GB1MC2Pv5cbsJYWVyAiis4SmdJFhYWS6mQfBRsBCuNvRe
	be2IWuA0uvkwLJh/4i8/33B3voDHul4udzm8SN49p3nJbNq0JOIVwbHsxLpdc+Xt1g3QOS9
	VIbv5hlRqKxRQhDrROzL1KmIQCJcdHvbfG1o3PrxhCvu/lXAQXmH4kewzQMTA1STysoMjdD
	Dm9uTCgxjaARXOJjkGctGMBI/ykjgggH0DVoCibrLZcpC7oDIA72x6WaW2blGLXnYfQrjMw
	asAcYx0CbwUiicS/mHW8JHH6yRy2TgB8m8uHqGiBtKbwR8VXV9quG1mTxn5Gj0AqJOj+/eB
	a7/2nTSs2d8GfCnqGOFcWwDOTdTVkuYouLDmopW6L0tLNwF8YOnm8Ov5iN8RW9GDZUS+DND
	JfsNpT2Q58MZG/TnkyhEbO6MA40PfwRwxlm2LZKgh4VgOQ3k4XnTClhij7ie7s0/0w3AJ73
	u1AG+Gn/EpT2ro0L90qq0t61tLK11x+ctSVEBpTUFadtif9ynehxrzpoYbiWC2EJMOqsiXo
	XI/YLJW5AtGjIbccPv0UZPpM6LCTiS3nymnjo+D+GxND5kfsoQY6a3pm8CWcj2K28yRHdzC
	CMf5kpsXukpMsuntdzMcofgPaC0voQ080S10d7L1ANiW6oTZOOeaO2+3wJHAqZzGKLWTVHa
	+MTeVjAMdUrszmk5zX/+OERQ3muy34AkJkVSCYOqM7uqsz9hDo9AQb1GhvWfVXjphhap4aZ
	esmiA8v4Pr6yzVUneRjc/Jlhqimklmg2oqa2RRcEt8+nFNcDblgv+GTv5OzKMjZQvrlgie1
	/GrH1/pS66KWzdV3vDV0QWWgCuHDVvpv1xu1K+60WQO8OZIb423fbV/3XZ6LdJZj2ldOFEq
	U4f/5YBp4UjuVI4fO1Au7UXPiUOrKkMvxyCeiJ25bwSWum32GaCOfKoMC2aGMXqVsui+rGv
	hFfQTy7zFpM5I3S+jN
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

FastRPC now requires a reserved remote heap to create the audio
protection domain. On SC8280XP, the ADSP FastRPC node lacks a
memory-region property, so adsprpcd audiopd fails with -ENOMEM.

The firmware reserves 8 MiB at 0x84a00000 for the Audio PD remote
heap. The device tree currently includes this range in a larger
reserved region starting at 0x83b00000.

Split out the heap, retain the no-map property and reference it from
the ADSP FastRPC node.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..54d32eb4146b 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -626,7 +626,12 @@ reserved-region@80b00000 {
 		};
 
 		reserved-region@83b00000 {
-			reg = <0 0x83b00000 0 0x1700000>;
+			reg = <0 0x83b00000 0 0xf00000>;
+			no-map;
+		};
+
+		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap@84a00000 {
+			reg = <0 0x84a00000 0 0x800000>;
 			no-map;
 		};
 
@@ -2970,6 +2975,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					memory-region = <&adsp_rpc_remote_heap_mem>;
 					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-sc8280xp-audiopd-heap-e1b921f368a1

Best regards,
--  
Xilin Wu <sophon@radxa.com>

