Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288643;
	b=LGjYXvvuiWpSqbnnKhZL7QZcrxmF0yOkk5EZr3Oj94hEss8m4ENKHUez7gac0V7UCOl1
	 1ti9k17NT/uFz217rllmLhgfdqrpIZC0j4JfdHdSv+rsFYqs8afFybFPHeyuR3lwxaxVv
	 y9ducx0EYYGRHWz3IB3hDGIhPXd3/ff+fECg6c+1qPUy1/yggrjxwHRqIdr4WTlb6Z1MS
	 LP8QleuqV52uP20zTI+CjlY7+YCpI7DDMrz8Akoqj/q7Y3Bmp/2hLhNyGXkbO6JIxXJF9
	 lmPJFhn4327qOOSgGRRKjoYpHt0491/rPxTr17PAD7BjQkkjafOl+Jnh8t1dcc/cn+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
	b=PXD6DgDw574PaN+BMpU0OGLeA0EtB+i9f0YwFTC4u+Jj+goIObJUBX2TSCnSPN9mSvLD
	 yd7vGEQ9wN1TC5dK2jgQsX5hj8XpqnxUyxGVh/Qr/DiqV9pHqVrHbcO8cyBzPuJaAuHDH
	 lgHvg61nlRcUjKF7QCQWfAsnBK5kWw4naoIyx3h2gGxbrYgUMM4lYc6lUZkhZJ7iieOGJ
	 AeQnoqLyM1qVwGossLLXNIgErbDVJ3HBTwZmMnePDgwVNSIc+HShChGnEpoT3NbyzL6r3
	 nXy3YFs1TCO8hNOlgrP2IqP7xTNE/oQmXd/pv3hiM3gnYutxvSwaujXaa0LI24CtsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqv4wONm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcAtnxt3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481F2606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqv4wONm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcAtnxt3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36mqEq2591935
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 09:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=; b=oqv4wONmM4jOcgWw
	fO4rMhHizqGs+bYlMpF1yyXTAotO/OxTFd5Vn/vi3CFgQMoFlCHrBIFomUdY8ZZX
	EEdyDP09A3mLaZKHnCu3SPyQMg30PDHkYBs8M9Y3F2nJFTVKwhtStcoFo18PR/LT
	TbukldBjRkqpwnLKspwx8JHC3jfGbSvd7ysw4mOf3OseGAE6at0Yu8AbiN7yEs+Q
	Hi2/OmldoTjiX/e2miPexRYEfqVfeMsIaOl91coFfIGCitRv8q8mpcSfDitWQKXN
	4Nx3uaukzlBbj5280JPpkD3ppKHHG0oyTe7PAFT2RMTU0AHxgaTjQBcqRmsd3K5e
	UsNftQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g40hy4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 09:04:02 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so2194199585a.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 01:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288641; x=1796893441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
        b=hcAtnxt3i7yb5FQVHM3b/uwuQ24Fhi4ICSH3u2IOjdMSEHmCs72fnC0QkVLJg6fT2S
         kM2sTi7RTS9Ff3Ch78kS1924FPhazlyueRFnvLykKpFIQkYxzegwRqMIqmNZ2NvjYsE3
         /AhOSaPVsmKfenUj1scLy+8q4XsY4AoHSoJtisxk9UZk7vFv7AeGwq60bxMR7T0c1Cu+
         AGRRbs/l2hSe+aBsD8f+EWUqTyF/Gcxpzc0QiGt9RDhX35bs5Mwbx/tDpT21vf7WSBQO
         A48OIQ1N5hFu3Jtk3VvAOKYFcNz0Alh6FaBXX0P5feVjmO4xcbOzXIC+qP2d7Y0W9E1t
         b08w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288641; x=1796893441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxNHsJ9KDzjNRzbzQdJLodO+orXDZ1yOkzqGcTxsYbg=;
        b=0D2sSu7sm6P5ue23leMiLmWer9t75KOFPK9KWnHvu9mSdi393Z3vTmylByX2NpFFee
         xVwR+GI3uRRJTtmCCF9DvRUAAsekSeI1XXtRrWPdwwk17oK8MtscfcuvkBnRpOqzT73X
         w2Kme6qWjuB0U7eKeGBLA/wO2EDQIzF6ihtN7jwsV2rcFr44TR4iuqNPfa/hsH5WyMTA
         9O3zU6yhJZRgJB+cxijjzqINlTCZ2Mp8cVzt0plptrNrANcrUXUZ11+aIrY+DLtb3fwQ
         JKnNOLFiuHz7K+8uHTzy7lhHyrQsYva2h7opie+hB3TrKtFnbSA7M8wu+igKMhiQMpya
         uEvw==
X-Forwarded-Encrypted: i=1; AL+hErGhAEsNd0asQypUZdlC0sAbHzIfv8WiocM1ptAquO1RR6e16xyyCT3eQyG2gG5DyI/LgPbZO4BL2TJn@vger.kernel.org
X-Gm-Message-State: APuU4Z+6YPO0DbfAC7qhcG8Tu6Pnqjy7TWVtj09fyc/uCUUTpZrV+/7E
	/wf0C6FTKFwRhje0LI5xsaJUZ4XssWz+j6saxZn8p7qk/QynuDhgp6J6jYjk5R8PmNmXhY5VsKd
	b7G5YHizEFwzsz+2TCTJM8BP1wKpDQf9o3fZ9OHYj0wlsU6G7UCAkFhVvZNEu6CkT
X-Gm-Gg: AZFdTZf7TlfUwzyizvjvm++OxqQOcfuPEsS4ruqQkGPIJO48KYjw5n6Ogqpg75d/ZWk
	0Vd3DDQH+rn4ZbABnY8FdUKQExCFNtWPVUQKHf9fGA120uPqTr6wY0uYclmSlPsl7rwlJl6baeE
	RJjJwRqBiGyuoIFrjpXkKV7uzJHLl5O6R0Y3zvP86doLGOcUS/qfr4fRnR8dvH+Q3Ug/7wGdv9k
	ht7F6+fgrwHioJhjujNLwnoEldeHrwaNzml8jeZJ9WfteoSmA8XI+6hbuZ/5Yy85TfIJnGeWBhX
	ZR68JIZz20VMa+pWmFwTQr8IAIeE+OQ6Z9d58k3MqpxmBDFPdMaaVFnNhGRfvOkiOX4eUhTdWYq
	THqMFl926AFqlxODDu7K+PuaLn1vBfKiGASrt9zA9e9e46G7p0JQehIgQbUIzFdO8N4sJshp4hs
	31O4f//C0tSOihKQjmUrgPwVagoP5U/IvxhUp36uId3w==
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7430141485a.74.1796288641286;
        Thu, 03 Dec 2026 01:04:01 -0800 (PST)
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7430137285a.74.1796288640819;
        Thu, 03 Dec 2026 01:04:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:35 +0800
Subject: [PATCH v2 1/4] clk: qcom: camcc-sm8750: Declare icc path
 dependency for TITAN_TOP_GDSC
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
Message-Id: <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1346;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=PXeGCst5RyNMwAFWu/PoUULPiToq/z/oA7sNlMeM31M=;
 b=3tRT/FrtSuN7pw8JkPpMIndIpvN/CNBJ2E8yL4B76RdSUNSWE6cFoD2Dp5n0WxgpJIUJVJOHo
 GVlZlYnG+/YCZLyzhuaT6FAknMvk6umpvbOq/VSKZPaHeVxnV2n4X3M
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b113082 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=schgL9W0h6o9fvJNLFgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXylscu3jnWQmh
 EYgbkjMVcZ3MEaCwEw6qn4SPQHiqXETZ97jTHr7gyoQuXOvn9WKKpI4wF+hTV4N89SH8xGDvzHb
 eXPc+hyvDMTcAG8K3ujK3TH88Fbz457bsO+vH176btZezs7RW049/ct+GYQQGSfdMBBOe1X6fEV
 SK09wgaMzdBFi9pl3bvUMjeaAF2tuLbSX73OULt4mlEYQaj4HMad/zRVj6ObgusaivQGcxUNrnX
 2JFPRDXDLcTxS74STRWsjcvvub+zRn3d/9upC/hN0BqAJnnUhkyL7aXi7O4rf4y79AiEUPEk0SU
 NyY5WGix9fac3f6V2228X4T2A0dnwNRilVfpeSmGRIcvGP8S748GZYH7FR1juCpt7gKDxqQutnp
 b+EqF9hCVYdA7dr8NqdBdkoQW5Auo8MfPJGn48Y01WmvOBCL1CGeAKmw+gMrurs4Mqs8ZB/P/Yj
 T0LMc8As9FaQFOoqkXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX1ApsbtA3+1Ez
 XRR3NadPDbpgKGEvlHxCTBIwN8uWcaVCILncCKJQkRAnItLvxKG3MNeqkhx/b0JL9q6OS64Ghw6
 Ez/0vDjJohCBX4akHuwDyagy3Ooezsw=
X-Proofpoint-GUID: WReVaxOGPHdOoMCQUvPFUaEQAsxJ8kQ5
X-Proofpoint-ORIG-GUID: WReVaxOGPHdOoMCQUvPFUaEQAsxJ8kQ5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035

The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
without any client vote while TITAN_TOP is still on, MMNOC attempts a
power collapse while camnoc may still be active (QACTIVE high). The
power collapse then gets stuck, and so does the MMNOC BCM, so any later
bandwidth request through it times out in RPMh:

  Error sending AMC RPMH requests (-110)

Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
voted for as long as the GDSC is on.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8750.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8750.c b/drivers/clk/qcom/camcc-sm8750.c
index 4dac298f06b188e78a61121bc9452f7246e59c56..96a2a50a02bbfcc3730bf6737df7bf09d7c09fec 100644
--- a/drivers/clk/qcom/camcc-sm8750.c
+++ b/drivers/clk/qcom/camcc-sm8750.c
@@ -25,6 +25,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_BI_TCXO_AO,
@@ -2432,6 +2436,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.34.1

