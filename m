Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288656;
	b=25O+gRJpDuENTYAtD2iE1ZjqYFX6AkvFf3fnuR+3NV7koSWWW87KjgQOtfIpV4DPJbf+
	 2AOgSvqbXK6ZXAeR3rzYRqcr1T/VzZtHWV/yyORj6cNptzWvrK2Yedx7L8e4RCzUUtsuH
	 LZ7vAKp0SKugl+1RG0708Qqg/gUxN7DdLdmrq9Ee4VJ8fx7Xu1PRx2H1a9ZTPikQiUfa1
	 cyVc2Y8OAResy12IhfuTKWAovNkG6l+MAIgZhr8hXMNdzW0qtQvRqwfF+xLAR1pg9RvL5
	 14nVUJLFR8gbVBmeGtiT8r3LXAUWMdntIARKaA1GCWAkr1CPHFIbsuHPIl29upj5FyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
	b=rgBwYtDv/6ZE2gYqYnGFtzjhLJysigdHhMk3b7gc1dQKXM1/9WSJTM2QDaz2Q5/RLzoz
	 8KK+NWnEwMnMDdcZ7p3ibNjilnLN1+F+34xDgRt/84xti+NwD6KgSC76nNgNtbBdnHMQf
	 tYiDmbpV/yh/6Uf8in3AfQ/abKLCt6hFR3gCm99f9GFSPvkS6j4HMxGsPvYedklpcnBJD
	 +OnRmaEYBdaaBDMlSzyhq1YLAyUl9kT7MP3KPgRqtDX6xblO6olx9tOw47QpYsSUul6XK
	 S9KAB7Wwsf3fy9bpS6ylL7GpL62LbjqDTttj+y9OilyYJeQZ7HQzohJhfg3LoVfm+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ota6asvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5rEuLWP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8FC606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8FC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ota6asvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5rEuLWP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kTu62685571
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 09:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=; b=ota6asvKHAG8HCoX
	lA0SK5IZcxuOv2Jk7I8/okbmZ4bzTD4GJTaeiHHqxum8vickFpGK/FeCeLtDenXF
	sab3aZWfF5gyaYjUivfwaa3BC0R8j+nUqrIzL0SFaFL+UtqstyaLuX0Ptvdzoa4i
	wQOsFUZqBAng1MAYl1fDkJJKUX9IehbQfIM9zymmNwrVaLrjWzScLyzr94o4ZHvd
	U+75Bi8HPqRroU7rb4vOPf5kDdeWwaAJniyRRT4kPlUEMTGJncYexOujuLwHviW7
	pwOIVW+wYZyWVwEfd0rpO95f8Pznv5qszN2MK+FPI4Zs+yabnAyxc5nNZIWumFdJ
	EItE3w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypc8sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 09:04:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3ba8so52792385a.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 01:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288654; x=1796893454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
        b=W5rEuLWPJ0iWDPJIrWYeDR8OBgd52F9MfQ7NiJYoSON9D+RsErxd25h/jNVXwE1+R0
         HUCqIQiKrA2KInKqj718SXMI67i+aJMmkw73yI1nHCm2t8bKVwbdi3OQDLAMN76b3xE1
         7karPq21rFzd6vbVMSkuyZkYrFwWwwcDxR1lNYOnGGu5LbyuCpnf+HuLmT6iICImVZy+
         +eJuqi2beApeKeMAtYpJE4w7P2g+z16tIdSrveot3drdD640HTUc6IYk28I/Q/7L0pDn
         LQTlJD2JUCzriPiOpomM8/l438nCWWeWTvzLW5JTLTCOzNg5XIQOIVjJ+MibiT/1xhSb
         rNqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288654; x=1796893454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
        b=yIM0GGRAyw71pRt5YHwIL7h7Sba2+iLJaLP8nMT1Q+JtI5KAlbSoMNc+tN4ySu1pNv
         TrKI0U5iwxlJXGharC4eqhTp+bv6mC65SBCNPG8MQoUksa/qzBFqdrP0vINP/gpIi/23
         dR+Xqa71O0y0VK+VF5VHAqUt1dwj30IS1wKhMcE4H7eYBGuuFSkDx5Co14L46nQkNs75
         KtB4wGrJj1qcNh8U8OODoM4M1b1MBlGUfDJ4KPfScGphMUr/pu/JO2hhBIobz8IiUWCu
         jyUqPU42S0ev4WYumQkXey4FON11TE/liSwvyt8N62g9Z4sVLVpAcCF3YGPfBULHanwO
         98zQ==
X-Forwarded-Encrypted: i=1; AL+hErE175rQJ4k4TdPZzsW+lK8zTokHdpJIE/r/1rHjtdsFXUGbRUxTrUlpSwjN3TFB1yuZW8Xiqdg6JUwN@vger.kernel.org
X-Gm-Message-State: APuU4Z+0hywhYUUjhHZo092aLPqaO6DK3Pl46LPSb+CbVyDbE7WKtHrO
	TY11IgIPDXRyIuPPa5Ilq0lsDrzCWRGYDQtqB8gZqeSWP/PJSO9Mqp0c4lxa5+sMSI+hTQTpBDb
	OyAwbPeS+vSp+L8XmtJV10G9VCrqIfyF6ZmsbNc9IZ3apLBr4LS7oS2MsyN+VfMVg
X-Gm-Gg: AZFdTZfRWDfO4QWeXAV6P/UMItrOSxwM6unKVGnmKTinLTa1cgKASNKCpxcgYp+MRps
	Uz3LZefjBOeDmm5J8DiT1LNt46aGcEIE4WzYwWzK/zLt6BLPFwva/5SbJwP4bhE3r6Ldc1WD6hq
	XDmAyo0ZQ5ywCkGOI9rkf9UJ+XTEPSEretsdkuDX5hmcCqxKXaYy5IyjiLiT/eTws9s0qUeZw/g
	bNOb0aLhLRSmW9DBYlN/sTppqE93LnUjgMWR6C95IVBjThNmacpsHGSiBpqFJbLPl/qUd2cq5fH
	Cv2QmYh0Hw2oxBO01b0WJAmhDZB3MFsb7Rat1P8pUIYr2KFV4W/7mDCPi/5yoHb0rdyMiQ6dRLT
	V5qowo+f534kv0F2dCswEogqJYYofFpqCSrpuOmFNmNvKTOSVlxc6qF48pqv01ubFLLuhxYTjvB
	9J4Sv9dePHmU5D9WskoTUkMYRSxjuQxACD7IMqEqLpsg==
X-Received: by 2002:a05:620a:1a28:b0:93f:1936:b20a with SMTP id af79cd13be357-949bab284f6mr7628066485a.76.1796288654200;
        Thu, 03 Dec 2026 01:04:14 -0800 (PST)
X-Received: by 2002:a05:620a:1a28:b0:93f:1936:b20a with SMTP id af79cd13be357-949bab284f6mr7628062885a.76.1796288653664;
        Thu, 03 Dec 2026 01:04:13 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:13 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:37 +0800
Subject: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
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
Message-Id: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=957;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=BvDtpa8vkRfmoxGuGNXh628QKSxV+lqMlkLQEVgXEOY=;
 b=7q4G6bmCL1eXB+hUOY8/dzzF3d63WNgKN8dSsZnyhwS5s7wLEwY4rRzmn2ruW/zbP84dABTGY
 iRNS+EE+pMID8q5RNwl/K6ypnkvx75QR7RiezFSs2Mi5Fh63p37+elh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX6oB98GNlDGBy
 1mijkO13f58nruI65Mx9VoPQXDbau/lR6M01CTuacMOTFzXpGXlw0aNDdV+Fp3y7p7YVcl8qF2N
 PUHFvsxh6DfXfWQjV6VRu3KiZrtnOeQ=
X-Proofpoint-GUID: -Whp2jxFDrWev9w6DPlje10gelkOc-Ju
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b11308f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=i3USAYRW1F8oA6yQWjEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: -Whp2jxFDrWev9w6DPlje10gelkOc-Ju
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX4tcKmCQQQoj2
 hJAdk4UAXa3Gn6PVXiQ5ipUXXB4ZnHXxzxs+zUOP41FgJ7Yp0P9p1YeymRBAXhGbuWZIkiY9vt3
 D/xOJ1cFoAJJk5BrBtdqL7c6UAGv1uqW8VIHMcOW++7zt7pdd3UNK82qu7iOTrCTxY7QdS17wWq
 u2BV8dLDXMi0MVYiYENzmRnxjCiWvPfBqWjNqqXUFPqB+AI3y2oI08T4/rpiZR3JvHzgFEnBO88
 VZW3SCfYa0qrZbEawvioL9DRKn+ORJBSR8HUDKPdoIS653KUepN2DWsEQ8q2PCW9f+V5j3M/tgL
 4zksNRGzx4oTi+ZEkaecgegi/W2eKUay9Njg96UgoxhpbK+DV+bo6bgK1r17XiCaKIVibU+RTE4
 ORtihnxMCQYLEDnVuF5B/cgXUP8M3EORr7Fyce48EVF2BmEhGzExJcVhzxiN0mGQF2DrSgk/28q
 anU92P7NaETrJvraylA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035

Add the interconnect path for the camera clock controller, which is
needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index d8a853c31eeb15fb1d0023fb8b5a5a59a9ed763b..7d59d1a2d41e9beae01a4b9561d934b70aecdade 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3791,6 +3791,10 @@ camcc: clock-controller@ade0000 {
 				 <&bi_tcxo_div2>,
 				 <&bi_tcxo_ao_div2>,
 				 <&sleep_clk>;
+
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
 			power-domains = <&rpmhpd RPMHPD_MMCX>,
 					<&rpmhpd RPMHPD_MXC>;
 			required-opps = <&rpmhpd_opp_low_svs>,

-- 
2.34.1

