Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514550;
	b=qkMbHk4J/yHeVCTANgJgWLT/OzYNOBqR9JX3mCTNboWU+/p7w+5+9FOI7ZQHqn91KVIs
	 jUycd7obUBjgquQ2HPSENOVduHrZVMsiAmyP/P3Ui0UGCfZOiiouvak5W0/IIT9A7l8kY
	 ysQkL0G2TWpzv8z5z6gXVhHrhI1gSb5St94+exNB2w3RyFvnEeg+rvXNbv4R5OLZwHvwv
	 yTzF0zJ3xrjRDPFpdWwaocCgNJxJtJRAnqFmH4HTudXi+Z25yX65n0ANuTTdvaCUI8JHs
	 6Mqc1f1aqhtcR35N0c2tzBeP7Eb551aiqgKnlIGnDkEfLDq4LXsr8D+Zi9bucBtbA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
	b=f6aPUhZiF+xZsIXdQu42VI0ZUqQE8TpydTHIQEvgDqzmagbo1gs3KhwKn+snejk/bcry
	 mXBIbpxhVkaZbMI7solfZFyosdlKCSXOhM5Phr23OnhMkik/786Dv9WAOJuOFIUIYEdRa
	 YLEzs9RbE17pN09IpKeYgiXVtwi4YgYrt2il5Ik6Zoe4Pp9c1aAXWFlOjXCYS7oKBr3DK
	 L1AZFyKDB7GnxJrNhKDIsHDiljQHmf8Bo97FicpP+ZlEfq55d1wRM88m8OVzXH4UgP8Xk
	 ApNXeQrDXMEiAlXbq1DMIhueMvEAEG/lz2W8c0+ZRoN0xw9URVNBjPjQ1Orgtdq20Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e6S+xoUC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLXrFLIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8812E606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8812E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e6S+xoUC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLXrFLIS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQZks4090545
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JoC+h8sZUmI+qgmFTfGl71
	061sLVazHf6cXF3Z44POw=; b=e6S+xoUCfEjYmGVhMTg/G7+jr4d3OFoX/pS7J8
	jf8ZVr3VHktHf+YIbx8dknwYYaqF7HDsqZ8wmnM80+J9SSqE+jChZAvPwzyn0t2Q
	pfIj3oLOj7gc//DsrIpuje8hZpwxHzJKBkbggBRXjQ01oSD3ytBh/CWS8F576BUa
	xkXyHfGcsDRkIEGLJc0yvhIT0E5QJz/SavRvtyu4ADdQjWMbZufnG7uMwCYo2v2s
	35caOlmgc9ffT8VbVSByAlNFiF9LSuayWw4jde8wqGfJ/D/seKSlhpIb5lxCmGAc
	nNTGMby6HAcgQSLhOVzMqE8WZM1GwI7dApy+Bs5k84QkjWxg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8u5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:35:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so164968085a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514547; x=1798119347; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
        b=FLXrFLISGUoVjmw5U+2FBA+fT0aPX6E9hMOoL7sSggbzGiX5Cxevbh7sJhoNR+W7W9
         pK1JDrHUa3ac6b3IJupWLLgCe0MTwQ75qxV6NYR9v9sAnH778cNrxBtcwZfdwc1d4lch
         +1Kpe5GlruOp9MLmnX22b8qSz9pYiBCveN99jTW10gABkD6k4BWbbyiALzX/HRiNfCpj
         bzM2u96K94wb9RzUxxpQxCeocs4jWX7Ziq6Anh5N8T+vDywZVP8H7Kbwl1WcyZgLBxwN
         xmUqz7v2mFGGGAhcdd4zgf1CckWMZkygFs23u5c5gUMdpaFXoOaCp2XvwxW2o/fi9Ume
         HACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514547; x=1798119347;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JoC+h8sZUmI+qgmFTfGl71061sLVazHf6cXF3Z44POw=;
        b=g+c1oK8kO+vTJmAEYwZvFeszqezXw6pcAcAyG9VZmtm4t8ubW/tnACrOFA2yW2BQ9q
         um18Wsyu8631K5lhi08C4ZgrYEmHjI1gtSf956aGqpqR+FNVsBblDffoo0jorGXwGkOv
         WudfYjf1xvCFDVwblqMcyaJVGCC0q+e3db4CdaI38p7R/i9qwc5YVhNcuwURgbXzQL8d
         +ucfSzR2SGIaxIpCpJfV11iXVyMEEDy51DmZN9t3BQsKJL+GCx9cIySSLvLyvODvs8TJ
         ba/7ax48ny8CEaWdX22RINE1AyL6BnNq3PM1cetcDloNsUI9yanZowixxlQtu6we6fYn
         q26A==
X-Forwarded-Encrypted: i=1; AL+hErHfbV9VaT485knIYCTcM28sD2yeBjGo4YxSzr8SIW+X7RTY7Oh2N0LP+cdc4XIhnaUH1jUksS1avkgT@vger.kernel.org
X-Gm-Message-State: AB4q+uHlEb4y5g7quXOT5PCq7oGLAP8JtF/rvJ+pff0DldKdbK5rx0XV
	USvKwttNj8N9slW2I529ws+w/e/2cX+3gnxcJcmmVAG9510PSH6+nlIp1L4aMUrnmzbFEZjPklL
	V4VQbplsCUk+78eUfk6XPTe+QN+Zw86LPa2LZRdFM4mOCHMrW7eQQ0efAGfJ3Milt
X-Gm-Gg: AZFdTZd6dpSistRfU1fqOdYdZfa+bPKtwdu85Zs/6kFzaibhcIDmAPpzeIohSGL3dA/
	IbmvyjhgV6kkrIEkGSkhS3J5eL9QK5bTzg1ELoXS7Py5zL8ESEk3OiEUh+GvDrH/UCyeLuGmfJl
	kCYZaSf+MQYvVffhcFUvSfZcEA1UTlStAVAHrWhgccb5ESQCFfQPL8NzBERAfOZXGWhNKxjNXsz
	85aCSeG3unb9rL+owtTlz/2OA1xvlQrcAUVYcj+Vj/sTCmwd6tx/Z5O21ijdSCoHvJkYMBK5UBi
	WAFyFfjttGYf98iLxffF5FlFsQZZWuPG+Lhmr+eQ+Jk2+IYG4kIFqmI2H7ZhsY0lFhTLyweFd4N
	z7wOrJXpPMAcxgKeajGVVXeKaXB/Udl0Qi8q0dBP3Z942uNQPxouBCDoRbyoVdik+Ud/DOEyV6f
	h/197K+Q5B6taw76rI7H9Z92Biek/6QyRvGgw+4MhnEtXg1q1x2T1t9idqGlxGGTbn0frjNR+E
X-Received: by 2002:a05:620a:280d:b0:944:941:c060 with SMTP id af79cd13be357-94f10f57675mr302035385a.15.1797514547288;
        Thu, 17 Dec 2026 05:35:47 -0800 (PST)
X-Received: by 2002:a05:620a:280d:b0:944:941:c060 with SMTP id af79cd13be357-94f10f57675mr302027185a.15.1797514546743;
        Thu, 17 Dec 2026 05:35:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/7] arm64: qcom: msm8996: vote CX for the video codec
Date: Thu, 17 Dec 2026 15:35:21 +0200
Message-Id: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABrlI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3bTMCl0LS0sz3bLUvNJiXeNky6S0VMskg+Q0UyWgpoKiVKAKsIH
 RsRB+cWlSVmpyCcgUpdpaAMhSARRyAAAA
X-Change-ID: 20261217-fix-8996-venus-3c9bfe9b0cf5
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2221;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zK2OJd8tFy+RAdQSozIdf1slXEnoe3axMBXhD4sKX8E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uq72DSOigNqT3KygfAUIWp2S/sbBV15WeSd
 BAjMbH7hqyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlKgAKCRCLPIo+Aiko
 1QogCAChn3fWQuNaS387340Fnsk9+tWTBic/5X6PyVOL5MbIcMJStzOne9qsGj9tUNIjsuVPuNr
 byDkyxictwZi04zzy9X5sBSTlQ4/6iCQfdbOZxZ03MPd0toNwiDE3aOB/L1VFwvX2/3K7yJxkyj
 +9F2tDIqThAiEhkjJ2vOqllxTAvnx66CFIrST6wIatnnVRCDVmCmPoXzqd8ch060nnHJu7CM0NW
 CoQxGMK0qz71LUIryJfercjaYAwHUw3VE986iGC0iZt0gH9FjcnGmYt47hLtcfrdyXe08zNCy+X
 oA1saUwZ+29+JJ/VcEhY95iRcSvRSIy/1mdcBMu4UtBcK1EO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23e534 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=r2oJ_kvHqXNe0mP_Cy0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: iaG0Yd4KN3yDdBKRsV31GIsontYKrOez
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX184S7cGrkaaq
 1AGCuYEzIHOBTPMRvm1e2CCQA/MG5w5uTbuKEaUjcZZbjgFEeZ0y1f2buH5UeVYFDIhhN9/vT4G
 yG3W2l2DezOduL7dgFzGe1v0WXZf9V0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2VS9WOQRixFz
 J6TVZqTJdpf3VPAVUauWMt0iY7eQCuWBHxPt1V/gnk0q8zdC3M03x7UIDfYoVIwpZ5CrGe7PaGD
 lvbrMhocV/qenmwMFW+th0ECoBMcB4FrFvfQvM7qDjWacFsDZ5fqWTHEZXWg35m+H+kc7behv2U
 ZqrSQ8IsEktHOCjNQDwZ3sW2GCe9PoYi18rlL5T01EpRABx2eJA9Tn59Rz97I3uMYW7xI7r8ckY
 AN7Knka1oNy1WaX9rtwKlaXrawVjsF3hTLadL4BABqH1hSr2tcy8SJGYp1tnfN9WVs+OaJA8K+M
 ZD6yn0ndXYuBF6gVlqHdFfSh2rzkqtNgYYyvRdnIsDi4y+ELdq/G6b91qY2Nf4P8twEWZo+l5gx
 8XaY3lOdp/OdluAeUMxA/ciktaX6gnDocLIAqmxljfzMya0Da+EkXAVwqBKJ7ZXTTc/PeQXy+qn
 wUiM8mVVMjtt2aiwZIw==
X-Proofpoint-GUID: iaG0Yd4KN3yDdBKRsV31GIsontYKrOez
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

Nothing on MSM8996 votes a CX voltage corner for the video codec, even
though its core clock goes up to 520 MHz for 4K decoding. The clock does
not actually get there either: the device tree runs MMPLL3 at the rate
of the early v2 silicon, so the top video rate comes out at 490 MHz.

Let the MMSS clock controller use runtime PM and make it a consumer of
CX, so that performance states requested on its GDSCs reach the rail,
give venus an OPP table mapping its core clock rates to CX corners, and
run MMPLL3 at the 1040 MHz that the MMCC frequency table and the OPP
table both assume.

There are no build or runtime dependencies between the patches, so each
can go through its own tree in any order. Without the OPP table in the
device tree the venus driver finds no table and keeps setting the core
clock rate directly, as it does now; without the driver changes the new
device tree properties are not used. The CX corner is only voted once the
venus, mmcc and device tree changes are all in. The device tree change
needs the two dt-bindings patches to pass dtbs_check.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (7):
      media: dt-bindings: qcom,msm8996-venus: allow an OPP table
      media: venus: add a bandwidth table for MSM8996
      media: venus: vote the CX corner from the venus OPP table
      dt-bindings: clock: qcom,mmcc: allow the CX power domain
      clk: qcom: mmcc-msm8996: enable runtime PM
      arm64: dts: qcom: msm8996: add CX voting for the video codec
      arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz

 .../devicetree/bindings/clock/qcom,mmcc.yaml       |  8 ++++++
 .../bindings/media/qcom,msm8996-venus.yaml         |  4 +++
 arch/arm64/boot/dts/qcom/msm8996.dtsi              | 31 +++++++++++++++++++++-
 drivers/clk/qcom/mmcc-msm8996.c                    |  1 +
 drivers/media/platform/qcom/venus/core.c           |  9 +++++++
 drivers/media/platform/qcom/venus/pm_helpers.c     |  4 +++
 6 files changed, 56 insertions(+), 1 deletion(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-fix-8996-venus-3c9bfe9b0cf5

Best regards,
--  
With best wishes
Dmitry

