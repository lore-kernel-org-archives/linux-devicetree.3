Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693072;
	b=ynouMO1C+rgUz0Pm18dzTZ81FYG19KSIwZXA8+UDm5mTzzwKTjNEhLa3rPvrattC/QNV
	 iyY730qkyp9i2bDxQGdzg+ve03ZFRXqAYX1YwH42lbjEwriepPfr7ghwoCtqbPCueZAo4
	 A+MrLcYQiWOs8F3dJKcRnJ+I4zDUwcppZwOwfcQWmGOPyi/PKOHYlivLpbwgaBSkumUz1
	 E1AHXNqRjZ7Va9MPkQTJy/Vk8YqhxYEVnzU0wTeEkMXjf9eInvzJALI31xQng4llJF+e8
	 wEvz79Tqzcmc6KlzfmW6tgGJe1/XdgAYGJtQbaU5YCeBmipS1gjbZsWGjGr6mttykEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=;
	b=5JstH3XW2Yyhy8qaracSw6dSyhQHa7sCJDDZZ1xd+jrkJDKvRWx8D+nFahLC+STcfaWF
	 7XHJ+uP2KYHFIXUr0vfROrAO/1nRIeChnLL31HjRwpsHgX1IRC5exD19gaiPd4XrgxIub
	 SBKEVzHFcjnwN5BCkVnbmKCNbAIIxW7Iu7SQOJWve2MwyEz1Ht6HUgZEO76bYcXVdT7Hd
	 ilz5G6mwwno66couUEudQYntdw2qqSfdGR6JjsUmsG1W7LxMBItu1v6M6uCN7a3n6ZrD/
	 UW5FPq6Qk/XMuAtXhqxR5goV81fmprgvVzukYYu7i5RQXXg7ehfGwuFhAwSarK8Hv1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBxEQbvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jD3FaAPV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E625606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E625606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBxEQbvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jD3FaAPV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26VGn808819
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=; b=ZBxEQbvKUvH7RrM1
	mH2IXhPvWEdgJMmljCd6ZVT3w8DHb11kmfFKajJc9OspzJ2NiV0nmAEARk1oQhHA
	mdyNH4Px+AW0YIV3NjrzbHZlwfClCZV3g3brkk7O4n8jl4ceD9wDtHGVezBqNPXF
	xL+JruuLFga5KtTtRhtEfY3dhQ3T/wam0zX2BW8R9EkPv+V8vFwdTD1M+oiouyrc
	XKf+7PzHqco+5rKHjJXrZdkltAv/yPcltJ7W8K1dBxfeRIL+L8WBRKLxZPE9HGxs
	1KHwT00aQMwk4+VFS0vSrbL7CiQTcCw1WpQqinMz8q/LPDj3w3ZnQczdPvltKrkg
	S4/05Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfgguk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:51 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce46c12f1b5so4687295a12.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693071; x=1799297871; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=;
        b=jD3FaAPVkIRjf5VAAbDjmP6Vdno/jhryzMpB86ol//XQUlHwS0M+Z6FNl5Snd3U2rg
         /Q9OZvnE0qm7XLjMDFy02ggJBj367wJEpSciFcl1xRT5FwItEmK/k8w8HQwxHmcEYAOO
         TPa849xrqC1R5jqhUh/k7CRdm5Q8FAotQqOdgz9fht/TIS6uFczFXWZSpv3ZQC4rQyj3
         aIbBZfIzZYfX+GjILTY0jeo6G2E5QLTra4LjESCCVNr8YbN79pJR9AFpbYHNF8B3UDGT
         74VMnKrdzIouJRmrdleiQ7TnIiyMUXyAYZPTxrlbW1p5Z20jwLHUM0u3gU3XkTQdUE1j
         XGew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693071; x=1799297871;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=;
        b=b/b4IWfdLKzPnXqcA0w4wWAt4o5daiugsAfupGXBvGVZb628PygTc/yUmxn1cxD3qY
         0QMPEpyO4+u2xe3gt1jUYGJ5c4WVGAIxhp0gGlcOwfkvbCb8/eHw/Vp3qGcltb9nR6Um
         3zde4ziKx+ZLiGZ9ktxclyN8IGvyqYaLa+iV1TltwN6baktcqD/jn241NfgTXq6oHcjX
         Q+NxyOOR6WPLLyeSlWyq9LbOAR7BQvUZXWCSMoxUadyz2jTp0L9068Tuu3pQtav+KN0r
         LhzhXCM/2Pteir4Bw1y5wcxy6Pa1UHF6lfYm6hY43G3NG1FWAXXjh5sw/yDXuYewClBb
         tptg==
X-Forwarded-Encrypted: i=1; AL+hErGpQPjCjVTE/8rGJJhkbbYuLpIAxQUN6A8PtTCoj+05P5u2MvC0R1ppl+X572d4exOBuvL438lI3X1I@vger.kernel.org
X-Gm-Message-State: AB4q+uGxyvZWhyJ+nydO3/mK/8hi+R8Kai9SyE239RfQQ7lA2HOE4qJJ
	1GtZUrxhhgfZ3PxLL/SXLslXccirJ1HINjkZBdd8TbnqkDKOdJz01+EeSIB68LdjnHhw5d9/MXy
	5si7CBqhS0NCo9dK7AsK1oIEeudoKBC2tue2PbdB96BlvXJyDkx038kKQrAW1bxED
X-Gm-Gg: AZFdTZdVhiX7D9thd87Rg6tg/EMS0GooF5lEIacjm/mVvgiUb4/8qeCHef0cXAuSU0L
	SoOtkWwCgyxA/EgxX1cfEXKNfQrJ5OP+g+geysHyAxJjwAOe8vegAgqanTXQrnzi6wwDQTfQ8yx
	MJNKSYcg4D7dTe2p2jWoBkmR+r9xY95++d5ZgrzRPC57fwrB+LZr1v9bTMWhhway3nQ8MCkh4Z7
	oGGdvublhQon0b1ANNDfXuMGlkHX5HVKwn8YZ1nMpHPnXhMbJ6EbkLbNXN+pHe+eBW9eNuZLR3I
	ysKWoZr3Rq8OwGAjBvbRMC2j2vzNopSEd5KhTKaVxRPJkEjA640I1WgWVJDMSC1+yKkLY91bxEl
	Z12EOjGhUYylRwdAbFLEbnu+C9WM5U9VGcv87B8SYT+tmTQ4ytORQXa+vvZynfZqlI+C5z/+LjI
	pNqjDhLM2e
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id 98e67ed59e1d1-3bbf927da8dmr18765183a91.3.1798693070656;
        Wed, 30 Dec 2026 20:57:50 -0800 (PST)
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id 98e67ed59e1d1-3bbf927da8dmr18765174a91.3.1798693070208;
        Wed, 30 Dec 2026 20:57:50 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:49 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:32 +0530
Subject: [PATCH 10/10] arm64: dts: qcom: nord-ride-embedded: Enable GPUs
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
Message-Id: <20261231-nord-gpu-2-v1-10-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=1101;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UNNFVS7H9mSrhO+CeHPTHeoZ+HJTZpx/LErWxey4Gag=;
 b=XOP9TbdnO/ZhAyrD9LUyAEjzgcREAFbklmgYGlPI1ilvJ/c2wS8fx4AyrQ/7QODnHLmARIWW4
 ZuyFx7vYrwqB56vhbyLxD4xWM2OkwqU5CKFzxjqoDO6AoXooIl+N/A+
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: 5FQ2VCwjtKuHATdDHAKq5XhoM-JGdh0O
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b35e0cf cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=doS3iEISOceegCkkCwMA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX5zB5No/EjHhl
 fOz3cWwZTjrinitE/3HkwsT2+kWmCJedhwkwQGbFRA2m5eHA5tzoF2KxYnb/wkGIG2zcah2UZ73
 TAmMS/Mzi3NXXFBrxxc/dJTf1aNrH0Q=
X-Proofpoint-ORIG-GUID: 5FQ2VCwjtKuHATdDHAKq5XhoM-JGdh0O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXz4pcweZTVXZX
 bjHOKBFlEjwYvAWMTXHqAh19e9pPgDb1PdLKXjwWHrBIixLWcXkwwqx+WnXlOl3dMNTw5wTY0Jk
 57Lqy2ix87zyZ9BV5lTDbyG1EOYjdEAc5M2Wi2UVF/PWeFscWWiN+Dnlf+BTlWGIMG3KIgQWdui
 jhdTQH+37vcpKAFEXgzaZKNqcDqaetAD1itMS8w0GX0gLsT/S57nhc5LEXr9vZpbdPGTywNQREE
 5yc3QPY5UbW/HQEBqrnsUdIOXOlSuwTp6LrMmceviEnl1OX9SEob2W7fJPaV2XjV8lpauA9IZAT
 ALMnW/+YEf3S953VXKPzTXSlJY0yobBLNojTQbApRl1yV56ekz7xEvcFVoM2QfGlAwBkt/FBl7c
 pBgY0d1j2jYBGlDshPoaFfVxOt4aDeQjik15r/6j+rfYzwN5/SRy4tefiYPMLMJF7ITngN9ZCEi
 mt7Xs1MhkJG64xSfh1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Enable both GPUs (A735 & A753) and its GMU on the Nord Ride Embedded board
and provide the zap shader firmware path.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..e5819e2b0495 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -622,6 +622,30 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&gmu_0 {
+	status = "okay";
+};
+
+&gmu_1 {
+	status = "okay";
+};
+
+&gpu_0 {
+	status = "okay";
+};
+
+&gpu_0_zap_shader {
+	firmware-name = "qcom/nord/gen71300_zap.mbn";
+};
+
+&gpu_1 {
+	status = "okay";
+};
+
+&gpu_1_zap_shader {
+	firmware-name = "qcom/nord/gen71600_zap.mbn";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;

-- 
2.55.0

