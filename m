Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148518;
	b=xKCNKt61FIpeVpH/hkuHoxg0A+dl6z/JPRhbWj/vVT4+yPI4xkd8BLQcL2uvNL8Q1/+0
	 Xm4V3i8VoLFax1DeqQuJCOGNGzaQ3M3xewzuTXnn7BumagSl1eDpRa8WhvrpXrKgl0is7
	 9bVSqhjj7EiqFlS7mV9ARi0LnxeVIsayczC/e5j3nNroPcUGil5HwPz4QQOoo2klB4f/n
	 3lu+J2A7Ze6KJmOI7W8v3mLz4Tr3TQzNUf/rz8Jbn4VclprRHP7P8pbaVcK5qpo+q5le5
	 wOpHOXqNEY5B9yDpwcqHyAUUjcXszXIpDfdkGcXGtS2NaUn1lRsSJmwzZQwL9w4mU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
	b=QpCi7X21GwD4KRmBhCtTRTwKxWNNYjgHqN/MYIU92zKM/Zr1mtVtOKHWYtG7wDzRa+88
	 cedVt4e8+mGW2UFVxiTVTlL/+OB78pNpwAjXI8HxM6rWYzGmZmyp/vmg5OEF+ABj8b+P8
	 KfcYtzF1PXQ+b2Qq0fgjn90AelwW5aVxJ1n/zltZ3DYOZPbMQkcxOi9IfDQM5SrG4lZeH
	 BtajLywHukwM5NQmrwIGQ9aDKAJX18yr+1PYoLL+BjE7kqBe6QaRhg8phj9ta/OjTYb81
	 cf8NxMpr2mMNjITqxjSMMUHMmBn2dMHxbXDvWtVQcneqP+h3d1XHofIiwMcIw5np2dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OD+fRs7v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fh7Vm9Tm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABF0606A32D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OD+fRs7v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fh7Vm9Tm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCMtuAW3748539
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9/7y35Up7yL
	ozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=; b=OD+fRs7vTl49llnl/CnIl/+twgh
	fFmBtA4BjlEl1OerX8mMGlkwD1hENTIqNN+Qslru5AXDT8am+JFiAChyZ6aPbR0Z
	wdHIBg12XRGzM/xwUeHcedxUstvM9Kyt3pz/HPVC4OVf2WBIdhLMjnSEVHdw6y8g
	0CbEC9M/m1F+EnMD0iDhRU2Xi3lvZK5KawXMzsaQyHTggC3cw8SQEzFmZFMX3q31
	Sj6QBdeBbxzgVfryV8fMEntQVui6D+M+NSqoJ7k3OVeMC5eMeWBJUWTMhe8XAkEm
	6jocr8DpJQ/efvYk1LN5qa1kUGNoJJPhHpiey8UQaEvoWfzEB3DK60iQS2A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnt8tt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:17 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so7285040eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148516; x=1797753316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
        b=Fh7Vm9Tm593zlM3qrzGFw/muFrTleIMlnXOQzwNr1SkRTJHkmYtsQZwJT9IuXn+Kdh
         47eKcz5AHBRXx1yY9fnXyGMggTHQW0Kh72R3fW7b5NyxJ0kyzM/X8vNo7Ub4/M3Jjd/2
         Ac252VtPDSbd+XsJhEnOWj7SiY1cxaESVzvgXMPiUSPqzOWlrJPJ+vZ53rJzL2vga8RF
         cHjSadPLcwif5MzYodqmQTxbGPsPB+duQmWFC+mCwprUjFctjsjIBmD38NIy+cpHH21X
         EC3jI1xuAEIFhnR/0eNnJECHcjUcHKcY/0HRFxiBTYdoXuWLUGIPa+YrGOkZD0uwV4+7
         0I5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148516; x=1797753316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
        b=RZntM9RjFHn6YjqqFlhpgM15cF/E6Yqtr0VRDOIq5SkDVIseSwU2kfWssb8immQ6Iv
         S2dWSHOUq0r0KWEdBsTDmZkMzmKfSEJEgb8bAjmW54ETxzQ0UMNhgWTIwDv0eHA8YwWi
         59ZVHDMQgQeDCHQ9vquhb3vz3DHzzFHo+zJ0BiDDfF667X1YssmmxHSUiPckWH73G6h/
         uQTugw8WdsVkP5IKfSntUVVApYaWMs5a7n5LTcLBrzP91eSbR/mQJoenc0hDSGQybLWy
         ZPR9AyQxrQEcEJqKV8TGcgwBs6mEPAKPfWE9C4zPnnaps1KoclO1D76vK5D6G/zVVV5y
         ySHQ==
X-Forwarded-Encrypted: i=1; AL+hErGURc0HjjI1ShlqjzXyLZRMEqHDhUrPBek5NvNNy3fJsWXBeknALHLNr+t0ICYRbx0qHyJCTT1HHJHP@vger.kernel.org
X-Gm-Message-State: AB4q+uGEMukMWyxlYrBcF13zYRdPzzrFj9pzLbjjqyu6WpIbF7ehBgYG
	czec0nKiK+XaGCjFloqxKgCRNG5n+EkF9qXIjYGTh8jGN23wyShUlMN2jDiGhy4vYoU+uxyeUWt
	lwX2gdaNQ5vbtu3xh/heJgYzlJXK79xeaj9+Ud+qLKlj6w7FHCVlaRVUsoXXswdKh
X-Gm-Gg: AZFdTZeSCYGio7vYk6nCZeyRL1F8XbVrRugFttts40NTelM7zq6I3sZAtq9PvsVlTO1
	7LSkLDuppRv7RqPkD1UsMytfejmxcOz8GBnP8Pk++JDf9OyocQQAGmGzPqldTozyOcyv7Xc1Wjc
	zxOOI5+yZwTdMKqfuuE34rOAJU5Fvmesm0hU8vcUDj8nfLV1ZuACGDoPsf0XME8McoTdBiOAiZ1
	oMR8a/yd55JuIN5qhfducz29Rks9AwD8pKimbTWXpQO++2XzM/kQWe4odOYBu++jmhMWcepsZ5S
	2LWaCq2voFspw1CXT6jZgnOENPGfCLEDHVg6l3RYLmAysVPD1DHufZqfBd7UGkr3Sg54H9AvT08
	X07Zw5VnCwDGydHXysvI/n54NlJd0G83jKUqW0ntOeSdWh0aNCgwbbkTwJ2F38ioePMESmotiZ5
	3Dh6WxXuWOaLCwSQNu4AEZIL9JU1I0JA3X4rRwV6blOSU=
X-Received: by 2002:a05:7300:7496:b0:386:a520:1029 with SMTP id 5a478bee46e88-389fc909d63mr3710674eec.9.1797148516351;
        Sat, 12 Dec 2026 23:55:16 -0800 (PST)
X-Received: by 2002:a05:7300:7496:b0:386:a520:1029 with SMTP id 5a478bee46e88-389fc909d63mr3710623eec.9.1797148515759;
        Sat, 12 Dec 2026 23:55:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:15 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:30 +0800
Message-ID: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX2dxJCirfsVst
 RlK95n9csfMkdFmmJwL9QDhNhfXBG+uVrWfEwBK+/YrfmejDf9IaWqUTYDdkMnjNH1LPKPG0+1G
 m43l21g74TCHSjp7KKDr+ABQgCi4n4JfLMk4DGdwDV6EsrF/rW6bBtgofofzVE0CqETU6F61tZ0
 Ht2QPiM58S12EKdleZ+I1BH3XOvQukuXVjNppqTeNhAj74xIKp1Y0n8EBKXHjKzw6ybxwkkb95d
 2EKWnBNkqzM0ALrp4GkL8WpFllCHE8uzXuGs+EWCreZn0hnSdQywLp8jKuvvUCb0Ksq/9DFKUva
 y5W35SNiPDwf3FdMIH2wBazwsIEpX580BgovUWZQpvxXiEG+vVUqi/828zv0QxsWT/xnJHVWXYh
 gnZ/x+a3xVAQ4wjzUBSTXykyDBdWndoB0W1NRgXAZrEiY3FhsZsFplJ8o9PkFa0SRVQmOf9CQGq
 aJBP7K3ldMdhOOLXMHA==
X-Proofpoint-GUID: my4t_KnB18zqqPbIxTZwHcqljrvD-ZlD
X-Proofpoint-ORIG-GUID: my4t_KnB18zqqPbIxTZwHcqljrvD-ZlD
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1e4f65 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXyHEn1jsdY1Nr
 7l2Giif3HxVbOprJPhQu6QI5fPw+/8KozXCdJQWELAqQDfHHv2A5q4EnitwIXYPSN46Gcn3awYk
 bFoqY5ZKYvNy85msG4+Wmh4YnUlQ1hA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..d049c7e92364 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4715,23 +4715,23 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x0>;
 						dma-coherent;
 					};
-- 
2.43.0

