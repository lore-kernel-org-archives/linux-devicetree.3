Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705345;
	b=DvmWJpkcBZrgzbFo7D3vlvKOn9maJmrdLqVUxyrDvOatSjqNWxSMuU3aNWrcz5XT+3Vr
	 VSGxSBtzCMbzoV5VmQqUdLqnB6fAWUwdgjyDXUxdPjvkfDjJaP313n4wcKNJw1/01g1n9
	 R8Pd7Q8lnRdU+bc6pZJfIbptA1chKyyDDF135p5wTIVlV/wZpVVdsoJlhbllmmAsrufJg
	 NuMjTdAWHY12WMrPNHHuitQRrT9XNcn7v9eIlMeHt6He7GGDttLRV5Lg9thYBg0WnH7Ii
	 DXpmVo45QlY8FIMHzs49CsqSXYNeKbZUB8ybnN9Qitpuu0cL9GAIt2zrWNDImqcmxqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
	b=XEBe942e+teswSUerGAmXrje1D4z3eQIqCyStu35NuSeajv3qssNhzvz221mNwvtCEsF
	 C4YGgAkdwBqiI+311L5kvTTx/Ta304eMvz882saixXqaE8YPn7a6oo4T3npA0PWevXg81
	 qyWkpFT7TDNcfMOrGVg/WdEenleg4oT+NvivYhjoYB8icTPT3u/OP7Q6vjlqHz2nrRTiZ
	 uWN8dZTaCOaCNMs4wld0vUoVQr+ymOlWp6PzZK3MD9isQ1MZnsaa1RbiHyfOQUs9GVFUo
	 N7aO/mVKHKWbuCttKb2pesMbdTVl6gt9YU70vWnv40F/AtrItCgYp+xSGC9vqmE8kTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBzjaaOC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWYS5HEF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174C6606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 04:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBzjaaOC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWYS5HEF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDST63223268
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 04:49:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=; b=YBzjaaOCm6YMhlJF
	GCfQGR2g26HgMkBQ9zEcs+jVZFY4SS2g/AjgSPtI6wWiolz998nH+k2qdJm7T1LQ
	6X3ELi1hpNP6vd3McR25/vyPd9pIOlXGm3vyo0g0gnaGPCUGSXPgK8bDexzXZgdF
	H+ik1R15KueTI5MTDD051M3bO7Ta42BkryiPTw55AvTYV9zYnbDxPJPaPGiGEqED
	KjfkcGlzULeJCP6uERdGCr0V9NT6NbkIOlWkQbfVr/P146f+gFjE/B9JgQzqF/sq
	ztQ+XWXsall8+1xNxqQuylyowqZS1yJdDOYp78CiUp9jrfdQYxmdyQMBg1/MlGCI
	3RElHQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsm75r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 04:49:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so3083148eec.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 20:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705344; x=1797310144; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
        b=CWYS5HEFHOErhiTXmRfLbxvF3y7BYLJIopAnJiMohOg/LVyRe1maqO6wwIpqLZiiYR
         93vS4qYXFE8yoMPMIJobUCH5C/RNTgzNH8oQOfl3OAuJotxet/gbWpA6N4dUMt0VcW1I
         4gFKJDx2aidPnQ9ZMTQS4d7mlELgo/m6L1L/ZmIjyI/tRwAL0CgjIw/KgpvyTCkmbVoN
         1jLjmotA8ZzeGxAoB+Gsd6JR/gNN28cniif8dehC56Ew5CpGNnAXLmAQX/vhuwVf8XOb
         Ey24jRf6g7dYPMOhSXE0JLgUvo9vkmGVM54tDJLMFSWsk/PaPhVae/9sxnJGxqiQCMql
         peqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705344; x=1797310144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
        b=UmoEtREcbAPlJ3ITe+VVw+P6+7usXzcK5DqUpAk0z2NtcffOZhtmZ4c9miqqXm5zvT
         nOOxJFM8UPl+aOu3mO1G8Bjn0AtyW3cWH6zEJdiWRhkz8gynJe1ToS1MinObUcVEA251
         XeMmPERsepeBZt+SYW/Ay6/Jyz4ydiJUaZo0fwSD/zO64FMFV8hjabdtIK+RgUNOduBO
         +xSdsKxDGUwQpXSlDDBbinXa0UMbXPHYrsAW5dBZAt1nVbxX8Zd0L1n6eoq+V7cebUkt
         84g9lmRQfy2vWaekMKCrPfSR/nDFDp2YGDA/bA91SL7ug5Hgu+xgRm2HC2ehuBQJuMqU
         RvCA==
X-Forwarded-Encrypted: i=1; AL+hErGNTc4zwJ894s9at6eyrnk7QuRXQqZOmh2ntDqL+/PyziFNxuPlt7Zw/26CrqECmuoXUFwovd6CsQAG@vger.kernel.org
X-Gm-Message-State: AB4q+uFMhx1yRW650XU3wEw5bg6zrVU8XCM4YwwqsHedDHr2omOCfE3U
	cyzr7NxKgcpp5STOKdEb20DDY3dNafs2e2jZBmSilvZP2c7q24KB2HS+HA0F2URtYXWwhWugkxv
	WuKcAce7Uh5Sk7x2VDMdtD93mg4weIjZ77X0XUSArBRfDvV2fTrRcOD1xmRXBHskS
X-Gm-Gg: AZFdTZcMSZnljspfcrS+hNU4hMGEb6jLRjN9ceUZdG9UMDSvXWUPsyHABU7S+3FXLyo
	HWa2QBBlT55jZkrzdB0IZ3uyM1LB2XrUT/D+9ey/LRkBmnqIGYtjl25sQvegGvHYgrfJ3n9qaIk
	ukHJhxpyyTMB5e9dmL5ZJ+DpI8Xkv9iZVO50JfmPHutG/7Tw2XYAOhY0Tt+ZJt2nlHQFZ7VOZMO
	W5Nnf/ww4wEwV/LnaHaVQPlCyU4rQNr/Va820IvCJ6EzJyWB2CrzSDtfxmksYWGYtJcIYsmOvfg
	neniq/LUW9AnJKWELlXcTyTzYKsNJdUBP8wTB1KvybgXRQRu1y3Fry3on8MqB6fO4X7Nh5XRH4T
	KwUMjto9pFAG0N63WnEGdKYqSPfc6gwOQchbyhBGLRcSdLETp6gi5dLhCVGfaWhG1HEjwE8hV+g
	lvGhKHyrJgD+vucjHhyVr2rpRVIyX9T1bdPJcaVVRtFjqZRFLdF+lXRwWJZpPL5WPicR9oPg75T
	B5YxSBo92UJ
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr8002302eec.18.1796705343635;
        Mon, 07 Dec 2026 20:49:03 -0800 (PST)
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr8002258eec.18.1796705342966;
        Mon, 07 Dec 2026 20:49:02 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:02 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:42 +0530
Subject: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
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
Message-Id: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX++y9UsaE8CZs
 /Dr9FXHkJrL7Hav7gLr/opaTUfNMn6e2lsz6GBcYei21hkuBZ2OqeAWHnlKsjh/nO3xWvHEFolz
 ojMZ66W61cVB0PEjiMjEWOnVuAtMdr0=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b178c40 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=6Pt1XdrthJ013FYkzXMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: oUb1ledszFZmpOLhYWiFbd40qH9lvQi-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX1bh/v3erSsu6
 qcSuGyxbmFqETWoP6P790BRgMy3in9HpL1WSdDGokHJi+lgENeBDH4Dg1Vp3MGfwSwQgYOfURyD
 Dvh9jQqxmNwgLk4Tyh/iKxGxYNpyTbjohRkrewGJJVYurCrFc6zFuOoKgFO+pL4gEMkxE/2Y511
 teFL/ElZ+3835CJD5nDMSaE3ZLbspytJcB0mgM6M4a29rWjlo0rJZfiF3QVy1kPFs32+fgWFNvr
 +Dip4/YFRug6x3mDuiNxMD/YhC053woTAK6Op69K/++0wceMWr5zzrHxs7zM1jUD1L/qxaGOanh
 +GNbVJ1j1PgkR0PUjtH6rEP2IkR8+qB0EXjaN41g+6NBoibRYIwatWsy/2Z08RFthTg2fih/YhU
 HOMmOmIjEPBX491uDO5WnIlFHXCM1Hx956DvTi4kIsx3qHBlLNq0wmBtpMmddmyisbbeqp8P+5l
 5EhERYO0K2YLJHIWVKA==
X-Proofpoint-GUID: oUb1ledszFZmpOLhYWiFbd40qH9lvQi-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080018

Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
These resets are required by the NSS block for proper operation.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index 76adfa8bf2ad..d15bcfff1759 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
 	[GCC_USB_BCR] = { 0x2c000 },
 	[GCC_QDSS_BCR] = { 0x2d000 },
+	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
+	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
+	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
 static const struct of_device_id gcc_ipq5210_match_table[] = {

-- 
2.34.1

