Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116689;
	b=0qN022FJEGeUBZlv4lYbCiw+tF1WN/nJfZMDx2nSq8wHqexMnQ/O0rdMD6HFYQZDqSh1
	 GS8LdxkH7YBkErLcgYpMEvGWq4waae1p9dZ+OsVrbSAELw5N3GsBclkgFGpUa43ex3C3O
	 Tbhfd35UzPwOD92Qx6hxcxMzJFWWK4TXY9jywZ2+AKFjBw5im38+2Laa7b2vrkrMllCr8
	 SccwNfn+B3WyXpV/qJr/bLeaNxeMscGuYTXzQAF8fc4hothfCEm/gaEEJ0EWePNomcg2O
	 khigMRmH0PaPtL8RxWnnW1Pp5FSatVN3134W0xHk6I/vLR+GNCfwsjh5iGASbIfH2Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
	b=LHahtQErYkj2lwFMf97aDs0frZRyvEpIDCN8YD3gMXq+Hcm4DvOiunsmbZjXaPCaR23h
	 Uwauruqi95xWWhdneSc8IKPexajp9sHP1ydYejXF75wIntDQV1BrNCzjwnGj5136K60Tq
	 8PexlXvISbfwJx53KiuWRgYyx4ePfS/fxIa972f4Cj7oNjsAIX4o7jq0PeaHNq2B3RR8T
	 hxUGXrQi3QtKRPnAGdkSUu9slKhN+01zz7rJRhOwXn69MFGRIvCvWM0kFpLltIDxKx8Lm
	 GnO+C7nnJVht3ePb0RM7NaHnEoRZW2ZUd9ThmFf5n7nAwfcnpf/UnHkPlm7K9rgYW8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4CTNWkF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuRC9fJV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70492606A68A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70492606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4CTNWkF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuRC9fJV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17v0Fn2693823
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 09:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4
	LMFJSOO4=; b=B4CTNWkFyI6dM8LISduBdbTGlK1+YZ6ZhJTqig5eSK6a/1GChWq
	ApnY3D8cWTF6+w9bg97Qt2DaQJVqutij9rPiQ74c75EIO3zH/6bX+VxVQtcG1FH5
	C+Hq2d7oEcslIKetgzenTEK04Vx+OpJBQZgna5TgOPiA8ivtPvYiAKWEGjl2OKSd
	0Q8xzgd3R++i2SlOc5dPiOVCfLcIVohxrt1e4pyocWssGShwrcKdMOalGliyg+nS
	x5nM1ixeqjCOLjQH7KWZjwvSVnXNc7XOhLLOYLkVgw+lncrNkwfMTsk/Bx/tg0z/
	nCgbKxZwMPirvX9VCh1lab1KiE1DpcdNn1A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1gay6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:18:08 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so8941341b3a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116687; x=1796721487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
        b=DuRC9fJVLtXXxy1H6OsoHnRDDK4Pe/FigVHdkkLdcimcuSYU3I13N0zGuwPyNP99UZ
         3rok0pv3izzsHe+Gq+osKvnFTikwtVzFeTubfM3G693O+zX48/POg1NcWD4+sdMC/Dbk
         QEQKd6HtIVVPJpGTpD4B7rCti6vEZYWwtzddgUaQ3M46p6OvHNzVu9PNZj9tb1CfBm8D
         S6hGqWUk2P2mh8mNcnYnimeish8XuHjpWNIhBli8Bpvbanz4iWnb7Yes3VvaQplGVDN1
         kTDOSlf9C0XyL0TWZ9qlN3SL8iX98WMpBigOMO4EPDSp0QcDKyNBMzjoXlcNPF5xhQMN
         R5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116687; x=1796721487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
        b=J9pRdRGS7XN9axpUMwuT7b6JCxqiFIt95raZ+HizlgbnC1JDFWgc7EeTCWfJPgNO97
         dmFds9iuH6aGOSOE1slvb7bsBwiRG7miOYj3asb60Aq68MHrRxzl4aNQEpaxImJ3ebXN
         QxaGOD8KIIfr7gsV1ftDaCXlJjFr9kWT3Q02fm4n5v0K3BUzdH/59dIE4vdycVPvPAfv
         sii8beaBGbiVpr+NnZmqzAAYPaiijVGqpw08X+V76bit5sHh988MYv5rIj9Kwe+5L22F
         gASPkMXSxvsZpoCvt0enDDrAJO4IdpoLmeVdnsO5JsoxV+CsnPwcy1TQqb17MQaXDJyx
         WmhA==
X-Forwarded-Encrypted: i=1; AL+hErHGgkuN4fUPcOBLKndpNr9CqOD7ZbZXzeuxCssi9+xnlo0ff24edgHnCqofNoQhBLV1yqC9+4Twn6lN@vger.kernel.org
X-Gm-Message-State: APuU4Z+VLykxntEijHK95HiYnbEj8Ud/HhHMg2198V/yn4NiunkEk8EP
	sefCEFZ8PDTjzerLBtxHB4QOgyXLtpPERGLnuPhn28Dkox5zJUJrPvEpoUCGSLInjqi8i+9cFOM
	ChnWqjjugp+PuulO2q2NfkK/MnA8ZQoouXxGly+SpKDT8aI/BF8uQLWgEs9hmu13z
X-Gm-Gg: AZFdTZd76iepvwW8iqrpBr2JuuBC112AmzTjFHs0OmPj0PdL/WgdbDaFEymhp0tuRH1
	obG34o9qN1dKMqNuIW8K2I6KNkY9p9DqqEDUbvhIie5Mp2E+mkQe/2H5ftvaTMblQrzFwW2fRyW
	cjpU3siS9gZnSV4GGKDQZwJdAotV7LnB1hu0lh6/ymmYsIbmd3QhJrDaInNG3Fe1e5sdTmdS89y
	cDlvGQLKScxgOEhtq0tmlXCJNc+EUnIUHNfgJ4bOzgPQxv+TYf+oCy0YGHDsBDS500mUdoyQYog
	OhjElL+9fsEJD6s+KUEJ1hoOvOsk5bTqXhqEDjF5fXf1ut/6enHdf7yBlRP83Cenvt2KisSS3jI
	L17W3QHFKo+kDXKOEoEhyjC/psKNJcsFAPLUnj63/QpbIphQjzDv67LXqTcnd5yGRI9znmJq1a9
	ONXIPVDP4wx6Z5ZVM+LFIhm4WzwDg0TRIV
X-Received: by 2002:a05:6a00:39a6:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8c8792c31b2mr35433277b3a.6.1796116686959;
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
X-Received: by 2002:a05:6a00:39a6:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8c8792c31b2mr35433254b3a.6.1796116686518;
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:24 +0800
Message-ID: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: A37WVTfQW4_3Ztkpv37q3ZfbqY0MYPzl
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0e90d0 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX0GQ/3EbSldS+
 Ziwp2zyQ9skSj6vyz0EtDhbQF9+ivf6LrEP9hQ/HgMeytdRrnKdsC6Gzuahj+TpdXLuh4RM/LSR
 gGgf+ku/LMOxO7vu4IZpQtIqej+WXpc=
X-Proofpoint-GUID: A37WVTfQW4_3Ztkpv37q3ZfbqY0MYPzl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX+pBznUcQhVEu
 cGfZP6auqyl//z9l0ETr68HeNEpP0Sor0fFOwyuLdOIrXhhKMvPn8C3fvJeh44hyQ7DVMng+Lh4
 HorzQ5apx45UNSS70FqXCwOGfQb12p8kN42dG3hb5Yzjh1OY4cd2+exGgGwZraOeY0eOHuQ7PST
 RYiFsOpbj2lV8zqw0+bCFD5MBM37D2V6H8ekShyXjz9ukX9gPYRc02e62FucFRtladJeHMH1x8k
 KGxmBI5qWlEKutUiPcVEFXsmS8Q5Zq879s00BPWPgf0RSRdqLECp1/yi+OKCXP8CquDsN2H04yf
 bRA5M2CQvZruGG/L7QZjkRAHnQrdPV0mmcdlXIYQv17SXVmsY2C0w0vkLmadVCwacxRaS3Xt8fN
 ROsxd/kVtJdeTFGeSTE2nO5YWridZ0e0hyDF1Q/+VpwRQQ7Irx9tFaW3xdsmE4xzy6mbn2HVIwf
 2zJcTxkTKB1qsrKCS5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 4 files changed, 270 insertions(+)

-- 
2.43.0

