Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591102;
	b=Dv/TloBpFNCwh3QQXrO5CxBJguZzlD3qetXaGYgfISK1GPG+dbvqY2LiZNw1WtT1L1ai
	 P+Yan2VXczxuGmVrt2FlIbzVuKCv/E8L2fbAzY5pHaQlUAbjVMOrqZv4x+Uvnc64eymiv
	 FDgM4fHfiihCGWtJi22vdtOXOjoopWqRpQ5lEM11qn7ik7nDesJh1ndLFwlaMy8oAJf7N
	 Xb1l5rhBM6MsvmCdYwQWFKO7ixWMTiCXouVA6oRb/sbeRAezUbxdItaw45e6V3qOJz+hn
	 iUATf8XrrBg1afOXYNfdO4lgJA4QUWWvmMiMz94cfBbdcGJqt/er9hjSVAD0tNHPi+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
	b=GwtJStRdMc8cnP/OuMr35N0hNap1Rm83E+J+ufy50Tv9r+UKMljSCK45tGpLW8/sA/yd
	 SIG3cbzaBvadS/6KSWx69di3sEARwgS7rU1fMmS2YkE6LD43z0nKFMHxzhPfJUL2KTo1v
	 HvpdDIyjRGLJ5Dadj2eSjDjCj8XOsrit6cPDMCAvl5SKKBDwhHw1GQp4fdIfzWF1ohH+W
	 LQe3UfhkMQAGaRDwj+iGxRFtU52lz4bIw7l3ChQKJTFiZqsT2Ybf0ZWTwezYNV3A2zWMn
	 8VykW9r+1PDqHyko1EqodedGSnHZGHNOhLZM6W+5VmmIimGdITeesUW/wxBygVmskBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YONTgwLq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW71lrWA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D98606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YONTgwLq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW71lrWA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsSZ2852075
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=; b=YONTgwLqHYTIoVw2
	Jh3Oqg5G2MtxtIoHVf6bA30bIPZgeXlBFpSzDRKqusma0EgORyvDncOy2+N60Wlh
	iZHonjezxCY7D7kkg16SREHvpr6lSA8Y4Si5sOyIcd91WJ6vjgzQ2q34j1I4q3kB
	zZlxluE0W2cUES+RIYnRjuSnG52iFSvpYRq0XOleZSbD2kfjYUurOxq0G3hMK3sr
	E6gjXZ4CmaGDZi5POY4kl8agRj6tpjNNndnvAyE0AegZbwvdAfu1vLyeXeYbyEOi
	NfZJYH1002n6Zo5kEbwz+M/Q6mFk6kPZxtoGQc2Fkr0NnpjdW/iayo9M8SoxEer+
	JTzeQw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb925f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b99151950fso801512a91.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591100; x=1798195900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
        b=GW71lrWAa8g9zBxy2YiKGIqYsS0DroFbQ64B/Rx5Hlf6JkfpDaYC+8shDBo4/Ti5yy
         OyYhUKlUd4KFchkiV0jhGHEgXmzsLRQ9MibyC1AZOH1XX9Gm/FOgJwLQd+VEYN48XxvR
         UgDJV1kMW04B1yjYizc87nG5NaIKdX9kbhtk9KucOIj6vyMg2kZ+1VsRuuHqxCmNNU1I
         l/o00Bn6jyN9RgPUISujtUl0vqoqeaCnM3nbPW22P8bKXBdsl+X04ZKlgqHjlIFEptwG
         w9S/n7tjx3q8t7d8uUu/JLVPacLMFy5KFVnc1WbCKE5mJwPYFC5lvBhbTDBRtfwXA5BR
         KJ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591100; x=1798195900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
        b=A65s0P3utwqVI9h4Yg/Bo3rviDSUMU/XAKHELqwQPA4S1ZugfUDJC1bqiJ4ADEhQyn
         SmkST/LTTFcnE2QzS+j614+noaIhQhavf/lqZQTVzlikZ+HaJQ2c7W2sH86XKmAZUo21
         GCMHkhHndFR7DH1+6+t/e4CTsFiRuOC7wvu8Lj643x0emSJ623dNX9eP76G/cZlFWg2E
         tp3xDyREPFg4xNJrFx6lsOr6Z9q3a13Kov6AN2ihlf/68fy2R2N7qldLwtQ1DuC2bC9t
         MWTQJTPC2Wno/2bBPu0+VrdrZvpctZRW2NeoW+eYGJR2uJYkrQEAsOwNfe/XfQuOE5aP
         CVlw==
X-Forwarded-Encrypted: i=1; AL+hErF2ggGi2orHYF+FYT0Hinm+2AVhSB6Gc2wEMncu2LCuLeAxwcuwlYNhLhSawgP456n1pR93kgO33DNE@vger.kernel.org
X-Gm-Message-State: AB4q+uEFOxFjXWB4Px4oc68q3B6NW2yDVPT6yGD6GJDdYTUPMQKWqzvz
	68D34iXfislHmwzsLzF4Xk7ZbxQBECDxutMx3jm2qmqAkK+N8/FBPXsyTVjeaOiAuNMyWvceo9H
	GX7j3tu+ObaSsESTCdkXBdvSqa2VxfGk4Q+pMCUyWBt0PzOzJY1Mt2ox1+fiNSu8r
X-Gm-Gg: AZFdTZcBzzSurl1Dra0mYGdkUKM2wGv1+s7IPC0+S8bUW40FtI4KEz4auRc50YCdQ3u
	uiakfrHJph3H7pUd3C7/1Bm6v66NPQ13yPxOIVMm8EcuO1Y6hzwATA5922zOOIqBn6LHZCGTwcp
	J9aRCR9hcNQb3tvr+8bZtYOvMcrM6ffOGthJ48i7XbV+3KX2Ipc7slnN+47nXZBIg1HzkeLUxPF
	OwttPyJABiGqmajAbtfgCsZbRoouqm4U1BfnygPqDfds24kQuF1zcpvrPUvZHRjA+w9+Ul7Gpbu
	c+Fs21NwExcwV4CtYKtR1ILM/BGZ2UR8Pc1QrUJFdY3m2TP+7eO7dlCix1JwNTUBWjl2bnWekG1
	P1PlxLpw48d+XOPAxlKjra0LSVa1SlpfqCM4FDZFhGTUnuSE4lFuoVJAlgmHNovF+YOs3cLPREJ
	qZ1nT0QjpObSvvVco=
X-Received: by 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr1549385a91.16.1797591100186;
        Fri, 18 Dec 2026 02:51:40 -0800 (PST)
X-Received: by 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr1549347a91.16.1797591099685;
        Fri, 18 Dec 2026 02:51:39 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:39 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:13 +0530
Subject: [PATCH 1/8] clk: qcom: camcc-kaanapali: Add MMNoC voting for
 camera titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-1-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-GUID: g4B2lZqHMhqmGiSOgS-WCjm88Ja9nTRD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXz9dXRPwNQw1F
 fZ0NZl8WuGbxuGFzraDHGTdEzGOb+TmiO0G9cd7hX/3kuXuZvvx9k4NgHEljt4rvE8oSHC8NZXn
 eZc8JlorH4v+iFKJ5M5keevHTVZvNgM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX1V8K2tngfgb8
 7CaJ+Ngo+UGs5CsCrNicVR+3WC3JwSDpY1ljN5qwXXw1pfNig9Dy3Sw0Jlnl7LP7Xj/qY1WPK1y
 vwCKciMSdYbZc/JL/MsGTLTaHYTD77DnSlvVbL/O2eCG4lMVI45D/JHZsRRqersYds3pkLez9CU
 RXWC9fM17Nrqt0BCcJlAyXiDGTbOcw/dvYI/sbEbo1PznPP5mBLqVjCiLxeNJArGfbTp6bZinWS
 G7c9OrEHzYUE/k+XuYvoGKLAF/tfnet1rMchVu0kSL2X2TXBZ+WLRj+pd/oFEVR7rACOH87WfG0
 8gLJcaFu/2/tJ8fHKJPagOO3rnXWzUkzkngqHrYOB7wOtb459UCyHE+XtlDfUkQR3CGSd5thZ8q
 V4wX3kCz/VhWa3yEaIdAxTIMvXzWdsjrcH9/GZ3I/I/E7NzDEH964cujmjCIzcIyidfsuS0SZAn
 +f3QvEnmdWQszBtnQeQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25103d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: g4B2lZqHMhqmGiSOgS-WCjm88Ja9nTRD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-kaanapali.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-kaanapali.c b/drivers/clk/qcom/camcc-kaanapali.c
index 50bd19fdaba00e91475934931737709706d64ddb..91e7c8c1f680a13b0ba737a352c2c072660d2714 100644
--- a/drivers/clk/qcom/camcc-kaanapali.c
+++ b/drivers/clk/qcom/camcc-kaanapali.c
@@ -28,6 +28,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2385,6 +2389,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.56.1

