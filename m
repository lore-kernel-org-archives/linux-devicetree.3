Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247303;
	b=G7fCztuJvvRvnyHnmWIvbSFnl3TX7/mcqKq/yeMFHLXJy3kYeLpgtqjcadjwnKskKR4n
	 VuM6+xOe9+7MDaJ+7lQduKrEa4SnEqBgNYypzCHZWkgeSXp2nYWL7iA6V18WLFP1ajzKh
	 4AyQjEsyF3tyHFek9WIvUn6AGM31eWwEj6HkbJiEwOWWQ6JmtgQgnwwqn2636pbQBnP4u
	 pCfeipME0aDeF3FZNNs0fAkfcMFFWi0Ud/l1kF+ZoKvuLZAjVSDH6kPrQsMC3UWKf3TUo
	 b6aNtT6iWsfTNDqe95GZ9VBvixQlVyrZVOXRHDJh0cEx6ZFvGyRQGdb09WHENkWHbRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6CXldYetM0DM718o7Pj9DpsFM2sXgppRWiBb76c9kKk=;
	b=bUPII+TaTXsk0kfJam2p6RAxf5G/ticvVz/dZGBFuzTSjLyaf81e+Bl9iUlp5iWEwOYC
	 EyWft3Jqs6f5uU9Gni74u4vvu6p6MONFmBxfVLVUbz3SI6azhg19Gz/QVGoTSyuOKZuzX
	 AxviKfrK1el2uIQ6o6jWFo+5hfzoPA5sbnnohzasa0YQyslzKVSjSaXbjqu0+jMnPnccU
	 06mBdzLSdef3izEC/q1aunacIk/wFYP6+zYMCsaj3tOxW08IjhcuTFcgHUfQk+Bbg183E
	 NTMC5FjBo2Po86nWLxLqHC4/VUuOalJV7I4wpPvhFoiJN3vQf62zRcJnRKE5+W0/PKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDHl6RL7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GsZykRMs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06213606A6B8
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06213606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDHl6RL7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GsZykRMs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLIA1995038
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6CXldYetM0DM718o7Pj9DpsFM2sXgppRWiBb76c9kKk=; b=FDHl6RL7Fd95DNyp
	ZOio7a4FeHXSRPz6dH0adRSV2Qx/yVuENEynb0YDHnTWKAGG16WXOCTJw9e7lPsr
	4I15KnLT6J8vquyfye3kRMu6TzZAWco2kD5fzIV9XiCPSOdJanq6cfZYYz5aXC2O
	sEylQhclchS2Fi97jYD+bzcvIoBGkhSAPtc/3fszUVXbV4JdHamZEOlwxevCJGqB
	qTxBnnK3hp9ldvEwFDEd8QinEmvzsrITecQ76bfsGLLkrwrJZJGeD2Ioq7huSMiY
	XxzaUfxe+QRolGDWXogEYOpxdqlneLht1o+jZ44WYYV/nWhD+sEylewsuBafexL0
	tn6cyA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0r4m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1903547a91.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247294; x=1797852094; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6CXldYetM0DM718o7Pj9DpsFM2sXgppRWiBb76c9kKk=;
        b=GsZykRMsn6bIRwk6O4FpT2AqFpXab2mUIdfYgyQ/PqMNY/WyDfIddQSIKY9M4XwG8A
         /RutHXIa7wqU3gV/xLh/4shB0Cc5NSKstJsG4SKIyw/S01KFAshZiQK+a0oxFGIweEzZ
         LuvYoZw63brKCkZKl9hv0XcEUuOiawYijuvOadKTR4ZuBdBOgcppWe9DvPTL879jvNvT
         vRQbd/fj4AVQYK1v7qxOunRNMdPvzKIhkejVomkvO6371sN3y1rN6pZR81MDbUr5PsSF
         HiQ4EZUEYkR861aF0n2fKibaT06H6yM5zUQLgBjAWAnGkfkT4LQopSkOUX3AGwNwi++w
         G8Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247294; x=1797852094;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CXldYetM0DM718o7Pj9DpsFM2sXgppRWiBb76c9kKk=;
        b=c5Aev/V9I6u9EbYXfNW/W7On1QUUNRWSOxrY+ZBsK7gS4RITpwC9ogm87qMf/q4Rhk
         RH5lQZ3zdYDdLu0kIbHtEQT/HIAUHDMsxupIWdJz0WtiS1IOJoukjLqxFlbs6j9SI7cr
         pN2SKGKzzGvdxxXKcyr04VTM9xE41LGYyfk7vuxEPx7C3o26eU0kBL8xfLXmgGnS/1/z
         aAWefIXehXCGcPZ0AiOk0kbUBdKRTLAXT5zdAOlwzuG0UsMOZv2gkB60xF9wOc0N8Ni4
         BQEwT6tEolXlILsA4I47UeP6Mz4chD6qFu9zL/tkLFJohP5xMCuyS6mbyuTC7PYgXNgl
         4tdw==
X-Forwarded-Encrypted: i=1; AL+hErFa4kE9AIzV2QdKtKxRLCp44wsrYOYj3zguiwKS3sfMFozsyHOUGUdbJBQ7QNsa1Roc97J9LBusiPob@vger.kernel.org
X-Gm-Message-State: AB4q+uGjv6WO5DjZ1wm1Z63IOQGO3MDdVcnlHYoR3IpOjUJmRsuZl8V/
	nt3ha3NrEuvPDfdUi2E3ZIWksdEiYMq9Lta/FV8NPLr/RLVmrAEvwgBlKWmx4dGZtBNT7qHNMh4
	KY8lXi7nAOS0MWb1zIeDttpH1ENISkK3Z7yc30Bshjk2UW2kP20j8UwP72o60RYiA
X-Gm-Gg: AZFdTZfPQ3BXto0NN/21rPlKIzZWxWCb2dTGSJt7DxdiRD+fuXFTxvaHZD8eQ2ZTFqR
	T7nMTP/O5oITzLTCjU2GC+Ie0Q1w0zTRhS+9z3G+8+AQet+mEtGqGsbxk3z3j0T4Upl1cMrtK5r
	PKkt0dvUmqJ5G0WRR541nGKw/w8QiLaytRdmNwn2TbEV/j7h28giRAhg9kavIfTxEeef0ektGeu
	d6BW2HBQ87bWXpMmUXFxJzjf7/0K+S6etlxO/t4Z7gQXZD6gwt9xNJms/4xx1se9OR93sW3q9jt
	gVcrK+Q/rhO6fyMSojN3cgFno76e0BM12qgBozhm7xaS/fwANCtkAPcUrVicUr62ES01fxl/JYZ
	V7bmH5wGt26pZ4DN23vAGJS1rEXx/N9KnqhYmCDIzcsSuKuoVjrECQYzuMpUEaVXiGHcpIcB0sR
	HC6/mEyQw4
X-Received: by 2002:a17:90b:5545:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b8ea034690mr4489652a91.50.1797247293586;
        Mon, 14 Dec 2026 03:21:33 -0800 (PST)
X-Received: by 2002:a17:90b:5545:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b8ea034690mr4489628a91.50.1797247293145;
        Mon, 14 Dec 2026 03:21:33 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm18164202a91.11.2026.12.14.03.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:21:32 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:51:13 +0530
Subject: [PATCH v7 3/3] arm64: dts: qcom: monaco-evk: Add SDHCI support for
 eMMC via overlay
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
Message-Id: <20261214-monaco_v7-v7-3-75d69e816c73@oss.qualcomm.com>
References: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
In-Reply-To: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <quic_tingwei@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, ppareek@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247275; l=2582;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=OpIjRP4FI7WeUstvNYcf1Sbqj1qx38LRxu6dVs10SmU=;
 b=ucjrY0hZW/EehnFmyxj6xCY44+23r8VA1FRnNZAq/IIaCK0qC/29XvjTp1uFOX8mdGXckkhwa
 bP3/Nr5yvBgAn/UpsspMKVCA9x2dQbAry8z2sEcG5p0Jm+jo9Ca9MZu
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-GUID: m1cR3KcG7bZYfbRXgoBbUMnquZDrbuJa
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd13e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N22O8fDcUu12RV3NbcQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: m1cR3KcG7bZYfbRXgoBbUMnquZDrbuJa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXzFWDK1I0ra12
 DQN/Qd/J1ktKMTksch9yyYgBy2YmHQ9x1E5Va6A1Z0o+sU1om1osoexqovvaiolK3vjcnHwD4TL
 I4jS3Rsq8D57w7e7kbXAHrWKLt0oLco+DBS0i4D+QU+wJQrWkr/R8mSRZcM+ctgjr+4KIAGe3oc
 hYUr3/UMwPJ/wb4ufrp0LX07i+LkEH8c1j1ccl4XxXlD1NummwviduPo8Rv6BB8iEaFjx8vMLEx
 fIggiuY2YNbvmMmq+TDgz4eKInphukIMpX7rCC0Z4d6PEVG3QBAT7zg7ZX9DWuTOliz2RGADsuZ
 C2ZXQ0X/eUp58HbK1YKl/WwYSn/LW4+1lV/vJ9ZgkDstf7MxaoyzkU50MHwnN/JBagEWXUwNkwY
 TnuLL4MSLSaxuRP4O+Rbil8QGx3XUgsseW8V431KT6La98hHn30e5kvFeyrRHyNwWybHzRm3plP
 w4weSi6h7hsRHAkWR8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX55uLsTmZYORr
 Gkkop1zmaHvl5fa+AIxUbZgBOPOUV4FkeRUx8RkDOCRX/S1Og+c7CpMq/xi56hKGNGPiUvffHCK
 Mu6cGqKW8xhBD4mpTNum7n/mmHDdZe0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

Although the eMMC on the Monaco EVK is soldered on the board, it is not
always connected to the host. A DIP switch on the board routes the SDHC1
data lines either to the eMMC or to the SD card slot, and both media
share the same host controller and its register space. The storage
medium is therefore selected by the DIP switch position, and only the
selected one can be described as enabled.

Add a dedicated device tree overlay that configures sdhc_1 for eMMC, to
be applied when the DIP switch selects the eMMC, complementing the SD
card overlay.

Also add the overlay to dtb-y so that the standalone .dtbo is installed
via dtbs_install, allowing the bootloader to select and apply it at
runtime, in line with [1].

Link: https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/ [1]
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  5 +++++
 arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso | 27 +++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 64db6fd9f6e6..d02a0322ed8c 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -114,6 +114,11 @@ monaco-ac-evk-ifp-mezzanine-dtbs	:= monaco-ac-evk.dtb monaco-evk-ifp-mezzanine.d
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-ac-evk-ifp-mezzanine.dtb
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
+
+monaco-evk-emmc-dtbs := monaco-evk.dtb monaco-evk-emmc.dtbo
+dtb-$(CONFIG_ARCH_QCOM) += monaco-evk-emmc.dtb
+dtb-$(CONFIG_ARCH_QCOM) += monaco-evk-emmc.dtbo
+
 monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-ifp-mezzanine.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso b/arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso
new file mode 100644
index 000000000000..6454efc03ddb
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-evk-emmc.dtso
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&sdhc_1 {
+	vmmc-supply = <&vreg_l8a>;
+	vqmmc-supply = <&vreg_s2s>;
+
+	supports-cqe;
+
+	pinctrl-0 = <&sdc1_state_on>;
+	pinctrl-1 = <&sdc1_state_off>;
+
+	pinctrl-names = "default", "sleep";
+
+	non-removable;
+
+	bus-width = <8>;
+	no-sd;
+	no-sdio;
+
+	status = "okay";
+};

-- 
2.34.1

