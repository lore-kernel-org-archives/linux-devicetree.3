Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148556;
	b=gguc5558b8Mul/LiOgOZQEn4cwF+//kBgJOK17m4U4hkUGRxq4zysWdKce5vAkefCnin
	 gcB6K2V6wRr2dYLb5BSR9/6pPticp1GnZUy+EY8lANLISSyXHPOgMjr4k+tTP3LVu7ctQ
	 GzUIJONxNqC9DklLUqDozOjBNuUyswZr4BHwC56zGuC87mT9YLtL4Tfg6011NOyvKLsrA
	 VF+vzZCoGif7SKN4Rnb/6PlmYm1ma41VL0J5RlWwOTbWRi1lx3c52JseM6FyBsnmMW+pe
	 CEPAIRdBVcMO+Q3hHztZ3pkthIJnBHeAM3fjQtXrXbNAfFcsOa+e1+RTIqmvfN+Vi+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
	b=tuVvJoip7k5kzl7egaUq8k3Xpx4R2UaT3OlpPxyH1xtUrPgTNM+sXKoqYxVJgqj9kZNL
	 4IVmKCsRyol565FAwsNQLLPWe0ruYqCBxV+T3/ZOinrwJELDiF0MapeQ/IcEHW5nwN/Fx
	 GjAaOc6+NfPnaLNaVsZIdKx6FSV+UsIEvmne37nRTxl79dGhm7PfOciCqzXztSJ+ILdhk
	 WS5VcWd2oqIl8edzYM1TX/uDn0JpUiZytjAqnYB8+clkTHv2zmxFNuevGPdEo95R+okXU
	 m4t/3cFH5i9BFAF9RQ9qNxvdbsXe3aAH+TQ7O+9PSgE5FaYHuw20u5xUUiYjP+qf0qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8IXtZWX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/omOx0p";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C405606A33A
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C405606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8IXtZWX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/omOx0p
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD4g2eU013631
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BHyqbrI3Vyx
	jA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=; b=i8IXtZWX5/S6cJ9yQyqZQTN9h3g
	W4FJEWEqSxGKPXywU3kJOasKVorwyOS6SyCUc96CZN0XwFJSKmxmt0clqa3Bj1tw
	X4PJkuuP8wLtAWF09WsPVk3d0A8BDTN+W7YkZLZxF9Gtfc2Cq8xvRmN6Yxl6vtjv
	pIJiRNqUg2u717HT4RttDNvRsMB/lkY3KGZEeJmyoX2XaDLidVJSSjRbhRGh7dnG
	B9qMYbaG+FHM6bl0JtLdPy9OgxQCKFCPWcxrjxR/pWnlWK4XgBYT9fiYdNFXui7s
	Ix5U1N2VO6gRhD/aOcjYd1evzdN/8Nzsnwrkk1bEKwfO7MvSTg5XTvzApfg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqt897-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so7286139eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148555; x=1797753355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
        b=X/omOx0pvZYTPMW5SbMJb2lWRi3C6z4EEQdhvtfkyp1d52CT30P/6nuFohvFTLx8w8
         YW++LNRP/GAztVDgKlBMXeKHSYHreTLxzVVJjBLAQZsCAeWl9OLkNm7zebHUZczUJvhC
         2cGsk8mBs/GPXEGOgDe4/jW1OTf0p7APw8f80oP8DEJZiI0MmLnGyUaOmub2/ivZDo/k
         NJytboIiKa0k6+NJIGVTFt/OVvEWTnNJjJZ+qQHs/I6IuPCsw7+jUzu1JfDNZZ0mg9Kg
         QpCOmuZ+3asKUwSi0lqO/wfNh+TjVuLx0AwP+JXAn4d1SfM7HipLjjnSN80onYhmNXep
         3/mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148555; x=1797753355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
        b=eOwRqkicqKhUQlNRsoUHDK07oYxqsIqPeJ3vo8vyT5QEzJusnjzFoh95baaCoterlx
         c44D+a3Xiah1ifeuITb1Y+NE2LJ8b41H+ODRVJI1HekcT2i4EsVhOJeLteMCfmn+ggKA
         i7Jn1yMEULX6pXIuq23SqvId7KJEZcHUXuVgU8OqFlU0LU7cNiKvThlOnaR/SLnrxfKW
         I+QaWFhc+YlKYcTLcheezoiIhv/fIyM2mYWIyh8ueF3ndAMklTevZrFaU/XTAixEZeZE
         AX142amZ2WHosPD5mFCJue9AoTUYQ705ZkYAmK8cxcmsrQna0Yady9m3KR7ibBWM6sKb
         NixA==
X-Forwarded-Encrypted: i=1; AL+hErG3PktiSBiW4px1dnnQTCQN3Qq08Okag9ByitV7hmfAYCM+7Z1ANvd67OwfaSggpC1e/omSAwrwYp/l@vger.kernel.org
X-Gm-Message-State: AB4q+uG1BFGjzXak8BQq5allGfjxriYygCl2GrsMr7sB7TZkIyAyfKGz
	NDruraHwMzfDa6FvDRUhXe1HTFEp4apR7dwvFE264JMynrFZOOKGYcv/sVmPyOaX6nDP0IWMTPr
	e0HPUCHOzYg1sLrDPmM/3gXBL+0bhx/Nuv19G6MYmZ0VhbLoo/XXEsUJqay/ilhmg
X-Gm-Gg: AZFdTZdcwh6uCEqLc1y9UHushF27adTdaenPu9q0IjwiFU5xNEOMIohzTjduzR3OS0k
	0FC0AyZDM66ut2mn59TShXm5+pMTuvhYR134Ymw5ZBOZtR0nGZUqLvtjBkGNva9hpur9Iav8vSK
	ReTuwhrCPQWINloInQGK/qxq8PCbJ3Ww8aHzsburcX4kx05YiwrANtKcPKtBKjqBgyYkTUoazqP
	qa9A7NkIQPtOWA2YZ+uWLwEvcORmQtM+3icFLoMoGXBv+rMnu7xI6Inkg/646wpyMqMYLxU94by
	X6QktJNmPQfLGRj0iSssBZ+v62Rc8/9uzfrvKsf/P3PBXvO8aSlPe/UY4xGLKQR3rB9KtwbSpw7
	bKl1eeLT3ulNhhQRPFE9eidrBcVoAkBexijZzh5R4SRLOdqzQ0CN2ybuLGzQERXyl2EcDPUfgFL
	fE4eAt3sMJX2lmaCTwL4RIYPcx2M8y+iKA6gAX/QbJ8q4=
X-Received: by 2002:a05:7300:6d23:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389fc938912mr3862680eec.21.1797148554831;
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
X-Received: by 2002:a05:7300:6d23:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389fc938912mr3862646eec.21.1797148554296;
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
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
Subject: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:41 +0800
Message-ID: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: Ir4M0v_yDWrM7pQQAvS6NljOwXtplKPt
X-Proofpoint-ORIG-GUID: Ir4M0v_yDWrM7pQQAvS6NljOwXtplKPt
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1e4f8b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=srA_BRTXu-QO9EJC2HwA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX52/odEjZdhi8
 VacMkbffX4Dk9VHBDWCEPpCRTasonQ+/6NT1FFoYhSmdbDY6kRY7pHtoUN/tSQWcIw5tN+zxauc
 brUNcUyWp1sNK0MA+ioN3D9xX1gqD4I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5lXJqpWrUkOt
 36V+erMaqfICT/wUtp5oE410RY/Fol6xMTkwODi1dMOfBhnhSM736Kr6zZh5wT/3IDAEvQ4Tku2
 KJYzlUsZCo2NV9nblXnad7odueylicXFnKJO2hgy4fDzpR1wlqTERYMVhso6nCutAFwQyoHWjxI
 4qP7RcRyUqs4Ln6ptnIUJAwxx4dCezlqQMTBMVQjbdtshEKYdl+Vq/MQMqGZJWEnpY5oDjSxwlM
 xrdK/okJCymVlbEwUvOOpMcfr7ResdenUO4MoOlWo9IkZIVeMVTRBeAREpfBn73QnwxPaNtvmuQ
 CtD2PxwAeQafjkeBNAGxfnNDEQakM3fPif752B5yazKxg06mgrN1JAR3ALZYDsBxsVa/RsZIDoK
 EtmkGASE/TZ63iI4jHLHyYc5DTPNoJXuiNkLXHDIU3U7ToGdFD8Aw8M1uAx5Gx2r9KNmJBNPZWn
 l0vc7O4ZUKzj9O59PuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
doesn't match their reg values.

Use hex unit addresses for these nodes. The reg values are unchanged,
so there is no functional change.

Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..f3a2ecf4ef7a 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -7901,14 +7901,14 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
 						reg = <0xb>;
 						iommus = <&apps_smmu 0x19cb 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
 						reg = <0xc>;
 						iommus = <&apps_smmu 0x19cc 0x000>;
-- 
2.43.0

