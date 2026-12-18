Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591117;
	b=uQ5YhH4w+eE0A2K6dma8x9WIiYT9SXHjsOczRIu6JLqb7W7Ps5izzJnRNwPn7Z0WxQAz
	 tDDP/7NNsCiakbTfurda3a0pTJLT3b+1518s/rOeXtvAUlFHxZIHMP2oWxubhgz/2Ay1N
	 ePZ53IKB5GpnxgCQHFEJzVbJXeAbG4YEhxHEL4JYqzBQpVL3XH6PkHv+dB6CPpUAxWAEA
	 BazaogPpd4nxZmwIItNz61dwvaXWfGZMbpMeHpaBaPdoWsNrQPfpGkWSs9pobC/+q1f4i
	 Ull5U1wkBzKOGt35I9xW8tJprhpg/yVIdUoiTMbvzI1doaf3lNGLqVC1RITJGcqjECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591117;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
	b=g1zSC8Le4gubbF/j8Be4GYAFLEFk7RjSrTfmsf+/I1WaUlS3G1jAfKwgaQ2WeXcEtp+X
	 Dt8C8hkZboV+l3iYG+beMKOebw90KpHPjwhg8nZaCQ9SW9Ofrnla029/0NJgsWzbylRFv
	 CqExg5hzvgKcxQf4IaslfLUNqs/Ft5LSnjDX8lX+oaskgWGDMl8QC5Ni3EBF8dnLzZicP
	 W7zOV99fUMvjm2JoGcOi8tgPmsZeO6KSeudJzCn73OOi0wTyz4umH13hGOtPBi5oEB0E2
	 nL1zWmuqraP2072+JIJFi1yo7jQAKSVZ5k0PJg/K7z/kfCKUpfNo09hKpSOYDlr6jYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Em2w8PJY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkIUO1KA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E673E606A338
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E673E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Em2w8PJY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkIUO1KA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwGD1470343
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=; b=Em2w8PJYQUv3Hd2V
	uyoE9cP3Gjz1VQIzxYopH4QPPgSSX3EwdsInZP7XoxHXSy26i/0qgCxv9QUEtHsc
	8mVT1DCkjjEVIqxm81Zpt1vNKZ99SqdhY6vtXBVUoHPK6tI5TVTZHsdKaP27vkSO
	jtp0iXSE69PMRu4eyOHS0ctr59aAyDULQ+AAI14+LPHmkFlpg6Wlz32Cvvxu3RyP
	Jvuvy2m7pH10BHI3HZNznj3LojjegQb0jxiRUKvPW6HQdBGO6nJlIdfnNHH0+6mm
	s8yLGv1EKDzPQIC86iODzQ3qg//fYTsCFWAMv77ZueZx6ToAeC7HMtuBNDPuXwFs
	JncgUA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59wm9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:56 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso1908402b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591115; x=1798195915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
        b=FkIUO1KAxv8uwNM6o4Fe3avsi/SCBRcpig9q9V3ZYnSCLWy4ulcmN4WQyiV5TdeTRE
         qJowNvIwjb8zk34G9JDLc+27ASr0OpbQW4vvZ1gzOzSl50bborxG/y9aSfboacmlQ8Dt
         gPLCZ5eMTaCkxPzXGVyDf/uOFF7wFTeYJJTIgE+kVEI2QPit1DDB4sihduKAUEDdUNBN
         NDYIDu9abk09EmS7XQb2R6ITYum6YUvZQbGnE2cL+YejRC59VTg+sAFpu8Z6yf5KobnS
         PjWPhSbsDzdfQA/JCFop/UNeIoFraYtG803fLemLk4ybKfAh5MJjZze9VTGGC03MCj1Q
         B1Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591115; x=1798195915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
        b=rJe4iC+oV8dkahSHdISq9YjxYaMLNJPbBZcZoM6ph1EN8IZYLB07m7t2xcjE2mxn2L
         P3Ao8mOzqip3BZYoKkrLspIyhQjxxU2o/MVHy7SewORQ9o5L/JX/cdObvDDyw39F0NEl
         maK7vNnSxXnFAnnqK4qKVibZhEG5s4/zrNW/t30LsLIc8ylMYo/JAIsszs3vI0A4lbTm
         aSzQ0xobJ34cSGv6OMA6EpyMTrglnEfgCerzpIQnkHy6SVX4RPu9SNz0KsMRDNyjpqiK
         KXCNI0TYNaDtojKO7cOrgbb5uAFqQVrHlf07/FdfDBCy/oZyelxXFpcNdFvxWf8IQUYA
         yPNg==
X-Forwarded-Encrypted: i=1; AL+hErH4rkgFCeUMJuXAVjuhvrwSkROJfmk8DyKI/yekv6fTladEgXq1CD8rJc84QjrJjkitZ3+Su+Cm5Ica@vger.kernel.org
X-Gm-Message-State: AB4q+uGcT1eqWUXZ7cCU9e7f7+1vUeY9vQ5AEu9jOsFWgxxlsj6Sd+8r
	M8ymBjOy3ZKk4b7V1xrkGIIXk9CscwS3C6uSX858HtRn7gSMwciX/hkxt/+0fN4OxInOJlNXNpx
	wSGSxmg2b9DHPJTGBBrmaZFUfT8SdQwH/3pYsFP2uTrlolTktdQQgQ7FtLZyZGVvd
X-Gm-Gg: AZFdTZfZbpvC3laUe1rl924TkbpsBsHxRLpL0xhZ43oD9/vCb9Ner7TDFlQFnW39IM+
	B17S/rGmx4z3VibnLFy6QPNpiUUd0PriCceh9R5L0IDNpGIl29P/8bHNDykd1kkivJj+yrzXciE
	R60gtOXZufcw8LfpOBte8KbqH4JZfi1NW3j9sg6aNqpErzPoHEYsqC5q4gfEt0xalGLuMOqv2FL
	Fta7bFgeTyBaNnOC5PQpbwmscGruN/6lMv2wIHnJD47xQXxF+jyCfZ7CuLAEBa9Pj6HS9KONa4i
	kJVddQAFhetys4YFxaTLGfCr5UdDAwTPQpEDQO+fD6cerPtn1cjsxr4zrCcrMjksMsKgwr4Q6Zw
	HkCRn41yOWri3m1fsVWI8IxCjxyXIPzBXRYQ/UNEJVNdqtH8izl0cLbxJmAA7qVcg4/gyx3dsc1
	k0gwUUvqbS9G1EZtk=
X-Received: by 2002:a05:6a00:1a03:b0:8f2:2768:25e2 with SMTP id d2e1a72fcca58-8f2276826c7mr2046950b3a.17.1797591115538;
        Fri, 18 Dec 2026 02:51:55 -0800 (PST)
X-Received: by 2002:a05:6a00:1a03:b0:8f2:2768:25e2 with SMTP id d2e1a72fcca58-8f2276826c7mr2046921b3a.17.1797591114848;
        Fri, 18 Dec 2026 02:51:54 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:54 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:16 +0530
Subject: [PATCH 4/8] clk: qcom: camcc-nord: Add MMNoC voting for camera
 titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-4-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXzPsdKSHgwySL
 vvS+OBXI26XShsDRfpAgCob5TifLJ0oZmLSOsWocyDg7XEtGAaCWM6f3jiG3iBrODesEKlaHZxo
 LZIbloGlNRgQbyx8bouGdOPmNSDiNS8Q5VBoWmlJ7axjnwUEHCYwl2jCA+vjaDt0D0AwpXZsNyg
 TS0gPlUnYvv86LtQh9l6pTY3aK157PHeLHyEl8Oj6fALbTjT2YmT6wG+k68XO2IY/Q0jLhIfO2R
 1nWK1TkEGi6hkOw9oH0LJ4/iVATrUXoPkcixs+0Q1Wu1i4G6dQhRSkLule+BuQAtwKMp6nE99YX
 gBIW5NRPllQq5cAGYhSZkTRIgWrIbNbqRNuFmvb7Rh99BCSXbxvZnN2VzqxaCaEr4lV4XcorD2M
 isDW0lZa92riey8cmvYzNIDVPnNL26Kg/PMuk3Uonwf+tnHAZyCX9kQZ5qxRHNg05d7kiDeV9wM
 WdqzRjjMmeHgSPiy8eA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX79f8eBWJaUN5
 X/bCyYg+vyq4Bqxv1wBpyC2yKw3TRbFH3R4Bz+d0glzQQhd6zbAgAoVdgPLdA6B1aPQmLRutm3r
 51n7u+zCRywaeuLqji5Oo/gFSm61TY4=
X-Proofpoint-ORIG-GUID: E681HPcJO1Vu35WaBQgXXA8dqbIVQy9-
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25104c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: E681HPcJO1Vu35WaBQgXXA8dqbIVQy9-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to
fail. Fix this by explicitly voting for MMNoC bandwidth while the
camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-nord.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-nord.c b/drivers/clk/qcom/camcc-nord.c
index 1c1314340b92f03af442b82a6402e442f1550a2c..abca8199d6c326c76cc2386c674e67caf7a3eab1 100644
--- a/drivers/clk/qcom/camcc-nord.c
+++ b/drivers/clk/qcom/camcc-nord.c
@@ -28,6 +28,10 @@ enum {
 	DT_SLEEP_CLK
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2641,6 +2645,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ife_0_gdsc = {

-- 
2.56.1

