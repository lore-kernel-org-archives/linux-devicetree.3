Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644173;
	b=xEJgL0+dezvG5kFNmGlNbymf0vfgXxmSYDq0VKCSUqJBw7Z3lAZvxmqfvN2YUSlabe7n
	 UWV98FF9pKiaTGFPz/rHvvV5GOoQIbKiEq8GJqXd8dtTeYASsA6x5xl866jo8DG0noIhD
	 eZioh6OuQUlh3f1HhFC1aq0V8HQ0xs2K12II680EW+syCbzTjOWoHRxCe4QkCFclIidE/
	 c424nDQy2VFuV/pvhWPTqzqmKwXDbKoNpeR5uiNfWwQVqhYrQfjlU1g82SrxXFdUrWxji
	 WmjyRBky6FytJCuwY8Epn7amWpsA9C6wlgq/MYiVld9FVLfE4JiIe/d8KzrjNGCPu1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
	b=LjnGL3cLlCFbb7ZrErBDdHfvZ5og9x3hH4AeGSWa7LqhXiE8WYlqpE5ezCQbHLJBWq8u
	 I4m/xHpAKvvO1nVCPZhwcHm3P+EvKwpOxwF/zaX3z3U3R75rKSXxKtawn4UuTwKYTF435
	 2h5y3HHX2TmHX4fcFzfRoe8jl/tgO+KfRnHhPe1l8rcoqNWBdGVXbKZdhMTR4wP6jfK8D
	 e2f+/lolC/hz2bing7TZU23L0YWF+ZIBRcw2aosKWBf/8OINtZwCPR6b6oA5FWyi6K9BK
	 t9efocV2amfKiwkDE8RUs15Ye58MqSeeni8iAnb0lVYROYZAcGCX6R5feKX9Y8XqdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fREiQNKL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AC3606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AC3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fREiQNKL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQtQ5012836
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:36:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=; b=gwSK+GfeW1JGU82I
	tYYZZd9fuSFMJkI3jMaFq0Y0i08Cu4Iuk1VKRC2wqj77noB7DufTkDZtr43iOLPD
	LnjHFns6TAf5F1hCJYxfvHNUpBi274YbyWqgKNh98qfuPs3M37qPvKnwNnmNU0NX
	26jn0YmoeDomHPz4658wyC5jOxDdOWqAqwRfQJBo8a6s0vPPfHi9zjgwZhoGYXwu
	qxxpd5R3uhk6zto0pmtx46759p4GXLAZa5Z6pHkaP/PVduuXPYGQJlKOiVMEK+E0
	Qa3SgTwd6yIb7HdG9CWHCqFFCvm2QvTAR+dosRUhsGLa64KJ/Y6T1Y+PvExrTy3E
	MhzkDA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1km4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:36:11 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so1897058a12.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644170; x=1798248970; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=fREiQNKL9Jpl3dtKIs/cAjXEbCz8V69RqvQxgiGQAYqruvrzCHyeNcAr1mWFN9XSZ0
         /075jvI/M+4QdPpndfmm8VjOpv97lB1CuDNPQ39dWjz1OeQqAkZ46FkLvS6yVgS0mi4u
         2sfy09mzTCrIm0QFwwbwGnP4drcAoV/QRYW6tGxFjNVqRairyEgYYpD/wW+E/a5e6Ah+
         bId+oF1MEblbuZNaLQgOXRifwRIrtHznyI2vLZhW5tncK6OlvrBvbaPsGCMzSQD5lUCg
         ThI3PWeDGC5t4fGyVsSGDcePrpACzVQEHHJHEgz57+Pa6p2O95x1L2jrBCKtuhXFw4iY
         pvbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644170; x=1798248970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=L3fb1Uj+qJNgY2elVcwEcSkI6NtV9VAcP+FK76ORYPKff/4BSefoThWgNqEEFOr9yN
         5SFeUguLMmzDK81jQbRt05AmiBnnY+DQwGwtGCEDCGP3dAzZ+F6Fu79JTdVFuYWHv41q
         ovSgTFfalm2nAPAGVZoT3j0FYd3I7rH/6vhvWN+n4Y3Yf+uzvp4s4od1Q8kH9XDjyPNs
         VHIORq0N0tkSW1AFy3MN4tfRBsNGVN7R1MPWIsT4OqX7vkMJcGn8XzqGYw1WZl0VNXhw
         O54pDbkBrBUckUleuLvHPWJQmmIyRNxs45yurYNvjHSV7QYVyN8gwAvE/HKayXgRFVm7
         CthA==
X-Forwarded-Encrypted: i=1; AL+hErFIY/RUcbZUjm1r3A4aLPM7TnyTUGKXI7jVpAv9008beeYpfVSX2UyMr+Cz9AYVmOiGEcOgWeT0xtMN@vger.kernel.org
X-Gm-Message-State: AB4q+uGR4c/RLu9keWxFVsB3nXv6KvGLZuUK5UY1T6/ynn40nvMwhWu6
	mABovEEVQjHaQmN30MpAbbCKuuVIxIJH0itpOuxvTbCV9DzpuRUdxZ7e/IaDeS8R9IWnWuuHaHa
	IgZCm9viUX5EPeVhJqrt2jksfPu1BrmlWzEUz9gtBn17jK4KVFEolcJJD12cCrAEm
X-Gm-Gg: AZFdTZfzzhtXYSpb+RZQfHiqr3duIYFN0C6py/c8YjQ5YCnZ59QDP+P56NPgLMLt1ig
	oNo9TdkXE4huGLbUlk47EeO6bMmenYqwXpxkL+OPhkq57J1nLaBSyH/hVB4JJdvam940lObntJX
	ZrFP1zUeHaZY8Sqjfdd9bp9xxlwpQV3M5I4ZJCdFM/vjbwobL4s7c31PRtYsUVNZg+dnACcWZr2
	jSRVmKELsmVNwCK8FoSpc78Kt1pZMrMcSwrycmMDmWCiklq9g73ypRT3mTKOLVzKj1G8bsFnGmP
	sGjZjYXaKp6cdyccbmQ/8/Cq3pUHFUvs5OJMev30uvoFy8fQ+FFeOJuGW2zMPIi9EnkU1YkEuIM
	WafhAzt4yXOWTHl8rRa33igVMLnTSK/dBt6X6lJJbDH5blxp1ROBQ/jJHA21ByJ8XoJqZjYqcAN
	RgKxq9lrYUPhR12rHViRw=
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395142637.63.1797644170467;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395119637.63.1797644170006;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:09 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:48 +0530
Subject: [PATCH v2 12/13] bus: mhi: host: pci_generic: Add support for
 Qualcomm Nord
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
Message-Id: <20261219-nord_ep-v2-12-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1763;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=eC9/2oEBPtJ9EcM9vEQlFBFtczSle3VZsxtEMKxaKz0=;
 b=8n2KBVtsSMV9oYdzuQc9Aa2RdSlGC+eDV0vBUsTC9NGeebmvb+Ga5yTDeiE5HS0tD6oA2xHs4
 d17dbJyo8emCQBWDJVqxmRdQNpgGIsDhULBDTQZxATDEMxfS/laEqbI
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25df8b cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX0jWK9tXHpJTw
 QC9tx2OY+1RkGn0WUOw/y01+v6QM/hFaDv50wtMyydzPU3kewGBZANo9wPj99DXNdJWx3Xm6Lyk
 IpIceiQi5ZFgv2KzOsBrJ+JETiGo5g0=
X-Proofpoint-ORIG-GUID: QCTEWf-IyRCMg9KhaJMwPoFPvDB_7FDC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX3HB4Hi/cutxB
 Dcx0sm5jf5YYseRhX4D3l4DmsNExPARSKifi6RyegIF7oxBkhJDABOESDVwh7DMgb0l2li8fL3f
 xkSM1/YIrInNExsAntxKcJ7B4wanAG5NPYuRbKKkPkqOCnRgyuQExnAaZ2+TX55x41TmHSSa4/d
 wqCL9cjLYPVaBGuLkRswI4s/4CmgGgTFqjh6sCJAqrMOpph3nBTm1NQO0SEjCVg64etoDKkXVLC
 vPM9i3wjCGwkYU4IPjjbMqgWuHd2BcahRl6kTFl1a+MENK2ItDMHRmVPjFkMKv48BrqG2GDMdGS
 1cfve4NfSEHzGNhmpeqEeH751/5U3d7NUlMvlOJcO08ePIwFLcW+Ka6KhLDFpMfyL6e0gVzdLhs
 YbgDIc98K2kHOLeGsVIKJjYFADoTxHPdft5RH0FSV5n/8cScE+w8MABs/n+/hPU0BqF+EFXS3qr
 XznJ6QFW+55odkd27og==
X-Proofpoint-GUID: QCTEWf-IyRCMg9KhaJMwPoFPvDB_7FDC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add an MHI PCI device entry for the Qualcomm Nord endpoint (device ID
0x0142), so a Linux host can enumerate and drive it over MHI. Nord
exposes the same software IP channel configuration as sa8775p, so reuse
its controller config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/bus/mhi/host/pci_generic.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4aaa014..e911f4b5a98e 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -383,6 +383,17 @@ static const struct mhi_pci_dev_info mhi_qcom_sa8775p_info = {
 	.sideband_wake = false,
 };
 
+static const struct mhi_pci_dev_info mhi_qcom_nord_info = {
+	.name = "qcom-nord",
+	.edl_trigger = false,
+	.config = &mhi_qcom_sa8775p_config,
+	/* The endpoint places the MHI registers in BAR 1 */
+	.bar_num = 1,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+};
+
 static const struct mhi_pci_dev_info mhi_qcom_sdx75_info = {
 	.name = "qcom-sdx75m",
 	.fw = "qcom/sdx75m/xbl.elf",
@@ -977,6 +988,8 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe912c04_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx35_info },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0142),
+		.driver_data = (kernel_ulong_t) &mhi_qcom_nord_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx24_info },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0306, PCI_VENDOR_ID_QCOM, 0x010c),

-- 
2.34.1

