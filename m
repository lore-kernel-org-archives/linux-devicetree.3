Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918794;
	b=cuf2fMSAX7exD14ig63JrWFm3orN0JG8aawtUNuL/E0unLHLMh4zZnBgvtf8yAEmYakT
	 kExpjIZL9b4wf5kCW3+CVUMAi4AtGvDc5QDB7YfbYq98kMiJJcUzvnS4yc+Ax2n+eQMKd
	 NgFBwuX/SyXAHXrPdTnjGfdzrpEVeHdk+naHNZ7RQsP3CRbqOE3b88yD94HQrC5qSxuz6
	 orXT8ImizOYB/0mD5DGtoOInR+5z+BzbWa4eGizpOufVDa/ALTcwaMNvax9g5eixqsV/c
	 DcLJZFTq621ho4Lrffo8ertIUVflCfhaId3UswhIXWtCw/Wc0Me7FYRHhlKda0xp5JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918794;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=HB+kOMvJRfNtRvs4/99uDvSoG1n1s3n6Jb8iLhNK0Fw=;
	b=uyIOU6Ugw0iSdZun0YY7W4bpJfRkVMrdcFyP/WqRek6Ye/CVUX5vS3J8QSrKdCQEuE39
	 9fLCWtTa3D+DQUJWJXtIUN1WkHj/QFyxZ8XuwE2KfsZ5a04uBbZX3YrjqIIM7N4TxgOd7
	 idxqt4OCRMSa63BDbeJEmhcchBXdiayYaWSAPNjZj35M9kVIhk42NgzRvCHMBzF3LN90B
	 TJN7HQA2yFhA0tRQkxKMDSaiOuuQhs0U6AAmFIy7ndbcw90SNmcRT9WsYFQq4eE3r26n7
	 dhW6UaSDNeU/A3YnHoNsmVP9wv0O88n+IfVLGdKj48Yh54Ua2zKcYNYlP2AujBwRS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3834606A31A;
	Thu, 10 Dec 2026 16:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3834606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918742tc1cba187
X-QQ-Originating-IP: kL7qHN36yu0ifupOsS7HTa5CHv9M/WENaecyKNJeHS8=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:40 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18300458931059552115
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:16 +0800
Subject: [PATCH v2 10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align
 reserved-memory with latest firmware map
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-10-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3113; i=sophon@radxa.com;
 h=from:subject:message-id; bh=dpNkkcpG7xBX6KxkmTDzcese907+NsqnzfYODPSV+Mo=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3d5R+x7e2He1o8f2++9/f/C3cRTnPfvRYk37pave
 KvZha20O0pZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAExEx5qR4TaHg9OibVyelb1C
 3YWBj3/bbjn0X7b2tI6RzK7Vs2JypzAy3Ftqfka66fZC+SMCCgv9dS6Zqj0znZEi9n7xYanKlVP
 bGQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MmpliBmRb3iCn9bncUYXbSBP6Z5Oo2KP7tvieB9IJurXXMC0wzXMjwv/
	DJANed7CJHBSaZoelC1+RSyZRbuIm46ExrbfPN1eJ2TKScO0xGQ9xnkuTqz+yixmVPomI3+
	ksN2Py1oTnkeoI8BErSph0lMhDQmhhdcJv2nC6IBKboZvF6ax2HN35ZNfcMQVaq0dN0XR0W
	VZlisE0pXPkuXPrmyKXJL+M/ULbeEAc1V/nl+KZS4nhTJAoNro3hhao1j8LajdrZoX0JNxr
	FSfXXlmoZxaB7g11hINia0r+it8EDosoTFNNnldqS2bYVespm1QBhPtMlKuKzZzJddpl4hF
	/fwhgRUmuuBsOcPMsmOBkO9PCldF3VIpUdzN3uLAi/+fNaP3V5/5t1lTXcHUdfuIcuWgyH1
	AQw0dtVKcygu7xKaXbsxR1KyxPr4+/9zgwjU9gfRoD31FY9ZOYGdPxrQwHMMKW7Qufce86R
	7HcYDjpn76pHd5FZpM4hmzGD3+ddg6WILC+N09W3r0vp7vbmMcuq75ARzzTHSc4tfIgb+0Y
	vekS9zx4y5v3D2bMnc+2wQjf4wzHJhlg+kKatdBRVfjt15VrHf8MBTRxu7oXFEUxLAMUByl
	ZhhQsayYENlhIbnT7PeJyCqwseBiIM068mxUHGlD3PXqcLwEgBHW1PEWAQvQMj1/lh6eFoP
	+G38kNJy0koYuoCsCuRrpRccPfeiJ1LYb1s8KwMIacYePSk5Uhp5udjFeKvDVq0/1jHNhHa
	Ip4rcHv72M6RjmNRFKvKQbIUM5O/NhRjjcrbRPQH1b19pKacIbxQpiiEzy09MLylkiMks9B
	rfIxpzFUvynsD6jJypUzRuy0URIbmeSlAPg3/7Hso24qdxBhfnlcQ93j1qGxEcoIMIV1XM7
	eVz3m7gz7bAqjgMxTZwIVx2jb8J103I1EnlMkxNYcnOkluFq4tSzldzLWGPRapiZwiTMOLG
	dSFv2DiC437MPamVFjdmeotz0XhJRqjX4MuaDOW/u/e4NClP40Qv2kHKx1P0u2y194B/zya
	KW160gX4UUdpf9mqEqtW/Q9fuDDzkZELg2jqu7VlKMJJXcM4hktg7j8qGHW30=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

The current board DTS no longer matches the reserved-memory carveouts
used by the latest official Dragon Q6A firmware. Update the memory map
to keep the DTS in sync with firmware expectations.

In this memory map the ADSP remote heap is a fixed carveout at
0xc6500000, reserved by the firmware. Replace the dynamically allocated
region from kodiak.dtsi with a static one at that address.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 43 +++++++++-------------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 2b7b1a5282a8..73b811b1697a 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -22,7 +22,9 @@
 #include "qcs6490-audioreach.dtsi"
 
 /delete-node/ &adsp_mem;
+/delete-node/ &adsp_rpc_remote_heap_mem;
 /delete-node/ &cdsp_mem;
+/delete-node/ &gpu_zap_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &mdmss0_pa_cooling_map;
 /delete-node/ &mdmss0_modem_cooling_map;
@@ -41,7 +43,6 @@
 /delete-node/ &wlan_ce_mem;
 /delete-node/ &wlan_fw_mem;
 /delete-node/ &wpss_mem;
-/delete-node/ &xbl_mem;
 
 / {
 	model = "Radxa Dragon Q6A";
@@ -202,43 +203,33 @@ user-led {
 	};
 
 	reserved-memory {
-		xbl_mem: xbl@80700000 {
-			reg = <0x0 0x80700000 0x0 0x100000>;
+		lpass_ml_mem: lpass-ml@81800000 {
+			reg = <0x0 0x81800000 0x0 0xf00000>;
 			no-map;
 		};
 
-		cdsp_secure_heap_mem: cdsp-secure-heap@81800000 {
-			reg = <0x0 0x81800000 0x0 0x1e00000>;
+		cdsp_secure_heap_mem: cdsp-secure-heap@82700000 {
+			reg = <0x0 0x82700000 0x0 0x10000>;
 			no-map;
 		};
 
-		camera_mem: camera@84300000 {
-			reg = <0x0 0x84300000 0x0 0x500000>;
+		adsp_mem: adsp@8b800000 {
+			reg = <0x0 0x8b800000 0x0 0x2800000>;
 			no-map;
 		};
 
-		adsp_mem: adsp@84800000 {
-			reg = <0x0 0x84800000 0x0 0x2800000>;
+		cdsp_mem: cdsp@8e000000 {
+			reg = <0x0 0x8e000000 0x0 0x1e00000>;
 			no-map;
 		};
 
-		cdsp_mem: cdsp@87000000 {
-			reg = <0x0 0x87000000 0x0 0x1e00000>;
+		video_mem: video@8fe00000 {
+			reg = <0x0 0x8fe00000 0x0 0x500000>;
 			no-map;
 		};
 
-		video_mem: video@88e00000 {
-			reg = <0x0 0x88e00000 0x0 0x700000>;
-			no-map;
-		};
-
-		cvp_mem: cvp@89500000 {
-			reg = <0x0 0x89500000 0x0 0x500000>;
-			no-map;
-		};
-
-		gpu_microcode_mem: gpu-microcode@89a00000 {
-			reg = <0x0 0x89a00000 0x0 0x2000>;
+		gpu_zap_mem: zap@90300000 {
+			reg = <0x0 0x90300000 0x0 0x5000>;
 			no-map;
 		};
 
@@ -258,12 +249,12 @@ qtee_mem: qtee@c1300000 {
 		};
 
 		trusted_apps_mem: trusted-apps@c1800000 {
-			reg = <0x0 0xc1800000 0x0 0x1c00000>;
+			reg = <0x0 0xc1800000 0x0 0x2200000>;
 			no-map;
 		};
 
-		debug_vm_mem: debug-vm@d0600000 {
-			reg = <0x0 0xd0600000 0x0 0x100000>;
+		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap@c6500000 {
+			reg = <0x0 0xc6500000 0x0 0x800000>;
 			no-map;
 		};
 	};

-- 
2.56.1

