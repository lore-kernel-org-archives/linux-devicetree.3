Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591112;
	b=G+k55BcVETgtzc8FDqxvOyTJ7WaV7jjENnusQ7Y7kmIFwZe0WrQsj+f8xHREc7cmpEb4
	 JBQXiwqzbghz+tmV4jVmKYTXPtgnU1QxUfBeKtHzL/M5Fj8fXqSnQWoJEXMHXCX1+pHQd
	 16q7M+KBNPbUd4QEKKtQ/g0qZgx9FXRga3/ciwJkeD5xR1MPOUwRVyDnqFkanHTVjqPM5
	 X0bjNGKJpVzZSEizsPZ7P8e1h37x0b7G1WpfpsU0YsjiptuuY0zUIYaYjulha9JLfya2T
	 KiXZ8dew7JVJYf90HtJCHnN8PudBrEQI87g6lFuTj4vZzuG7f/cpIEZiu12/UlWCu+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
	b=I+WL11A/wjbIrkMPjURU+SnQptIBuPzLXcP07POg0SPjEIxdd6oU8p3Rf+kz74uXJAs2
	 wCo1LnG44ymebIJP+v7mjEytcLYEwfv4KSrS8QuFz8+tf+gACHhxC+t5+mWBDsNg5D22o
	 3EKaTK5Je8ban05c9Gfv+Mlm3JkimKLWPJ+8M/9cLP9P9LhFOBYaRlD0TagPOCK05i9tz
	 TbdIvJI4trpDUT9UVGaDCQT8yPtWLq7QjFo1AERPbL9mmsAFY5GkJY5QHGYGZ055PsdI4
	 f8hIjwxPUUlJCFe53nev2iCAVrZA7rWZ9J4FjLCFoS6yTtp2HU7Cze0LR2eSECtw6pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9nJp52U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBKCWPlw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B897606A332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B897606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9nJp52U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBKCWPlw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pv9p1844570
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=; b=l9nJp52Ugvk1qf9E
	fvymQ1dZA60uwbWppqyQcD9LguZ8nJwI9xvdFD7g0DhpNE6oXDEW4viNGUx+PAnJ
	KXjaDSuHrWAVlC3f0wSp+FdBthhDai4kQz23jL+VlNYaILSJ58pp0zghD6eBjdPE
	qCPBHqv/D/xZwL+DtexfWaddPJppUONIfzZ3k2G+oHUT0R0pAuGiNirwesgVxDjT
	pCCf79Yaz3PwEUVB+B6nrzN8JHz29SmvYJQ8rPGjCG5EvAd8TQaIS/0JrjIoahj8
	VR137xoSSIM/YgkEpnUUaTVA/OYsBDIhYVDRxbYV1CO83jUzrgt8tDSQqB7ioefi
	WlNbJw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp13bv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:51 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso1908324b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591110; x=1798195910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
        b=QBKCWPlwYHCDObs1M5k6+8MjtAuzzUHT/w/djJdC9g3S2mcnVj5F1RlQc2jKE3NuX+
         aMbH7Pfpx1ZIc8GW9n2F31jGNHEWlXwr6qKgNUTDfTIPgfeyc6O71KelGbrMP207LuTd
         MVXzDb/Ul8vWi0JCejb7LxdjqocTIcibSY21VoFmoYldUgVTLb4Q6CBm7CrW+gzltpuF
         JBki4Fdb2YcIC/7mdnhQccgOa0aledHq8H55pK6Qr1SJrdmzJ3CCygA6de+lwfajiyHa
         pgUxLslJu/eJDzl+Y49ePYbZuvTIgpxR3vStL3d4zEqNDRgorRadUAG0x9R2cf/vaUYM
         /5TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591110; x=1798195910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
        b=neKcYMhRHKSP64G7X3M1kqo+f83FYf8Ry3UQj0lq/iZD2LOnm15EZj7Drc0tcpodZ1
         z6Q4Xxu5fjSbrym+R08icY36OqU9iVUHUxbPdUK1+aRkHBMdy5dotjCrGv9Krh3jUiyV
         QCRKvSzdzCmloP/bUdy7ek6zBJEOEeXT3nDsFuBNwhx+pNTgkWBVVrdbZvajg0AwHKAp
         PnLRfOpKuR8j3QPauiyQPhmFI1KQjI2ewzfSxriFCQ1k2wm0B7zDNVzGDn9juzhg1XDs
         6KKTUctdrvVasxuMrOfz4XGhiDoP6GMK23u+Lz4A4hBy0duBzfUvtzw3L5Fhhwg1RqIg
         4k+g==
X-Forwarded-Encrypted: i=1; AL+hErHpf8HKtUwZJ4PNbvxouh713MtorJ4iImEh3vq4MrVZh2HKELK1o5wPDFHLglb+l+wSvFnKGh8SoRKG@vger.kernel.org
X-Gm-Message-State: AB4q+uHJQPJ12b757J/ZnvCBRGFx+gF883hILHCZ3ZgsjvxD3f21TK/E
	2tW6wtqBnf6teu1NLle2ibp2q+NYG3yRtLR3cGQd/SkJsTmP0tzb4svThCBPGqjGSchL+2IUBZC
	GsUn+bH4QHpgBg7D8b7Tu0oOH+b2g2XYS5NkP5dw2MT2lYhutdsAGfmfZQMCEEwLg
X-Gm-Gg: AZFdTZc0qeNdPshTmSfZ/XQv8lJGwcRaKGGpK227GzRvEa+YcQ+KEP1XcfCq/DOJUTP
	86iVZ8E88w4u3k7bcD0DITx8fqSYIWOmTQKEbkaHT4YtCoSm7Mz7z1DLA1L1dJjqjASkntlcgcj
	oUGnXKha15dL9ePVcKGwh/OLd+PvPDu0OsnEzTyV1hejj4rsjJnQh9K4ZiskTHyAq8Z//JsH6gW
	NK0ZmEEx50NcnKdEI3zODatihqDEtn2qD8aV4HMDJ9gMd8XQeJYW+T988O1CNBbFgn42ueUmU4i
	4RAslwmT8+q8GqtGy/VcPyu0dw6etEgDSfa1hVZnrJy6qdZtA4zyb31QoV4Nh/g91VJpFBo/BNF
	KD+J+MNdjKoZVR+IL9jz/TvgXNIseZAdI79mCbSCuIhj4HCCR30pTnrXknme4B1MuAdUh7YuMbL
	elpfIHywSwlSx2U20=
X-Received: by 2002:a05:6a00:4307:b0:8f0:55a6:3916 with SMTP id d2e1a72fcca58-8f211325513mr3936590b3a.22.1797591110339;
        Fri, 18 Dec 2026 02:51:50 -0800 (PST)
X-Received: by 2002:a05:6a00:4307:b0:8f0:55a6:3916 with SMTP id d2e1a72fcca58-8f211325513mr3936568b3a.22.1797591109840;
        Fri, 18 Dec 2026 02:51:49 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:49 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:15 +0530
Subject: [PATCH 3/8] clk: qcom: camcc-sm8650: Add MMNoC voting for camera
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-3-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-GUID: i5YEmF-LHRB_KAYI1ydngx0_IrHeHnbH
X-Proofpoint-ORIG-GUID: i5YEmF-LHRB_KAYI1ydngx0_IrHeHnbH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX0yNXkoPSTM8i
 VbpvpYrUqkGkn5KKy4gX/iLjsNXVmzOd6SfmMX6WLNG5r3OQ5FDGVR6t+pLIEgdFlrmYeTtYQ8o
 BYJcA/ihNmDUr0h//xujhh9dnNkv0cCe9XnqSJfzPQ56CAZ4zdyqNY8WDDjN9HzDFdVmffkYP14
 MRKm76J5+1jlB8Npf6ejZRBlCxRdoz/22thmzfWeXq7VgmkixhWu80OFsJVKdOlH7ODLsCkitKl
 bNsQLUkC1T3OnfqOmG8u5DuEpFwv9MG7BdYXJ0OzhfoPbDt1+vDSWfO5rb9BV0NlKaO6JMTlrAJ
 AQNiUnYrtlVt6v3zhK88VtWbmrlIP+5+A3iqW1uKMIWbV6U7lR42ogJpUpyzFRN8nW/HhtjO/UC
 AW3pM8tTJ/I9Ns/+MrXT4ee+f1OO5FjD0OyKJJYH1ZN/dEv9stUAf2Y+61Ek/5lTgjqmDrRmWoI
 0DIXtPP3bCRKIa4fQ3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX4I3FnsHFdl8p
 nbHyRA4lCznBVdAMKvuTmMANNFXVd0pgLrr37rMWgx8xygbhVA7Uu8k5YrBj4cy9u5Kp5nFukVE
 uVKKX8cRpmWaKnadWLe0LlStlkgeB9M=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b251047 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8650.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8650.c b/drivers/clk/qcom/camcc-sm8650.c
index 3aad816ed23390a64aa84057eb96fd1802e63e66..978074af74d9e33dcc27335a24ff5cb5a61649cc 100644
--- a/drivers/clk/qcom/camcc-sm8650.c
+++ b/drivers/clk/qcom/camcc-sm8650.c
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
@@ -3214,6 +3218,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_bps_gdsc = {

-- 
2.56.1

