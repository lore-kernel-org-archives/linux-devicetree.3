Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858633;
	b=EROr+Qm4HhWzbJ/GQJnUx1NiFaxej7rrzVT7YH2x2MaJO0KJUE9Xk5wLZpAqp9nBOFyC
	 eJMKlQwsye0Q2MVvhG9epqZlzzOhN2ABxmybvyVNJhqdn1liSRi3kNv+B2KHIzr05Vnrz
	 Ff5HYeWpFv6wykLO5h17zcdWQKJmNX/2W/NYYaCsnSEmzSaaG0qJliT99vlmlrsTA/K0g
	 2wSdV5pfWrKY2AOwiipjk4Gf+1zxLbQ0N0z8iowh5dT9iOrQZwsTdrShNOF0ForrVPTQr
	 GF80PntsdIAGNkYcKkUyzcjH8/T/9AGipGxVIZ6m2c8W8XSudAgK1z9tvVkptCzgzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
	b=PwdFInBR2mVv3lkyiKxwd/rc/yN2IDSjVngos4Rx7x0fc797x4azycs6AHo9zxdwjNqB
	 SV9+ghsWaTxOqWtIyfId3q+PopqHC7Oa8OHggDFb1hecXvCbD+JofcpqWVPRuDJGSmG1V
	 aVZeRPDzRu3Yuv3uJMWh5zZa45j7Sfsy8Gsz+E64qma7ZZd7UyDitx9fg4K42QUX8t1q/
	 fOy3iyFcDPqA5W/cJ3UqY0DYlemanQgcu+3XabP5cuEc5aykUfS9ymhVAzE6giSFvTMj2
	 K/sjnnX4Qf+rfH2aIgt/jscYSA2dN69y/JNXxfBEWbo+S9XOw0Q3ccf7FSaGY6bPUjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jE/WQt5q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFc6D6lQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7B7606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7B7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jE/WQt5q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFc6D6lQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVI8N096376
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jOBqatvgVJF
	5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=; b=jE/WQt5qgtkRIQ9gbEx8YKIUcZo
	ILTsiUMmKDYUUeC6i03fhFS+3Ae1j+nKdTaoGeah6sfH/XFuU7fSwi1/HS0rSzGR
	H9KRyXxHwMIDTKYd1wE6zUromw4cpuen1UmpccGyY1jmxxGKd11HKfB0T26yCN7j
	R2U6aXDNTNsfRCgtnT0DmnGarz8huzOkGVsUz5/n0w4PFWq96bH3KAeOIKyCgWA9
	L8viqC5F0doQHjzfBQeUQs9vXEmSOmohL9WzJFLaXBP9Xl+eoz2XE/87MuDV0fTD
	prsVmLcpiNplgJCo0mb/Epj8cAz/vkQ0tUS6rlY3d9bftcOf8QNL9NmetrA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aha98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5899146eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858631; x=1798463431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=SFc6D6lQcVu1B0AjlLqgbrejNPXOgnAjk5JCfD6TkbuB2E8N9SJ/51OcjM39VpoAwv
         OFcdMsfANs2UtcToAxncBn6bBhSuzaG9jrFmGBBPnMut2CscVB8TH73x0GyeivQwrtj8
         JIb7NdIQS+pC5UppXIgJ52HezHbcjGrf6FfYwoG1Pv2gQZHflybcktGP181MyHmylvLB
         xxsalFxt9gIxFC134qZlayr6jxq9OWmJ460aIZtwytFTw0DQOp9NgE+aCbRf3BHi5ew9
         zCA3LYgyMWfOXaIbB9Sgw2x87DjpVzIEWpJCyH/IS4ihNQlc/f+KofmdqNRB9SdCbbTQ
         8Jaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858631; x=1798463431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=ZR0KWdXDclk16e6k6qfu94aOLX4+kv8cQ1WUi8QSX8IXzhe0+Im8n2xoYS1iUuCh4M
         bdSNGYxSewOgRAgGpaJDw7YBBE7SaQEcRL/KEyzlw2KGlphTZnks6ai2cvv25V7dg4Gi
         NJrgaFWX6Tz23ztnEabeyKQqy6l03+9X/VrVyMKqa0oAX7fw8RlsC7nd0kCaHIbgcyrK
         3JhHCdZ5ZqGAbQiV0EhwJ+QtrTXBnJ38PCyym5hHLNktFa2SfbfM6TMhJEmNLUwdtvxJ
         dJ7Lpp+mU/bpVPY9lY/GLmUaQC5T8P1B5DrlTEUKIB+OOo5QePRTWsR3/KJMuF98xSOh
         iysw==
X-Forwarded-Encrypted: i=1; AL+hErGNS7jFVMBXEvC+gs3aDqftb0+kz5z1HoHIvdcsh27VjvnatiISgQRbfiySRJSDFK4B8rd3yWiwcyp8@vger.kernel.org
X-Gm-Message-State: AB4q+uHjoAfgQVHKDpW6OzfUTNAwixLsVWy/Ikasr4DTct241NdeJtZ1
	a0Oqx+e0EabUriQdGN52jtlmxaAqg6XdY1/3flLs0KSe1qSltUSpMffHLKzeT93F80ZNiM58W2P
	+/J/j8sBrBDwN/ops3aRcMfydPN2zGlZ1B4I3S6Ufa3bZ4+NFFTxVC6ipc90aL5G/
X-Gm-Gg: AZFdTZc/AOiNjRbIgvojvTsY3g6JvWVaB2YT4/FMYtjj77yoRE4HJBn6xK1T27lC6sD
	yupgUNi20rtK14NbNFp8jyTr2sVOKBvKaRrIUUF7WU+WGgLiOflhGbtLbIq/i9l2R04DLiY+n2K
	Z9vGHgm3O4FVm2qaPPj17TooqWcuJ7qeuWfRfRwrYoPD7Gqwh9GTk0+bsTwnubh6LRuiKSvAORH
	N3iS3gi+AmvuKy/dBSaqGaDdcgnW3jye2Ei0+571oxNF9pJQa9+dfEiFMTn7/fpkqww2Net5zn4
	el0hcXcgEeZqFgwGjvOzFMWbDVwnpyNojIwjrjfk7F3oiH8+G/eT6aw9sT4Dpxks1CYV7gXXDmN
	1aZwudG/zi5GXCvzKLqWeK29b/wD2VljBoYEFjlIKA1Km9ybP47M1obnFkT3mDZtEF0fBV+QFuT
	UJ9oPaCKBlyeBvYZmPxbFG8g8XLRTu8lDg3qqk/P1QGjY=
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr9897325eec.10.1797858630926;
        Mon, 21 Dec 2026 05:10:30 -0800 (PST)
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr9897235eec.10.1797858630222;
        Mon, 21 Dec 2026 05:10:30 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:29 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:06 +0800
Message-ID: <20261221131007.639348-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
References: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXw4wFZqTxj+Or
 DMqXfBP3YOcAhbxtrezAT3hDBV/eUWZxNHfnoTZ8crZF5LLWGI6sPxdlaUaBagYb4KsRlOdQDiw
 LwsfntWbndlZ2Ov+GBjOhmaJ50FVmws=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXyxNGu+2Hzot1
 SkkgZkV42QUxqvFwtd8UhDvwTooUB9iViLzpnXhlMpxfkmtN9l7pOer9wnv6ieNopUhsGmc6P9s
 prSgD7vF21F3nLdyJBhdOIsIOCnlPg/UFv8wIzYN3v5kNJl1N9zqiWgdoZkxkIm+7RLdk8o6oAR
 zfNiedaUr3Jg/WfVYtEAuXXZnU4Ss/liw3tn+fZb4KabLsXegXwFvJ1SpNzTTvgGOHkGAUge5pG
 haDAW3YhVm9tEF3xHgshPkn5uCdhuFFDO5S8w17DE5d8E86u9FN98iG1h8Ehe2t2qfjZuAVy8zq
 hzrAS2jhe/67+o7VV2Q90HU67chk8LI660nfCnherU8Ml11gCDfX7nb36y/vfPcujs+VEHa6ose
 iGanXp55XCGjDAky2bVttFgQWCl80Cvbttrp+nTroGpBWXggEtRtNamgG4/or8654xTHg8O3KWk
 E90WSjVGpF2T7Z19obw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b292547 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=szzLRETWmFZf7GmZ5yAA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 17bWNQA-iz1jALiLvOJA5SYOI2B9q6hI
X-Proofpoint-ORIG-GUID: 17bWNQA-iz1jALiLvOJA5SYOI2B9q6hI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Enable ADSP1 and ADSP2 remoteproc on the Nord RRD board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..0edc7adae13e 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -802,6 +802,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

