Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591138;
	b=xGgNhHkRJwcwGe/6taMwCJlTxPNRkEjiSyWgcahbDguRAnIZL+mr/4HISoT0y8qFAqZa
	 LSiOtZDn4x04SKTI0kUuUXpVjZfiGFsV7V9Tyy1mLWRE78SU4185T8DWE62uNeQHSzgJ+
	 5pZSE1n6wv1wZlvGn9DuxTGE+EgpK8GmJ9X+Wsxwf4XCIgNLkhaSpMkXroNGtbVc/ew5r
	 K9MFRM5kBwpoccQclSvDafqjy4iiOKZ5KftSKivMGM7XQ8pXN3tCO+iKwMzThkFGzLqbe
	 GpTte3pdINIPNQtq1tit9300LSTtCxiWx8WiGNioXE4dGUo4Af8aYHpuEM1Q9QUXbRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
	b=4mDKr0IdWPeax0XdIABRPfR14afLls1yKDqX6aKsF3fiaPGUOBBFECMYIcuJhoh1IIEK
	 +q/oHPKvaHOXfQvU/O6mkzvDV8O8yyZqNjLQIuyn/13FJ+l12cjFv48bl+b0k4qXshltG
	 JF+xSGqHHsi6N8DX0cuJgJ6L34FKD5U3VeDJ7KN7nkAI44NYlkRqcPAcKr8UW05EDh6EO
	 TJGZMrEU5iQsWitIHScnrTRjCj58kvwbGWPtcHlMyhgAqJ1c8xxsWWkP8KPh8gDlKQSKF
	 cWXaAQUbbM1ViwELPVCxIGLUCZ0eCuyV4ecKtrVfY6tHxBvZk5vzvKFYLRmFFwSU+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IPuSQ+8P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPs2McoH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CE960A261B
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CE960A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IPuSQ+8P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPs2McoH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7TD479530
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=; b=IPuSQ+8PAwzEaQvh
	4x2ugQXIgkZQMRQJGHD/CZTdhVkbDPNHlzid0riK6e4t/Ens5Cc1F1780wqcxGxK
	2HHhDl1bIegq5vEB/zZWXPCHzz8k9B1wv7MakyrtvDOqfPd8oAuwVz/Y512XSvrv
	S5mNWEEXNfhWyFCg3MztQ0QPnvjR7OMVBs/3JGWErFVfAA1FfcD+X1DRRkfgH0NW
	lxZG2jeBR4BUafctfaIh2VdZk8VkQmdaV+enh8yiYukelwSlaWyVRPvDyIvggaDu
	jqm7442bWgwIda5Fqy9CxH9VTzfw2lD0c8eFJ3b1mCB/SLTXyfCS8ULOQeAWG2yW
	BOTgpw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb9w7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1426007b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591135; x=1798195935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
        b=HPs2McoHMql6lnS+ehzynTt/o1v9bfiaRUke/dnDUY64GJwjOF6/Hb0PDrDfKWcGjE
         BnF82A/5caOtkseiwDdn8jLKpNzpLfopNB7np7VBOn+KWSIimKdzQmU7Z3fDeT9F1I/k
         JVjGP2VuIHBUy0qaaeFkSlp409MUctexnMVcOel4yc6eFUAPejekieEpQXoiu1HiRMLM
         4sXYCM/OmD1xblv57YB9KjkC4+d/n0MHeO89zSwKTzZCZxRU/FRJkU1N9clZSVvm41hs
         eWJ/KGcbZMuqTFLGVxXSCKcCY9tZAOUOKqHMewNI8Avi4VPSHT86WGIaMSNq5FWpvqxs
         Cu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591135; x=1798195935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
        b=IpA/6OoGAWWMm7y27ChT5tcxrICR4lka2fKCTLyC79QPHkLaxqpXk9rrSiveZMWYzo
         X/vbyVS77Dj3LFEFjOgRY21oQ+bCqdAnl9whIdeom46yHp7heTn1vBIYkWyjv6DRY1ED
         1+uihLfRNhx1nYV3XkpnigrjdO8Bp2YzyJ0q6sUv3AqQnr/EKHIIf+Nzjo5kpPyluaKT
         5l/VfKa6llA0h7GswZ0XLmIZ8ttEHViOJjhawjhUDpoHzAsRiAPOPBpskeRf5z9kFELh
         31uPmGGiHTgHyAfiDgbtPEWDE/2ZrVFAhxYvVaXmeTQH/zP57LspQPLmpPpBST0lrFkq
         yC6Q==
X-Forwarded-Encrypted: i=1; AL+hErGAoBpr855DQQe5paS3bF5QakW1oRL4a0g6FdpZ0rYWlKT5uDJzf8/tTGbW98sdB/yMYO4yjNdQIU7W@vger.kernel.org
X-Gm-Message-State: AB4q+uHXXoF1xTX/JJlwN7x/+MQh9ITsNIyjJKQlEqmYXZ0wWMrgal+I
	UzppXIu9wgs0xJH8Fkb8tiCq681Dcva7AmaaQVZdgznndZHfLDf2Da4S7HxHZm08ZtEgzRSWVEp
	oZXFxkW6JSZJRay7oL2NwG9Pn53mdWfcCuUtofMsnszsO0bkkxlOoFk2fgKGrx8jh
X-Gm-Gg: AZFdTZfxb/niLXVNV1Or04G86iVBuxOQ829jvvvrpijDdkCh4a0wb+1JoJxcPqO4wdY
	nOuPR2E0BImDQrDiIa2JCUGYYXVwkrzK2yz75TSRIS4MV6sspEVWtKM+XQdv9F9Mk74jpmEcXAA
	Pexh0NK8jAilcUnphSl6WLhIpxqoXVOFkU4Cyc6RFHJuunbgCcQCYF8BHaKRswBwwAMA3fIMbpI
	oRyj0y690UiDKePR8ISThPvWudf51l0qwDwDP+gibXZIVA455gy5KpHxzbRggDvZ+Ffy/9ubJbA
	Qp7ynudfOhvUIaihuwC4zL5pSD9iu/ZFU3P6IRkhePQ0ZfexIBg7Hxyc3O8Y+xL0SHNH0RfGwZp
	J/888zMZol2Gtf94O2DcpU6uueZGIIZN57sBzNb1q7TfF5rOt/ltMTpLHPCbyV9ZiDTkJsh0NSt
	Ej4ticWLgyy+jZqfY=
X-Received: by 2002:a05:6a00:844:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8f21161a3d5mr4122851b3a.22.1797591135325;
        Fri, 18 Dec 2026 02:52:15 -0800 (PST)
X-Received: by 2002:a05:6a00:844:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8f21161a3d5mr4122832b3a.22.1797591134870;
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:20 +0530
Subject: [PATCH 8/8] arm64: dts: qcom: nord: Add MMNoC interconnects to
 camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-8-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX1puWw2I9HtlK
 3CmdCXgUu9AWWfxbhVwS/LlkffAz/nrhEZ/M46+YiUYEh80rgTGClDt1B/UwloaJJpmj6C/B/9G
 0sP8lBuePMqB1V4yXqtekTbEM7KYMbbAKu5+DBqfrlPHV/mm67VFaHFX76z97U9on55XnAxN51z
 CsFupocGwcGwHGjFyEXgstz0stlTgJTE9wfbSheAGlY7r3VvYWMM+WYjgfQWmdP6kvKOEG7RMVL
 T9YMWpyKqtgKP6kLtjPxIGBAkf7r75K2CkQVpXOEl7PG6NrKcDlKw5CMzVLS2TT/s8hK9FeSjdm
 lue9ixICTqfo0hRyl6raeQ9C3AN5ZV/SxUVG96/u8l6QyHGEjp+yfYlWWB0QYba+c7CEhLeIFTK
 BhsN7CzBK/dByaPV2HlnlWn6T+NU1/YOmbxxvaJ0ZBCp7zgGEsn9wGNu2DeXHK02kdhIP/Xw8bB
 pZ2cSxH00yinr3nyuRw==
X-Proofpoint-ORIG-GUID: 6ujbV4gf6rZZRFp_Ikpv4PSIQvsfDOcQ
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251060 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=uYONNsk3pBmi3jaZ6BQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX2qz2UxaH6JAd
 EPgaTv4CNTqil8NGuU4LboTvktwb06+AqLZKt0d4ZoI93IGVhy264HB5EwHd3XHxrFOkIMnTD5+
 5ubNihsmaBGRgTgsIWTACsGAB3tbsgk=
X-Proofpoint-GUID: 6ujbV4gf6rZZRFp_Ikpv4PSIQvsfDOcQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde670a6aac2e5dc3af2127f9dfcff8..cd0c92f7007dd8c3ea35a33ad1add52472996957 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -1796,6 +1796,8 @@ camcc: clock-controller@9ce0000 {
 				<&rpmhpd RPMHPD_MXC>;
 		required-opps = <&rpmhpd_opp_low_svs>,
 				<&rpmhpd_opp_low_svs>;
+		interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 		clocks = <&nwgcc NW_GCC_CAMERA_AHB_CLK>,
 			 <&bi_tcxo_div2>,
 			 <&bi_tcxo_ao_div2>,

-- 
2.56.1

