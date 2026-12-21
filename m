Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835562;
	b=EIgFP/8jpl9DIWymMMVu7juSKqABLemsqiNLrnBl4+BpFtEQEa8dxkgLM/gpb5bXnBdS
	 ZXcIqiPjRkU7KRasOOacoPlA6CLPuwV4ean4h/Z3BRRi4fyFZGd21ZuecMEN/q/eSToDQ
	 yaN/r6MEuP74z3OHJ++HPN0fkytrcTymXSSZvCbwdruB1a06+U7o7W27wXwCs6sB+z7Uc
	 ZBo6d6Gu1j6Op09YxfntyMuZH9iwZ9tlz3oDzgS+v9a5mjh+nf7Gaqw5vGgXRPqffOqf3
	 zh9PWbrLNC+Chn6v+0OiLXBvKEYDH4U0bHg+cVbH2QnLEUY/vdOLHXPtTP+gPca1XRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
	b=Ccqqpf8u4x6QZVh6mVs24uWrA89DpNUf0xxHCKgn7a1CD1r3jUZeNls81ptgfa9KdaHe
	 RuYtnKt+QNzryUhPNsB/gLq1R6Fsv9zTK52KYmK8Ym2bRxfG1Uz+wB8kvw6YRKYK6xGjW
	 c7I5cOI5cPaaJ0troKVGMchEVqN2rg7jDYSmJrP2K5yafXQzdvqX15odTKxXlA8k6/jZy
	 so4T9YeBq674i4Amr2zq8oNxfziCAlW3GJPcFttJ7ZYq5oqLeEg+Th81BHLWOXCPb9iQu
	 rr+n0oSo3amAtd3Zou8lJlK9oj6rV+YqGtm0TI5XHgeSaJmqiTNj2njNDd67CjrSfyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C546606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C546606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4alQj951655
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=; b=nNAzAvAK/saXB9KK
	LLjlx+u+WqFFrQZVeQjm+mb+CknKzfgVS/Hegyq9atggsJRg7AD2NkXvRfzdE0hB
	iSfpP6eE2JMpa/BtmOkw0pjqYpIwG8m6uefEWFgN7qAphG+1jNsghzCr4utkEeRF
	JIXs3xL46/8gvihno4BzCgg+Dq19MeOf1CEXpJDQkWd7a4X+7jFlqDDiEPOFI2OG
	5guNvLyFsbpgUWC0eNqex22CeQfK1X7i1NX7beSTNFLkpLUc0F5dHvIkBxbFG6gX
	yqRHobwy9EC4O0sli+YtrO7wpfmmapl8K1oq2yEK/wP5cozyWTffDQGl/cmIGFSV
	AG15hg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mvvb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:46:00 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so5513853eec.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835560; x=1798440360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=Z0mDEJSNnEZjZhT+OdES6XE4uWmvQaMmVEf6Urs5V7F5W4K2d6yKKf6ydMaBZizq03
         mDjTlnh/g1PH6nIchIiaUOWpMyz/7CoaLrUYKCzkQ3VVMnOe0acpkNfGn/yf3/cdULKF
         JflRIYy85MLtxrPL82YJbIbjZzB5bo1p+i+8HXvpNPnPiP4HrYFGWFdG3eHCmteNOrNy
         5UNmGA5lX5iLtuvAZ/79FOt6VHNHPpYCbD5n8875n1OmOI7jEBpGg5ZDkTX2vxE/ewpb
         Flnl6cvHO2VoDP/VgsvbcPwC30FKilSEU8bhPCTlUM+ZbPhThs/2biuc7Sgga3gqh+XU
         YGXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835560; x=1798440360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=BE+NweMOHEScqyWu+ycxeiwwsup+RI8EH94z6TrOi5asfjRPEyL5RcWKqAmEai8HgU
         7lDLz4+T0Tm+/+nPf0cinx8L7kuF2bfLGOzuIwSVS43+jhNJZtCqmIAal1qmFVWeti1k
         86S0pPT4oVk53fLXuPQfeiZajR4449w3ovVnx6NSk9hM/sc4/8apiNl/uWredcM58dIe
         o2V9ocz3VdRgkPf+/Il+lwJlO0zGBiWa5Qv72Ln1a5EnAH8lJiQ6ToSQL6syPTjAg5RV
         7DVvVYO0VSIesyRijeAHVrl/qno82h9h+xm+2saUdqbyB1tS28a5TLKuSAYCRw9+R4XV
         zvlQ==
X-Forwarded-Encrypted: i=1; AL+hErERp1TVdV0WVvBkgHnbczt/tCxfyJonTo6hoAgFz0MxSnN2rjbp8Kq2iAdHz9y9mKx8NuaTmie8g1CB@vger.kernel.org
X-Gm-Message-State: AB4q+uEprZ2el3gGQK0HMXK0s4MhaCzK1g/OrQStm299KrRGEThXlw1E
	Hv0uCIfI073t/Htoq9AB1sB5HlZaCvXqvZ65ozZ1g2s7gBbYHMsycygDWEDVoSThuJ73chJFU49
	t/pORiQmHqAEZk7EIzU1Az9z2FNWMEXi7tpxLs0LtnEJhkRkIuU/79PIFtLic4YrU
X-Gm-Gg: AZFdTZcZhHy4FzYrlBR3Fh7mHtMl+UvxIZSm5Rtfxz393+GkPtusse1QA5SSeT0leXP
	Kfoe19avHgLfJb+rFs8g0/a5I1paleMvQ0jaa0ltg3j5+yWd8EEPpsbptC8bJRlxREiSgH0v0wx
	sSbeIS3BktrL6KbdeeH0gKOT9wrRJVNKYAxCnScDliyV8/W+w6kjAfmGvF2URlxZntb3pkrSExX
	k6WdTNwAsbiOuvOWLqagA+QX7REM8LSSpAhYd5ZBfMyG24ljERom2Pk2hBBkCfK0/hd/Uf3nrDa
	RiKJf6vsBX6PokC7Df3gOD9zB/zi3ChLgfBHg5GheyYalT7UjDFCqNavjNRscBqiH7R7swwLDI2
	EBa3H0UpKg/2RaSSEPWK1olnnR/PXH4ejGVZskvxDeaYLm/VvEWLWh6+f24wH7jC2zItqHnTBUb
	NHGNoeueHRHZ2UkKchsutXi1ujqcoaPMz6eIIV0iaag8uBIFFSEIdB27Au2p21RtjM4AV05vnLm
	tTGd7cGjqIwGw6MkA==
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626115eec.20.1797835559629;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626076eec.20.1797835559192;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:58 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
 capability to clock controller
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
Message-Id: <20261221-icc-v4-3-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: -MtcnZAPwwsIbjOEqEX5C3JHpuBK2CFi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX4pHPSerJQfdh
 04voopvaZT1MoN1ORDJNam0Rqo4WDWO1KQO4zHFO+YTAfyltp+1SmzE2G+8qWAcrmu9FXicwg/2
 haY2iUv7HDZ4qs1guktrF/OQYW4Y9Ek=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28cb28 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: -MtcnZAPwwsIbjOEqEX5C3JHpuBK2CFi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX8x4yMLspsFOq
 kpIN+jC/DBM/fjiTNJoxsuWTWArx5SWIHunqwmm5e5lhXAl4916AKqyW+LfbcmpqVbbV0FqsQbx
 fqBQ21Mt03obd3ZzQ+lJ3fz9ZF/lvQWTnxgIYcMnAFPyeS6c1oplIo5dX2MXIdFvZW4DzwRvJs+
 Utu+KGQ6ZjyzzcJQN//ydbJfb96lOXX1FK8H9h2hYwziDUDxrecVrGgMArhWWuWhoe3kLWsUPOa
 B7JFF5QGSkSoPfYV5YpZsZPoLbkz0MlNu0YGmm2/0IBj4+AiBHhyKx/Mfhqk3WcecYruObRpnj9
 Fzu5ZSwNxy1SyrdDkr6xcVPAFcxRKsicQCy6km0xQs2iAHRChgWsvqCbasFtN+5USnuX+ig5Ypx
 H576hpK0gg19KIEpvTB9ZW6nqcMiA4GbEpGQKNDD6sS5iBN5eCfeM8fgM4Cdbmw8welx0ZX60YC
 +4CvadwUK+vJ9Si9dbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0bd878629fda..0eb8b9159616 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -177,6 +177,7 @@ gcc: clock-controller@1800000 {
 				 <0>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
+			#interconnect-cells = <1>;
 		};
 
 		tcsr_mutex: hwlock@1905000 {

-- 
2.34.1

